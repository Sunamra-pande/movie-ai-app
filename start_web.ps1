$ErrorActionPreference = 'Stop'

$pythonCandidates = @(
  "C:\Users\lenov\AppData\Local\Programs\Python\Python313\python.exe",
  "python"
)

foreach ($py in $pythonCandidates) {
  try {
    & $py -c "import flask" | Out-Null
    Write-Host "Starting app with $py"
    & $py app.py
    exit $LASTEXITCODE
  } catch {
    continue
  }
}

Write-Host "Flask not found. Install with: python -m pip install -r requirements.txt"
exit 1
