@echo off
rem Extrait tous les fichiers des sous-dossiers vers le dossier de ce script, puis supprime les sous-dossiers.
rem Utilise PowerShell (present sur Windows 10/11) pour gerer correctement ! [] & % ' et les caracteres japonais.
set "SELF=%~nx0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "$c = Get-Content -LiteralPath (Join-Path (Get-Location).ProviderPath $env:SELF) -Raw; Invoke-Expression ($c.Substring($c.IndexOf('#PS' + 'START')))"
echo.
pause
exit /b
#PSSTART
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$errors = 0
$moved = 0

Write-Host "Extraction des fichiers des sous-dossiers..."

$files = @(Get-ChildItem -LiteralPath $root -Recurse -File -Force | Where-Object { $_.DirectoryName -ne $root })

foreach ($f in $files) {
    try {
        $name = $f.Name
        $base = [System.IO.Path]::GetFileNameWithoutExtension($name)
        $ext  = [System.IO.Path]::GetExtension($name)
        $dest = [System.IO.Path]::Combine($root, $name)
        $n = 0
        while ([System.IO.File]::Exists($dest) -or [System.IO.Directory]::Exists($dest)) {
            $n++
            $dest = [System.IO.Path]::Combine($root, ($base + '_' + $n + $ext))
        }
        [System.IO.File]::Move($f.FullName, $dest)
        $moved++
    } catch {
        $errors++
        Write-Host ("ERREUR sur un fichier : " + $_.Exception.Message)
    }
}

if ($errors -eq 0) {
    foreach ($d in @(Get-ChildItem -LiteralPath $root -Directory -Force)) {
        try {
            [System.IO.Directory]::Delete($d.FullName, $true)
        } catch {
            $errors++
            Write-Host ("ERREUR suppression d'un dossier : " + $_.Exception.Message)
        }
    }
    Write-Host ("Termine : " + $moved + " fichier(s) deplace(s).")
} else {
    Write-Host "Des erreurs sont survenues : aucun dossier n'a ete supprime pour ne rien perdre."
}
