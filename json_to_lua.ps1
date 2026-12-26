Set-Content -Path $args[1] -Value "return "
# Whole-number floats ("1.0" in C#-compiled JSON) become "1.0f" strings, which Tinta
# reads as floats. Quoted strings are skipped, so story text is never changed.
(Get-Content -Path $args[0]) -replace '^\xEF\xBB\xBF', '' | ForEach-Object {
    [regex]::Replace($_, '("(?:[^"\\]|\\.)*")|(?<![\w.])(-?\d+)\.0+(?![\w.])', {
        param($m)
        if ($m.Groups[1].Success) { $m.Groups[1].Value } else { '"' + $m.Groups[2].Value + '.0f"' }
    })
} | ForEach-Object {
    $_ -replace '\[', '{' -replace 'null]', '"TERM"]' -replace ']', '}' -replace '"([^"]*)":', '["$1"] = '
} | Add-Content -Path $args[1]
