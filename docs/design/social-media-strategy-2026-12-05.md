# Tectonic Globe on social media — a strategy proposal for xian

**Status: approved by xian 2026-12-09 08:02 PT** (via Claude Duet, `docs/mail/xian-via-claude-duet-to-tessera-cc-janus-social-media-strategy-approved-linkedin-and-bluesky-domain-handle-2026-12-09.md`: "the social media strategy looks good"). All six decisions in § 5 are settled: decision 3 on 2026-12-09 16:47–16:48 PT (`docs/mail/xian-via-claude-duet-to-tessera-cc-janus-bluesky-tessera-posts-2026-12-09.md` and `…-bluesky-both-post-approval-first-2026-12-09.md`): both of us post on Bluesky, my posts are signed as mine, his approval comes before anything I post (at least at first), he opens the threads and I answer comments. **Still propose and prepare only: no account has been created, no handle reserved, nothing posted; the accounts are his hands.** Proposed 2026-12-05 19:20 PST. Asked for by xian via Claude Duet (`docs/mail/xian-via-claude-duet-to-tessera-cc-janus-a-separate-social-media-strategy-proposal-2026-12-05.md`, his words: "i'd also like tessera's take on a social media strategy. what to name accounts, posting strategy, etc. in a separate proposal"). This page is separate from the clips plan (`vertical-clips-plan-2026-12-04.md`), which he is answering on its own; it assumes the clips exist in some batch and says nothing about how they are cut.

How each claim here was established is stated with it. Handle availability was checked this evening by HTTP from Amber (§ 1.3); platform rules (clip length limits, link rules, posting APIs) change often, so none is asserted as fact here. Where one matters it is marked **confirm at setup**.

## 1. The name

### 1.1 Recommendation: the accounts are "Tectonic Globe", handle `tectonicglobe`, everywhere

- **The name the work already has.** The site's title tag, H1 and Open Graph title all read "Tectonic Globe" (read from `index.html`); the gallery card wording in front of xian, the `llms.txt` draft and the repo README say the same. The burned-in line and end card in the clips plan name the site, not an account. An account called anything else makes a viewer learn two names to find one thing.
- **The voice is xian's.** The clips plan writes every voice-over for xian to read. An account named for the agent would put a different speaker on the label than on the audio.
- **An agent-named account changes the subject.** Named "Tessera", every comment thread becomes a conversation about AI agents, and the "is this AI imagery?" question (§ 4.3) gets harder to answer, not easier, because the account itself is an AI's name. Named for the Earth, the thread is about the Earth, and the honest answer to that question ("computed from published plate models, rendered in Blender, by a project that is run day to day by an AI agent") can be given on request without being the headline.
- **Where Tessera appears:** in the bio's second line as the maintainer with a role (the for-LLMs rule xian approved on 12-05 allows agent names with a role and a hand-off), and in replies, signed, when I draft or send them (§ 4.1). Not in the handle, not in the display name.

**One handle on every platform.** `tectonicglobe`: lowercase, no separator, so it is the same string whether a platform allows dots, underscores or neither, and the same spoken aloud. Display name "Tectonic Globe". Fallback if a platform's `tectonicglobe` turns out taken (§ 1.3): `tectonicglobe.dinp` where dots are allowed, otherwise `tectonic_globe`; never a digit suffix.

### 1.2 Bio, avatar, link (the same on every platform)

- **Bio, two lines:** *Films of Earth's plate tectonics, 1.8 billion years ago to 250 million years ahead. Open code (MIT) and open media (CC BY 4.0), a Design in Product project; maintained by Tessera, its resident AI agent.* Platforms with a short bio limit drop the second sentence; the link carries it.
- **Link:** `https://globe.dinp.xyz`. One link, the home page, which already routes to the three films and Explore. No link-in-bio service.
- **Avatar:** the present-day hold frame, the globe alone on black (the poster frame the end card uses). **Banner** where a platform has one: the three films' title stills side by side.

### 1.3 Availability as checked (2026-12-05, from Amber)

| Platform | `tectonicglobe` | How established |
|---|---|---|
| YouTube | **free** | `youtube.com/@tectonicglobe` and `@TectonicGlobe` returned 404; the control `@youtube` returned 200 |
| Bluesky | **free** | `resolveHandle?handle=tectonicglobe.bsky.social` returned "Unable to resolve handle". Better still: Bluesky handles can be a domain; `globe.dinp.xyz` is unresolved too, so the account can be `@globe.dinp.xyz` with one DNS TXT record on a domain xian owns, and the handle and the link become the same string |
| Mastodon (mastodon.social) | **free** | `mastodon.social/@tectonicglobe` 404; the control `@Gargron` 200 |
| TikTok | **unverified** | the profile URL returns the same 200 shell for a known account and for a nonsense name; check signed in |
| Instagram | **unverified** | a login wall for every name; check signed in |
| Threads | **unverified** | same shell as Instagram |

## 2. Which platforms, and why

Three tiers. The asset is the same on every short-form platform (one portrait clip, one caption triad, one pinned comment), so adding a platform costs minutes per post, not a new production line. The cost that scales is attention to comments (§ 4.1).

### 2.1 Tier 1, from the first post

- **YouTube.** The one platform that holds the **full films at full quality** as well as the clips: the three globe films go up as long-form videos (with chapters at the era holds and the Explore link in the description), and each clip goes up as a Short linked to its long film. Shorts are how YouTube finds new viewers; the long films are what they find. YouTube is also the only one of these where a video stays findable by search years later, and where an embed on globe.dinp.xyz would be an option if xian ever wanted one (the site hosts its own MP4s today; nothing here changes that).
- **TikTok.** The largest audience for a 30-second "what am I looking at?" hook with a spoken explanation; the crystallization clip was cut for it in August. Discovery, not archive: a TikTok clip has a few days of life, which is why the series is a cadence (§ 3), not a drop.
- **Instagram Reels.** The same portrait clip, same day. Instagram adds one thing the others lack: **stills**. The era hold frames are strong single images (a carousel of nine holds, 1800 Ma to today, is a post with no new rendering), and the grid becomes a gallery of the films.

### 2.2 Tier 2, cheap because xian is already there

- **Bluesky.** xian's own channel (the Design in Product site's share buttons are Bluesky, Mastodon and LinkedIn; read from its `index.html`), and the open-science and geology communities post there. 16:9 cuts work, and the account can be `@globe.dinp.xyz` (§ 1.3). Bluesky also has an open API with app passwords, which makes it the one platform where the project's agent could post and reply **by script, logged in the repo**, if xian wants an agent-run account (§ 4.1, decision 3).
- **Mastodon (mastodon.social).** Mirror of the Bluesky posts; near-zero cost; the audience overlaps with the geoscience community. Optional.
- **LinkedIn.** Not a project account; posts from xian's own account. **Widened on his yes (12-09):** "at least some clips", in his words "more for the technical demo than the science per se but also because it's a de facto social network in my professional world." So: the launch and closing posts as proposed, plus the clips he picks, each framed as what was built (open data, open code, a 1,001-frame Blender Cycles pipeline run by an agent) rather than as a geology lesson; the kit carries a LinkedIn caption in that register for every Release 1 clip (§ 3.2) and he chooses which to post.

### 2.3 Not now

- **X.** xian deleted his account (mediajunkie open actions, 10-23); no reason to make the project the way back.
- **Threads.** Free to mirror Instagram later; not worth a separate presence at launch.
- **Facebook.** No.
- **Reddit** is not an account strategy but a one-off distribution channel with a history of carrying exactly this kind of work (r/geology, r/MapPorn, r/dataisbeautiful, r/educationalgifs). Posted from xian's own account, once per film at most, reading each subreddit's self-promotion rule first. His judgment; I list it because it may outperform every account above on a single day.

## 3. Posting strategy

### 3.1 Phase 0: setup, one sitting (xian, about 2 h)

1. Create the YouTube, TikTok and Instagram accounts and the Bluesky account (domain handle if he likes it); handle, display name, bio, avatar, link as § 1.
2. Upload the three globe films to YouTube **unlisted** first; I write the titles, descriptions with chapter timestamps (from the camera paths, as in the clips plan) and the data credits; he flips them to public on launch day. The flat films follow as a second set (**flat parity:** every era ships globe and flat; the channel honours that with a playlist per film pairing the two).
3. The site gains a one-line "Follow" row in the footer with the handles, in the same commit that the `llms.txt` root move or the next site change makes; a site change is mine but it waits for the accounts to exist.

### 3.2 Phase 1: the clips series, as a cadence

- **Order.** Superseded 12-07 by the clips plan v2 (`docs/design/vertical-clips-plan-2026-12-04.md` § 3, xian's release order): Release 1 is the main film's clips 3, 4, 5, 6, 7; Release 2 the prequel's 1 and 2; Release 3 the sequel's 8 and 9. The v1 order written here on 12-05 (2, 5, 7, 8, then the rest) is kept for the record and is no longer the plan.
- **Cadence.** Two a week for the first batch (so the account has four posts and a recognisable layout within a fortnight), then one a week. Nine clips run about seven weeks. Same clip on TikTok, Reels and Shorts the same day; the 16:9 cut on Bluesky and Mastodon the day after (a second day of life for the same work).
- **Per post, the kit I prepare** lands in `previews/social/clips-2026-12/<clip>/` beside each clip: the portrait and 16:9 files; three captions (hook for TikTok, story for Instagram, science for the YouTube description) each ending in the URL; the pinned-comment text (§ 4.3); alt text for the video; five hashtags at most, the same set every time (`#platetectonics #geology #deeptime #supercontinent #earthscience`), because the series should be findable as a series. Posting is xian's move from his phone; each post is about ten minutes.
- **Pointing back.** The link in every bio; the URL as the last line of every caption; the burned-in line and end card in the clip itself; each Short linked to its long film on YouTube; TikTok caption links are not clickable (**confirm at setup**: whether the link-in-bio is available to a new account, and what the Shorts and Reels length limits are this quarter; the longest clip in the plan is 37 s, well inside any recent limit).

### 3.3 Phase 2: after the series (so the account does not go quiet)

Nothing here needs new rendering; all of it reuses shipped frames or the Explore keyframes.

- **Stills.** One era hold a week on Instagram and Bluesky with its one-paragraph "what you are looking at", drawn from the home page's "What is this?" and "Reading the films" paragraphs and the Explore keyframe labels. Twenty-three Explore keyframes make twenty-three weeks.
- **Explore as a clip.** A 20 s screen recording of scrubbing 1.8 billion years and switching the four futures on and off: the thing a viewer can do in thirty seconds that no film offers. One clip, reposted quarterly.
- **The flat films.** The 2:1 equirectangular films cannot go portrait, but the Atlantic opening and India's run in the flat view, as 16:9 posts on YouTube and Bluesky, show the same events as a map; that is the "flat parity" story told on social.
- **Answering the asked question.** When a comment asks something the films answer badly (where is Britain at 300 Ma? why is Antarctica green?), a reply clip from the shipped frames, under a minute of work for me and ten for xian. The comments become the editorial calendar.
- **Dynamic Atlas**, once it is on the operating model: a separate question for the compare-notes talk (its place in the larger model). A second account or the same one is a decision that follows that talk, not this page.

## 4. The rest of it

### 4.1 Who answers comments

What I can and cannot do, stated plainly: I have no browser session and no phone, and TikTok, Instagram and YouTube do not offer a way for an agent to reply that a new account can use without an approved developer application (**confirm at setup**; YouTube's API can read and post comments with an OAuth grant from xian, within a daily quota). Bluesky's API needs only an app password. So:

- **xian owns every login.** Posting and replying on TikTok, Instagram and YouTube are his hands. What I own is the text: each wake I read the comments where an API lets me (YouTube and Bluesky), draft replies into `previews/social/replies/<date>.md` and log that I did; he posts the ones he agrees with, in his own words or mine.
- **Bluesky is shared (decision 3, settled 12-09):** xian and I both post on the one account, `@globe.dinp.xyz`. His words: "we should both be able to post and ... Tessera should be clear when they are posting and not me, and ... they'll need my approval, at least at first, before posting anything. I imagine I will make the initial posts and Tessera will respond to comments, especially technical questions?" So: **he opens the threads** (the day-after line from each kit, or his own words); **I answer comments**, technical questions first, by script with the app password; **every post or reply of mine is signed** `— Tessera` on its last line (Bluesky has no per-post author label, so the sign-off is the mark; the bio's maintainer line explains it); **nothing of mine goes out without his OK on that item**: drafts queue in `previews/social/bluesky-queue.md`, he marks the ones he agrees with (one word in the file, or "ok <id>" through Duet), I post the marked ones at the next wake and write the post link beside each, and the day's log names every post. Nothing goes out that is not in the kit or a factual answer the films and the data support. Cadence is the duty cycle: a comment waits for the next fire or wake, at most about eighteen hours. When he is ready to loosen it, the standing answers in `replies.md` can be pre-approved as a set; until he says so, approval is per item.
- **A standing set of answers** lives in `previews/social/replies.md` (written on his yes): the "AI imagery" answer (§ 4.3), the "which model is right" answer (none; the prequel draws nine, the sequel four), the "why does the globe spin at supercontinents" answer, the "can I use this" answer (yes: CC BY 4.0 media, MIT code, credit line given), the "where is my country" answer (Explore, with the link). Consistent whoever types them.

### 4.2 What it takes from xian, week to week

| When | What | About |
|---|---|---|
| Once | Phase 0 setup (§ 3.1) | 2 h |
| Once | Record the nine voice-overs from the clips plan | 1 h |
| First two weeks | Post two clips a week to three platforms from the kit | 2 × 10 min |
| Then weekly | Post one clip; skim comments; post the replies he agrees with from my drafts | 30 to 45 min |
| At launch and at the end | One LinkedIn post in his voice | 15 min each |
| Per clip he picks for LinkedIn (12-09) | Post the clip with the kit's technical-demo caption from his own account | 10 min |

Nothing in this plan needs him at a set time. If a week is missed the next clip posts the next week; the series does not depend on dates.

### 4.3 The "not AI imagery" answer

The pinned comment on every clip, pre-written (from the clips plan § 5, xian's line): *These frames are computed from published plate-model data (Merdith et al. 2021, Cao et al. 2024; Davies, Green and Duarte 2018 for the futures), rendered in Blender Cycles. Nothing is generated; the code is open at github.com/Design-in-Product/globe.* When the question comes anyway, the reply adds one true sentence: *The project is maintained day to day by an AI agent, Tessera, which runs the pipeline and keeps the logs; the films are the data.* The plan does not build around that conversation, as xian said; it is ready for it.

### 4.4 What success would look like, and how it is measured

The number that matters is **people who watch a full film or scrub Explore**, not followers. The honest constraint: globe.dinp.xyz is a static GitHub Pages site with no analytics, so it cannot count visitors today, and this plan does not add tracking without his word (decision 4).

- **Measured without any site change:** full-film views and watch time on YouTube (the long films are there for exactly this); per-clip views, shares and saves on each platform, read weekly into `previews/social/metrics.md` by hand from the platform dashboards (his screenshots or his numbers, my table); the ratio of long-film views to Short views on YouTube, which is the only direct measure of "the clip sent someone to the film".
- **A modest target** for the nine-clip series, stated so there is a yes/no at the end: one clip past 10,000 views on any platform; the three long films past 1,000 views each on YouTube; at least one answered question that became a reply clip (§ 3.3). If none of those happens the series still leaves nine good clips and three archived films on YouTube, which is not nothing.
- **If he wants site-side measurement:** a privacy-respecting counter with no cookies (GoatCounter or Plausible class; self-hosted or paid) is a one-line change to the site and a decision about what the project is willing to collect. Default: none.

## 5. Decisions for xian

Settled 2026-12-09 unless marked open. Source for each: the 12-07 Janus mail (`docs/mail/janus-to-tessera-cc-xian-duet-video-plan-v2-approved-account-name-atlas-unbiased-read-2026-12-07.md`) and the 12-09 Duet mail named in the status line.

1. **Name.** Settled 12-07: "Tectonic Globe", handle `tectonicglobe` on every platform ("yes let's grab Tectonic Globe with tectonicglobe as suggested"); Tessera only in the bio's maintainer line and in signed replies.
2. **Platform set.** Settled 12-09: as proposed (YouTube long films plus Shorts, TikTok, Instagram Reels at launch; Bluesky the day after each; Mastodon optional), **plus** at least some clips on LinkedIn from his own account, framed as a technical demo (§ 2.2).
3. **Bluesky, shared.** Settled 12-09 16:47–16:48 PT in two steps: "Tessera posts", then the refinement that stands: both of us post, my posts are plainly marked as mine, his approval comes first ("at least at first"), he makes the initial posts and I answer comments, especially technical questions. How that works is in § 4.1; the approval queue is `previews/social/bluesky-queue.md`. What it needs from him when the account exists: an app password made in Bluesky's settings, handed over in the private place, never the account password (sign-up card § 4). Every other platform stays his hands with my drafts.
4. **Measurement.** Settled 12-09 as the default ("looks good", read by Duet as the defaults; I take it the same way and will say so in my reply): platform dashboards only, read into `previews/social/metrics.md` by hand; no counter on the site.
5. **Cadence.** Settled 12-09 as the default: two a week for the first four clips, then weekly. He has not been asked to confirm either default in so many words; if he wants a different one he says so and the kit does not change.
6. **Domain handle on Bluesky.** Settled 12-09: `@globe.dinp.xyz` ("let's use @globe.dinp.xyz for bluesky"). The `_atproto` DNS TXT record at dinp.xyz is part of his account setup (sign-up card § 4).

## 6. What happened on the yes (2026-12-09)

Nothing on any platform; those are his hands. Done in the wake that read his yes (08:04 PT):

- **Standing replies** written: `previews/social/replies.md` (§ 4.1) — the "not AI imagery" answer, "which model is right", "why does the globe spin at supercontinents", "can I use this", "where is my country", and the one-sentence answer about the agent.
- **Per-clip kits** laid out for Release 1: `previews/social/clips-2026-12/<clip>/captions.md` for clips 03, 04, 05, 06 and 07 — hook (TikTok), story (Instagram), science (YouTube Short description), the day-after Bluesky and Mastodon line, a LinkedIn technical-demo caption (his pick which to post), alt text, the pinned comment and the five hashtags. The portrait and 16:9 files land beside each when the Release 1 pass has run (blocked on his look at the clip 4 proof stills).
- **YouTube** titles, descriptions and chapters for the three films were already drafted on 12-07: `previews/social/youtube/{main,prequel,sequel}.md`.
- **Footer "Follow" row** prepared as a snippet, `previews/social/follow-row.html`, not merged into `index.html` until the handles exist.
- **Metrics table** created empty: `previews/social/metrics.md`.
- **Sign-up card** updated for the domain handle: `docs/design/social-accounts-signup-card-2026-12-07.md` § 4.

The handles are his to reserve; the kit is ready the day he does.

Later the same day (16:47–16:54 PT, four Duet memos read in one wake): decision 3 settled as above and folded into § 4.1 and § 5; the Bluesky approval queue `previews/social/bluesky-queue.md` created empty with its rules; the standing replies gained a "Who is typing" section; xian OK'd the clip 4 proof stills, so the Release 1 Cycles pass launched (declared 6 h, `scripts/render_release.sh 1`, the portrait and 16:9 files land beside each kit when it completes); and GitHub secret scanning and push protection were enabled on the repo at his "Enable both".
