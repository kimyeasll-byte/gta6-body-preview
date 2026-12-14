# Serves this folder on http://127.0.0.1:8775/ without Python (a file:// page can't load the 3D files).
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$port = 8775
$url = "http://127.0.0.1:$port/"
$types = @{ '.html'='text/html; charset=utf-8'; '.js'='text/javascript'; '.json'='application/json';
            '.css'='text/css'; '.png'='image/png'; '.webp'='image/webp'; '.svg'='image/svg+xml'; '.ico'='image/x-icon' }

$listener = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Loopback, $port)
try { $listener.Start() } catch {
  Write-Host '이미 켜져 있어요. 브라우저만 엽니다.'
  Start-Process $url; exit
}
Write-Host "체형 미리보기: $url  (끄려면 이 창을 닫으세요)"
Start-Process $url

$utf8 = [System.Text.Encoding]::UTF8
while ($true) {
  $client = $listener.AcceptTcpClient()
  try {
    $stream = $client.GetStream()
    $reader = [System.IO.StreamReader]::new($stream, $utf8, $false, 8192, $true)
    $line = $reader.ReadLine()
    while ($reader.ReadLine()) { }   # skip headers
    $path = '/'
    if ($line -match '^(GET|HEAD) (\S+)') { $path = $Matches[2] }
    $path = [Uri]::UnescapeDataString(($path -split '[?#]')[0])
    if ($path.EndsWith('/')) { $path += 'index.html' }
    $file = [System.IO.Path]::GetFullPath((Join-Path $root $path.TrimStart('/')))
    if ($file.StartsWith($root) -and (Test-Path -LiteralPath $file -PathType Leaf)) {
      $body = [System.IO.File]::ReadAllBytes($file)
      $type = $types[[System.IO.Path]::GetExtension($file).ToLower()]
      if (-not $type) { $type = 'application/octet-stream' }
      $head = "HTTP/1.1 200 OK`r`nContent-Type: $type`r`nContent-Length: $($body.Length)`r`nCache-Control: no-store`r`nConnection: close`r`n`r`n"
    } else {
      $body = $utf8.GetBytes('not found')
      $head = "HTTP/1.1 404 Not Found`r`nContent-Type: text/plain`r`nContent-Length: $($body.Length)`r`nConnection: close`r`n`r`n"
    }
    $h = [System.Text.Encoding]::ASCII.GetBytes($head)
    $stream.Write($h, 0, $h.Length)
    if ($line -notmatch '^HEAD') { $stream.Write($body, 0, $body.Length) }
    $stream.Flush()
  } catch { } finally { $client.Close() }
}
