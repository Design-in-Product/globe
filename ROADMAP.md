# Tectonic Globe Roadmap

## Captured from working sessions (Feb 2025 – Feb 2026)

### 1. Supercontinent "spin reveal" — SHIPPED 2026-07-14 as v7 (`tectonic_globe_v7.mp4`; Earth-axis sweep at all four holds via `add_spin_reveal.py`, flat companion `tectonic_flat_v7.mp4` with the projection morph). History in `logs/2026-07-13-tessera-log.md` and `logs/2026-07-14-tessera-log.md`.

During the variable-pacing hold frames at major supercontinents (Rodinia, Gondwana, Pangaea, present day), add a slow 360° rotation to reveal the full surface. Worth exploring BEFORE the deep-time prequel, since it affects the overall animation feel.

**Globe render (Blender):**
- Preferred approach: rotate on an axis derived from the current camera view ("orbit the interesting side"). We're flying a magic camera through space — any flight path is valid.
- The hold frames already exist in camera_path.json (48-60 extra frames per supercontinent). Could extend them and sweep camera_lon through 360° instead of holding constant.
- Prototype idea: render just the Pangaea hold frames three ways (Earth axis, camera-view axis, hybrid tilt+orbit) and compare.

**Flat projection (PIL/ffmpeg):**
- A straight horizontal scroll smears badly at the poles on equirectangular projection.
- Ideas to explore:
  - Sinusoidal or figure-8 path through lat/lon space for a more even "tour"
  - Temporary projection switch during the reveal (e.g., Mollweide or orthographic snapshot)
  - Some geometric path that works well for BOTH globe and flat simultaneously — worth investigating whether such a path exists (e.g., an orbit that traces a great circle maps to a sinusoid on the flat projection)
- Open question: does the reveal need to look the same in both views, or can they diverge?

**Implementation lives in:** `compute_camera_path.py` (camera targeting), `render_globe.py` (Blender rotation), `render_flat.py` (flat frame assembly)

---

### 2. Deep time — prequel series — SHIPPED 2026-08-10, now v4 (2026-12-28: the coastline redraw, one texture per frame and no dissolve, `tectonic_prequel_globe_v4.mp4` + `tectonic_prequel_v4.mp4`; v3 2026-10-20: opening spin + amber cloud, `tectonic_prequel_globe_v3.mp4` + `tectonic_prequel_v3.mp4`; v1 was `tectonic_prequel_globe_v1.mp4` + `tectonic_prequel_v1.mp4`, 1800→1000 Ma, chains into the main film; commit `03d27b6`)

Extend further into the past beyond 1 Ga (Rodinia).

- Strategy: series of videos that connect end-to-end, not one massive file
- Needs research into plate models covering >1 Ga (e.g., Li et al. 2008 goes to ~1.1 Ga, some extend to ~1.8 Ga)
- This was where Xian left off in a prior Claude session (Cowork or Code)
- Pipeline is parameterized (TIME_STEP, time range) so the code changes are small; the bigger question is data availability and model compatibility

---

### 3. Future projection — sequel — SHIPPED 2026-10-06 as the site's third act, now v3 (2026-10-20: cobalt-brass, amber superposition; v2 was `tectonic_sequel_globe_v2.mp4` + `tectonic_sequel_flat_v2.mp4`, 75 s, both projections; chains from the main film's end)

Decisions taken 2026-10-06 (xian): opening dissolve from the main film's last frame; Pangaea Ultima framed on its centroid with a 12 s westward half-turn onto the world ocean. Both projections, one 1,795-frame timeline. History in `logs/2026-10-06-tessera-log.md`. **Nothing 🔒.**

Speculative plate tectonics going forward from present day.

- Published models: Pangaea Ultima (~250 Ma future), Amasia (~200 Ma), Novopangaea (~200 Ma), Aurica (~250 Ma)
- Would be a "sequel" video connecting from present day forward
- Xian: "supercurious" about this direction
- Same pipeline, different data source
- **Candidate (2026-10-16, from xian's review of the palette cut):** the four scenario rasters are 20 Myr snapshots cross-faded by `generate_sequel_frames.py`, so divergence reads as a continent appearing in a new place every ~2.6 s rather than moving there. True motion would need mask morphing between snapshots (polygon/landmass correspondence, then interpolated outlines) — a sequel v4 data task, not a render task. Unprioritised until xian says; the landing page now says what the step motion is.

---

### 4. Visual polish — cinematic color palette — SHIPPED 2026-10-20, main film v9 on 2026-12-28 (the coastline redraw: one map per frame at its exact age, no dissolve, `tectonic_globe_v9.mp4` + `tectonic_flat_v9.mp4`; xian's pick 12-27/28; cobalt-brass; v8 was `tectonic_globe_v8.mp4` + `tectonic_flat_v8.mp4`, prequel v3, sequel v3, `poster_v8.png`; xian watched the second cut on 10-20: "I love all six of these"; commit `a5779f7`). Staged 2026-10-14; xian leaned B (cobalt-brass) on 10-13 from three Cycles stills (`docs/design/palette-comparison-2026-10-13/`); every film re-rendered overnight (`scripts/palette_pipeline.sh cobalt-brass`: textures → flats → Cycles, 17:40→05:48) into `~/globe-render/palette_cobalt-brass/` (v8 / prequel v2 / sequel v3, both projections, seams verified); site theme, v8 references, poster and recoloured Explore keyframes on branch `palette-cobalt-brass`. Tooling: `scripts/recolor_texture.py` (palette remap, no gplately rerun), `scripts/render_palette_still.py`, `scripts/palette_pipeline.sh`. **Second cut 2026-10-16** after xian's first viewing: overlapping-polygon shade merged into land (the 1:03 ghost), ocean→land blends ramped through dim amber `#6b5530` so any land at all reads amber (sequel superposition, prequel cloud), and a 132-frame opening spin at 1800 Ma (`prequel_camera_path_v3.json`, `scripts/add_opening_spin.py`); main + sequel re-rendered 10-16, prequel v3 10-17 05:00. Ship set: v8 / prequel v3 / sequel v3.

Shift from current earth tones to gold/blue movie-poster aesthetic.

- CSS custom properties already in place on the landing page (--bg, --accent, etc.) for easy theming
- Render-side changes: Blender lighting energy/color, background color, continent fill in generate_frames.py
- Could be done incrementally — site theme first, then re-render frames to match

---

### 5. Interactive WebGL viewer — PHASE 1 SHIPPED 2026-09-22 (`/explore/`)

**Live at globe.dinp.xyz/explore/**, linked from the hero as "Explore
freely" under the era toggles (ALONGSIDE placement — the films stay the
story, Explore is the toy). Free orbit + a 1000→0 Ma slider crossfading
between the film's 15 named era keyframes.

**Budget decided by xian 2026-09-22: 4096×2048 WebP q90** — chosen after a
fifth comparison candidate isolated resolution from compression (same
pixels as the PNG at a third the weight; 15 frames = 6.1 MB committed in
`scrubber_assets/`). Export: `scripts/export_scrubber_keyframes.py`,
manifest-driven (`scrubber_assets/keyframes.json`), so adding eras later
is data, not code.

**Prequel range shipped same day** (xian: "let's go for it"): five
keyframes at the ICS period boundaries + the Nuna hold (1800/1600/1452/
1400/1200 Ma) from the prequel ensemble frames at native 2048×1024 —
Explore now spans **1800→0 Ma, 20 keyframes, 6.3 MB.** Page is fully
manifest-driven, so this was data plus a few lines.

**Scenario picker shipped 2026-10-02** (xian: "picker first"): `/explore/`
now spans **1800 Ma → +250 Myr** on one axis. The past is one layer; after
today the viewer holds all four futures superposed or picks one (Pangaea
Ultima, Novopangea, Aurica, Amasia). `scripts/export_future_keyframes.py`
→ `scrubber_assets/future/` (56 keyframes, 3.3 MB, own manifest; the page
merges layers — the hook a biome or culture layer would also use).

**Next rungs, none started:** denser sampling between eras if it feels
sparse; true per-Myr density only with external hosting (scope doc §5).
**First-look items for xian:** equirect orientation on the sphere and
mobile load feel (untested in a real browser from Amber); the 1200→1000
Ma stretch will ghost-slide ~10° as unregistered cao2024 crossfades into
Merdith2021 — the seam the film solves with its registration ramp. If it
bothers, the fix is a registered intermediate keyframe, not a rewrite.


Equirectangular frames are already texture-ready (4096x2048) — **but not
web-deliverable at that density**: full audit in
`docs/design/scrubber-scope-2026-08-29.md`. 1006 main-film + 801 prequel
frames (1.5 GB) can't reasonably be committed to a static GitHub Pages
site. Recommended approach: sparse keyframes at the film's own named eras
(~21 total) + a crossfade shader porting the technique the Blender render
pipeline already uses at texture transitions — spin is real (Three.js
OrbitControls), time-scrub feels continuous via the crossfade even though
the underlying data is sparse.

- Three.js sphere + camera_path.json for scrubable/interactive version
- User could spin the globe freely, scrub through time
- The spin reveal work (item 1) would directly inform the interaction model here
- Phased: spike → sparse-keyframe MVP → denser sampling → (stretch) true
  per-Myr density, which would need external asset hosting, not just more
  scoping. Open questions for xian in the scope doc §7 (placement, range,
  resolution budget, spike-first-or-not).

---

### 6. Landing page enhancements — SHIPPED 2026-10-20 with item 4 (cobalt-brass theme, "Reading the films", v8 references, poster; merge `2332bbe`). Staged 2026-10-14 ("How this was built" + "Where it's going" live since 10-13; the cobalt-brass theme is on branch `palette-cobalt-brass` and ships with the films)

- Roadmap section on the site (once this list is finalized by Xian)
- Case study / "How This Was Built" — the README narrative is already written for an audience, could become its own expanded page section
- Gold/blue color theme when render palette is ready

---

### 7. Physical product — someday/maybe

the hardware lead (xian's call, 2026-08-11): turn this into an actual physical
product — a globe on the desk, display or mechanical (a steampunk
crank-and-wooden-plates version came up too), Kickstarter-funded, possibly
merged with Dynamic Atlas (xian's sibling project) on the same hardware.

**Xian's read (2026-08-12): loves the idea, lacks the bandwidth — someday/
maybe, not now.** Two things do carry forward:

- **The WebGL scrubber (item 5) is the shared prerequisite either way** —
  hardware or not, "pick a moment and a camera angle" has to exist in
  software first. Xian agrees this is needed regardless of the hardware
  decision, which raises its priority independent of this item.
- **Lesser stepping-stone idea, xian's: print-on-demand.** User scrubs to
  the still they want (needs item 5) and orders it printed — globe gores,
  a flat print, whatever POD format is feasible — no display/mechanical
  R&D, no fulfillment risk beyond a standard POD vendor integration.
  Framed as a possible way to raise money toward the bigger physical-globe
  version rather than a competing scope.

No work started. Revisit once item 5 exists.

---

### 8. Biome/paleoclimate painting — someday/maybe, speculative

Xian (2026-08-12): does the roadmap ever paint landmasses with real detail
— Pangaea's central desert, its forested fringes — instead of one flat
fill color? It doesn't currently (`CONTINENT_COLOR` is a single flat tone
in `generate_prequel_frames.py` and the main-film scripts; item 4 is a
palette shift, not per-region variation).

**Research done** (`docs/research/paleoclimate-biome-painting-2026-08-12.md`,
speculative, not scoped): real deep-time paleoclimate/vegetation datasets
exist and are downloadable now. Best fit: **CESM1.2.2 540 Myr dataset**
(55 snapshots, 10 Myr steps, temp/precip + vegetation via dynamic global
vegetation model, CC BY 4.0, Scotese & Wright 2018 paleogeography). A more
directly "paintable" Köppen–Geiger classification dataset also exists and
is **also CC BY 4.0** (corrected 2026-11-03 from the Zenodo record: the
08-12 research had recorded the *Data in Brief* article's CC BY-NC-ND as
the dataset's licence; the data carries no such constraint, so item 7 is
not blocked by it). Both ride on Scotese
paleogeography, not Merdith2021/cao2024 — same *kind* of registration
problem the prequel's terminal-seam fix solved, but harder (raster grid
onto plate boundaries, not plate-polygon onto plate-polygon).

No work started, purely speculative per xian's request to open up ideas
without committing.

---

## Suggested sequencing

1. **Spin reveal** — small scope, high visual impact, informs everything else
2. **Deep time prequel** — Xian's prior momentum, extends the core content
3. **Future projection** — natural sequel, parallel research track
4. **Visual polish** — can happen anytime, incremental
5. **WebGL viewer** — builds on all of the above; also the shared
   prerequisite for item 7's physical-product path (scrubber = the
   software both the display and the print-on-demand version need)
6. **Landing page** — evolves as content grows
7. **Physical product** — someday/maybe, gated on item 5
