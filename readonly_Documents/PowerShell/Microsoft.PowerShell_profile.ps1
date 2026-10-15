Set-Alias -Name touch -Value New-Item
Set-Alias -Name which -Value Get-Command

(&mise activate pwsh) | Out-String | Invoke-Expression
Invoke-Expression (& { (zoxide init powershell | Out-String) })
