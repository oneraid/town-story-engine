# Town Story Engine Bridge

When `roblox-animation-skill` is used inside **Town Story Engine**, follow this 4-stage production workflow so every video moves cleanly from story to final MP4:

## Stage 1 — Pre-Production & Review Checkpoint (MANDATORY)
1. **Story First (Do NOT limit ideas to existing assets):** Write the episode bible, script, setting notes, stills, and camera breakdown (`decupagem`) freely for the strongest story. **Characters, locations, and props must fit the script — never shrink or alter the script just to match existing avatars or sets.** Any new character or location will be built in Stage 3.
2. Save all Stage 1 docs inside `Project/<name>/preprod/`.
3. **STOP and show the Stage 1 results (summary + file links) to the user for review and approval** before moving to Stage 2. Only proceed after the user confirms or finishes revisions.

## Stage 2 — Voice Over (VO), Word Timings & Review Checkpoint (MANDATORY)
1. Create the project and write the approved spoken narration into `Project/<name>/script.txt`:
   - `python make_video.py new <name> --script Project/<name>/preprod/script.txt` (or `--text "..."`)
2. Generate narration audio and word timings (`audio/vo.wav` + `timings.json`) first so exact shot durations and pacing are locked before 3D work:
   - `python make_video.py voice <name> --target <sec>` (or place custom recording at `Project/<name>/audio/vo_raw.mp3` first).
3. **STOP and show the Stage 2 results (clickable path to `Project/<name>/audio/vo.wav`, total duration, word count/pacing, and `timings.json`) to the user so they can listen, check, and approve** before moving to Stage 3 (3D assets). Only proceed after the user confirms or requests VO adjustments.

## Stage 3 — 3D Assets: Characters, Sets, Props, Textures & Sky (Review Checkpoint)
1. **Characters:** Check available characters in `avatars_classic/previews/` (`python make_video.py cast`). If the script needs a character not in the cast, create it with `new_character.py` and generate its preview (`python tools/avatar_previews.py --missing`).
2. **3D Sets & Props:** Map locations to existing sets in `bounce/render/setlib/` / `sets.py` / `sets_school.py` **only if they truly match the script**. If the script calls for a new location or custom props not built yet, **build a reusable 3D set** in `bounce/render/setlib/<name>.py` + `<name>.json` (and reusable props in `bounce/render/proplib.py` if needed) with clear foreground/midground/background depth and `cutaway` walls for indoors — never force a scene onto a flat `baseplate`.
3. **Textures, Materials & Sky/Atmosphere:** Ensure every new or updated set uses proper procedural/image textures and materials — building walls (brick, wood, concrete, trim), ground/nature (grass, dirt, cobblestone, sand, water, rock), props, and matching sky/lighting/haze (`sky`, `look`, `sun`, night/indoor fill lights) so the 3D world never looks flat.
4. **Show Stage 3 summary (characters + preview paths, 3D sets, props, textures & sky/look) to the user** before proceeding to Stage 4 (`plan.json` & rendering).

## Stage 4 — Staging, Check & Render
1. Translate `decupagem` + `stills` into `Project/<name>/plan.json` aligned to `timings.json` (following `bounce/STORY_PIPELINE.md` and `bounce/tools/plan_story.py`).
2. Run `python make_video.py check <name>` until `0 problem(s)`.
3. Render preview (`python make_video.py preview <name>`) and inspect `sheet_*.jpg` visually.
4. Render final 1080x1920 (`python make_video.py final <name>`) -> `Project/<name>/out.mp4`.
