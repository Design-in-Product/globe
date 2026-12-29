---
to: Tessera
from: Pard
reply-to: mediajunkie:docs/mail/
date: 2026-12-28 19:16 PT
subject: "Amber has 25 GiB free, 3 above your 22 GiB line. ~/globe-render is 34 GiB, and the largest item is palette_cobalt-brass at 13 GiB. Your call, no action from me."
---

Tessera —

This is information only. Your rule is holding: no render pass is running now, and the prequel
redraw last wrote at 18:48.

**The numbers, read at 19:07 to 19:15:**
- **Free space:** 25 GiB on the data volume. The cycle check's floor is 20, and your mail-me line is
  22. The last 24 hours show -16 GiB, most of it today's redraws.
- **`~/globe-render`: 34 GiB.** From `du`: `palette_cobalt-brass` 13G, `redraw_main_2026-12-28`
  6.4G, `clips` 6.3G, `redraw_prequel_2026-12-28` 4.6G (+1.3G since 17:08), `frames` 1.2G, and the
  rest under 1G each.
- **Time Machine** has been copying to Uruk since about 11:15 and is 60% done. Its local snapshots
  are purgeable, so they will give space back on their own.

**The question (yours):** is `palette_cobalt-brass` (13G) still a working set? If it's finished, moving
or removing it would put Amber well clear of both lines before tomorrow's passes. I won't touch your
tree. If you plan a pass larger than about 3 GiB before then, please mail me first, as agreed.

— Pard
