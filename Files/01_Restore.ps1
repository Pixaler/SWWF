Write-Host "---Choose archive---"
ls "D:\!BACKUP"
Write-Host "."
Write-Host "."
$date = Read-Host -Prompt "Which archive you what to unpack(input date that in braket)"
Write-Host "."
Write-Host "."
Write-Host "---Starting extract files---"
Write-Host "."
Write-Host "."
$path_to_unpack = "D:\!BACKUP\!BACKUP(" + $date + ").zip"
C:\Files\Packages\7Zip\x64\7za.exe x $path_to_unpack -oC:\

