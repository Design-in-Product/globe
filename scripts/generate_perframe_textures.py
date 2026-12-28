#!/usr/bin/env python3
"""Draw the new per-frame textures an ages TSV (from redraw_camera_path.py) names,
each at its exact age, in the raw colours generate_frames.py uses (recolour after
with recolor_texture.py). Only rows of kind "new" whose texture is absent are drawn.

The plate model is loaded from --data-dir, which MUST be a scratch copy of
data/plate-models: PlateModelManager rewrites the tracked .metadata.json files and
writes dated history/ backups wherever it loads from (memory 2026-12-27). Workers
split the rows round-robin (--worker i --workers n), one scratch copy each.

Usage: .venv/bin/python scripts/generate_perframe_textures.py AGES.tsv OUT_DIR --data-dir COPY [--worker 0 --workers 1]
"""
import argparse, csv, os, time as pytime
ap = argparse.ArgumentParser()
ap.add_argument("tsv"); ap.add_argument("out"); ap.add_argument("--data-dir", required=True)
ap.add_argument("--worker", type=int, default=0); ap.add_argument("--workers", type=int, default=1)
a = ap.parse_args()
rows = [r for r in csv.DictReader(open(a.tsv), delimiter="\t") if r["kind"] == "new"]
mine = [r for i, r in enumerate(rows) if i % a.workers == a.worker]
todo = [r for r in mine if not (os.path.exists(os.path.join(a.out, r["texture"])) and os.path.getsize(os.path.join(a.out, r["texture"])) > 0)]
print(f"worker {a.worker}/{a.workers}: {len(mine)} textures, {len(todo)} to draw", flush=True)
if not todo: print("NOTHING TO DO"); raise SystemExit(0)
import matplotlib; matplotlib.use("Agg")
import matplotlib.pyplot as plt
import cartopy.crs as ccrs
IMAGE_WIDTH, IMAGE_HEIGHT, DPI = 4096, 2048, 200
OCEAN_COLOR = "#1a425a"; CONTINENT_COLOR = "#a07c5a"; COASTLINE_COLOR = "#5c442e"; RIDGE_COLOR = "#ff6b35"; TRENCH_COLOR = "#e63946"
t0 = pytime.time()
from plate_model_manager import PlateModelManager
import gplately
md = PlateModelManager().get_model("Merdith2021", data_dir=a.data_dir)
model = gplately.PlateReconstruction(md.get_rotation_model(), md.get_topologies(), md.get_static_polygons())
gplot = gplately.PlotTopologies(model, coastlines=md.get_layer("Coastlines"), continents=md.get_layer("ContinentalPolygons"))
print(f"model loaded in {pytime.time()-t0:.1f}s", flush=True)
def render(time_ma, out):
    fig = plt.figure(figsize=(IMAGE_WIDTH / DPI, IMAGE_HEIGHT / DPI), dpi=DPI)
    ax = fig.add_axes([0, 0, 1, 1], projection=ccrs.PlateCarree(central_longitude=0))
    ax.set_global(); ax.set_axis_off(); ax.set_facecolor(OCEAN_COLOR)
    gplot.time = time_ma
    for fn, kw in ((gplot.plot_continents, dict(facecolor=CONTINENT_COLOR, edgecolor="none", alpha=0.9)),
                   (gplot.plot_coastlines, dict(color=COASTLINE_COLOR, linewidth=0.5)),
                   (gplot.plot_ridges, dict(color=RIDGE_COLOR, linewidth=0.8)),
                   (gplot.plot_transforms, dict(color=RIDGE_COLOR, linewidth=0.6, alpha=0.7)),
                   (gplot.plot_trenches, dict(color=TRENCH_COLOR, linewidth=0.8)),
                   (gplot.plot_subduction_teeth, dict(color=TRENCH_COLOR))):
        try: fn(ax, **kw)
        except Exception as e: print(f"  {fn.__name__} at {time_ma}: {type(e).__name__}", flush=True)
    tmp = out + ".part"
    fig.savefig(tmp, format="png", dpi=DPI, facecolor=OCEAN_COLOR, pad_inches=0); plt.close(fig)
    os.replace(tmp, out)
t1 = pytime.time()
for n, r in enumerate(todo, 1):
    render(float(r["age_ma"]), os.path.join(a.out, r["texture"]))
    if n % 50 == 0 or n == len(todo): print(f"  {n}/{len(todo)} at {pytime.time()-t1:.0f}s", flush=True)
print(f"RAW DONE: worker {a.worker} drew {len(todo)} in {pytime.time()-t1:.0f}s", flush=True)
