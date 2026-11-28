# Para o servidor local do Spotify Sync que roda em segundo plano.
$procs = Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" |
    Where-Object { $_.CommandLine -like '*spotify-sync\servidor.ps1*' }
if ($procs) {
    $procs | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }
    Write-Host "Servidor parado."
} else {
    Write-Host "Servidor nao estava rodando."
}
