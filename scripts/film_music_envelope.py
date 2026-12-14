#!/usr/bin/env python3
"""List a recording's quiet points (phrase ends) and the excerpt starts that end on one.

Usage: scripts/film_music_envelope.py <name> <film seconds>
Reads <name>.f32, mono 8 kHz float samples in the current directory, made with
  ffmpeg -i <name>.flac -ac 1 -ar 8000 -f f32le <name>.f32
Used 2026-12-13 to choose the starts in scripts/mux_film_music.py.
"""
import numpy as np, sys
SR=8000; HOP=0.25
def env(k):
    x=np.fromfile(f"{k}.f32",dtype=np.float32); n=int(SR*HOP)
    m=len(x)//n; r=np.sqrt((x[:m*n].reshape(m,n)**2).mean(1))+1e-6
    db=20*np.log10(r); 
    # smooth 1.5 s
    w=6; sm=np.convolve(db,np.ones(w)/w,mode='same'); return sm
def mins(sm, floor_rel=-12):
    # local minima at least floor_rel dB under the piece's loud level (95th pct)
    loud=np.percentile(sm,95); out=[]
    for i in range(4,len(sm)-4):
        if sm[i]==sm[i-4:i+5].min() and sm[i]<loud+floor_rel: out.append((i*HOP, sm[i]-loud))
    return out, loud
if __name__=="__main__":
    k=sys.argv[1]; D=float(sys.argv[2]); sm=env(k); ms,loud=mins(sm)
    print(f"{k}: {len(sm)*HOP:.0f} s, loud ref {loud:.1f} dB; quiet points (t, dB under loud):")
    print(" ".join(f"{t:.1f}({d:.0f})" for t,d in ms))
    # candidate starts: 0 and every quiet point; score end = deepest quiet point within [s+D-6, s+D]
    cands=[]
    for s,_ in [(0.0,0)]+ms:
        if s+D>len(sm)*HOP: break
        win=[(t,d) for t,d in ms if s+D-6<=t<=s+D]
        if not win: continue
        t,d=min(win,key=lambda x:x[1]); cands.append((s,t,d))
    cands.sort(key=lambda c:(c[2], c[0]))
    print(f" D={D}: best (start, phrase-end, depth) by depth then earliness:")
    for c in cands[:8]: print(f"   start {c[0]:6.1f}  end-quiet {c[1]:6.1f} ({c[2]:.0f} dB)  → excerpt ends at {c[0]+D:.1f}")
