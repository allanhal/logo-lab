# Reddit voting kit — ready to post

Two ways to get Reddit into the vote: **A) link post to the live gallery**, or **B) image post + poll**. Copy/paste below.

---

## Option A — Link post (recommended; shows all 120 live)

**Subreddits:** r/SideProject, r/web_design, r/logoDesign, r/DesignCritiques, r/forhire (follow each sub's self-promo rules).

**Title:**
```
I made 120 logo directions for a dev's personal brand — help me pick ONE (all free to browse)
```

**Body:**
```
Hey all — I'm designing a personal logo for a developer (terminal/CLI themed, the mark is ">AP").

Instead of one logo, I generated 120 directions: from a clean terminal prompt, through neon/vaporwave/git-graph, to full-color waves and 2026 design trends (bento grids, glassmorphism, kinetic type, Y2K chrome, brutalism...). Every one is a hand-authored SVG, one design per commit.

Browse all 120 here (images + a print button per card):
https://allanhal.github.io/logo-lab/option-04.html

How to vote:
- Comment the number(s) you like, e.g. "alt-42" or "114 and 120".
- Or vote in the canonical GitHub thread (live leaderboard):
  https://github.com/allanhal/logo-lab/issues/1

Genuinely curious which direction lands for you — minimal, loud, nostalgic, or trend-chasing. Happy to answer how any of them were built (they're all plain SVG).
```

---

## Option B — Image post + Reddit poll

1. Pick your 4–6 favorites from the gallery (or let comments decide), screenshot/print them side by side.
2. Post the image to r/logoDesign with title: **"Which of these 120 dev-logo directions wins?"**
3. Add a **Reddit poll** with your top 6 as options.
4. In the comments, link the full gallery + issue #1 so voters can see everything.

---

## Mirroring Reddit results back

When a Reddit thread is up, note its URL in a comment on issue #1. To fold Reddit picks into the tally, add a line per Reddit vote when updating the issue, or re-run:
```
.\tools\vote.ps1 -IssueNumber 1
```
after manually adding the agreed top Reddit picks as a comment on the issue.

---

## Why GitHub issue = the canonical vote
- **Agents** can read/comment via the GitHub API and run `tools/vote.ps1` for a live leaderboard.
- **Humans** just click a link and type a number — no account needed on the site itself.
- Everything is free, versioned, and survives as a record of the decision.