# Claude Code status line - shows context window usage percentage
try {
    $stdin = [System.Console]::In.ReadToEnd()
    if ($stdin) {
        $data = $stdin | ConvertFrom-Json
        $pct = [math]::Round($data.context_window_percent, 1)
        Write-Output "ctx: ${pct}%"
    } else {
        Write-Output "ctx: --%"
    }
} catch {
    Write-Output "ctx: --%"
}
