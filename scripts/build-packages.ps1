# Gera um pacote .zip por peça (extensão e preset) em dist/.
# O manifesto (extension.yml / preset.yml) fica na raiz de cada zip.
# Uso: powershell -File scripts/build-packages.ps1

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = Split-Path -Parent $PSScriptRoot
$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Force $dist | Out-Null

$pieces = @(
    @{ Id = 'mia-migration'; Dir = Join-Path $root 'extensions\mia-migration'; Manifest = 'extension.yml' },
    @{ Id = 'mia-dotnet';    Dir = Join-Path $root 'presets\mia-dotnet';       Manifest = 'preset.yml' }
)

foreach ($p in $pieces) {
    $manifestPath = Join-Path $p.Dir $p.Manifest
    if (-not (Test-Path $manifestPath)) { throw "Manifesto não encontrado: $manifestPath" }

    $version = (Select-String -Path $manifestPath -Pattern '^\s+version:\s*"([^"]+)"' |
        Select-Object -First 1).Matches[0].Groups[1].Value
    if (-not $version) { throw "Versão não encontrada em $manifestPath" }

    $zipPath = Join-Path $dist ("{0}-{1}.zip" -f $p.Id, $version)
    if (Test-Path $zipPath) { Remove-Item $zipPath -Force }

    $baseLen = $p.Dir.TrimEnd('\').Length + 1
    $zip = [System.IO.Compression.ZipFile]::Open($zipPath, 'Create')
    try {
        Get-ChildItem $p.Dir -Recurse -File | ForEach-Object {
            # Entradas com "/" para o zip abrir igual em Windows, Linux e macOS.
            $entry = $_.FullName.Substring($baseLen).Replace('\', '/')
            [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $zip, $_.FullName, $entry, [System.IO.Compression.CompressionLevel]::Optimal)
        }
    }
    finally { $zip.Dispose() }

    Write-Host "Gerado: $zipPath"
}
