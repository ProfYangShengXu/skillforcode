# Apply code-delivery-gate to Cursor global User Rules (every conversation)
$rulePath = Join-Path $env:USERPROFILE ".cursor\skills\code-delivery-gate\USER-RULE.md"
if (-not (Test-Path $rulePath)) {
    # Fallback: read straight from the repo so the documented one-liner works before copying.
    $repoCopy = Join-Path $PSScriptRoot "..\.cursor\skills\code-delivery-gate\USER-RULE.md"
    if (Test-Path $repoCopy) { $rulePath = (Resolve-Path $repoCopy).Path }
}
if (-not (Test-Path $rulePath)) {
    Write-Error "Missing: $rulePath"
    exit 1
}

$content = Get-Content $rulePath -Raw -Encoding UTF8
if ($content -match '(?s)```\s*\r?\n(.*?)```') {
    $ruleText = $Matches[1].Trim()
} else {
    Write-Error "No fenced rule block in USER-RULE.md"
    exit 1
}

Set-Clipboard -Value $ruleText
Write-Host ""
Write-Host "User Rule copied to clipboard."
Write-Host ""
Write-Host "One-time setup:"
Write-Host "  1. Cursor Settings (Ctrl+,) -> Rules -> User Rules"
Write-Host "  2. Paste (Ctrl+V), save"
Write-Host "  3. Command Palette -> Developer: Reload Window"
Write-Host ""
Write-Host "Then code-delivery-gate applies in every Agent chat, all workspaces."
Write-Host ""
