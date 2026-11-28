' Inicia o servidor local do Spotify Sync (http://127.0.0.1:8888/) sem abrir janela.
' Uma copia deste arquivo fica na pasta Inicializacao do Windows (shell:startup).
Set sh = CreateObject("WScript.Shell")
sh.Run "powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -WindowStyle Hidden -File ""C:\Projetos\spotify-sync\servidor.ps1""", 0, False
