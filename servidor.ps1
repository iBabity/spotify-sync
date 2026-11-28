# Servidor local para o Spotify Sync.
# Serve apenas index.html (para "/" ou "/index.html"), ignorando a query string.
# Ouve somente em http://127.0.0.1:8888/. Feche esta janela ou pressione Ctrl+C para parar.

$prefix = 'http://127.0.0.1:8888/'
$arquivo = Join-Path $PSScriptRoot 'index.html'

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add($prefix)
$listener.Start()
Write-Host "Servindo $arquivo em $prefix  (Ctrl+C para parar)"

try {
    while ($listener.IsListening) {
        $ctx = $listener.GetContext()
        $req = $ctx.Request
        $res = $ctx.Response
        try {
            $path = $req.Url.AbsolutePath
            if ($path -eq '/' -or $path -eq '/index.html') {
                $bytes = [System.IO.File]::ReadAllBytes($arquivo)
                $res.StatusCode = 200
                $res.ContentType = 'text/html; charset=utf-8'
                $res.Headers.Add('Cache-Control', 'no-store')
            } else {
                $bytes = [System.Text.Encoding]::UTF8.GetBytes('404 - nao encontrado')
                $res.StatusCode = 404
                $res.ContentType = 'text/plain; charset=utf-8'
            }
            $res.ContentLength64 = $bytes.Length
            $res.OutputStream.Write($bytes, 0, $bytes.Length)
            Write-Host ("{0} {1} {2}" -f (Get-Date -Format 'HH:mm:ss'), $res.StatusCode, $path)
        } catch {
            Write-Host "Erro: $_"
        } finally {
            $res.OutputStream.Close()
        }
    }
} finally {
    $listener.Stop()
    $listener.Close()
}
