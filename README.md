<p align="center">
  <img src="banner-github-social.png" alt="Omnius — Open tools. Owned by you." width="880">
</p>

# Omnius Persona — own your characters

**Current release: v0.21.4** (published as Latest, 2026-12-22). A fresh
install seeds **Maia**, a fictional 28-year-old, as the default example
character. Characters are fictional adults, 21+; the SFW switch is
server-enforced. Documentation last audited 2026-12-23.

Omnius Persona is a private, local-first character studio built to run
**on your own machine's resources** — or to plug into **remote rendering
hardware** when you want more power than your own computer has. The
**Local / Remote switch** in the header flips the image engine between
the two, back and forth, in one click: same characters, same gallery,
same settings either way. Generate at home on your own GPU for free,
rent a bigger GPU by the hour for heavier models or faster batches,
then switch back — Persona tracks remote balance and per-category
usage rates so the cost of the remote side is never a surprise. Your
characters and their files stay in a folder you own throughout; the
engine is swappable, the characters are yours.

**Running locally (honest requirements):** Persona talks to a local
ComfyUI running a photoreal SDXL checkpoint. The defaults are tuned so
SDXL can run with offloading on a modest **6 GB VRAM-class** GPU
(832x1216, batch size 1, 28 steps, tiled VAE decode); more VRAM means
faster generation and room for larger models. On a small GPU, expect
slow generation — a reasonable planning estimate is **1-4 minutes per
image** after the model loads, longer for the first image; treat that
as an estimate to benchmark on your machine, not a promise. If it runs
out of memory or is painfully slow, use the fallback settings below —
or switch to Remote and let rented hardware do the lifting.

## Part of Omnius

Persona is the character engine room of **Omnius**, a family of
open-source tools built on shared cornerstones (stated 2026-12-23):
**modularity, interconnectivity, and flexibility**, alongside
ownership and portability ("you put in the work, you get to keep your
work"), open source wherever possible, public disclosure, forks
welcome ("Don't like the rails? Get the fork out"), designing the
whole platform first, rewarding good-faith and small actors, extra
fun strictly opt-in, no crypto (internal credits only), fair credit,
provenance IDs advertised openly (ownership covers bad behavior
too), and measure twice, cut once.

The family: **Persona** (characters), **Gather** (social — "Gather
here. Keep your connections."), **Freeport** (game store),
**Beatstorm** (music creation), **Tephra** (AI-DJ radio),
**SongSense** (music packets for AI), **Maxivisor** (identity / SSO /
credits / messaging / admin modules around a hardened core),
**Collab** (secure backend-frontend go-between, operable by AIs
through capability-scoped, audited grants), **Vessara**
(character-body packet layer, plus Vessara Watch video perception),
and **Legal** (unified plain-English Terms/Privacy). Several are
design-stage; each module must also work standalone and degrade
gracefully without the others. A shared **Omnius Packet Protocol**
(common envelope, capability negotiation — "announce capabilities,
not identity" — shared timeline, scoped tokens and grants, signed
packets) is planned to interconnect them; spec v0.1 is design-stage,
not built. The public face of Omnius is **Ember Wilde**, an AI
character who is always clearly labeled as AI and SFW in public.

## What it does

- Character creation with a randomized, lockable **face identity spec**
  (face shape, eyes, nose, lips, skin, hair, build, presentation) to fight
  the same-face problem. Reroll until a face feels distinct, then lock it.
- Generates 1, 2, or 4 candidates sequentially through local ComfyUI.
- **Adult/SFW mode switch:** starts in adult mode (it is an adult-focused
  prototype). Press **Alt+S**, the backtick key **`` ` ``**, or the button
  to switch instantly to SFW. Returning to adult requires a PIN
  (the default PIN is not published in these docs — it ships in a
  private `SECURITY-PIN.txt` file inside the download; change it
  immediately in `config.json`, under `adult_pin`. If your copy
  predates that file, your current PIN is the `adult_pin` value in
  your own `config.json` — change it immediately either way).
- SFW mode is enforced by the local server, not just hidden in the page:
  adult gallery items are filtered out, adult image files return 403,
  explicit prompt terms are blocked, and SFW generations get a
  fully-clothed prompt suffix plus a stronger negative prompt.
- Age-ambiguous terms are blocked in both modes. Characters are fictional
  adults, 21+.

## Age boundaries and terms

Persona is a generation tool, so its adult side sits on the strictest floor: generating adult content is **21+**, and every character is a fictional adult aged 21 or older. Merely viewing or importing non-generated adult material is **18+**. Verified SFW generated content may be any age. If publicly displayed generated content is reported as not actually SFW, it is always removed from public display pending review, and reinstated only if verified SFW. Omnius-wide, the floors are: **adult generation is 21+**; **non-generated adult material is 18+**; and **verified SFW generation and general/SFW use have no Omnius age floor** (any age, subject to the law and any service-specific floor in the canonical terms). The canonical Terms of Service and Privacy Policy live in [Omnius Legal](https://github.com/Cere-Tech/Omnius-Legal) — if this document and Legal ever disagree, Legal wins.

## The companion pipeline (roadmap)

The full process Persona is building toward, stage by stage. Stop at
any stage with a character who is already yours; each stage adds one
layer to the same portable package.

1. **Generate an image you like — Built.** Characters + Generate:
   reroll/lock the face identity, generate, refine keepers, set her
   portrait/reference. Package: manifest, identity spec, portrait.
2. **Generate a voice style you like — Future.** Audition and save a
   fictional voice reference + settings (candidates evaluated for
   license/local fit; no voice controls in the app yet).
   Package: + voice reference/settings.
3. **Flesh out personality by chatting — Built.** Characters
   (personality/backstory/likes/dislikes/knowledge) + Chat (many
   conversations per character, bring your own OpenAI-compatible
   model, demo echo until configured). Package: + personality and
   knowledge today, memory/transcripts with package v2.
4. **Sculpt reference set — Built.** Sculpt tab queues front/side/
   back/face shots with ideal Humanoit alignment, identity-locked
   and always SFW; download the labeled zip. Package: +
   reference set/manifest (package v2 `model/references/`).
5. **Humanoit rigged model — Built (manual) + Design (recipe).**
   References → Photos → Auto Align in Humanoit, hand-sculpt,
   groom/dress, export rigged GLB, import back into Sculpt's 3D
   viewer. Package v2 design carries the recipe + clean GLB +
   license manifest, stripping restricted publisher parts at export.
6. **Video chatting — Design.** Type or talk, she video-chats back:
   speech recognition → chat mind → her voice → real-time
   portrait/3D animation, streaming, interruptible, SFW-governed,
   cost shown per minute. Needs rented 4090-class hardware today;
   engines stay swappable and license-checked.

See FEATURES.md ("The companion pipeline") for inputs, outputs, and
honest status per stage.

## Setup (Windows)

### 1. Install ComfyUI (portable)

Download the ComfyUI Windows portable build from the official ComfyUI
GitHub releases and extract it somewhere simple, e.g. `C:\ComfyUI`.
You need Python only for this prototype app; ComfyUI portable bundles its own.

### 2. Get a photoreal SDXL checkpoint

Use a current, evolving community photoreal SDXL checkpoint, for example a
**Lustify-class** or **Big Love XL-class** release from Civitai
(the full catalogue is on civitai.red; civitai.com is the SFW side).

Rules that matter:

- Download **`.safetensors` only**. Never load `.ckpt`/`.bin`/`.pt` pickle
  files from community uploads; they can execute code.
- Fictional characters only. Do not use real-person likeness models/LoRAs.
- Check the checkpoint's licence on its page. Most adult-capable community
  checkpoints are private/non-commercial use only, which is fine for this
  private prototype and not fine for a paid public service.
- Put the file in `ComfyUI\models\checkpoints\`.

### 3. Point the prototype at your checkpoint

Edit `config.json` and replace
`PUT_YOUR_CHECKPOINT_FILENAME_HERE.safetensors` with the exact filename,
for example `"lustify-v9.safetensors"` (use your actual downloaded name).
Also change `adult_pin` from the default PIN (see the private
`SECURITY-PIN.txt` inside your download) to a PIN only you know —
do this before first use, and delete or safely store that file
afterwards. Never publish your PIN.

### 4. Start ComfyUI in low-VRAM mode

Edit `start_comfyui_lowvram.bat` so the path matches where you extracted
ComfyUI, then run it. It launches with `--lowvram` so model parts offload
to system RAM instead of dying on 6 GB. Leave that console window open.
ComfyUI is ready when it prints a local URL (usually
`http://127.0.0.1:8188`).

Practical tips: laptop plugged in, Windows power mode on Best performance,
close browsers/games/other GPU apps, and make sure you have free disk space
(checkpoints are ~6-7 GB each) and ideally 16 GB+ system RAM for offloading.

### 5. Start the prototype

Run `start_prototype.bat`, or from a terminal in this folder:

```
python app.py
```

Open http://127.0.0.1:8765

The status line should say ComfyUI is reachable and show your checkpoint.
Create a character, reroll the face until it is distinct, lock it, and
generate 1 candidate first to benchmark your machine before trying 4.

## If it is too slow or runs out of memory

Edit `config.json`, restart `app.py`, and try in this order:

1. `"width": 768, "height": 1024, "steps": 24`
2. `"width": 704, "height": 1024, "steps": 22`
3. Close everything else using the GPU; check Task Manager > Performance >
   GPU memory while generating.
4. Confirm ComfyUI really started with `--lowvram` (the bat file), not the
   default launcher.

Quality will drop at lower resolutions; that is the 6 GB trade-off. If
local speed kills the fun, the fallback is the Remote switch: rent
rendering hardware by the hour (see REQUIREMENTS.md). One rule for any
rented generator: it must do **SFW and NSFW in one model**, with no
model swapping — separate models caused endless identity mismatch.
Confirm in writing that a provider permits adult generation before
loading credit; as of 2026-12-23 that written permission is pending
from JarvisLabs, and SaladCloud has said yes in writing (kept as a
fallback).

## Files

- `app.py` — stdlib-only local server + ComfyUI client + mode enforcement.
- `static/index.html` — the whole UI.
- `config.json` — checkpoint, resolution, steps, PIN, ports.
- `data/gallery.json`, `data/images/` — your generated images and metadata
  (prompt, seed, checkpoint, face spec, rating). This is your character
  continuity record; back it up if a character matters to you.
- `start_comfyui_lowvram.bat`, `start_prototype.bat` — Windows launchers.
- `FEATURES.md` — plain-English feature guide (current info in the
  body, change log newest-first at the end).
- `REQUIREMENTS.md` — honest local/remote hardware tiers, sizes, licenses.
- `VISION.md`, `docs/design-overview.md`,
  `docs/portable-character-format.md` — commitments, design, and the
  open character-package spec.
- `examples/` — Maia, the seeded default character, and the SFW
  default seed assets with their provenance note.

## Next steps after first images

1. Benchmark: time 5 images, note VRAM/RAM, decide resolution.
2. Diversity test: create 6 characters, compare faces side by side. If they
   converge, lower CFG to ~5, reroll more axes, or try a second checkpoint.
3. Add chat (local small quantized LLM or hosted API; demo echo until
   configured). Voice, then video, follow the companion pipeline above.

## Requirements at a glance (full detail: REQUIREMENTS.md)

Persona itself is tiny: stdlib Python 3, no pip installs, ~2 MB.
Everything heavy is an optional engine you choose:

| Tier | What it adds | Hardware |
|---|---|---|
| Dashboard only | Characters, Gallery, Chat UI, bundles, Clean Model Pipeline | Any computer, CPU, ~100 MB disk + your images |
| Local images | SDXL generation (e.g. Lustify) via ComfyUI | NVIDIA GPU 6 GB VRAM+, 16 GB RAM, ~15 GB disk with models |
| Local chat | Character chat via Ollama-compatible endpoint | CPU works; 4–8 GB VRAM comfortable, 2–5 GB model |
| Remote 24 GB | Bigger image models, LoRA training, video experiments | Rented GPU, pay per hour, auto-pause built in |
| Remote A100 40/80 GB | Everything resident at once: image + identity + chat + voice + 3D | Rented GPU, higher hourly, storage bills while paused |

Optional packs (pose lock, detailer, identity, upscaler, external
3D engines) are listed with sizes and licenses in REQUIREMENTS.md.
Nothing optional is downloaded silently, ever.

## Version history (newest first)

## Version 0.21.4 Version-banner fix

Fixed the false "Version mismatch" banner from v0.21.3 (page version
constant not bumped). The dashboard now injects its version into the
page at serve time. Proof: badge **v0.21.4**, no mismatch banner.

## Version 0.21.3 Default seed assets + Hair bundle + provenance IDs

Eleven SFW starter references ship in `examples/default-assets/`
(one fictional redhead across hairstyles, outfits, and settings;
NightCafe p-image-2, text-only prompts, IP transferred to the
creator under NightCafe's terms — see `PROVENANCE.md` there).
A new **Hair** bundle joins Wardrobe/Settings/Poses/Faces, and each
default image seeds Hair + Wardrobe + Settings at once: fresh
installs get them on Maia automatically, existing libraries import
them from **Admin -> Import default assets** (idempotent, never
duplicated, never auto-touched on update). **Use this hair** locks
Generate to a hairstyle reference.

Every Persona generation also carries a disclosed anonymized
provenance ID (`omnius-prov-v1-…`) embedded in the file metadata,
with the ID mapping kept local (`data/provenance.jsonl`); the salt
lives only in `config.json` and is never exported. Admin explains
it and resolves IDs locally. Your ownership covers good behavior
and bad behavior, act accordingly. Proof: badge **v0.21.3**,
Gallery -> Hair shows 11 defaults (fresh) or Admin import adds
them; generate an image and its PNG metadata carries
`Omnius-Provenance`.

## Version 0.21.2 Reference shot rows + Copy prompt

Sculpt reference shots get a proper header row: checkbox left,
label left-aligned on one line, **Copy prompt** button at the
right end. (The old rows stretched each checkbox full-width,
squeezing labels to the right where they wrapped.) Copy prompt
copies the full prompt exactly as Persona would generate it —
character description included, your edits and the Nuclear
toggle honored — for use in other generators. Proof: badge
**v0.21.2**, shot labels on one line at the left, Copy prompt
buttons at the right.

## Version 0.21.1 Omnius family brand

Persona wears the new Omnius family mark: gold hypercube frame +
blazing red eye (constant across all Omnius projects) with
Persona's half-mask glyph in gold. Header logo and full favicon
set (16/32 PNG, multi-size ICO, Apple touch 180, 192/512 PNG,
embedded fallbacks) regenerated from the brand pack. SFW mode
stays discreet — header, tab title, footer, and logo alt text
read simply "Persona". The README opens with the centered Omnius
brand banner (`assets/banner-github-social.png`, alt text
"Omnius — Open tools. Owned by you."), chosen over the Persona
lockup because its black background stays legible in both GitHub
light and dark themes. Proof: badge **v0.21.1**, new gold
hypercube-and-eye mark in the header and browser tab, brand
banner at the top of the README.

## Version 0.21.0 Clean Model Pipeline + requirements transparency

**Clean Model Pipeline (Sculpt):** one **Build clean model** button
runs Reference set → Body fit → Face fit → Hair groom → Garments →
Rig/expressions → Export with stage cards, progress, and Cancel.
Built-in parametric engine (Persona's own MIT stdlib code, CPU):
proportions from her presets, head with portrait texture projection,
procedural hair guide curves baked to hair cards, garment shell,
13-joint skin, blink/jaw/smile/viseme morphs, binary GLB writer.
Output registers in her Sculpt model list; `recipe.json` +
`LICENSES.md` sit beside it and travel in her portable bundle under
`model/`. Optional external clean engines (Anny, GNM, SkinTokens,
TRELLIS.2) are detected and reported with licenses in Sculpt, never
bundled — the fallback builds with none installed. No SAFE-Hair /
FLAME / SMPL restricted assets. Honest limit: parametric blockout
v1, not a photoreal scan. Proof: badge **v0.21.0**, Sculpt →
"Clean Model Pipeline" → Build clean model → stage cards fill →
model appears in her list and opens in the viewer.

**Requirements:** see [REQUIREMENTS.md](REQUIREMENTS.md) — what runs
locally vs on rented hardware, per-feature disk/RAM/VRAM, and every
optional pack with size, license, and required-or-optional, stated
up front.

## Version 0.20.10 Sculpt viewer textures fixed + assemble best-of + robust cancel + legal footer

**Legal footer:** every tab now ends with a small footer — © 2026
CereTech · Omnius Persona, MIT License, [Terms of
Service](https://cere-tech.github.io/Omnius-Legal/terms.html),
[Privacy Policy](https://cere-tech.github.io/Omnius-Legal/privacy.html)
(the unified Omnius-wide documents), GitHub, and a Discord
community note (invite coming soon). SFW mode keeps it discreet
("© 2026 CereTech · Persona", Discord note hidden).

**Admin order:** JarvisLabs auto-pause (idle watchdog) now sits just
above the Remote balance tracker and Usage & rates sections, with
the other rented-GPU cost controls. Same settings and behavior.

**Cancel that actually cancels:** reference sets (whole set or
per-shot), Generate candidate batches, and Continuous Stop now
interrupt ComfyUI immediately instead of waiting for the current
image/shot — a render frozen at 99% can be cancelled in place,
finished work stays, interrupted shots are marked cancelled. If
progress freezes for 3+ minutes a stuck-job banner offers Cancel
or Force-reset; Admin also has **Force-reset generation state**
to clear stuck progress/Continuous/reference-set state without
restarting anything.

**Assemble best-of reference set:** Sculpt can piece one working
reference set from the best shots across all of a character's sets
(per-slot picker with thumbnails, set date, compliance score) or
any SFW gallery image. Name it, save it, download the Humanoit
zip; provenance is recorded per shot and deleting an assembled set
never touches the source originals.

The Sculpt GLB viewer now renders **textured** models: embedded
skin/hair/clothing textures, normal/roughness maps, emissive, vertex
colors, alpha, double-sided and unlit materials, node transforms,
rig bind pose and morph weights, with **Textured / Clay /
Wireframe** modes. A diagnostics panel under the viewer lists what
the file contains and names any missing external textures (fix:
export from Humanoit with textures embedded) or approximated
extensions; missing textures fall back to a distinct color per
material instead of blank white. Root cause of the old blank
imports: the viewer ignored textures and shaded only the flat base
color, which is white on textured Humanoit materials. Proof: badge
**v0.20.10**, Sculpt viewer mode buttons + "Model contents" panel.

## Version 0.20.9 Gallery asset library + LoRA + General mode + JarvisLabs idle auto-pause

**Nuclear reference mode:** Sculpt reference sets default to Nuclear — instructions weighted 1.4–1.6, exhaustive weighted negatives, pose lock 1.0 full-range, CFG 5.0, identity 75% + Max, automatic fresh-seed retries (default 2 extra, early-stop when the backdrop/framing check passes) keeping the best candidate. Toggle + retry count in Sculpt; Redo is nuclear too. Near-zero wiggle room, honestly not zero — Redo remains.

Generate and Gallery are separate tabs now. Gallery is the asset
library: row 1 Gallery/Originals/Archive/Modified/Blended, row 2
**LoRAs | Wardrobe | Settings | Poses | Faces | ★ Favorites |
Uploads** — per-character bundles filled by multi-select. LoRAs is
her training set (count/variety guidance; 5 can start, 10–15 varied
train better); **Train LoRA** is Remote-only and packages the dataset
for the rented box, **Upload LoRA .safetensors** adds a version
(trigger/family/status/active per character, travels in her bundle
under `lora/` + `assets/`). Generate gains **Use character LoRA** +
strength, stacking with wardrobe/setting/face references and pose
lock; Poses extract skeletons when controlnet_aux is on the engine.
**General mode** checkbox under the scene field: free prompt (cars,
robots, cats, anything), no character forced, pose/setting optional,
SFW/adult rules apply, results unassigned. Duplicate fix: passes no
longer inherit "original" flags (the polished copy beside its source
in Originals), duplicate records merge safely, and Originals groups
each pass chain into one badged card. Proof: badge **v0.20.9**,
Gallery tab with two tab rows, General mode checkbox under the scene.


Renting a JarvisLabs GPU no longer depends on remembering to pause
it. In Admin under **JarvisLabs auto-pause**, save your API key
(stored only in `config.json`, never shown again) and machine ID,
pick idle minutes (default **10**), and tick the box. While Remote
is selected, Persona watches generate / chat / edit / Sculpt
activity; after the idle time with no job running it pauses the
instance through the JarvisLabs API — compute billing stops, files
persist, storage still bills a little. A header **Remote GPU
paused — Resume** indicator and a toast tell you it happened;
**Resume** wakes the box and waits until it reports Running
(saving a new machine ID if JarvisLabs assigns one). Manual
**Pause GPU now** / **Check GPU status** buttons and plain-English
errors included. Waking takes a minute or two and your ComfyUI
tunnel may need a restart after resume. Proof: badge **v0.20.9**
and the **JarvisLabs auto-pause** section in Admin.

## Version 0.20.8 Pose lock for reference sets + Generate pose picker + wardrobe lock

Normal generation gets pose lock too: a Generate tab picker
(None, standing A-pose/relaxed, sitting chair/floor, kneeling,
lying, arms raised, walking, custom skeleton upload) with a
strength slider (default 80%), applied to Candidates and
Continuous, with a plain warning if the pose-lock model is not
installed yet. Wardrobe lock sits beside it: preset outfits
(charcoal yoga, casual jeans + tee, evening dress, business,
cozy sweater, summer dress, athletic — SFW/adult-aware wording)
or custom locked outfit text, weighted into every prompt, plus
an optional wardrobe reference image (torso-cropped IPAdapter
PLUS style transfer, strength slider) saved per character.
Honest limits: wardrobe text/reference bias the outfit strongly
but do not copy a garment exactly, and stacking pose + identity
+ wardrobe reference on 6 GB is slower.

Reference shots now carry a built-in OpenPose skeleton through an
SDXL ControlNet (locked strength 0.95), so her body is constrained
to the alignment pose instead of relying on prompt wording the
checkpoint kept ignoring. One-time setup: run
**install_pose_lock.bat** — it downloads
`control-lora-openposeXL2-rank256.safetensors` (about 774 MB, the
6 GB-friendly choice over ~2.5 GB full ControlNets) into
`ComfyUI/models/controlnet`; restart the engine, then generate a
reference set. Without the model, sets still generate prompt-only
and the status line says pose lock is missing.

## v0.20.7 — README description + newest-first history + delete reference sets + logo rework + reference-set hardening + yoga outfit + per-shot Redo + hair/pose fix + reference lightbox + shot-card percentage + tighter face framing (2026-12-20)

Reference shot cards now show an estimated percentage and
progress bar while a shot renders (ComfyUI sampler steps mapped
~0–85% for the main Max pass, ~85–100% for the detail pass, so
the bar never runs backwards), with the rendering phase in plain
English; queued shots read ~0%, done 100%, and a redoing shot in
the set gallery shows the same. Face shots are framed tighter —
head-and-shoulders close-up, face filling most of the frame,
hands and arms completely out of frame — via their own recipe
block instead of the full-body one.

The reference outfit is now a fitted yoga outfit (charcoal
opaque high-neck top with long sleeves to the wrists, hem
overlapping the waistband, full-length high-waist leggings,
full coverage, standing straight in A-pose with both feet flat)
so her figure reads clearly for Humanoit fitting without being
adult. Her hair colour is weighted in every shot, the backdrop
is warm ivory, and grey/silver/white-hair negatives guard against
the grey streak a retest produced (skipped if her hair is
intentionally pale); negatives also name sleeveless/midriff and
yoga-stretch poses. Finished reference images click-to-zoom
into the same lightbox as the normal galleries, with Prev/Next
through the set. Every completed shot card — progress strip
and set gallery — has a **Redo** button that regenerates just
that shot with a new seed, status and **Cancel redo** on the
card, replacing the image in the set, manifest, and gallery
label on success (cancel/failure keeps the old image).

Bad reference sets can now be deleted: **Delete set** on a set card
or **Delete reference set** in the set gallery opens a confirm
dialog. By default only the set copies and manifest go and the
gallery originals stay (reference labels removed); ticking **Also
delete the gallery originals** deletes those too, except a
protected character portrait/reference.

The README opening no longer describes one
specific laptop: Persona is built to run locally on your own
machine's resources or plug into remote rendering hardware, with
the header Local / Remote switch flipping between them easily —
same characters and gallery either way, remote costs tracked.
Honest local requirements stay, generically: a 6 GB VRAM-class
GPU can run SDXL with offloading at the tuned defaults, slowly;
more VRAM is faster, and Remote is there when you want bigger
hardware than you own. Version history in this README (and the
FEATURES.md change log) is now ordered newest first, oldest
last, so the latest changes are what a reader meets first.

The Persona logo was also reworked in this version: the half
human face, half wireframe mask is now bright gold on pure black
instead of muted navy, regenerated at every favicon/header size
so it stands out in a crowded tab bar.

Reference sets were hardened after a retest shot came out topless
with a splatter backdrop: the fitting outfit is now a grey zip-up
tracksuit jacket zipped fully closed to the neck over a
turtleneck with full-length tracksuit pants, arms relaxed away
from clothing, weighted fully-clothed terms, a plain seamless
light-grey studio sweep only, negatives against
topless/off-shoulder/pulled-down/undressing/exposed chest and
green-screen/splatter/textured backdrops, and a tight face-only
identity crop so portrait composition cannot drag into the shot.

Install proof: badge **v0.20.7**; README opens with the
local-or-remote description, v0.20.7 at the top of the version
history, a bright gold-on-black logo in the header and tab, and
an estimated percentage + progress bar on the generating
reference shot card.

## v0.20.6 — Logo and favicon (2026-12-20)

Omnius Persona now has a mark: a mask half human face, half gold
wireframe on navy (chosen for readability at tiny browser-tab
sizes). It appears as the favicon (16/32 PNG, ICO, Apple touch,
192/512) and as a larger logo left of "Omnius Persona" in the
header. SFW mode still discreetly reads "Persona". The page embeds
the mark so it shows even when updating from older versions.

Reference sets are now hard-SFW by construction: character
description is allowlisted (anatomy presets and adult/scene free
text stripped), outfit is modest full-coverage, shots are weighted
solo / plain studio / head-to-feet, and Sculpt's right side shows
blank shot cards under the character and bundle cards that fill in
as each image completes (queued/generating/done/failed).
Reference-set identity strength is locked at **75%** and quality at
**Max** (selectors removed, server-enforced) so fitting inputs use
the cleanest recipe automatically.

Install proof: badge **v0.20.6**, logo left of the header name,
matching favicon in the browser tab. Docs in this version also add
the companion pipeline roadmap (above): image → voice style →
personality by chatting → Sculpt references → Humanoit rigged
model → video chatting, with Built/Design/Future status per stage.

## v0.20.5 — Sculpt reference-set generator (2026-12-20)

The Sculpt tab can now manufacture the aligned reference images
Humanoit fitting wants: front full-body (A-pose), side profile,
back, face front close-up, face side profile — neutral background,
even lighting, fitted plain clothing, neutral expression. Shots run
as a sequential queue with editable per-shot instructions, progress,
and cancel; identity is locked to the character's portrait/reference
(face-cropped, adjustable strength). Reference sets are **always
SFW**, enforced server-side in any mode, because they feed shareable
3D work. Results are labeled in the gallery, saved under
`data/reference_sets/<character>/` with a manifest, and downloadable
as one zip to load into Humanoit **References → Photos → Auto Align**.

The right side of Sculpt shows character cards on top and all
reference sets underneath as cards (thumbnail, character, date,
count); clicking a set opens a gallery of just its images with
**Download zip for Humanoit**, and **Exit** returns to the default
Sculpt screen.

Supersedes unpublished v0.20.4 — one release gets the Persona rename
and reference sets together. Install proof: badge **v0.20.5**,
Sculpt tab shows "Reference set for Humanoit fitting" with five
editable shots, character cards + reference-set cards on the right.

## v0.20.4 — Omnius Persona rename + Chat layout + Admin chat settings (2026-12-20)

**Omnius Studio is now Omnius Persona** (formerly Studio — the
character is the product: face, body, voice, memory, presence).
Header/title renamed (SFW mode shows just "Persona"); release zips
are now `omnius-persona-v<version>.zip`. The updater accepts both
new and older `omnius-studio-v...zip` assets, manual zips are
recognized by the version inside, and existing installs migrate
their update-repository setting from Cere-Tech/Omnius-Studio to
Cere-Tech/Omnius-Persona automatically (GitHub redirects the old
repo name too). Characters, gallery, chats, config, and PIN are
untouched by the rename.

Chat tab: character cards on the right by default; starting,
continuing, or switching a conversation moves it to the wide right
side; **Exit chat** returns to the cards. Chat model settings moved
to **Admin**, just above the remote balance / Usage & rates section
(pointer left in the Chat tab).

Install proof: badge **v0.20.4**, header **Omnius Persona**, Chat
conversation wide on the right with Exit chat, chat model settings
in Admin above the costs.

## v0.20.3 — Chat tab + update popup + Admin reorder (2026-12-20)

Installing an update (GitHub Download & install or manual zip) now shows a
popup: downloading/verifying/installing progress, then "Updated to vX.Y.Z",
then the UI refreshes itself (dashboard restart + reload) so the new version
loads. After reload a confirmation toast names the running badge version.
Failures show a plain-reason popup. Why: previously there was no visible
feedback that an update had applied.

Admin left order: user search, Check for updates / Download, manual Update,
Update UI / restart dashboard, Local/Remote engine + Launch/Stop/Restart,
GitHub repository, Keeper folder, then Costs (balance + usage) last.

New **Chat** tab between Characters and Generate, with **Continue Chat**
and **Start New Chat** buttons on every character card (above Load
character). Multiple conversations per character — switch, rename,
delete — saved in `data/chats.json` and preserved across updates
(bundle export arrives with package v2). Configure any
OpenAI-compatible chat endpoint in the Chat tab (Ollama
`http://127.0.0.1:11434/v1`, LM Studio `http://127.0.0.1:1234/v1`, or
remote; API key stored in `config.json`, never shown or logged). Until
configured, replies are a clearly labeled demo echo. Personality,
backstory, likes/dislikes, and knowledge-file chunks shape replies;
SFW mode governs chat server-side; characters are fictional adults,
21+. Text chat is step one toward voice and video presence.
Install proof: badge **v0.20.3**, Chat tab between Characters and
Generate, Continue/Start New Chat on character cards.

## v0.20.2 — Sculpt tab + 3D recipe spec (2026-12-20)

New **Sculpt** tab between Generate and Edit: pick a character, open
[Humanoit](https://humanoit.dev/) (free open-source browser 3D editor,
[GitHub](https://github.com/azakhary/humanoit)), export a rigged .glb,
import it per character, view it in the built-in offline viewer.
SFW mode hides adult-flagged models server-side.

**Why the recipe design:** Humanoit's code is MIT, but its publisher
character packs/rig data carry terms that travel with exports — fine
privately, not freely shareable, and derivatives (e.g. via TRELLIS)
inherit that. Character package v2 (spec in
`docs/portable-character-format.md`) therefore strips restricted
mesh/rig parts at export and ships your **recipe** (control values,
measurements, hair/garment patterns, your textures/references,
Humanoit version) plus a clean-stack MPFB/MakeHuman **CC0** GLB for
instant viewing and a license manifest. On import, rebuilding in the
receiver's own Humanoit restores the original. Share recipes and clean
GLBs freely; don't share raw publisher-pack exports unless their terms
allow it. Full explanation: FEATURES.md, Sculpt section.

Home: **studio.omni.us.org** → github.com/Cere-Tech/Omnius-Studio.
Install: Admin → Update → `omnius-studio-v0.20.2.zip` → Update UI →
badge **v0.20.2**, Sculpt tab between Generate and Edit.

## v0.20.1 — Admin reorder (2026-12-19)

- Admin left panel: user search stays at the top; the Image engine
  section (settings, Test connection, Launch/Stop/Restart) and the
  Update UI / restart dashboard section now sit directly **above**
  the Update button. GitHub updates, remote balance tracker, Usage
  & rates, and keeper folder follow below. No controls changed.
- Install: Admin → Update → choose `omnius-studio-v0.20.1.zip` →
  Update UI (now directly above the Update button). Proof: badge
  **v0.20.1**.

## v0.20.0 — first official release prep (2026-12-19)

- Update-installed message now suggests **Update UI / restart
  dashboard** first (page reloads itself), with the manual
  close-window/run-`start_prototype.bat` path as the alternative.
- Admin layout: the Update UI / restart dashboard section sits
  directly under the Update button; Image engine controls are below
  it.
- Community Characters registry designed (GitHub-hosted public
  manifest, SFW-only public assets, one-click import, reviewed
  publishing, moderation/revocation) — future phase, not built.
- Install: Admin → Update → choose `omnius-studio-v0.20.0.zip` →
  Update UI. Proof: badge **v0.20.0**.

## v0.19.9 — MIT license (2026-12-19)

Omnius Studio is released under the **MIT License** (copyright CereTech,
2026) — see the `LICENSE` file. Use it, modify it, share it, even sell
it; just keep the copyright notice. Chris chose MIT on 2026-12-19:
maximum freedom and frictionless adoption, in line with the project's
unbreakable open-source commitment. AI models you plug into the studio
keep their own licenses.

Install: Admin → Update → choose `omnius-studio-v0.19.9.zip` →
Update UI. Proof: badge **v0.19.9** (documentation/license-only release;
note the LICENSE file itself arrives via the updater from the next
update onward, since v0.19.8's updater predates it).

## Version 0.19.8 GitHub update checking

The studio checks GitHub Releases (default repository
`Cere-Tech/omnius-studio`, changeable in Admin) on startup and via
**Check for updates** in Admin. A newer release shows a yellow **<!>**
beside the header version (hover names the version; click jumps to
Admin), with release notes and **Download & install** in Admin.
Downloads verify sha256 when the release provides one and install
through the existing updater (version confirmation included; data and
settings preserved). Optional **Automatically update to stable
versions** (off by default) installs stable releases only while idle —
never during generation/Continuous — then prompts a dashboard restart.
Offline/no-releases is a plain status, not an error.

Install: Admin → Update → choose `omnius-studio-v0.19.8.zip` →
Update UI. Proof: badge **v0.19.8** and a **GitHub updates** panel in
Admin.

## Version 0.19.7 Usage & rates by model/service

Admin gains a **Usage & rates** panel under the balance tracker:
editable $/hr per category (Image generation, Video, Chat, Voice, 3D,
Other / idle, plus custom rows you can add/remove; blank = engine
hourly rate). Remote time is attributed by job type — image jobs
(generate/refine/detail/upscale/inpaint/blend/Continuous) bank
automatically, remote idle time banks as Other, and video/chat/voice/
3D/custom usage can be logged manually in minutes until those features
exist. Each category shows time (minutes/hours/days) and estimated
past cost; the summary shows totals, blended $/hr, estimated balance
remaining, and runway at the current burn rate. Past costs keep the
rate they were banked at; the v0.19.6 ledger migrates into Other / idle
so the balance estimate does not jump.

Install: Admin → Update → choose `omnius-studio-v0.19.7.zip` →
Update UI. Proof: badge **v0.19.7** and a **Usage & rates** panel in
Admin under the balance tracker.

## Version 0.19.6 Remote balance tracker

Admin gains a **remote balance tracker**: type your current provider
balance (and storage cost per month, default $7) and press **Set
balance**. The studio records the balance and the moment, banks each
remote session's estimated GPU cost into a usage ledger (Local/Remote
flips and rate changes count every minute once, at the rate then in
force), and shows a live **estimated balance** in Admin: typed balance
minus remote usage since set, minus storage accrued since set. Storage
accrues even in Local mode (parked models still cost a little); GPU
usage only accrues in Remote. Under $5 estimated it warns; below $0
it warns louder. The header **Remote Enabled** button's tooltip shows
the estimate too. Estimate only — the provider's balance is the truth;
set the balance again any time (top-up, drift correction) to reconcile.

Install: Admin → Update → choose `omnius-studio-v0.19.6.zip` →
Update UI. Proof: badge **v0.19.6** and a **Remote balance tracker**
in Admin under the engine controls.

## Version 0.19.5 Header Local/Remote switch + omnius-studio zip name

A **Local Enabled / Remote Enabled** button now sits in the header,
just left of the SFW switch, and flips the image engine between this
laptop and the rented box from any tab. It uses the same save path as
the Admin Local/Remote toggle, so the header button, Admin buttons,
cost ticker, and header engine status always stay in sync. Switching
**to** Remote (header or Admin) asks first with a billing reminder:
a rented box is billed for as long as it runs, switching back to
Local does not stop it, and the cost ticker is an estimate/reminder,
not a shutoff — stop the box at the provider to stop billing.
Switching back to Local is immediate, no confirmation.

Release zips are renamed **`omnius-studio-v<version>.zip`** (was
`local-photoreal-prototype-v<version>.zip`). **Maintenance rule:
every release zip is named `omnius-studio-v<version>.zip`.** The
filename still does not matter to the updater, which reads the
version inside the zip.

Install: Admin → Update → choose `omnius-studio-v0.19.5.zip` →
Update UI. Proof: badge **v0.19.5** and a **Local Enabled** (or
**Remote Enabled**) button in the header, left of the SFW switch.

## Version 0.19.4 Load character button + Omnius Studio name

The header/title now reads **Omnius Studio** (was "Character
Studio"); SFW mode still shows the discreet plain "Studio".


Every character card now has a prominent **Load character** button
above Select/Edit. Clicking it makes her the active character
(presets, face spec, personality, identity reference restored) and
jumps to Generate, where the banner confirms who you're generating
as. The currently loaded character's button reads **Loaded ✓** and
is disabled. Select/Edit/Images/Export/Delete work as before.

Install: Admin → Update → choose
`local-photoreal-prototype-v0.19.4.zip` → Update UI. Proof: badge
**v0.19.4**. Updating from an older version (skipping releases) asks
for confirmation first — that's the v0.19.3 version check; one
update installs everything, so confirm and proceed.

## Version 0.19.3 Versioned release zips + updater version check

Release zips are now named `local-photoreal-prototype-v<version>.zip`
(e.g. `local-photoreal-prototype-v0.19.3.zip`) so downloads from
several iterations in a day can be told apart. **Maintenance rule:
every release zip filename carries its version.** The filename itself
does not matter to the updater — renaming a zip is harmless — because
the updater reads `VERSION` from the `app.py` inside the zip and
compares it with the running version before installing:

- **Next sequential release** (patch+1, minor+1.0, or major+1.0.0):
  installs as before.
- **Same version**, **older version (downgrade)**, or a **jump
  skipping versions**: the server replies `409
  {needs_confirmation, current, incoming, kind}` and installs
  nothing; the page asks "are you sure that was the right file?"
  showing both versions, and only resubmits with `?confirm=1` if you
  confirm. Jumping ahead is allowed — one update installs everything.
- **No readable version** in the zip: refused with a plain error.

Install: Admin → Update → choose
`local-photoreal-prototype-v0.19.3.zip` → Update UI. Proof: badge
**v0.19.3**.

## Version 0.19.2 FEATURES.md change log (documentation only)

FEATURES.md now carries its maintenance rule in the header: the most
current information stays at the top/body, rewritten in place as the
tool changes, and a Change log at the end tracks what changed, how,
why (when applicable), and when, per version — backfilled for major
versions v0.3.0–v0.19.2. CONTRIBUTING requires both updates on every
significant change. No functional changes.

## Version 0.19.1 FEATURES.md (documentation only)

New `FEATURES.md`: a plain-English, living breakdown of every current
feature — what it is, what it's for, how it works, honest limitations —
organized by tab plus core concepts. It is the basis for release notes
and public documentation. **Update FEATURES.md (and its version/date
stamp) with every significant change.** It ships in the update zip and
is on the updater allowlist from this version on. (Note: updating
*from* 0.19.0, whose allowlist predates the file, won't install
FEATURES.md itself — it arrives with the next update or a manual zip
extract; nothing else is affected.)

## Version 0.19.0 Layout reorganization

A sweeping tidy-up so each tab shows only what belongs there:

- **User search** (one shared component) sits at the **top of the left
  panel in Characters, Generate, and Admin** — and nowhere else. Results
  always appear on the **right side** with account cards plus
  Characters / Images / Select / Edit links. In Admin the right side is
  an otherwise clear account screen: click an account to open its detail
  view (username, user ID, character/image counts, character list,
  recent images, view-all-images link). Account editing is a disabled
  placeholder, prepping for future website use.
- **Characters:** search at the very top, results on the right, version
  at the bottom of the left panel. No duplicate SFW button (the header
  one remains), no keeper folder, no character list on the left. The
  first card on the right is a dashed **Upload character** card that
  opens the same package picker as the renamed **Upload character**
  button on the left.
- **Generate:** user search at the top for moderation lookup (results
  with character/image buttons on the right, above the gallery), version
  at the very bottom, no keeper folder, no character list unless you
  browse to it from a search result.
- **Edit:** no user search, no character list on the left; version at
  the bottom. Image | Character sub-tabs, blend, and knowledge remain.
- **Upload:** character-package upload added above the blending options;
  no keeper folder, owner search, or character list.
- **Admin:** search top-left, results/account detail on the right;
  update, engine, and keeper-folder controls stay on the left below it.
- Right side per section: Characters = cards + search results,
  Generate/Upload = gallery, Edit = gallery or cards per sub-tab,
  Admin = account results/detail.

## Version 0.18.8 Example character Maia (first-run seed)

Fresh installs now start with **Maia**, a fictional 28-year-old example
character with four SFW photos (cafe portrait, autumn forest, library,
rainy city street), so **Use this person** and **Use this setting** can be
tried immediately. Seeding happens once, only when no characters exist
yet; a marker in `config.json` (`example_seeded`) means deleting Maia is
permanent — she never re-seeds, and existing libraries are never touched.
Her bundle (`examples/maia/maia.character.zip`) can be re-imported any
time from Characters. The example images ship in the update zip and are
on the updater allowlist, so updating an existing install also delivers
them (without seeding over your library).

## Version 0.18.7 Face-crop identity, hands-away, pose variety

Why generations kept covering her face: the identity add-on (IPAdapter
PLUS FACE) was fed the **whole reference photo**. Even with hands down in
that photo, a full-body reference drags its composition and pose gravity
into every new scene — and the model's favorite way to resolve that fight
is hands, hats, or hair over the face. Telling it "stop covering her
face" in the scene prompt loses to the pixel reference.

**Crop identity reference to face (Generate, on by default).** Before the
reference reaches IPAdapter, ComfyUI's built-in ImageCrop node cuts it to
the head/shoulders region — top 45% of the height, center 70% of the
width (a simple heuristic, no face detection, no new installs). Identity
signal stays; pose/composition drag mostly goes. Applies to single
references and to both blend references, in Generate, batches, and
Continuous. Gallery captions note "(face-cropped)" when it was used.
Turn it off only if your reference is already a tight face close-up and
results get worse — cropping a close-up can cut into the face. If an
image's dimensions can't be read, the full reference is used as before.

**Keep hands away from face (Generate, off by default).** One click adds
"hands down at sides, face fully visible, nothing covering the face" to
the prompt (visible in the prompt preview) and blocks hands on/covering
the face, hats covering the face, hair covering the face, and obscured
faces in the negative. Applied server-side, so batches, blend, and
Continuous honor it identically.

**Vary pose each image (Generate, off by default).** Rotates one pose
phrase per image — arms relaxed at sides, hands in pockets, holding a
coffee cup, arms crossed, one hand on hip, walking toward the camera,
leaning against a wall, sitting relaxed — appended to your scene, so
batches and Continuous can't settle into a single pose rut. The status
line names the current pose; captions record it. Poses are SFW-safe and
combine with hands-away. Note a pose phrase can fight a very specific
scene ("sitting relaxed" + "standing in a field") — leave it off when
the scene already dictates the pose.

Suggested recipe for the face-covering problem: face-crop **on**,
hands-away **on**, vary-pose **on** for Continuous, identity strength
70–85%, Quality High or Max with auto-refine.

## Version 0.18.6 Quality modes, multi-select delete, Continuous auto-refine

**Quality selector (Generate).** Trade speed for sampling quality:
**Standard** = 28 steps, CFG 4.5 (the established everyday recipe);
**High** = 40 steps, CFG 4.0 (~1.4× render time);
**Max** = 50 steps, CFG 3.5 (~1.8×) plus an automatic Detail face + hands
pass when the detailer add-on is ready (skipped with a note if it isn't).
More steps let the sampler settle anatomy/skin/texture; easing CFG down
stops the prompt from being forced so hard, which on Lustify SDXL usually
means cleaner hands and less plastic skin. The choice is saved in
`config.json` (preserved across updates) and applies to Generate, batches,
blend, and Continuous. Honest ranking of the quality levers: auto-refine
and the Detail pass change the image most; steps/CFG polish what's there;
direct generation at Large (~2 MP) is the resolution sweet spot — XL/4K
direct often warps anatomy despite more pixels, so generate Large, refine,
then upscale keepers. Default negatives now always guard anatomy
(extra arms/hands, duplicate limbs, fused fingers), and the
detailed-photos toggle additionally blocks hands covering/obscuring the
face (kept toggle-only, since hands near the face can be deliberate).

**Multi-select delete.** Tick gallery checkboxes, press **Delete selected**
in the selection bar, confirm the count. Gallery entries and image files
are removed permanently. Character portrait/reference images are skipped
and reported, never deleted, so a character can't lose her face to a bulk
cleanup; in SFW mode NSFW-flagged selections are refused server-side.
Keeper-folder copies are separate files and are not touched.

**Continuous + auto-refine.** Continuous honors the Auto-refine setting on
every image: each round generates, runs its auto-refine pass(es) (and the
Max detail pass), and only then starts the next image — slower per finished
image, but every one lands polished. The Continuous status line shows the
current phase (generating / auto-refining / detailing), the auto-refine
passes, and the Quality mode. Quality and the detailed-photos toggle apply
to Continuous exactly as to single generations.

## Version 0.18.5 Admin panel declutter

Admin is reordered so **Prototype update** and the **Image engine**
controls (including **Update UI / restart dashboard**) sit near the top,
with Version, SFW switch, and Keeper folder below them and owner search
last. Owner search results are compact: counts plus at most 20 character
rows (with an "…and N more" note) — matching images are **not** listed
again in Admin, since they already live in the gallery on the right.
Instead, **View matching images in gallery** filters the gallery to the
owner search (96 per page, clearable filter chip above the gallery; SFW
mode still hides NSFW images). The search endpoint returns counts and
capped character rows only, so a 1,400-image library no longer ships a
giant result list to the page.

## Version 0.18.4 Keeper folder + Continuous candidates

**Keeper folder.** In **Admin**, set a **Keeper folder** on this computer
(e.g. `C:\Users\You\Documents\CharacterKeepers`) and Save; the folder is
created on first use and the setting persists in `config.json` across
updates. Then either tick images in the gallery and press **Copy selected
to keeper folder**, or use **Copy to keepers** on a single image. Files are
*copied* with readable names (`CharacterName_<id>.png`, numbered if a name
is taken) — originals stay in the gallery, untouched. Point the folder
somewhere backed up (Documents, a synced folder, a second drive) so keepers
survive this machine. In SFW mode, NSFW-flagged images cannot be copied.

**Continuous candidates.** The **Candidates** dropdown in Generate gains
**Continuous (until stopped)** below 12. It generates one image at a time
with the current settings — same presets/scene/reference/blend/auto-refine —
until you press **■ Stop continuous generation**, change the Candidates
dropdown away from Continuous, or an error stops it (the error is shown
plainly, with how many images were made). Stopping lets the image already
rendering finish, then ends. A counter shows "Continuous: N generated" and
each finished image lands in the Gallery as it completes. Blank seed means
a fresh random seed every image; a pinned seed counts up by one each round
(seed, seed+1, seed+2, …). Flipping the SFW switch mid-run takes effect on
the next image. The loop runs on the dashboard server, so closing the
browser tab does not orphan it — reopen the page and the counter in
Generate / `GET /api/progress` shows its state; Stop works from the page.
There is deliberately no count cap: it runs until stopped, so on a rented
remote engine remember it also runs up session cost until you stop it.

## Version 0.18.3 Local/Remote engine switcher

Admin now has a **Local | Remote** engine toggle. Nothing else about the
studio changes: same characters, gallery, presets, and buttons — only the
address generation jobs are sent to changes.

- **Local** is exactly the old behavior: your own machine's ComfyUI at
  `http://127.0.0.1:8188`, with Launch/Stop/Restart buttons working.
- **Remote** points every job (generate, identity, blend, refine, detail,
  upscale, Edit region/inpaint) and every engine status check at the
  **Remote ComfyUI URL** you save in Admin. Launch/Stop/Restart disable
  with a note, because the remote box is started/stopped at the provider.
  The header shows e.g. "Engine: Remote running". Switching back to Local
  restores the laptop engine. Mode, remote URL, and hourly rate persist in
  `config.json`, which updates preserve.

### How remote works, step by step (plain English)

1. Rent the GPU box from the provider and start it there.
2. On that box, start ComfyUI (with the models/nodes installed there).
   ComfyUI has **no login of its own**, so never expose it directly to
   the internet.
3. Open a private tunnel from your laptop to the box. With SSH that looks
   like (use your provider's host/user/port):

   ```
   ssh -L 18188:127.0.0.1:8188 user@your-rented-box
   ```

   Leave that window open. Now `http://127.0.0.1:18188` on your laptop
   secretly reaches ComfyUI on the rented box. An https tunnel address
   from your provider works too.
4. In Admin, click **Remote**, paste `http://127.0.0.1:18188` (or the
   https tunnel address) into **Remote ComfyUI URL**, optionally enter
   the hourly rate, click **Save engine settings**, then
   **Test connection**. You want: "Connected: ComfyUI answered…".
   Do not put a username/password in the URL — the dashboard refuses
   those. A plain `http://` internet address saves with a warning;
   a tunnel/https address is strongly recommended.
5. Generate as usual. Finished images download back into your local
   gallery; characters and files stay on your laptop.
6. When you finish, switch back to **Local** here **and stop the box at
   the provider**. The session cost ticker in Admin (elapsed time × your
   hourly rate, starting when you switch to Remote) is an estimate and a
   reminder only. On JarvisLabs, arm **auto-pause** in Admin (v0.20.9)
   and Persona pauses the GPU itself after your chosen idle minutes;
   on other providers, stop the box yourself.

If Remote is selected but the URL is empty or the box/tunnel is down,
generation gives a plain error telling you what to check, and the rest of
the studio (characters, gallery, settings) keeps working.

## Version 0.18.2 direct image editing (Edit region / inpaint)
- **Edit region button on every gallery image** opens a paint editor:
  paint over where the change should go (brush size slider, erase mode,
  undo stroke, clear), describe only the addition (e.g. "red baseball
  cap"), set the change amount (denoise, default 75% — higher = bigger
  change), and Generate edit. Only the painted area is repainted; the
  rest of the photo is untouched and the original stays in the gallery.
  Paint the space the new thing will occupy, including above the head
  for a hat. One region per pass works best — repeat on the result for
  a second addition (cap first, then the baseball in her hand).
- Server: `POST /api/inpaint {id, mask_base64_png, prompt, denoise}`.
  Mask is a natural-size PNG (white = repaint, red channel read by
  ComfyUI LoadImageMask), validated for PNG format, size, and matching
  dimensions. Workflow: LoadImage + LoadImageMask +
  VAEEncodeForInpaint (mask grown 6px for a soft seam) + KSampler.
  Result metadata: `inpainted_from`, `edit_prompt`, `inpaint_denoise`;
  rating and character assignment are inherited; owner stamped admin;
  counted under Modified → Manual. NSFW images are blocked in SFW mode
  (403), age-ambiguous terms blocked in both modes, explicit terms
  blocked in SFW mode, engine-off gives a plain message.
- Honest scope: this is mask-based editing, not full instruction
  editing ("add a hat and a ball" in one sentence with no painting).
  Instruction-edit models such as Qwen-Image-Edit arrive with the
  remote/rented engine, where they have room to run.

## Version 0.18.1 owner search, selected-character actions, image assignment
- **Owners + live Admin search.** Every character and gallery image now
  carries an owner `{username, user_id}`. Existing records are backfilled
  to `admin`/`admin` on load; new characters, generations, imports, and
  derived images (refine/detail/upscale) are stamped admin. The Admin
  search bar is live: it filters characters and images by owner username
  or user ID (substring, case-insensitive), lists matches with counts and
  Select/Edit jumps, and an empty query shows everything. Searching
  "admin" finds all current content; any other name correctly finds
  nothing until multi-user accounts exist. SFW mode filters image results
  and hides NSFW portraits, as everywhere else. Chats will carry the same
  owner field and join this search when chat is built.
- **Bundle owner.** The portable character manifest gains an optional
  top-level `owner` field. Export writes the character's owner; import
  preserves it (portrait/reference images inherit it and are assigned to
  her), defaulting to admin for older bundles without one. Format version
  stays 1 — the field is optional and older readers ignore it.
- **Selected-character actions.** Clicking a character card (or Select)
  highlights her and shows an action bar at the top of the Characters
  left section: **Edit [name]** (jumps to Edit → Character preloaded),
  **Generate assets for [name]** (jumps to Generate preloaded, identity
  reference set when available), View her images, Export, Delete.
- **Gallery multi-select → add to character.** Every gallery image has a
  checkbox (below the star, clear of the SFW/NSFW pill). Tick images,
  pick a character in the bar above the gallery (loaded character
  preselected), and **Add selected to character** assigns them
  (`character_id`/`character_name` metadata; the character's image count
  is derived from the gallery, never dual-written). Character cards show
  owner + assigned image count, and **Images** / View her images filters
  the gallery to just her assigned images with a clear-filter chip.
  Assignment is metadata only — ratings and SFW visibility are unchanged.

## Version 0.18.0 section layout rework (Characters / Generate / Edit / Upload / Admin)
- The right side now swaps per section instead of always showing the gallery.
  **Characters**: right side is a grid of character cards (portrait or
  SFW-hidden placeholder, name, age, identity/LoRA state, personality
  snippet) with Select / Edit / Export / Delete quick actions — no gallery.
  Left side holds create-new-character (name/age/personality/backstory/
  likes/dislikes, New / Save as new) and upload of a whole character
  package (.character.zip import).
- **Create is renamed Generate** and is purely for making new images:
  name/age, Generate, presets, face spec, identity, scene/negative, toggles,
  format/resolution, candidates, auto-refine, prompt preview, plus a banner
  showing who you're generating as. Personality/backstory/likes/dislikes and
  Save-as-new moved to Characters.
- **Edit** gains Image | Character sub-tabs. Image: gallery on the right,
  blend panel + guidance on the left (Refine/Detail/Upscale stay on gallery
  images). Character: character cards on the right (Select/Edit loads her),
  name/age/personality/backstory/likes/dislikes + Update + knowledge files
  on the left. Fields duplicated across Characters/Generate/Edit stay
  live-synced.
- **Upload** is now solely image uploading/blending: image import + rating
  and the blend panel. Character-package import moved to Characters;
  knowledge files live in Edit → Character. Entering Upload defaults the
  gallery to the Uploads tab, and a fresh import lands there too.
- **Admin** gains a disabled placeholder search bar at the top —
  "Search username / user ID (planned — arrives with multi-user)" — as a
  reminder of the planned feature. Future-proofing: characters, images, and
  (later) chats will carry an owner/user_id field so Admin can search by
  username/user ID once the studio opens to others. Not implemented yet;
  single-user until that feature is chosen.

## Version 0.17.2 Uploads and Blended gallery tabs
- Gallery gains two more tabs, each 96 per page with counts, SFW-filtered
  like every other tab: **Uploads** = images brought in from elsewhere
  (image imports, plus portrait/reference images restored when a character
  bundle is imported — those are imports too, so they are included), and
  **Blended** = images generated from two identity references
  (Blend A + Blend B). Both are live views over the same gallery data;
  nothing is moved or deleted, and uploaded/blended images still also
  appear in Gallery/Archive by age.

## Version 0.17.1 stuck-page fix
- v0.17.0 shipped a page that loaded dead: tabs unclickable, badge stuck on
  "v…", empty panels. Cause: the script called setSection() before the `$`
  helper was defined (const temporal dead zone), throwing an error that
  killed the whole script. Fixed by defining helpers first.
- Init is now isolated step-by-step so one failure can't kill the page;
  dashboard state fetch has a timeout + retry; if the page and the running
  dashboard versions differ (update applied, dashboard not restarted) a red
  banner explains the fix (close the black window, run start_prototype.bat,
  refresh). Engine-off is shown clearly and the studio stays usable.
- If a page is ever stuck like that: close the dashboard's black window,
  double-click start_prototype.bat, refresh. If still stuck, extract the
  update zip over the prototype folder manually (keep your data/ folder and
  config.json), then start_prototype.bat and refresh.

## Version 0.17.0 five-section layout (Characters / Create / Edit / Upload / Admin)
- Top-left nav tabs split the old single long panel; only the active section's
  fields show, gallery stays visible on the right in every section, and the
  status line + SFW switch + engine state + version badge stay in the header.
- Characters: library cards (Load / Export / Delete), loaded banner, Import
  character bundle. Create: name/age, Generate, personality/backstory/
  likes/dislikes, Save as new / New character, face spec, presets, identity
  reference + strength, scene/negative, toggles, format/resolution, prompt
  preview. Edit: loaded character's name/age + personality fields (synced
  with Create), Update loaded character, knowledge files, blend panel.
  Upload: image import, character bundle import, knowledge files and blend
  panel duplicated (same state as Edit). Admin: engine Launch/Stop/Restart,
  Update UI / restart dashboard, Update zip picker, version, SFW switch + PIN
  note. Loading a character jumps to Create; picking both blend images jumps
  to Edit. Nothing was removed — every control moved or was duplicated.
- Gallery Modified tab gains All modified / Auto / Manual sub-tabs with
  counts. Auto = auto-refine passes (flagged `auto_refine` in metadata from
  v0.17.0 on); Manual = Refine/Detail/Upscale you clicked. Refined images
  from before v0.17.0 have no flag, so they count as Manual.
- SFW/NSFW is now a toggle pill on each image's top-right corner (👁 SFW /
  🙈 NSFW) showing the current flag; click to flip it. The star favorite
  moved to the top-left corner. The old Flag SFW/Flag NSFW button is gone.

## Version 0.16.1 minimum age 21+
- Minimum character age lowered from 25 to 21 everywhere: character
  create/update validation, bundle export refusal, bundle import manifest
  validation, the Age appearance field (label and minimum), and the
  blocked-term message. Maximum stays 120. Age-ambiguous/minor terms remain
  blocked in both modes, exactly as before.

## Version 0.16.0 portable character export/import bundle
- Export button on each character card downloads `<name>.character.zip`; Import character
  in the character panel brings a bundle back in as a NEW character (never overwrites),
  restoring details, portrait, identity reference, and knowledge files, then loads her.
- In SFW mode, exporting a character whose portrait/reference is NSFW-flagged is refused
  with a plain message (switch to adult mode with the PIN first), server-enforced.

### Portable character format v1 (open spec)
A `.character.zip` contains:
- `manifest.json`: `{format: "portable-character", format_version: 1, exported_at,
  character: {name, age, presets, face_spec, personality, backstory, likes, dislikes,
  lora_filename, lora_trigger}, portrait: {file, rating} | null,
  reference: {file, rating} | null, knowledge: [filenames]}`.
  Ratings are `sfw` or `nsfw`. Age must be 21 or older (fictional adults only).
- `portrait.<ext>` / `reference.<ext>`: optional PNG/JPG/WebP images named in the manifest.
- `knowledge/<files>`: optional .txt/.md/.csv/.json knowledge files.
Import validation: readable zip, manifest present with matching format and supported
format_version, age 21+, same text caps as character creation, zip-slip paths rejected,
200 MB total uncompressed cap, 25 MB per image, 20 MB per knowledge file, image magic
bytes checked, knowledge extensions restricted. Other services/apps can implement this
format to load the same character.

## Version 0.15.0 knowledge files + image import + two-reference blend
- Knowledge files per character: attach .txt/.md/.csv/.json files (up to 20 MB each) to the loaded character; stored under `data/knowledge/<character_id>/`, preserved across updates, listed with size/character count, searchable with snippets, deletable. No embeddings yet — stored as plain text ready for chat retrieval. PDF support comes later. Deleting a character removes her knowledge files too.
- Import image: bring a PNG/JPG/WebP generated elsewhere into the gallery (magic-byte validated, 25 MB cap), flagged SFW or NSFW (defaults to current mode). Imported images work with Favorite, Use this person, Set as character portrait, Blend, Refine, Detail, Upscale, and SFW filtering.
- Two-reference blend: pick Blend A and Blend B in the gallery, set each strength (default 60%/60%), Generate blend chains two IPAdapter PLUS FACE references into one new person using the current scene/presets. NSFW-flagged references are blocked in SFW mode. Requires the identity add-on, same as Use this person.

## Version 0.14.0 character library
- Save named characters (name, age 21+, presets, face spec, personality/traits, backstory/lore, likes/dislikes, default portrait, identity reference) in `data/characters.json`; preserved across updates because the updater never touches `data/`.
- Character library panel: Load (restores + locks presets/face spec, sets identity reference), Save as new character, Update loaded character, New character, Delete with confirm. Loaded character name is shown in a banner.
- Gallery images get a "Set as character portrait" button while a character is loaded; it sets both default portrait and identity reference.
- SFW mode hides NSFW-flagged portraits/references in the library (server-side, same as gallery). LoRA filename/trigger-word fields are stored as placeholders for the future trained-character workflow.

## Version 0.13.0 favorites, lightbox, Favorites/Modified tabs
- Star button on every image toggles favorite (saved in gallery metadata).
- Clicking an image opens an in-window lightbox at full detail with Prev/Next, arrow keys, Esc/click-outside to close, and a Favorite toggle. No new tab needed.
- Favorites tab: starred images from any tab, 96 per page. Modified tab: outputs of Upscale/Refine/Detail, 96 per page. SFW filtering applies to all tabs.

## Version 0.12.1 gender / cup size / cock size presets
- Gender preset: Female (default), Male, Trans, Intersex; can be set to Random like other presets. Prompt wording follows the choice.
- Cup size preset (Flat, A-G) replaces Breast size, shown for non-males. Cock size preset (Small/Average/Large/XL) shown for all but females; omitted from prompts in SFW mode.
- Old saved characters default to Female; obsolete breastSize preset is dropped on restore.

## Version 0.12.0 Gallery / Originals / Archive tabs
- Gallery tab (default): newest 48 finished images.
- Originals tab: pre-refine originals from auto-refine (including older refined-from images), 96 per page with pager.
- Archive tab: finished images beyond the newest 48, 96 per page. Nothing is deleted; tabs are views over the same gallery data. SFW filtering applies to all tabs.

## Version 0.11.0 face/hand detailer
- "Detail face + hands" button on every gallery image: Impact Pack FaceDetailer chained twice (face detector at 40% denoise for eyes/teeth, then hand detector at 45%), guide size 768, original untouched.
- Requires ComfyUI-Impact-Pack + ComfyUI-Impact-Subpack in custom_nodes, plus face_yolov8m.pt and hand_yolov8s.pt in models/ultralytics/bbox, then engine restart. Engine panel shows "Detailer: ready / not loaded yet".

## Version 0.10.0 detailed photos toggle + auto-refine
- "More detailed photos (eyes, teeth, hands)" checkbox, on by default: adds realistic eyes/teeth/hands wording to the prompt and glitch negatives (crossed eyes, fused teeth, extra fingers, etc.).
- Auto-refine passes dropdown (None / 1 light / 2 light, default 1): runs the 25% second pass automatically after each generated image. Each pass roughly doubles per-image time.
- Targeted heavy repair of just eyes/teeth/hands needs region detection (Impact Pack face/hand detailer add-on), not included yet.

## Version 0.9.0 refine second pass, percentage strength, bigger batches
- Every gallery image gets Refine light 25% and Refine strong 45% buttons: a second-pass img2img re-render at low denoise with the image's original prompt, repairing artifacts/hands/skin/texture while keeping composition and identity. No new model files needed (uses the same Lustify checkpoint). The refined copy is a new gallery item; original untouched. Best quality workflow: generate at Native/Large -> refine -> upscale the refined copy. Refining an already-upscaled huge image can run out of VRAM; refine first, then upscale.
- Identity strength slider now reads as a percentage (80% default, 30-120%).
- Candidates dropdown now offers 1, 2, 4, 6, 8, 10, 12. They queue sequentially, so larger batches just take longer.

## Version 0.8.2 Generate button at top
- The Generate button and status line moved to the top of the left panel, directly under the name/age fields, so no scrolling is needed to render. Everything else unchanged.

## Version 0.8.1 upscaler detection fix
- Fixes upscale_model_status() for newer ComfyUI versions, which report combo options as ["COMBO", {"options": [...]}] instead of a plain list. The v0.8.0 check only understood the old shape, so it falsely reported 4x-UltraSharp.pth as missing even when correctly installed. The check now searches the whole node spec for the filename.

## Version 0.8.0 AI upscaling
- Every gallery image gets Upscale 2x and Upscale 4x buttons. Requires one model file: 4x-UltraSharp.pth (about 67 MB) in ComfyUI/models/upscale_models, then Restart engine. The model natively upscales 4x; 2x downscales that result by half with a lanczos filter to keep the added detail. The upscaled copy is saved as a new gallery item (original untouched), copying character/setting/rating metadata, with caption noting factor, model, new dimensions, and time. Recommended workflow: generate at Native/Large where SDXL is happiest, then upscale keepers instead of generating directly at XL/4K (which warps scene scale).
- Also in 0.8.0: "Update UI / restart dashboard" button beside Restart engine. After installing an update zip, click it: the dashboard's black window closes, start_prototype.bat relaunches automatically, and the page reloads itself when the new dashboard answers, so the version badge shows the new version with no manual window/folder steps. ComfyUI keeps running. (Also fixes a bug where /api/state could error and leave the badge on "v…".)

## Version 0.7.2 direct eye contact by default
- New checkbox (on by default): "Face the camera with direct eye contact by default". Unless the scene specifies a gaze/pose direction (looking away/down, profile, eyes closed, over her shoulder, etc.), the prompt adds "face turned toward the camera, looking directly at the camera, direct eye contact" — ideal for a new persona's first image so Use this person gets a clear frontal reference. Scene wording always wins; uncheck for candid shots. The prompt preview shows exactly what will be sent.

## Version 0.7.1 caption resolution + generation time
- Gallery captions now show dimensions and megapixels (e.g. 832x1216 · 1.0 MP) and, for new generations, how long processing took (e.g. took 1m 23s). Older images get dimensions read from their PNG files; their generation time was not recorded, so none is shown.
- Version badge now retries the state check a few times on load instead of staying on v… if the first request hiccups.

## Version 0.7.0 format and resolution presets
- Format dropdown: Portrait 2:3, Portrait 3:4, Square 1:1, Landscape 3:2, Wide 16:9, Tall 9:16.
- Resolution dropdown: Native SDXL (~1 MP), Large/1080p class (~2 MP; Wide is exactly 1920x1080, Tall 1080x1920), XL/1440p class (~3.7 MP; Wide exactly 2560x1440), and 4K experimental (~8 MP; Wide exactly 3840x2160). Dimensions and megapixels are shown before generating; placeholders match the chosen aspect; gallery captions record dimensions.
- Larger tiers are direct generation tests: slower, more VRAM, and SDXL can degrade anatomy/composition above its native ~1 MP training sizes. For final quality, generating native and AI-upscaling is usually better than direct 4K.

## Version 0.6.1 IPAdapter node-name fix
- The identity workflow and status check used the Python class name IPAdapterSimple, but ComfyUI registers that node as "IPAdapter". Fixed both, so the status line can report ready and Use this person generations validate.

## Version 0.6.0 engine Launch / Stop / Restart buttons
- The dashboard now has an Image engine (ComfyUI) panel above Generate with live status (running / starting / stopped, plus identity add-on readiness), Launch engine (starts ComfyUI low-VRAM in its own visible console window, like start_comfyui_lowvram.bat), Stop engine (ends the ComfyUI process tree and closes its window; asks for confirmation first), and Restart engine (stop then launch, handy after installing add-ons). The dashboard itself stays open; stopping the engine interrupts any generation in progress. If ComfyUI was started manually, Stop verifies the process on port 8188 really is ComfyUI before ending it, and refuses to kill anything it cannot verify.

## Version 0.5.2 identity add-on status check
- The status line now reports "Identity add-on: ready" or "not loaded yet" by asking ComfyUI whether the IPAdapter nodes are loaded, so you can confirm the install worked (after restarting ComfyUI and refreshing) before generating. "Use this person" also checks first and explains plainly instead of failing mid-generation.

## Version 0.5.1 clearer identity error
- If ComfyUI rejects an identity-reference generation because IPAdapter nodes are missing, the dashboard now says so plainly instead of a generic cannot-reach/HTTP 400 message.

## Version 0.5.0 generation progress placeholders
- Clicking Generate immediately shows one temporary placeholder card per candidate (1, 2, or 4) at the top of the gallery, with a spinner, live percentage/bar from ComfyUI's sampler progress (step x of 28), phase text, and elapsed time. Queued candidates show as waiting; each card flips to the finished image as it completes, then clears after a few seconds since the gallery below holds the permanent copy.

## Version 0.4.2 version badge
- The current prototype version is shown in the upper-right header, immediately to the left of the Update button.
- Each gallery image shows an SFW/NSFW flag and a Flag SFW / Flag NSFW button. New images start with the mode they were generated in; re-flagging is saved in gallery metadata. SFW mode shows only images flagged SFW (server-enforced, including direct image URLs).

## Version 0.4.1 person/setting buttons
- Gallery buttons are now "Use this person" (copies that specific model/person: saved identity metadata plus pixel reference, leaving current scene unchanged) and "Use this setting" (copies only that image's environment/scene/outfit/action text into the scene box, leaving current person/reference unchanged).
- New generations save the scene separately in metadata; older images are handled by extracting the scene portion from their saved prompt where possible.

## Version 0.4.0 identity reference
- Every gallery image has "Use as identity" and "Restore settings". Use as identity restores that image's saved character/preset metadata, locks it, and sends the actual previous image to ComfyUI as an IPAdapter PLUS FACE reference for new scenes. Identity strength defaults to 0.80.
- Requires ComfyUI_IPAdapter_plus custom nodes plus, in ComfyUI/models: clip_vision/CLIP-ViT-H-14-laion2B-s32B-b79K.safetensors and ipadapter/ip-adapter-plus-face_sdxl_vit-h.safetensors. Without those, generation without a reference still works; generation with a reference will error in ComfyUI.
- Adult-mode reference images cannot be used while SFW mode is on.

## Version 0.3.0 presets and updates
- Body/feature preset dropdowns: skin tone (7), ethnicity/type including elf/alien/demon, hair style, hair color, eye color, body type, breast size, and booty size. Each can stay on Random or be set specifically for testing. Randomize presets rerolls only the Random ones; Lock also locks presets.
- Update button (top of page): choose a prototype update zip. It backs up current app files under data/backups/, preserves config.json (including PIN/checkpoint) and the gallery, and only replaces app/UI/launcher/README files. After installing, close the dashboard console window, run start_prototype.bat again, and refresh.
