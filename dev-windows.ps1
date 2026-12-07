$ErrorActionPreference = 'Stop'

Push-Location $PSScriptRoot
try {
    & pnpm.cmd run build:library
    if ($LASTEXITCODE -ne 0) {
        exit $LASTEXITCODE
    }

    $packages = '@abo/lib-primeui', 'ng-primeui', 'react-primeui', 'vue-primeui', 'back-todo'
    foreach ($package in $packages) {
        Start-Process powershell.exe -WorkingDirectory $PSScriptRoot -ArgumentList @(
            '-NoExit', '-Command', "pnpm.cmd --filter '$package' run dev"
        )
    }
}
finally {
    Pop-Location
}
