Get-ChildItem "D:\Github\cobblemon-transporter\Cobblemon Transporter\sprites" -Recurse -Filter *.png -File | Where-Object { $_.Name -match ' ' } | ForEach-Object {
    $newName = $_.Name -replace ' ', '-'
    Copy-Item $_.FullName -Destination (Join-Path $_.DirectoryName $newName)
}