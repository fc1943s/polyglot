param(
    $fast,
    $ScriptDir = $PSScriptRoot
)
Set-Location $ScriptDir
$ErrorActionPreference = "Stop"
. ../../scripts/core.ps1

$livebook = @('', 'spi/' | ForEach-Object { Join-Path ($env:SPIRAL_CELLS_ROOT ? $env:SPIRAL_CELLS_ROOT : ((Test-Path ($cellsBesideRig = Join-Path $ScriptDir "../../../rig/apps/cells")) ? $cellsBesideRig : (Join-Path $ScriptDir "../../deps/spiral/apps/cells"))) "${_}run_notebook.ps1" } | Where-Object { Test-Path $_ } | Select-Object -First 1 -OutVariable cellsRunner)[0]
$spi = Join-Path $ScriptDir "Tasks.spi"
if (!$fast) {
    { pwsh -NoProfile -File $livebook --path $spi --output-path (Join-Path $ScriptDir "Tasks.spi.ipynb") } | Invoke-Block -Retries $($env:CI ? 3 : 1)
}