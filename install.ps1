# MapleFox Windows Mouse Cursor Installer (No Administrator Privileges Required)
# Modifies HKCU:\Control Panel\Cursors only and applies immediately.

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$CursorDir = Join-Path $ScriptDir "cursors"
$RegPath = "HKCU:\Control Panel\Cursors"
$BackupPath = Join-Path $ScriptDir "backup_cursors.json"

$RoleMap = @{
    "Arrow"       = "01_Normal.cur"
    "Help"        = "02_Help.cur"
    "AppStarting" = "03_Working.cur"
    "Wait"        = "04_Busy.cur"
    "Crosshair"   = "05_Precision.cur"
    "IBeam"       = "06_Text.cur"
    "NWPen"       = "07_Handwriting.cur"
    "No"          = "08_Unavailable.cur"
    "SizeNS"      = "09_Vertical.cur"
    "SizeWE"      = "10_Horizontal.cur"
    "SizeNWSE"    = "11_Diagonal1.cur"
    "SizeNESW"    = "12_Diagonal2.cur"
    "SizeAll"     = "13_Move.cur"
    "UpArrow"     = "14_Alternate.cur"
    "Hand"        = "15_Link.cur"
}

if (-not (Test-Path $CursorDir)) {
    Write-Error "Missing cursors folder: $CursorDir"
    exit 1
}

# Backup existing user cursor settings once
if (-not (Test-Path $BackupPath)) {
    $current = Get-ItemProperty -Path $RegPath
    $backup = @{}
    $backup["(Default)"] = $current."(Default)"
    $backup["Scheme Source"] = $current."Scheme Source"
    foreach ($role in $RoleMap.Keys) {
        $backup[$role] = $current.$role
    }
    $backup | ConvertTo-Json -Depth 3 | Set-Content -Path $BackupPath -Encoding UTF8
    Write-Host "Backed up previous cursor scheme to: $BackupPath" -ForegroundColor Cyan
}

# Apply MapleFox cursor paths
foreach ($role in $RoleMap.Keys) {
    $curPath = Join-Path $CursorDir $RoleMap[$role]
    if (-not (Test-Path $curPath)) {
        Write-Warning "Missing cursor file: $curPath"
        continue
    }
    Set-ItemProperty -Path $RegPath -Name $role -Value $curPath
}

Set-ItemProperty -Path $RegPath -Name "(Default)" -Value "MapleFox"
Set-ItemProperty -Path $RegPath -Name "Scheme Source" -Value 1

# Also register as a named scheme under HKCU so it shows up in Mouse Properties
$SchemeKey = "HKCU:\Control Panel\Cursors\Schemes"
if (-not (Test-Path $SchemeKey)) {
    New-Item -Path $SchemeKey -Force | Out-Null
}
$SchemeOrder = @(
    "Arrow","Help","AppStarting","Wait","Crosshair","IBeam","NWPen","No",
    "SizeNS","SizeWE","SizeNWSE","SizeNESW","SizeAll","UpArrow","Hand"
)
$SchemeValue = ($SchemeOrder | ForEach-Object { Join-Path $CursorDir $RoleMap[$_] }) -join ","
Set-ItemProperty -Path $SchemeKey -Name "MapleFox" -Value $SchemeValue

# Broadcast SystemParametersInfo(SPI_SETCURSORS) to apply immediately
Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public class CursorNative {
    [DllImport("user32.dll", SetLastError = true)]
    public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, IntPtr pvParam, uint fWinIni);
}
"@
[CursorNative]::SystemParametersInfo(0x0057, 0, [IntPtr]::Zero, 0x01 -bor 0x02) | Out-Null

Write-Host "MapleFox cursor theme installed and applied! (15 cursors)" -ForegroundColor Green
