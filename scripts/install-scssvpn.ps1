<#
.SYNOPSIS
    Installs Tailscale if not already installed and connects to the SCSS VPN.

.DESCRIPTION
    This script checks if Tailscale is installed on the system. If it is not installed, it will install Tailscale using winget.
    After ensuring Tailscale is installed, it will log in to the SCSS VPN using the specified login server and verify the connection.
#>

# Check if tailscale is installed
if (-not (Get-Command "tailscale" -ErrorAction SilentlyContinue)) {
    Write-Host "Tailscale is not installed. Installing Tailscale..."
    winget install --id Tailscale.Tailscale -e
}

# Login
tailscale up --login-server="https://vpn-staff.scss.tcd.ie" --accept-routes

# Verify connection
tailscale status