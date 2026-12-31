# 小黄鸟 · 彩虹试炼 —— GPU 偏好设置（start.bat 调用；可用 gpu-restore.ps1 撤销）
$ErrorActionPreference = 'SilentlyContinue'
$gpus = (Get-CimInstance Win32_VideoController).Name -join ' | '
Write-Host ('检测到显卡: ' + $gpus)
if ($gpus -match 'GeForce|RTX|GTX|Radeon RX|RX [0-9]{3,4}|Arc') {
  Write-Host '[OK] 检测到独立显卡 —— 正在把浏览器设为「高性能 GPU」...'
  $k = 'HKCU:\SOFTWARE\Microsoft\DirectX\UserGpuPreferences'
  if (-not (Test-Path $k)) { New-Item -Path $k -Force | Out-Null }
  $exes = @(
    (Join-Path $env:ProgramFiles 'Google\Chrome\Application\chrome.exe'),
    (Join-Path ${env:ProgramFiles(x86)} 'Google\Chrome\Application\chrome.exe'),
    (Join-Path $env:LOCALAPPDATA 'Google\Chrome\Application\chrome.exe'),
    (Join-Path ${env:ProgramFiles(x86)} 'Microsoft\Edge\Application\msedge.exe'),
    (Join-Path $env:ProgramFiles 'Microsoft\Edge\Application\msedge.exe')
  )
  foreach ($e in $exes) {
    if (Test-Path $e) {
      Set-ItemProperty -Path $k -Name $e -Value 'GpuPreference=2;'
      Write-Host ('  已设置高性能: ' + $e)
    }
  }
  Write-Host '[OK] 完成。新建的浏览器进程将使用独立显卡（正在运行中的浏览器不受影响）。'
  exit 2
} else {
  Write-Host '[..] 未检测到独立显卡 —— 跳过设置，游戏会按核显自动调优。'
  exit 0
}
