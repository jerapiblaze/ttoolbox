<#
.SYNOPSIS
Get the total size of a specified folder in megabytes.

.DESCRIPTION
This script calculates the total size of all files within the specified folder and its subfolders.
It outputs the size in megabytes (MB) rounded to two decimal places.
#>

param (
    [string]$folderPath = ".",
    [switch]$PipeOutput
)
$sizeBytes = (Get-ChildItem -Path $folderPath -Recurse -File | Measure-Object -Property Length -Sum).Sum

# Humanize the size to KB, MB, or GB as appropriate
$sizeKB = [math]::Round($sizeBytes / 1KB, 2)
$sizeMB = [math]::Round($sizeBytes / 1MB, 2)
$sizeGB = [math]::Round($sizeBytes / 1GB, 2)

if ($PipeOutput) {
    # Return the size in bytes for piping
    $sizeBytes
    return
}

if ($sizeGB -ge 1) {
    Write-Host "The total size of $folderPath is $sizeGB GB"
} elseif ($sizeMB -ge 1) {
    Write-Host "The total size of $folderPath is $sizeMB MB"
} else {
    Write-Host "The total size of $folderPath is $sizeKB KB"
}