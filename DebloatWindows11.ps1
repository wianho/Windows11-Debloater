# Windows 11 Debloater Script v1.0
# Author: wianho
# License: MIT
# Description: Removes Microsoft bloatware, disables telemetry, and optimizes Windows 11

#Requires -RunAsAdministrator

param(
    [switch]$SkipRestorePoint,
    [switch]$KeepOneDrive,
    [switch]$KeepXbox,
    [switch]$Verbose
)

# ASCII Art Banner
Write-Host @"
██╗    ██╗██╗███╗   ██╗██████╗  ██████╗ ██╗    ██╗███████╗     ██╗ ██╗
██║    ██║██║████╗  ██║██╔══██╗██╔═══██╗██║    ██║██╔════╝    ███║███║
██║ █╗ ██║██║██╔██╗ ██║██║  ██║██║   ██║██║ █╗ ██║███████╗    ╚██║╚██║
██║███╗██║██║██║╚██╗██║██║  ██║██║   ██║██║███╗██║╚════██║     ██║ ██║
╚███╔███╔╝██║██║ ╚████║██████╔╝╚██████╔╝╚███╔███╔╝███████║     ██║ ██║
 ╚══╝╚══╝ ╚═╝╚═╝  ╚═══╝╚═════╝  ╚═════╝  ╚══╝╚══╝ ╚══════╝     ╚═╝ ╚═╝

                    DEBLOATER SCRIPT v1.0
                    Removing Microsoft Bloatware
"@ -ForegroundColor Cyan

Write-Host "`n🧹 Starting Windows 11 Debloat Process..." -ForegroundColor Green
Write-Host "This script will remove bloatware and enhance privacy.`n" -ForegroundColor Yellow

# Function to write progress
function Write-Progress-Custom {
    param($Activity, $Status)
    Write-Host "[$Activity] $Status" -ForegroundColor Green
}

# Create restore point (unless skipped)
if (-not $SkipRestorePoint) {
    Write-Progress-Custom "BACKUP" "Creating System Restore Point..."
    try {
        Checkpoint-Computer -Description "Windows11-Debloater-v1.0" -RestorePointType "MODIFY_SETTINGS" -ErrorAction Stop
        Write-Host "✅ Restore point created successfully" -ForegroundColor Green
    }
    catch {
        Write-Host "⚠️  Could not create restore point: $($_.Exception.Message)" -ForegroundColor Yellow
    }
}

# Bloatware Apps List
$BloatwareApps = @(
    # Microsoft Apps
    "Microsoft.BingNews"
    "Microsoft.BingWeather"
    "Microsoft.GetHelp"
    "Microsoft.Getstarted"
    "Microsoft.Messaging"
    "Microsoft.Microsoft3DViewer"
    "Microsoft.MicrosoftOfficeHub"
    "Microsoft.MicrosoftSolitaireCollection"
    "Microsoft.MixedReality.Portal"
    "Microsoft.Office.OneNote"
    "Microsoft.People"
    "Microsoft.Print3D"
    "Microsoft.SkypeApp"
    "Microsoft.Wallet"
    "Microsoft.WindowsAlarms"
    "Microsoft.WindowsCommunicationsApps"
    "Microsoft.WindowsFeedbackHub"
    "Microsoft.WindowsMaps"
    "Microsoft.WindowsSoundRecorder"
    "Microsoft.YourPhone"
    "Microsoft.ZuneMusic"
    "Microsoft.ZuneVideo"
    "Microsoft.Todos"
    "Microsoft.PowerAutomateDesktop"
    "Microsoft.BingSearch"
    "Microsoft.WindowsCamera"
    "Microsoft.549981C3F5F10"     # Cortana
    "Microsoft.Teams"
    "Microsoft.Copilot"
    "MicrosoftCorporationII.QuickAssist"

    # Xbox Apps (unless kept)
    "Microsoft.Xbox.TCUI"
    "Microsoft.XboxApp"
    "Microsoft.XboxGameOverlay"
    "Microsoft.XboxGamingOverlay"
    "Microsoft.XboxIdentityProvider"
    "Microsoft.XboxSpeechToTextOverlay"

    # Third-party bloat
    "Disney.37853FC22B2CE"
    "SpotifyAB.SpotifyMusic"
    "king.com.CandyCrushSaga"
    "king.com.FarmHeroesSaga"
)

# Remove Xbox apps from list if keeping them
if ($KeepXbox) {
    $BloatwareApps = $BloatwareApps | Where-Object { $_ -notlike "*Xbox*" }
    Write-Host "🎮 Keeping Xbox apps as requested" -ForegroundColor Cyan
}

# Add OneDrive if not keeping it
if (-not $KeepOneDrive) {
    $BloatwareApps += "Microsoft.OneDrive"
}

# Remove Bloatware Apps
Write-Progress-Custom "DEBLOAT" "Removing bloatware applications..."
$RemovedApps = 0
foreach ($app in $BloatwareApps) {
    try {
        $packages = Get-AppxPackage -Name $app -AllUsers -ErrorAction SilentlyContinue
        if ($packages) {
            $packages | Remove-AppxPackage -ErrorAction Stop
            $RemovedApps++
            if ($Verbose) { Write-Host "  ✅ Removed: $app" -ForegroundColor Gray }
        }

        $provisionedPackages = Get-AppxProvisionedPackage -Online | Where-Object DisplayName -like $app
        if ($provisionedPackages) {
            $provisionedPackages | Remove-AppxProvisionedPackage -Online -ErrorAction Stop
            if ($Verbose) { Write-Host "  ✅ Removed provisioned: $app" -ForegroundColor Gray }
        }
    }
    catch {
        if ($Verbose) { Write-Host "  ⚠️  Could not remove $app`: $($_.Exception.Message)" -ForegroundColor Yellow }
    }
}
Write-Host "✅ Removed $RemovedApps bloatware applications" -ForegroundColor Green

# Disable Telemetry Services
Write-Progress-Custom "PRIVACY" "Disabling telemetry services..."
$TelemetryServices = @(
    "DiagTrack",                  # Connected User Experiences and Telemetry
    "dmwappushservice",           # Device Management WAP Push Service
    "WMPNetworkSvc",             # Windows Media Player Network Sharing
    "XboxGipSvc",                # Xbox Accessory Management Service
    "XblAuthManager",            # Xbox Live Auth Manager
    "XblGameSave",               # Xbox Live Game Save Service
    "XboxNetApiSvc"              # Xbox Live Networking Service
)

# Remove Xbox services if keeping Xbox
if ($KeepXbox) {
    $TelemetryServices = $TelemetryServices | Where-Object { $_ -notlike "*Xbox*" }
}

$DisabledServices = 0
foreach ($service in $TelemetryServices) {
    try {
        $svc = Get-Service -Name $service -ErrorAction SilentlyContinue
        if ($svc) {
            Stop-Service -Name $service -Force -ErrorAction Stop
            Set-Service -Name $service -StartupType Disabled -ErrorAction Stop
            $DisabledServices++
            if ($Verbose) { Write-Host "  ✅ Disabled: $service" -ForegroundColor Gray }
        }
    }
    catch {
        if ($Verbose) { Write-Host "  ⚠️  Could not disable $service`: $($_.Exception.Message)" -ForegroundColor Yellow }
    }
}
Write-Host "✅ Disabled $DisabledServices telemetry services" -ForegroundColor Green

# Registry Privacy Settings
Write-Progress-Custom "PRIVACY" "Configuring privacy settings..."

# Ensure registry paths exist
$RegistryPaths = @(
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection",
    "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection",
    "HKLM:\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo",
    "HKLM:\SOFTWARE\Policies\Microsoft\Windows\System",
    "HKCU:\SOFTWARE\Microsoft\Siuf\Rules",
    "HKCU:\SOFTWARE\Policies\Microsoft\Windows\CloudContent",
    "HKCU:\Software\Policies\Microsoft\Windows\WindowsCopilot",
    "HKLM:\Software\Policies\Microsoft\Windows\WindowsCopilot",
    "HKCU:\Software\Policies\Microsoft\Windows\Explorer"
)

foreach ($path in $RegistryPaths) {
    if (-not (Test-Path $path)) {
        New-Item -Path $path -Force | Out-Null
    }
}

# Apply privacy settings
$PrivacySettings = @{
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection" = @{
        "AllowTelemetry" = 0
    }
    "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection" = @{
        "AllowTelemetry" = 0
    }
    "HKLM:\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo" = @{
        "DisabledByGroupPolicy" = 1
    }
    "HKLM:\SOFTWARE\Policies\Microsoft\Windows\System" = @{
        "EnableActivityFeed" = 0
        "PublishUserActivities" = 0
        "UploadUserActivities" = 0
    }
    "HKCU:\SOFTWARE\Microsoft\Siuf\Rules" = @{
        "NumberOfSIUFInPeriod" = 0
    }
    "HKCU:\SOFTWARE\Policies\Microsoft\Windows\CloudContent" = @{
        "DisableTailoredExperiencesWithDiagnosticData" = 1
    }
    "HKCU:\Software\Policies\Microsoft\Windows\WindowsCopilot" = @{
        "TurnOffWindowsCopilot" = 1
    }
    "HKLM:\Software\Policies\Microsoft\Windows\WindowsCopilot" = @{
        "TurnOffWindowsCopilot" = 1
    }
    "HKCU:\Software\Policies\Microsoft\Windows\Explorer" = @{
        "DisableSearchBoxSuggestions" = 1
    }
}

$AppliedSettings = 0
foreach ($regPath in $PrivacySettings.Keys) {
    foreach ($setting in $PrivacySettings[$regPath].Keys) {
        try {
            Set-ItemProperty -Path $regPath -Name $setting -Type DWord -Value $PrivacySettings[$regPath][$setting] -Force
            $AppliedSettings++
            if ($Verbose) { Write-Host "  ✅ Set: $regPath\$setting" -ForegroundColor Gray }
        }
        catch {
            if ($Verbose) { Write-Host "  ⚠️  Could not set $regPath\$setting`: $($_.Exception.Message)" -ForegroundColor Yellow }
        }
    }
}
Write-Host "✅ Applied $AppliedSettings privacy settings" -ForegroundColor Green

# Block Telemetry Domains
Write-Progress-Custom "FIREWALL" "Blocking Microsoft telemetry domains..."
$HostsPath = "$env:windir\System32\drivers\etc\hosts"
$TelemetryHosts = @"

# Windows 11 Debloater - Microsoft Telemetry Blocking
# Added on $(Get-Date)
0.0.0.0 vortex.data.microsoft.com
0.0.0.0 vortex-win.data.microsoft.com
0.0.0.0 telecommand.telemetry.microsoft.com
0.0.0.0 oca.telemetry.microsoft.com
0.0.0.0 sqm.telemetry.microsoft.com
0.0.0.0 watson.telemetry.microsoft.com
0.0.0.0 redir.metaservices.microsoft.com
0.0.0.0 choice.microsoft.com
0.0.0.0 df.telemetry.microsoft.com
0.0.0.0 reports.wes.df.telemetry.microsoft.com
0.0.0.0 wes.df.telemetry.microsoft.com
0.0.0.0 services.wes.df.telemetry.microsoft.com
0.0.0.0 telemetry.microsoft.com
0.0.0.0 telemetry.appex.bing.net
0.0.0.0 telemetry.urs.microsoft.com
0.0.0.0 settings-sandbox.data.microsoft.com
0.0.0.0 vortex-sandbox.data.microsoft.com
"@

try {
    Add-Content -Path $HostsPath -Value $TelemetryHosts -Force
    Write-Host "✅ Blocked Microsoft telemetry domains" -ForegroundColor Green
}
catch {
    Write-Host "⚠️  Could not modify hosts file: $($_.Exception.Message)" -ForegroundColor Yellow
}

# Remove OneDrive (unless kept)
if (-not $KeepOneDrive) {
    Write-Progress-Custom "DEBLOAT" "Removing OneDrive..."
    try {
        taskkill /f /im OneDrive.exe 2>$null
        & "$env:SystemRoot\System32\OneDriveSetup.exe" /uninstall 2>$null
        & "$env:SystemRoot\SysWOW64\OneDriveSetup.exe" /uninstall 2>$null
        Write-Host "✅ OneDrive removed" -ForegroundColor Green
    }
    catch {
        Write-Host "⚠️  Could not fully remove OneDrive" -ForegroundColor Yellow
    }
}

# Performance Optimizations
Write-Progress-Custom "PERFORMANCE" "Applying performance optimizations..."
try {
    # Disable Background Apps
    if (-not (Test-Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications")) {
        New-Item -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" -Force | Out-Null
    }
    Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" -Name "GlobalUserDisabled" -Type DWord -Value 1

    # Disable Live Tiles
    if (-not (Test-Path "HKCU:\Software\Policies\Microsoft\Windows\CurrentVersion\PushNotifications")) {
        New-Item -Path "HKCU:\Software\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" -Force | Out-Null
    }
    Set-ItemProperty -Path "HKCU:\Software\Policies\Microsoft\Windows\CurrentVersion\PushNotifications" -Name "NoTileApplicationNotification" -Type DWord -Value 1

    Write-Host "✅ Performance optimizations applied" -ForegroundColor Green
}
catch {
    Write-Host "⚠️  Some performance optimizations failed" -ForegroundColor Yellow
}

# Summary
Write-Host "`n" + "="*60 -ForegroundColor Cyan
Write-Host "🎉 WINDOWS 11 DEBLOAT COMPLETE!" -ForegroundColor Green
Write-Host "="*60 -ForegroundColor Cyan

Write-Host "`n📊 SUMMARY:" -ForegroundColor Yellow
Write-Host "  • Removed: $RemovedApps bloatware applications" -ForegroundColor White
Write-Host "  • Disabled: $DisabledServices telemetry services" -ForegroundColor White
Write-Host "  • Applied: $AppliedSettings privacy settings" -ForegroundColor White
Write-Host "  • Blocked: Microsoft tracking domains" -ForegroundColor White
if (-not $KeepOneDrive) { Write-Host "  • Removed: OneDrive integration" -ForegroundColor White }

Write-Host "`n🔄 NEXT STEPS:" -ForegroundColor Yellow
Write-Host "  1. Restart your computer for all changes to take effect" -ForegroundColor White
Write-Host "  2. Check Windows Update settings if needed" -ForegroundColor White
Write-Host "  3. Review remaining apps in Start Menu" -ForegroundColor White

Write-Host "`n💾 BACKUP INFO:" -ForegroundColor Yellow
if (-not $SkipRestorePoint) {
    Write-Host "  • System Restore Point: 'Windows11-Debloater-v1.0'" -ForegroundColor White
    Write-Host "  • Use System Restore to revert if needed" -ForegroundColor White
}

Write-Host "`n🌟 Thank you for using Windows 11 Debloater!" -ForegroundColor Cyan
Write-Host "   Star us on GitHub: https://github.com/wianho/Windows11-Debloater" -ForegroundColor Cyan

# End of script