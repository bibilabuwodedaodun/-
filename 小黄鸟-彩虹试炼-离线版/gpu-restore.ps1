# 撤销 start.bat 写入的浏览器 GPU 偏好（恢复 Windows 默认）
$ErrorActionPreference = 'SilentlyContinue'
$k = 'HKCU:\SOFTWARE\Microsoft\DirectX\UserGpuPreferences'
if (Test-Path $k) {
  $props = (Get-Item $k).Property
  foreach ($p in $props) {
    if ($p -like '*chrome.exe' -or $p -like '*msedge.exe') {
      Remove-ItemProperty -Path $k -Name $p
      Write-Host ('已恢复: ' + $p)
    }
  }
}
Write-Host '[OK] 已恢复浏览器默认 GPU 偏好。重启浏览器后生效。'
