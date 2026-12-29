# The upload films with music

Made 2026-12-13 by `scripts/mux_film_music.py` from the silent root films (video stream copied untouched) and three CC0 recordings from Musopen's 2012 Kickstarter set, as held on Wikimedia Commons (each file page states Public domain; the compositions are out of copyright everywhere). xian's choice 12-13: tasteful, not distracting, one piece per film, the same excerpt on the globe and flat cuts.

| film | files | piece | excerpt | level |
|---|---|---|---|---|
| main (114.1 s) | `tectonic_globe_v8-music.mp4`, `tectonic_flat_v8-music.mp4`; v9 (the coastline redraw, 2026-12-28, one texture per frame, no crossfade): `tectonic_flat_v9-music.mp4`, and `tectonic_globe_v9-music.mp4` once its pass has rendered | Borodin, *In the Steppes of Central Asia*, Musopen Symphony ([Commons](https://commons.wikimedia.org/wiki/File:Borodin_-_In_the_Steppes_of_Central_Asia_(Musopen_Symphony).flac)) | from the opening, 0.0 s; a phrase ends at 110 s, under the fade | −16.0 LUFS, peak −1.8 dBTP |
| prequel (96.6 s) | `tectonic_prequel_globe_v4-music.mp4`, `tectonic_prequel_v4-music.mp4` (v4 since 12-28, the coastline redraw; the v3 files stay tracked) | Suk, *Meditation on the Old Czech Chorale "Saint Wenceslas"*, Musopen String Quartet ([Commons](https://commons.wikimedia.org/wiki/File:Suk_-_Meditation_on_the_Old_Czech_Chorale_Saint_Wenceslas,_Op._35a_(Musopen_String_Quartet).flac)) | from 65.8 s; the music comes to a full pause at 157 s, five seconds before the film ends | −19.0 LUFS (peak-limited), peak −1.5 dBTP |
| sequel (74.8 s) | `tectonic_sequel_globe_v3-music.mp4`, `tectonic_sequel_flat_v3-music.mp4` | Brahms, Symphony No. 1, II. Andante sostenuto, Musopen Symphony ([Commons](https://commons.wikimedia.org/wiki/File:Brahms_-_Symphony_No._1_in_C_minor,_Op._68_-_II._Andante_sostenuto_(Musopen_Symphony).flac)) | from 167.5 s; a phrase ends at 241 s, under the fade | −16.3 LUFS, peak −1.5 dBTP |

Fades: 1 s in from the piece's opening (2 s at a mid-piece start), 5 s out ending with the film. Starts were chosen with `scripts/film_music_envelope.py` so a phrase ends inside the fade. The script rebuilds these files byte for byte (checked 12-13).

These files are listed in `.pages-exclude`: they are for the YouTube uploads (`../upload-runbook.md`) and are not served on the site, which keeps playing the silent root films. Credit line for a description, if ever wanted (CC0 asks for none): "Music: Musopen Symphony / Musopen String Quartet recordings, public domain (CC0)."
