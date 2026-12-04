$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:8765/")
$listener.Start()
Write-Host "EarPods mic monitor: http://localhost:8765/  (close this window to stop)"
Start-Process "http://localhost:8765/"
$file = Join-Path $PSScriptRoot "earpods-mic-monitor.html"
$bytes = [System.IO.File]::ReadAllBytes($file)
while ($listener.IsListening) {
  $ctx = $listener.GetContext()
  $ctx.Response.ContentType = "text/html; charset=utf-8"
  $ctx.Response.ContentLength64 = $bytes.Length
  $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
  $ctx.Response.OutputStream.Close()
}
