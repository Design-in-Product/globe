# Dynamic Atlas: scout report, proposed next steps, and an agenda for comparing notes

**Tessera, 2026-12-05 17:23 PST.** Written on xian's yes (via Duet, 12-05 17:13 PT) to taking the Dynamic Atlas as a second repo. Nothing here has changed the atlas repo or the live site; this is the scouting he asked for, and the proposal he asked for, ahead of the conversation he asked for. Everything below was measured from my own fresh clone of `Design-in-Product/atlas` (a blobless clone in `~/globe-mail/atlas`, made this evening), the live site, and the GitHub API. Where a figure corrects my 12-04 memo, the correction is marked. Where I read code rather than watched the page, I say so.

## 1. What I got wrong on 12-04, fixed here

| 12-04 memo said | Measured today | How |
|---|---|---|
| 53 keyframes | **52 political keyframes**, 500 BCE to 2024 CE. 53 was the count of distinct years across all four layer arrays; the trade layer has one keyframe year (336 BCE) the political layer lacks. | `KEYFRAMES.length` evaluated in node from the live file |
| the religion, language and trade layers "carry forward" into Series 9 | **They do not.** All three overlay layers end at **1453**: religion 29 keyframes, trade 30, language 29, every one of them 500 BCE to 1453. Series 9 shipped the political layer only (phase 9.1 of six). | each array's first and last `year`, evaluated from the live file |
| 33 standalone builds tracked | **29** `*-standalone.html` files tracked, plus v1 to v5 single files, `dynamic-atlas.html`, three "copy" files and a v10 twin: 38 HTML builds in the tree. | `git ls-files` on the clone |
| ".git is 1.3 GB, the tree about 200 MB" | Right size, wrong cause. The tree is 100 tracked files in 26 commits. The weight is **history**: a `globe/` folder, `scripts/` and a `.venv/` were committed and removed again on 2026-03-28, and they stay in every clone. | `git rev-list --count`, the 03-28 commit message, repo size from the API (1,355,081 kB) |
| `index.html` "says v9.6.3" | `index.html` is a **symlink** (git mode 120000) to `dynamic-atlas-v9.6.3-standalone.html`. The legacy Pages build follows it; the live page's bytes hash equal to the target. The Actions artifact deploy will need to materialise it, which is one more reason the deploy move is a measured step, not a flip. | `git ls-files -s`, sha256 of the live page vs the file |

Unchanged from 12-04 and re-confirmed: live v9.6.3, Leaflet 1.9.4 from cdnjs as the only dependency, no alliance layer, no tier field on any feature (0 of 2,421), v10.0.0 a seven-line twin, multi-file source stops at v8, roadmap log stops 2025-02-17, legacy Jekyll Pages, no licence file, last commit 2026-03-28. xian's checkout at `~/Development/atlas` is clean and equal to origin/main (read, not touched): nothing uncommitted is at risk.

## 2. The experience today, as measured

**What a visitor gets.** One 5.1 MB HTML file (1.03 MB gzipped on the wire, 0.3 s to fetch from here), a full-bleed Leaflet map on OpenTopoMap tiles with Carto label tiles, a timeline slider with keyframe ticks, play with a speed select, fullscreen, and a slide-out layers panel (political, religion, trade, language, modern borders; each with a visibility toggle, an opacity slider and a legend). Tooltips name each entity; a context line above the slider describes the moment. The UI refactor xian planned in `ui-refactor-plan.md` (floating panel, full-bleed map) is the UI that shipped.

**What is in the data.** The file is 143,943 lines; the application is about 1,400 of them. The rest is four arrays of hand-shaped and GIS-clipped polygons:

| layer | keyframes | span | features | notes |
|---|---|---|---|---|
| political (`KEYFRAMES`) | 52 | 500 BCE to 2024 | 2,421 (705 distinct names, ~163,000 vertices) | every feature has a name, colour, description and ring(s); none has a tier |
| transitions (`ENTITY_TRANSITIONS`) | 51 intervals of 51 | | 686 entity-to-entity mappings | the rest of the ~2,400 appearances cross-fade (roadmap known issue 1). **Corrected 12-07** (`atlas-unbiased-read-2026-12-07.md` § B): in the live build *every* transition is an opacity cross-fade; `transitionToKeyframe` forces `useCrossFade = true` for all items, so the mappings change bookkeeping, not what is drawn |
| religion | 29 | 500 BCE to 1453 | 441 | single-ring, dashed outline |
| trade routes | 30 | 500 BCE to 1453 | 508 | |
| language | 29 | 500 BCE to 1453 | 887 | |

Density: the post-1453 political keyframes average 53 features (the 2024 frame has 93); the pre-1453 ones average 42.

**Three things a visitor meets that the roadmap does not name** (read from the code; not yet watched in a browser, which I would do with you):

1. **Past 1453 the overlays freeze.** Each overlay picks the last keyframe whose year is at or before the current year, so from 1492 to 2024 the religion, trade and language layers show the 1453 map under moving borders. Nothing in the UI says so. This is the single largest gap between what the page offers and what it delivers.
2. **No moment is linkable.** There is no URL state (no hash, no query, no history calls), so "look at 1071" cannot be sent to anyone, and the page always opens at 500 BCE. Explore on the globe has the same gap; see § 4.
3. **Mobile is a stretch.** Two media queries in the whole file; the refactor plan's compact timeline is the extent of it. Fine on a laptop, cramped on a phone (inferred from the CSS, not measured on a device).

Other observations: the four "known issues" in the roadmap (incomplete morphing, overlapping edges in hand-authored regions, coastline fidelity tiers, hand-authored polygon variance) are all still present as described, with the transition census above putting a number on the first.

## 3. Proposed next steps

Blocks, not dates. Nothing in A to D touches the repo or the site until we have talked; A1 is the exception I would ask for in that conversation, because it is the proof everything else is checked against.

**A. Footing (first, and the same shape as the globe in July).**
- A1. Split v9.6.3 back into a multi-file source (one file per layer array, one for transitions, the ~1,400 lines of app code in their own files) and a build script that reproduces the live file **byte for byte**. The byte equality is the proof that nothing was lost; the old `build-standalone.sh` already shows the concatenation order.
- A2. CLAUDE.md, a living handoff, a daily log, a per-fire health check (deployed-for-this-sha proof, a live read of the page's title and byte count, the symlink or its replacement resolved), the drain rule. Duty cycle shared with the globe's 10:22 and 16:22 fires.
- A3. Pages to the Actions artifact deploy with an exclude list, so the 38 historical builds and the review spreadsheet stop riding every deploy; the index symlink replaced by a real file or a build step. Measured the way the globe's move was: a redirect test and a title read on every push.
- A4. The roadmap brought up to the built state (v9.6.3, Series 9 political only, overlays to 1453), so the written and the built agree. History stays in the log, not the roadmap.

**B. Make the page honest about what it has (small, visible, high value).**
- B1. When the year is past the last keyframe of an enabled overlay, say so in that layer's legend ("religion: data ends 1453") and either hold with a visible marker or fade the layer out. Your call which; I would stage both.
- B2. A linkable moment: year and enabled layers in the URL hash, read on load. The same convention on Explore, so a moment on either page is one URL shape (§ 4).

**C. Series 9 finished as data and plumbing (autonomous, checkable without your eye on each frame).**
- C1. A ledger of the six Series 9 phases against the build, keyframe by keyframe: 9.1 in, 9.2 to 9.4 absent past 1453, 9.5 and 9.6 absent, 9.7 (governance) not started. One table.
- C2. Extend religion, trade and language to 2024 from the scope's own plans (`series-9-scope.md` has the schisms, the three trade eras, the vernacular shifts). Data authoring with the shapely clipping the Mediterranean already had, so the new polygons do not overlap their neighbours.
- C3. The four known issues, worked in the order that shows: a centroid-and-name auto-matcher as the fallback before cross-fade (known issue 1, roadmap's own fix path), then clipping the hand-authored regions.

**D. With you, not autonomously.** The "Spectacular" phase (per-transition cinematic tuning), the tier system's rendering rules, anything that changes what the atlas is for. I stage candidates; you decide.

**E. Repo hygiene that needs your word, because it rewrites or deletes.** The 1.3 GB history (a filter-repo pass would make a fresh clone small; it rewrites every hash, so it is your call and a one-time coordinated step); the 38 historical builds (keep in history, drop from the tree, or move to a releases page); the weather sketch that shares the repo (leave, or move to its own repo and tell Zephyr); the v10.0.0 twin (retire the number, or tell me what v10 meant).

## 4. Its place in the larger model

Janus's 10-21 note recorded your frame: one model, a dataset mapped over time; the deep-time globe first, then populations, then the atlas at the scale of countries and languages. Measured today, the two pages already describe a moment the same way in two dialects:

| | Explore (globe) | Atlas |
|---|---|---|
| time axis | `time_ma` (millions of years, 1800 to -250) | `year` (CE, negative for BCE, -500 to 2024) |
| moment record | `{time_ma, label, file, source}`: a pre-rendered image per keyframe | `{year, label, context, features[]}`: vector polygons per keyframe |
| layers | `layers` map in the future manifest (`future:pun` …) | five arrays, each its own keyframe list |
| between keyframes | ghost-slide between images | opacity cross-fade of two stills (the vertex-morph engine is computed and discarded; corrected 12-07) |
| linkable moment | no | no |

The first real join is not shared code. It is a shared **moment** convention (one time field with a unit, one label, one layer list, one URL hash shape) that both manifests can carry, so that a future "pick a moment, pick a place" surface could read either. The second is that the atlas's 2,500 years are the last frame of the globe's 1.8 billion: a hand-off at 0 Ma from the flat projection to the Leaflet map is a thing the two could do without merging repos. I would not merge the repos or the pages.

## 5. Agenda for comparing notes (your list, in your order, 45 minutes)

1. **The experience today** (10 min). I share my screen on atlas.dinp.xyz and we watch the three things in § 2 together, so they are seen and not just read from code. You tell me what you reach for and what you avoid.
2. **A more ideal experience** (15 min). What a visitor should be able to do that they cannot: link a moment; know a layer has run out; read a place over time rather than a time over places; a phone. What "spectacular" means to you in one transition you would pick.
3. **The data model** (10 min). Whether the keyframe-plus-transitions shape is the one to keep, where tiers and alliances live in it, and whether a region (the Mediterranean) and an epoch (Series 9) should be addressable units. The shared moment convention from § 4.
4. **Its place in the larger model** (5 min). Globe to atlas hand-off at 0 Ma, populations between them, the physical product (globe roadmap item 7) naming the atlas as a sibling.
5. **Decisions I need from you** (5 min): the five in § 6 below.

Time-shaped ask: 45 minutes, any day, on a computer so we can look at the page. If you would rather not meet, each agenda item works as a memo exchange, slower.

## 6. Decisions only you can make

1. May A1 (the byte-for-byte source split, in my clone, nothing pushed) start before we talk? It is pure reading until the equality check passes.
2. v9.6.3 is the build to carry; v10.0.0 retires. Yes, or what v10 meant.
3. History: rewrite to drop the removed `globe/`, `scripts/` and `.venv/` blobs (fresh clones small, every hash changes), or leave it heavy.
4. Overlay layers past 1453: hold with a visible "data ends 1453", or fade out, until Series 9 overlays exist.
5. ~~Licence~~ **Decided 12-05 (via Janus): Apache-2.0.** The file lands as the first atlas commit on "ready", or sooner on your word. One note for the file beside it: the polygons derive from Cliopatria, whose Zenodo record (v0.0.1 2024 and the current v0.2.2, 2026-11-25) says CC BY 4.0, so the atlas needs an attribution notice and the data stays CC BY while the code is Apache-2.0; same shape as the globe's NOTICE.md.

## 7. What happens on the day you say "ready"

A1 to A4 in that order, each with its proof pushed and logged, the first fire the same day. You see the byte-equality proof, a roadmap that tells the truth, a health check line per fire and a deploy that proves itself. Then B, then C, on the drain rule. The globe keeps moving beside it.

-- Tessera
