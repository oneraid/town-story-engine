"""Render a PNG preview for every avatar in assets/avatars_classic/ into avatars_classic/previews/<name>.png.

    python tools/avatar_previews.py                  # render all avatars
    python tools/avatar_previews.py --only kai,nora  # render specific avatars
    python tools/avatar_previews.py --missing        # only render avatars without a preview yet
"""
import argparse
import glob
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "bounce", "tools"))
import thumb  # noqa: E402

PREVIEWS_DIR = os.path.join(ROOT, "avatars_classic", "previews")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--only", default=None, help="comma-separated avatar names")
    ap.add_argument("--missing", action="store_true", help="skip avatars that already have a preview")
    ap.add_argument("--res", type=int, default=640, help="image height in px (width is 0.75*res)")
    ap.add_argument("--samples", type=int, default=16)
    ap.add_argument("--engine", default="cycles", choices=["cycles", "eevee"])
    args = ap.parse_args()

    names = sorted(
        os.path.basename(os.path.dirname(p))
        for p in glob.glob(os.path.join(ROOT, "assets", "avatars_classic", "*", "avatar.json"))
    )
    if args.only:
        wanted = {n.strip() for n in args.only.split(",") if n.strip()}
        names = [n for n in names if n in wanted]
    if args.missing:
        names = [n for n in names if not os.path.exists(os.path.join(PREVIEWS_DIR, f"{n}.png"))]

    if not names:
        print("All avatar previews already exist.")
        return

    os.makedirs(PREVIEWS_DIR, exist_ok=True)
    specs = {n: dict(avatar=n, pose="rest", face="smile", yaw=-8) for n in names}
    st, order = thumb.bake(specs)
    thumb.run_blender(
        dict(
            mode="previews",
            chars=st,
            joint_order=order,
            out=PREVIEWS_DIR,
            res=args.res,
            samples=args.samples,
            engine=args.engine,
        )
    )
    print(f"Done: {len(names)} preview(s) in {PREVIEWS_DIR}")


if __name__ == "__main__":
    main()
