param([int]$X,[int]$Y,[string]$Name='panel',[switch]$Hover)
$ErrorActionPreference='Stop'
$taskRoot=(Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '../..')).Path
$env:TEMP=Join-Path $taskRoot 'work/tmp';$env:TMP=$env:TEMP;$env:TMPDIR=$env:TEMP
Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
public class GamePanelRead {
 [StructLayout(LayoutKind.Sequential)] public struct POINT {public int X,Y;}
 [DllImport("user32.dll")] public static extern bool ClientToScreen(IntPtr h,ref POINT p);
 [DllImport("user32.dll")] public static extern bool SetCursorPos(int x,int y);
 [DllImport("user32.dll")] public static extern IntPtr SendMessage(IntPtr h,uint msg,IntPtr w,IntPtr l);
}
'@
$game=Get-Process -Name DungekonOnline | Select-Object -First 1
$point=[IntPtr](($Y -shl 16) -bor ($X -band 65535))
$screen=New-Object GamePanelRead+POINT;$screen.X=$X;$screen.Y=$Y
[void][GamePanelRead]::ClientToScreen($game.MainWindowHandle,[ref]$screen)
[void][GamePanelRead]::SetCursorPos($screen.X,$screen.Y)
[void][GamePanelRead]::SendMessage($game.MainWindowHandle,0x200,[IntPtr]::Zero,$point)
if(-not $Hover){
 [void][GamePanelRead]::SendMessage($game.MainWindowHandle,0x201,[IntPtr]1,$point)
 [void][GamePanelRead]::SendMessage($game.MainWindowHandle,0x202,[IntPtr]::Zero,$point)
}
Start-Sleep -Milliseconds 700
& (Join-Path $PSScriptRoot 'capture-current-game.ps1')
$source=Join-Path $taskRoot 'work/logs/thorns-bd-20261212/current-game.png'
if($Name -notmatch '^[a-z0-9-]+$'){throw 'Invalid capture name'}
Copy-Item -LiteralPath $source -Destination (Join-Path $taskRoot ('work/logs/thorns-bd-20261212/'+$Name+'.png')) -Force
