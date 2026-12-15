# Build the vote list markdown from option-04.html titles. Pure ASCII source.
# Output: tools/vote-list.md
$ErrorActionPreference = "Stop"
$dash = [char]0x2014
$root = Split-Path $PSScriptRoot -Parent
$html = Get-Content (Join-Path $root "option-04.html") -Raw -Encoding UTF8

$items = [regex]::Matches($html, '<h2>04 &middot; (alt-\d+) &mdash; ([^<]+)</h2>')
$sb = New-Object System.Text.StringBuilder
$w1 = New-Object System.Text.StringBuilder
$w2 = New-Object System.Text.StringBuilder
$w3 = New-Object System.Text.StringBuilder
$w4 = New-Object System.Text.StringBuilder
foreach ($m in $items) {
    $num  = $m.Groups[1].Value
    $name = $m.Groups[2].Value
    $n = [int]($num -replace 'alt-','')
    $line = "- **$num** $dash $name"
    if ($n -le 50)  { [void]$w1.AppendLine($line) }
    elseif ($n -le 100) { [void]$w2.AppendLine($line) }
    elseif ($n -le 120) { [void]$w3.AppendLine($line) }
    else { [void]$w4.AppendLine($line) }
}
[void]$sb.AppendLine("## The full lineup")
[void]$sb.AppendLine("")
[void]$sb.AppendLine("### Wave 1 (01-50): core direction")
[void]$sb.AppendLine("")
[void]$sb.AppendLine($w1.ToString())
[void]$sb.AppendLine("### Wave 2 (51-100): more color")
[void]$sb.AppendLine("")
[void]$sb.AppendLine($w2.ToString())
[void]$sb.AppendLine("### Wave 3 (101-120): 2026 design trends")
[void]$sb.AppendLine("")
[void]$sb.AppendLine($w3.ToString())
[void]$sb.AppendLine("### Wave 4 (121-125): neobrutalism")
[void]$sb.AppendLine("")
[void]$sb.AppendLine($w4.ToString())
Set-Content -Path (Join-Path $PSScriptRoot "vote-list.md") -Value $sb.ToString() -Encoding UTF8
Write-Host ("Wrote vote-list.md with " + $items.Count + " items")