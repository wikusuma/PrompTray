$SOURCE_DIR = "D:\workspaces\github\wikusuma\PrompTray"
$OUTPUT_FILE = Join-Path $SOURCE_DIR "COMPOUND_MASTER_NOTEBOOK_KNOWLEDGE.md"
$EXCLUDE_ARCHIVE = $false

$SKIP_DIRS = @(".git", "__pycache__", "node_modules")
$SKIP_FILES = @(
    "COMPOUND_MASTER_NOTEBOOK_KNOWLEDGE.md",
    ".gitignore",
    "merge_prompttray.py",
    "merge_prompttray.ps1",
    "CAPSULATED_PROMPTTRAY_MASTER_KNOWLEDGE.md",
    "CAPSULATED_PROMPTTRAY_MASTER_KNOWLEDGE_MERGED.md"
)
$BINARY_EXTS = @(".zip", ".png", ".jpg", ".jpeg", ".gif", ".pdf", ".exe", ".dll", ".pyc", ".db", ".sqlite", ".bat", ".ps1")

$LAYER_ORDER = @(
    "L1-PRIMACY",
    "L2-CONTEXT",
    "L3-REASONING",
    "L4-SAFETY",
    "L5-RECENCY",
    "L8-CONTEXT_TO_GENERATE",
    "L9-INSTRUCTIONS",
    "M1-MASTER_INSTRUCTION",
    "M2-MASTER_PATCH",
    "M3_NEW_REQ_ADD_ON"
)

function Get-LangByExt([string]$ext) {
    switch ($ext.ToLower()) {
        ".py"   { return "python" }
        ".json" { return "json" }
        ".xml"  { return "xml" }
        default { return "text" }
    }
}

if (-not (Test-Path $SOURCE_DIR)) {
    Write-Host "ERROR: Folder tidak ditemukan: $SOURCE_DIR" -ForegroundColor Red
    Read-Host "Tekan Enter untuk keluar"
    exit 1
}

$allFiles = @()
Get-ChildItem -Path $SOURCE_DIR -Recurse -File | ForEach-Object {
    $fullPath = $_.FullName
    $relPath = $fullPath.Substring($SOURCE_DIR.Length + 1)
    $parts = $relPath.Split([IO.Path]::DirectorySeparatorChar)

    $skip = $false
    foreach ($d in $SKIP_DIRS) {
        if ($parts -contains $d) { $skip = $true; break }
    }
    if (-not $skip -and $EXCLUDE_ARCHIVE -and ($parts -contains "1.ARCHIEVE")) {
        $skip = $true
    }
    if (-not $skip -and ($SKIP_FILES -contains $_.Name)) {
        $skip = $true
    }
    if (-not $skip -and ($BINARY_EXTS -contains $_.Extension.ToLower())) {
        $skip = $true
    }

    if (-not $skip) {
        $topFolder = $parts[0]
        $rank = [array]::IndexOf($LAYER_ORDER, $topFolder)
        if ($rank -eq -1) { $rank = 999 }
        $allFiles += [PSCustomObject]@{
            FullPath = $fullPath
            RelPath  = $relPath
            Ext      = $_.Extension.ToLower()
            Rank     = $rank
        }
    }
}

$sortedFiles = $allFiles | Sort-Object Rank, RelPath

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$sb = New-Object System.Text.StringBuilder

[void]$sb.Append("# CAPSULATED PROMPTTRAY MASTER KNOWLEDGE (MERGED)`n")
[void]$sb.Append("> Auto-merged via PowerShell from ``$SOURCE_DIR```n")
[void]$sb.Append("> Total files: $($sortedFiles.Count)`n`n---`n`n")

$backticks = '```'

foreach ($f in $sortedFiles) {
    Write-Host "Menggabungkan: $($f.RelPath)"
    $content = [System.IO.File]::ReadAllText($f.FullPath, $utf8NoBom).Trim()

    [void]$sb.Append("<!-- START: $($f.RelPath) -->`n")
    [void]$sb.Append("## File: ``$($f.RelPath)```n`n")

    if ($f.Ext -eq ".md") {
        [void]$sb.Append("$content`n")
    } else {
        $lang = Get-LangByExt $f.Ext
        [void]$sb.Append("$backticks$lang`n$content`n$backticks`n")
    }

    [void]$sb.Append("`n<!-- END: $($f.RelPath) -->`n`n---`n`n")
}

[System.IO.File]::WriteAllText($OUTPUT_FILE, $sb.ToString(), $utf8NoBom)
$sizeKB = [math]::Round((Get-Item $OUTPUT_FILE).Length / 1024)

Write-Host ""
Write-Host "Selesai! $($sortedFiles.Count) file digabung ($sizeKB KB)." -ForegroundColor Green
Write-Host "Output: $OUTPUT_FILE" -ForegroundColor Cyan
Read-Host "Tekan Enter untuk keluar"
