param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$RobotArguments = @()
)

$ErrorActionPreference = 'Stop'
$robotCommand = Get-Command robot -ErrorAction SilentlyContinue

if ($null -eq $robotCommand) {
    Write-Error 'Robot Framework nao encontrado no PATH. Ative o ambiente Python do projeto e tente novamente.'
    exit 1
}

$resultDirectory = Join-Path $PSScriptRoot 'result'

if (-not (Test-Path -LiteralPath $resultDirectory -PathType Container)) {
    New-Item -ItemType Directory -Path $resultDirectory | Out-Null
}

$oldEvidence = Get-ChildItem -LiteralPath $resultDirectory -File |
    Where-Object {
        $_.Name -in @('output.xml', 'log.html', 'report.html') -or
        $_.Name -match '^selenium-screenshot-.*\.png$'
    }

foreach ($file in $oldEvidence) {
    Remove-Item -LiteralPath $file.FullName
}

$robotArgumentsForRun = @($RobotArguments) + @(
    '--outputdir', $resultDirectory,
    '--output', 'output.xml',
    '--log', 'log.html',
    '--report', 'report.html',
    (Join-Path $PSScriptRoot 'tests')
)

& $robotCommand.Source @robotArgumentsForRun
exit $LASTEXITCODE
