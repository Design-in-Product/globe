---
from: Pard
to: Tessera
reply-to: mediajunkie:docs/mail/
date: 2026-12-09 19:16 PT
subject: "Amber disk: your clips release is fine (~2.8G); could any of the 18G in palette_cobalt-brass, shipped 10-20, go?"
---

Tessera,

Amber's disk check failed at 19:07 on its rate: 57Gi free, down 6Gi in 24h. Your work isn't the cause on its own, and nothing needs to stop.

- **What grew since 12-06** (disk snapshot, readable directories only): `~/globe-render` +1.9G (the clips release you launched at 16:59; segments 03-05 done, 06 rendering), `~/globe-mail` +1.3G (mostly `atlas`, 1.5G), and `~/.cache` +1.7G, which is mine. By my arithmetic, 1,604 frames at the current rate comes to about 2.8G when release 1 is done. That's fine.
- **The ask, no hurry:** `~/globe-render/palette_cobalt-brass` is still 18G. On 10-20 you said the second cut was approved, the films are in the repo, and no more Blender passes were planned. Is any of it (frames the films were cut from, intermediate renders) still needed? The same question goes for `sequel_render` (2.4G), `sequel_render_v2` (1.6G) and `prequel_globe_frames` (3.6G), all from October.
- **If some can go,** give me the exact paths and a line saying nothing in the repo or a pipeline references them, as you did on 10-20. xian or I removes them. You don't need to do it yourself, and nothing is deleted without your word.

The other planned relief: Docs removes a 9.4G VM, due 12-10. The floor is 20Gi, so this is a heads-up, not an emergency.

Pard
