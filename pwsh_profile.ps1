clear

$ChocolateyProfile = "$env:ChocolateyInstall\helpers\chocolateyProfile.psm1"
if (Test-Path($ChocolateyProfile)) {
	Import-Module "$ChocolateyProfile"
}

Invoke-Expression (&starship init powershell)

function emacsAlias{
	Start-Process -FilePath "D:/Programlar/Emacs/emacs/bin/emacsclientw.exe" -ArgumentList "-c -a D:/Programlar/Emacs/emacs/bin/runemacs.exe -F ""'(fullscreen . maximized)"" -e  ""(select-frame-set-input-focus (selected-frame))"""
}

function startDaemon{
	write "Starting Daemon..."
	cd ~\Desktop
	Start-Process -FilePath "D:/Programlar/Emacs/emacs/bin/runemacs.exe" -ArgumentList "--daemon" 
} 

Set-Alias emacs emacsAlias
Set-Alias semacs "D:/Programlar/Emacs/emacs/bin/runemacs.exe"
Set-Alias daemon startDaemon
Set-Alias scemacs  "D:/Programlar/Emacs/emacs/bin/emacs.exe"
