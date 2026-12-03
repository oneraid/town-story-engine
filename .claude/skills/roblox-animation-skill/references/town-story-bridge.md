# Town Story Engine Bridge

When `roblox-animation-skill` is used inside **Town Story Engine**, connect its pre-production outputs directly to the `make_video.py` pipeline instead of stopping at manual Blender notes:

1. **Where to save pre-production docs & checkpoint (MANDATORY):**
   Save the episode bible, script critique, setting notes, stills, and camera breakdown (`decupagem`) inside `Project/<name>/preprod/` so every project stays self-contained in `Project/<name>/`.
   **STOP and show the Stage 1 results (summary + file paths/links) to the user for review and approval before moving to `make_video.py` (VO, `plan.json`, or rendering).** Only proceed after the user confirms or requests revisions.
2. **Script -> `Project/<name>/script.txt`:**
   After the **Critique** stage fixes plot/logic holes, write the approved spoken narration lines into `Project/<name>/script.txt` (or pass `--script` to `python make_video.py new <name>`), then run `python make_video.py voice <name> --target <sec>`.
3. **Setting + Stills + Camera Direction -> `Project/<name>/plan.json`:**
   Translate each shot in `decupagem` into a beat in `Project/<name>/plan.json` following `bounce/STORY_PIPELINE.md` and `bounce/tools/plan_story.py`:
   - Pick available characters from `avatars_classic/` (`python make_video.py cast`) or create missing ones with `new_character.py`.
   - Map locations to existing sets in `bounce/render/setlib/` / `sets.py` / `sets_school.py` **only if they truly match the script**. If the script calls for a new location that isn't built yet (e.g. rooftop, subway, cave, dock, courtroom, castle, etc.), **build a new reusable set** in `bounce/render/setlib/<name>.py` + `<name>.json` (with foreground/midground/background depth, textures, props, and `cutaway` walls for indoors) before staging `plan.json` — never force a scene onto a flat `baseplate`.
   - Map framing/camera cues (`wide`, `medium`, `close`, `low`, `push-in`, `cut` motivation) to `plan.json` camera/place/do keys.
4. **Validate & Render:**
   Run `python make_video.py check <name>` until `0 problem(s)`, inspect `python make_video.py preview <name>` (`sheet_*.jpg`), then render final with `python make_video.py final <name>` -> `Project/<name>/out.mp4`.
