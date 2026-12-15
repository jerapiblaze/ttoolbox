<#
.SYNOPSIS
Update all Docker images.
.DESCRIPTION
This script updates all Docker images on the system.

.EXAMPLE
.\update-dockerimages.ps1

.NOTES
This script requires Docker to be installed and running.

#>

# Update all Docker images
docker images --format '{{.Repository}}:{{.Tag}}' | ForEach-Object { docker pull $_ }