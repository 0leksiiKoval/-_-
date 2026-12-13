$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
docker info | Out-Null
if ($LASTEXITCODE) { throw 'Start Docker Desktop (Linux containers)' }
$hostsFile = "$env:SystemRoot\System32\drivers\etc\hosts"
if (!(Select-String -Path $hostsFile -Pattern '^\s*127\.0\.0\.1\s+oleksii-koval\.local\b')) {
    Add-Content -Path $hostsFile -Encoding Ascii -Value ([Environment]::NewLine + '127.0.0.1 oleksii-koval.local www.oleksii-koval.local')
}
if (!(Test-Path .env)) {
    $userPass = [guid]::NewGuid().ToString('N')
    $rootPass = [guid]::NewGuid().ToString('N')
    @("MYSQL_DATABASE=wordpress_koval","MYSQL_USER=oleksii_koval","MYSQL_PASSWORD=$userPass","MYSQL_ROOT_PASSWORD=$rootPass") | Set-Content .env -Encoding Ascii
}
New-Item -ItemType Directory -Force nginx-conf/certs | Out-Null
docker compose up -d --build
if ($LASTEXITCODE) { throw 'Compose failed' }
docker compose ps
