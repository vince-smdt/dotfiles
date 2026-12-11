New-Alias j just
function nt { nvim "term://pwsh -NoLogo" +startinsert }

Set-PSReadLineKeyHandler -Key Tab -Function AcceptSuggestion
Set-PSReadLineKeyHandler -Key Ctrl+f -Function AcceptNextSuggestionWord

Invoke-Expression (& { (zoxide init powershell | Out-String) })
Invoke-Expression (&starship init powershell)
$env:Path = "$env:USERPROFILE\.cargo\bin;$env:Path"
