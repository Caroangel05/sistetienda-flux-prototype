# Servidor HTTP local — puerto 3000
# Sirve todos los archivos de la carpeta donde vive este script.

$rootPath = Split-Path -Parent $MyInvocation.MyCommand.Path
$port     = 3000

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$port/")
$listener.Start()

Write-Host ""
Write-Host "  Servidor corriendo en -> http://localhost:$port/" -ForegroundColor Green
Write-Host "  Carpeta raiz: $rootPath"                          -ForegroundColor Cyan
Write-Host "  Presiona Ctrl+C para detener."                    -ForegroundColor Yellow
Write-Host ""

$mimeTypes = @{
  '.html' = 'text/html; charset=utf-8'
  '.css'  = 'text/css; charset=utf-8'
  '.js'   = 'application/javascript; charset=utf-8'
  '.json' = 'application/json; charset=utf-8'
  '.png'  = 'image/png'
  '.jpg'  = 'image/jpeg'
  '.svg'  = 'image/svg+xml'
  '.ico'  = 'image/x-icon'
}

try {
    while ($listener.IsListening) {
        $context  = $listener.GetContext()
        $request  = $context.Request
        $response = $context.Response

        $localPath = $request.Url.LocalPath.TrimStart('/')
        if ([string]::IsNullOrEmpty($localPath)) { $localPath = 'preview.html' }

        $filePath = Join-Path $rootPath $localPath

        if (Test-Path $filePath -PathType Leaf) {
            $bytes = [System.IO.File]::ReadAllBytes($filePath)
            $ext   = [System.IO.Path]::GetExtension($filePath).ToLower()
            $response.ContentType      = if ($mimeTypes.ContainsKey($ext)) { $mimeTypes[$ext] } else { 'text/plain; charset=utf-8' }
            $response.StatusCode       = 200
            $response.ContentLength64  = $bytes.Length
            $response.OutputStream.Write($bytes, 0, $bytes.Length)
            Write-Host "  200  /$localPath" -ForegroundColor DarkGray
        } else {
            $msg = [System.Text.Encoding]::UTF8.GetBytes("404 - No encontrado: /$localPath")
            $response.ContentType     = 'text/plain; charset=utf-8'
            $response.StatusCode      = 404
            $response.ContentLength64 = $msg.Length
            $response.OutputStream.Write($msg, 0, $msg.Length)
            Write-Host "  404  /$localPath" -ForegroundColor Red
        }

        $response.OutputStream.Close()
    }
} finally {
    $listener.Stop()
    Write-Host "Servidor detenido." -ForegroundColor Red
}
