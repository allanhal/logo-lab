# Tally logo votes from GitHub issue comments.
# Usage: .\tools\vote.ps1 [-IssueNumber 1] [-Top 15]
# Votes are counted by scanning every comment for "alt-NN" tokens.
param(
    [int]$IssueNumber = -1,
    [int]$Top = 15
)
$ErrorActionPreference = "Stop"
$repo = "allanhal/logo-lab"

if ($IssueNumber -lt 0) {
    # Find the newest open issue labelled "vote".
    $issues = gh issue list --repo $repo --label vote --state open --json number,title --limit 5 | ConvertFrom-Json
    if (-not $issues -or $issues.Count -eq 0) {
        Write-Host "No open issue with label 'vote' found. Create one first:"
        Write-Host "  gh issue create --repo $repo --label vote --title 'Vote: which logo?' --body-file tools\vote-body.md"
        exit 1
    }
    $IssueNumber = [int]$issues[0].number
    Write-Host ("Using issue #" + $IssueNumber + ": " + $issues[0].title)
}

$comments = gh api ("repos/" + $repo + "/issues/" + $IssueNumber + "/comments") --paginate | ConvertFrom-Json
$counts = @{}
foreach ($c in $comments) {
    $body = $c.body
    if (-not $body) { continue }
    $matches = [regex]::Matches($body, 'alt-(\d{1,3})')
    foreach ($m in $matches) {
        $n = [int]$m.Groups[1].Value
        if ($n -ge 1 -and $n -le 120) {
            if ($counts.ContainsKey($n)) { $counts[$n] = $counts[$n] + 1 } else { $counts[$n] = 1 }
        }
    }
}

Write-Host ("Total comments scanned: " + $comments.Count)
Write-Host ("Distinct options voted: " + $counts.Count)
Write-Host ""
Write-Host "=== Leaderboard ==="
$counts.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First $Top | ForEach-Object {
    Write-Host ("alt-" + $_.Key.ToString("000") + " : " + $_.Value + " vote(s)")
}