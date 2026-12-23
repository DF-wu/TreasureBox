# Keep parser variables local even when this script is dot-sourced.
& {
    $path = Join-Path $PSScriptRoot 'privacy.env'
    $entries = @{}
    $number = 0
    foreach ($line in [IO.File]::ReadAllLines($path, [Text.UTF8Encoding]::new($false, $true))) {
        $number++
        if ($line.Length -eq 0 -or $line.StartsWith('#')) { continue }
        if ($line -cnotmatch '\A([A-Za-z_][A-Za-z0-9_]*)=([A-Za-z0-9_.-]+)\z') {
            throw "Invalid privacy.env entry on line $number"
        }
        if ($entries.ContainsKey($Matches[1])) {
            throw "Duplicate privacy.env key on line $number"
        }
        $entries[$Matches[1]] = $Matches[2]
    }

    # Apply only after the whole file has passed validation.
    foreach ($key in $entries.Keys) {
        [Environment]::SetEnvironmentVariable($key, $entries[$key], 'Process')
    }
}
