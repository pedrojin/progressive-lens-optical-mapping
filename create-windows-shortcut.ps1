$desktop = [Environment]::GetFolderPath("Desktop")
$shortcutPath = Join-Path $desktop "누진렌즈 광학매핑 & 맞춤 추천.url"
$iconPath = Join-Path $PSScriptRoot "assets\progressive-lens-mascot.ico"
$lines = @(
  "[InternetShortcut]",
  "URL=https://koc-optimatch.ai.studio",
  "IconFile=$iconPath",
  "IconIndex=0"
)
Set-Content -Path $shortcutPath -Value $lines -Encoding ASCII
Write-Host "바탕화면 바로가기를 만들었습니다." -ForegroundColor Green
Write-Host "캐릭터 아이콘: $iconPath"
Read-Host "Enter를 누르면 종료합니다"
