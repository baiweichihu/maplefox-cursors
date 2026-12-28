# MapleFox Windows Mouse Cursor Uninstaller (No Administrator Privileges Required)
# Restores previous scheme from backup_cursors.json, or resets to Windows defaults.

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$RegPath = "HKCU:\Control Panel\Cursors"
$BackupPath = Join-Path $ScriptDir "backup_cursors.json"

$Roles = @(
    "Arrow","Help","AppStarting","Wait","Crosshair","IBeam","NWPen","No",
    "SizeNS","SizeWE","SizeNWSE","SizeNESW","SizeAll","UpArrow","Hand"
)

if (Test-Path $BackupPath) {
    $backup = Get-Content -Path $BackupPath -Raw -Encoding UTF8 | ConvertFrom-Json
    foreach ($role in $Roles) {
        $val = $backup.$role
        if ($null -eq $val) { $val = "" }
        Set-ItemProperty -Path $RegPath -Name $role -Value $val
    }
    if ($null -ne $backup."(Default)") {
        Set-ItemProperty -Path $RegPath -Name "(Default)" -Value $backup."(Default)"
    }
    if ($null -ne $backup."Scheme Source") {
        Set-ItemProperty -Path $RegPath -Name "Scheme Source" -Value $backup."Scheme Source"
    }
    Write-Host "Restored previous cursor scheme from backup." -ForegroundColor Cyan
} else {
    foreach ($role in $Roles) {
        Set-ItemProperty -Path $RegPath -Name $role -Value ""
    }
    Set-ItemProperty -Path $RegPath -Name "(Default)" -Value "Windows Default"
    Set-ItemProperty -Path $RegPath -Name "Scheme Source" -Value 2
    Write-Host "Reset cursor scheme to Windows defaults." -ForegroundColor Cyan
}

# Remove named scheme entry if present
$SchemeKey = "HKCU:\Control Panel\Cursors\Schemes"
if (Test-Path $SchemeKey) {
    Remove-ItemProperty -Path $SchemeKey -Name "MapleFox" -ErrorAction SilentlyContinue
}

Add-Type -TypeDefinition @"
using System;
using System.Runtime.InteropServices;
public class CursorNative {
    [DllImport("user32.dll", SetLastError = true)]
    public static extern bool SystemParametersInfo(uint uiAction, uint uiParam, IntPtr pvParam, uint fWinIni);
}
"@
[CursorNative]::SystemParametersInfo(0x0057, 0, [IntPtr]::Zero, 0x01 -bor 0x02) | Out-Null

Write-Host "Previous mouse cursors restored and applied!" -ForegroundColor Green
