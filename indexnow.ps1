# Tell Bing and the other IndexNow search engines that pages changed. Run after pushing: .\indexnow.ps1
# Pass page names to send only those, e.g. .\indexnow.ps1 trailer.html
param([string[]]$Pages = @('', 'trailer.html', 'support.html', 'privacy.html'))
$base = 'https://shiftingkill.github.io/screencap-site/'
$key = '8c55e982356a5eed48ea032d4e5c7981'
$body = @{ host = 'shiftingkill.github.io'; key = $key; keyLocation = "$base$key.txt"; urlList = @($Pages | ForEach-Object { "$base$_" }) } | ConvertTo-Json
$r = Invoke-WebRequest -Uri 'https://api.indexnow.org/indexnow' -Method Post -ContentType 'application/json; charset=utf-8' -Body $body -UseBasicParsing
"IndexNow answered $($r.StatusCode) for $($Pages.Count) page(s)"
