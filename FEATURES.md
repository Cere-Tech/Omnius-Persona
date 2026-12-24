# Omnius Persona — features, in plain English

**Omnius Persona** is the name of this tool (formerly Omnius
Studio, renamed v0.20.4 — "Studio" said image tool; "Persona" says
what it is: characters with faces, bodies, voices, memory, and
presence. The character is the product).

> **Living document — how to maintain it.** The body of this file
> always describes the **most current** version of the tool: when a
> feature changes, rewrite its section in place at the top/body so a
> new reader sees today's truth first, never a stack of outdated
> notes. Separately, the **Change log at the very end** records, for
> each version, **what changed, how it works, why it was made (when
> applicable), and when** — so anyone can see the progress made in
> each release. Every significant change updates both: current info
> up top, a new dated entry at the **top of the change log**
> (newest first, oldest last), and the version/date stamp
> below. This file is the basis for release notes and public
> documentation (GitHub and elsewhere); keep it accurate and honest,
> limitations included.
>
> **Version described: 0.21.4**
> **Release-file rule:** every release zip filename carries its
> version — `omnius-persona-v<version>.zip` (formerly
> `omnius-studio-v<version>.zip`; the updater accepts both names, and
> manual update zips are recognized by the version inside them) — so downloads from different days can always
> be told apart.
> **Last updated: 2026-12-23** (documentation audit; version described unchanged)

## License

Omnius Persona is **MIT-licensed** (copyright CereTech, 2026; see the
`LICENSE` file): use it, modify it, share it, even sell it — just keep
the copyright notice. Chris chose MIT on 2026-12-19 over Apache 2.0,
copyleft (GPL/AGPL), MPL, and source-available options because maximum
freedom and frictionless adoption fit the project's unbreakable
open-source commitment and its goal of becoming a standard others build
on. Note the license covers Persona's code and docs; AI models you
plug into it keep their own licenses.

## The idea in one paragraph

This is a private persona studio for creating fictional adult characters (always
21 or older, never based on real people) and generating photorealistic
images of them on your own computer. Unlike subscription websites where
your characters live on someone else's server and disappear if you stop
paying, here **you own everything**: the character, her photos, her
personality notes, and her knowledge files all sit in a folder on your
machine, and any character can be exported as a single portable package
file you can back up, move, or share. The studio is deliberately
*model-agnostic*: the image-making engine is a separate program
(ComfyUI) running a community image model, so when a better model comes
along you swap the engine, not your characters. Your characters outlive
every model.

## The screen at a glance

The header shows the Persona logo — the Omnius family mark (gold
hypercube frame and blazing red eye, constant across every Omnius
project, with Persona's half-mask glyph in gold; rolled in
2026-12-22) left of the name; the same mark is the browser
favicon at every size. In SFW mode the header, tab title, footer,
and logo alt text all read simply "Persona". Eight tabs across the top left: **Characters**, **Chat**, **Generate**,
**Gallery**, **Sculpt**, **Edit**, **Upload**, and **Admin**. Generate
makes images (progress on the right); Gallery is the separate asset
library where keepers are curated into per-character bundles. Controls live on the left; the big area on
the right shows whatever that tab works with (character cards, the
image gallery, or account results). The header always shows the engine
status, the current version, a **Local Enabled / Remote Enabled**
button that flips the image engine between your own machine and a
rented box, and the SFW/adult switch (see below), so those are reachable
from anywhere. A status line tells you in plain
words what is happening or what went wrong. A small footer under
every tab carries the shiny official bits: **© 2026 CereTech ·
Omnius Persona**, the **MIT License**, and links to the Omnius
**Terms of Service** and **Privacy Policy**
(cere-tech.github.io/Omnius-Legal) and the GitHub repo, plus a
Discord community note (invite coming soon — no public invite link
yet, so it is plain text, not a dead link). In SFW mode the footer
stays discreet: it reads just "© 2026 CereTech · Persona" and the
Discord note hides, while the legal links remain.

---

## Core concepts (used everywhere)

### The SFW switch and PIN

**What it is:** one switch that flips the whole studio between adult
mode and safe-for-work mode. Press the button in the header, **Alt+S**,
or the backtick key (`` ` ``) to go SFW instantly.

**What it's for:** someone walks in, or you want to show a friend the
studio, without adult imagery on screen.

**How it works:** this is not just hiding pictures in the page — the
studio's own server enforces it. In SFW mode, adult-flagged images
vanish from every gallery tab, search result, and character card; even
typing an adult image's direct address returns "not allowed." New
images generated in SFW mode are forced fully-clothed, explicit words
are blocked, and adult images can't be used as references, exported, or
copied to the keeper folder. Switching *back* to adult mode requires a
PIN. The default PIN is not published in these docs — it ships in a
private `SECURITY-PIN.txt` file inside the download; change it
immediately (it's stored as `adult_pin` in `config.json`). If your
copy predates that file, your current PIN is the `adult_pin` value
in your own `config.json` — change it immediately either way.
Separately, in **both** modes, anything suggesting a minor or an
age-ambiguous character is blocked outright. Characters are fictional
adults, 21+, full stop.

Every image also carries its own **SFW/NSFW flag** (the eye pill in its
top-right corner; click to flip). New images are flagged with the mode
they were made in. The flag is what SFW mode filters on, so flagging
honestly is what makes the switch trustworthy.

### Identity — keeping the same person across images

**What it is:** the hardest problem in character image generation:
making image #50 recognizably the *same person* as image #1.

**How it works here, in layers:**

1. **Written description (face spec + presets).** Each character has a
   detailed written description — face shape, eyes, nose, lips, a
   distinctive trait (a scar, a tooth gap, a crooked smile), hair, skin,
   body type, and more. **Reroll** shuffles it until a face feels
   distinct; **Lock** freezes it. This fights the "every new character
   has the same face" problem, but a description alone drifts — the
   model re-interprets it a little differently each time.
2. **Pixel reference ("Use this person").** Pick a photo you like and
   the studio shows that actual image to the model as a reference
   (using an add-on called IPAdapter). This is much stronger than words
   alone. A **strength slider** (shown as a percentage) controls how
   hard it holds on: **70–85% is the quality sweet spot**; 90–100%
   matches harder but looks softer and sometimes *less* like her,
   because the reference is a compressed summary of a face, not the
   face itself. That trade-off is real and worth knowing.
3. **Face-crop reference (on by default).** Only the head-and-shoulders
   region of your reference photo is shown to the model. Feeding it a
   full-body photo drags the whole pose and composition into every new
   scene — the classic symptom is hands, hats, or hair constantly
   covering her face. Cropping fixes most of that. Turn it off only for
   already-tight face close-ups.
4. **Blending** (see Upload/Edit): two reference photos at once, mixed
   at strengths you choose, to create someone new who is neither.

**Honest limitation:** identity here is good, not perfect. Faces drift
some, especially at full-body distance where the face is few pixels.
The long-term answer is a small per-character training file (a "LoRA")
made on a bigger rented machine; the character record already has
fields reserved for it. Until then: best frontal reference photo,
waist-up framing, 70–85% strength, and the Detail pass (below).

### Quality modes — trading speed for polish

**What it is:** a **Quality** selector in Generate: **Standard**,
**High**, or **Max**.

**How it works:** image models build a picture in steps, like a
photograph developing. More steps = more chances to settle anatomy,
skin, and texture before committing. Standard (28 steps) is the
everyday recipe. High (40 steps) takes about 1.4× as long. Max
(50 steps) takes about 1.8× and automatically adds a **Detail
face + hands** repair pass (below) when that add-on is installed. The
choice is remembered between sessions and applies to batches, blends,
and Continuous mode too.

**Honest ranking of what actually improves images**, learned the hard
way: (1) the auto-refine and Detail second passes change the image
most; (2) more steps polish what's there; (3) resolution — generating
at **Large (~2 megapixels)** is the sweet spot. Generating directly at
XL or 4K often *warps* anatomy and backgrounds despite more pixels,
because the model was trained around 1 megapixel. The winning recipe
is: generate Large → refine → upscale the keepers.

**The anatomy lottery:** even on Max, hands and limbs occasionally come
out wrong — extra arms, fused fingers, a hand growing from a chest.
Quality settings and built-in "anatomy guard" wording cut the rate a
lot; nothing on this class of model eliminates it. The intended
workflow is to generate plenty, delete the mutants (multi-select
delete), and keep the stunners (keeper folder). Newer model families
on bigger hardware are much better at this, which is what the
Local/Remote switch (below) is for.

### Second passes: Refine, Detail, Upscale

Every gallery image can be improved after the fact. Each pass creates a
**new** image; the original is never touched.

- **Refine (light 25% / strong 45%)** — re-renders the whole image
  gently, repairing artifacts, skin, and texture while keeping the
  composition and identity. Two strong refines in a row is a proven
  "keeper recipe." Too many passes eventually drift or over-smooth.
- **Auto-refine** — a setting (None / 1 light pass / 2 light passes)
  that runs refine automatically on every new image, including
  Continuous mode. Each pass roughly doubles per-image time and is
  worth it.
- **Detail face + hands** — a targeted repair: software finds the face
  and hands in the picture, zooms into each, re-renders just those
  regions (eyes, teeth, fingers), and blends them back. Needs a
  one-time add-on install; the status line says whether it's ready.
- **Upscale 2× / 4×** — AI-enlarges a finished image, inventing
  plausible detail. Upscale *after* refining; refining an already-huge
  image can run out of memory.

### Continuous generation

**What it is:** the **Candidates** dropdown (how many images to make)
goes 1, 2, 4, 6, 8, 10, 12 — and then **Continuous**.

**How it works:** Continuous makes one image at a time, forever, with
your current settings (quality, auto-refine, identity, pose variety —
everything), until you press the red **Stop** button or change the
dropdown. Each finished image lands in the gallery as it completes,
with a running counter and a status line showing what phase it's in
(generating, auto-refining, detailing, which pose). A blank seed means
a fresh random start each time; a pinned seed counts up by one. The
loop runs in the studio itself, so closing the browser tab doesn't
orphan it. Flipping the SFW switch mid-run applies from the next
image.

**Warning:** there is deliberately no count cap. On your own machine
that just means electricity; on a rented remote engine it also means
money until you stop it.

### The keeper folder

**What it is:** a folder on your hard drive (set in Admin, e.g.
`Documents\CharacterKeepers`) for your best images.

**How it works:** tick images in the gallery and press **Copy selected
to keeper folder**, or use **Copy to keepers** on one image. Files are
*copied* with readable names — originals stay in the gallery. Point
the folder somewhere backed up (a synced folder, a second drive) and
your stunners survive anything that happens to the studio or the
machine. SFW mode refuses to copy adult-flagged images.

### Character packages — portable, ownable characters

**What it is:** every character can be exported as one file,
`<name>.character.zip`, and imported back — here or, in principle, into
any other tool that speaks the format. The format is openly documented
(`docs/portable-character-format.md` in the repo) on purpose: the goal
is a standard, like MP3 for music, so your work is never hostage to one
website.

**What's inside:** a manifest (name, age, appearance presets, face
spec, personality, backstory, likes/dislikes, owner), her portrait and
identity reference photo (each labeled SFW or NSFW), and her knowledge
files. Importing always creates a **new** character — it never
overwrites an existing one — and validates everything first (age 21+,
file types, sizes, no sneaky paths inside the zip). In SFW mode,
exporting a character whose portrait is adult-flagged is refused.

**Current limitation:** a package carries one portrait/reference pair,
not her whole gallery. Carrying a small gallery set is a planned
format upgrade.

### Knowledge files

**What it is:** documents attached to a character — a guidebook, lore
notes, a songwriting manual, anything in text form (.txt, .md, .csv,
.json, up to 20 MB each).

**What it's for:** today, they're stored with her, searchable, and
travel inside her package. When chat arrives, they're how she'll know
things no settings field could hold: the studio will look up the
relevant passages per conversation instead of cramming everything into
one limited memory box. (PDF support is planned; convert to text for
now.)

### Owners, user search, and the account view

**What it is:** every character and image records an **owner**
(username + user ID). Right now there's one user — everything is owned
by `admin` — but the plumbing is real, not a mockup.

**How it works:** the **user search** at the top of Characters,
Generate, and Admin finds accounts, characters, and images by owner.
Results appear on the right with buttons to view the account, browse
its characters, or browse its images. In Admin, clicking an account
opens its **detail view**: counts, character list, recent images. This
is preparation for a future multi-user website — moderation lookup ("show
me everything this user made") and account management will grow from
here. Account editing is a disabled placeholder for now. SFW mode
filters all search results, as everywhere.

### Local / Remote engine

**What it is:** the image-making engine (ComfyUI + model) can run on
**this computer (Local)** or on a **rented bigger machine (Remote)**.
The **Local Enabled / Remote Enabled** button in the header (just left
of the SFW switch) flips between them from any tab, and the toggle in
Admin does the same — the two always agree. Switching *to* Remote asks
first, with a billing reminder: a rented box is billed for as long as
it runs, and switching back to Local does not stop it — only stopping
it at the provider does. Switching back to Local is immediate, no
questions asked. Characters, gallery, and every
button stay exactly the same — only the address jobs are sent to
changes. Finished images download back into your local gallery.

**What it's for:** a modest GPU (the defaults are tuned for the
6 GB VRAM class; see REQUIREMENTS.md) runs today's model well, but
newer, better model
families and video need 16–24 GB. Renting that by the hour for a
session — generate a batch, stop the box — is far cheaper than buying
it. Remote is also where instruction-based editing ("add a hat" in
words, no painting), character training files, and eventually video
will live.

**How it works, plainly:** rent the box, start the engine there, open
a private tunnel from your machine to it (the engine has no login of
its own, so it must never face the open internet), paste the tunnel
address into Admin, test the connection, flip to Remote. A **cost
ticker** shows elapsed time × your hourly rate as a reminder — by
itself it does not stop the box or the billing.
**JarvisLabs auto-pause** (Admin, just above the remote balance /
Usage & rates sections) closes
that gap for rented JarvisLabs GPUs: save your API key (stored only in
`config.json`, never shown again or logged) and machine ID, choose idle
minutes (default **10**), and tick the box. Persona watches generate /
chat / edit / Sculpt activity — including job *completion*, so a long
render is never followed by an instant pause — and when Remote is
selected, the idle time is exceeded, and no job is running, it pauses
the instance through the JarvisLabs API: compute billing stops, files
under `/home` persist, storage still bills a little. The header shows
a **Remote GPU paused — Resume** indicator and a toast confirms the
pause; **Resume** (header or Admin) wakes the box and polls until it
reports Running, saving the new machine ID if JarvisLabs changes it.
Manual **Pause GPU now** and **Check GPU status** buttons sit beside
it, and failures (bad key, wrong machine ID, network) are plain
messages with a 5-minute retry, never silent. Honest limits: waking
takes a minute or two and models reload; your SSH/https tunnel to
ComfyUI may need restarting after a resume; and auto-pause only knows
about activity inside Persona, so work done directly on the box does
not reset the idle timer.
The **remote balance tracker** in Admin goes one step further: type in
your current provider balance (and your storage cost per month, $7 by
default) and press **Set balance**, and the studio shows an **estimated
balance** counting down live — minus remote GPU usage since you set it,
minus storage, which accrues even in Local mode because parked models
keep costing a little. Under $5 it warns you; below $0 it warns louder.
It is an estimate only — the provider's balance is the truth — and
setting the balance again any time (after topping up, or to correct
drift) reconciles it.
The **Usage & rates** panel under it breaks that usage down by kind of
work — **Image generation, Video, Chat, Voice, 3D, Other / idle**, plus
custom categories you add — each with its own editable **$/hr rate**
(blank means "use the engine hourly rate"). Image jobs (generate,
refine, detail, upscale, edit region, blend, Continuous) bank their
remote time automatically as Image generation; remote time outside a
job banks as Other / idle, so every remote minute is counted exactly
once. Video/chat/voice/3D/custom time can be **logged by hand** in
minutes until those features bank their own. Each row shows time spent
(minutes/hours/days) and estimated past cost; the summary shows totals,
the blended $/hr so far, the estimated balance remaining, and a
**runway estimate** — how long the balance lasts at the current burn
rate (current category rate + storage). Changing a rate never reprices
history: past usage keeps the cost it was banked at. Removing a custom
category folds its past cost into Other / idle so the balance estimate
does not jump.
Launch/Stop buttons only work for Local, for the same reason. If the
remote box is down, generation says so plainly and the rest of the
studio keeps working.

**Honest limitation:** no remote box is included or pre-configured;
renting one (and confirming the provider's rules allow your use) is a
separate step. Local mode is complete and self-contained.

### Updates and backup

**Updates:** Admin → choose an update zip → **Update UI**. Release
zips are named with their version
(then `omnius-studio-v0.19.8.zip`, now `omnius-persona-v<version>.zip`) so a folder of downloads is
easy to tell apart — but the name itself does not matter to the
updater. Before installing, the studio reads the version inside the
zip and compares it with the one you are running: the next sequential
release installs straight away; the **same version**, an **older
version (a downgrade)**, or a **jump skipping versions** stops and
asks "are you sure that was the right file?" first, showing both
version numbers. Jumping ahead is allowed (one update installs
everything); a zip with no readable version is refused. The updater
only replaces program files, backs up what it replaced, and **never
touches your data or settings** (characters, gallery, PIN, keeper
folder, engine settings all survive). A red banner appears if the page
and the running studio ever disagree about the version, with the fix
in plain words. Never update mid-generation.

**GitHub updates (v0.19.8):** the studio also checks GitHub Releases
(default repository `Cere-Tech/Omnius-Persona`, changeable in Admin; old Omnius-Studio settings migrate automatically) on
startup and whenever you press **Check for updates**. If a newer
stable release exists, a yellow **<!>** appears beside the version in
the upper-right; hovering says which version, and clicking the version
jumps to Admin, where the release notes and a **Download & install**
button wait. The download's sha256 checksum is verified when the
release provides one, then it installs through the same safe updater
above (version-jump confirmation included). No update means "You're up
to date"; offline or no releases yet is a plain status message, never
an error blocking the studio. The optional **Automatically update to
stable versions** checkbox (off by default) installs stable releases
on its own — but only while the studio is idle, never during
generation or Continuous, and it then asks you to restart the
dashboard. Prereleases are never auto-installed.

**Backup:** your characters, gallery, and knowledge live in the
studio's `data\` folder plus `config.json` (which contains your PIN —
keep backups private). Copy those somewhere safe regularly, or use the
one-click backup script; the keeper folder (above) protects your best
images but is not a full backup. Character packages are also a backup:
export the ones you love.

---

## Tab by tab

### Characters

Your library. The right side is a grid of **character cards** —
portrait, name, age, whether she has an identity reference, a snippet
of personality — with quick actions. The **first card is always a
dashed "Upload character" card**: click it to import a character
package file. (The same import is the **Upload character** button on
the left.)

- **Load character** — the big button on every card, above
  Select/Edit. It makes her the active character (name, age, presets,
  face spec, personality, and identity reference restored) and jumps
  straight to Generate, where the banner confirms who you're
  generating as. The currently loaded character's button reads
  **Loaded ✓** and is disabled, so it's always obvious who is active
  and how to switch.
- **Select** a card to highlight her; an action bar appears top-left:
  **Edit** (jumps to Edit, preloaded), **Generate assets** (jumps to
  Generate, preloaded with her identity reference), **View her
  images**, **Export** (download her package), **Delete**.
- **Create new** on the left: name, age (21+), personality, backstory,
  likes, dislikes. Appearance comes later in Generate, or from a
  portrait you set.
- **User search** at the very top; results on the right with
  character/image links for browsing.
- Version number sits at the bottom of the left panel. No SFW button
  here — the header one is always visible.

### Generate

Where images are made. Purely about pictures; who she *is* lives in
Characters/Edit.

- **User search** at the top (moderation lookup), results on the right
  above the gallery.
- **Name / age** and a banner showing who you're generating as.
- **Generate button at the top** — no scrolling to render. Beside it,
  the status line and, during Continuous, the counter and Stop button.
- **Face spec** — the written face description, with **Reroll** (new
  random face), **Randomize presets**, and **Lock** (freeze face +
  presets so only the scene changes between images).
- **Presets** — dropdowns for gender (Female/Male/Trans/Intersex),
  skin tone, ethnicity/type (including elf/alien/demon), hair style
  and color, eye color, body type, cup size, cock size, booty size.
  Each can stay on **Random** or be pinned. Honest note: current
  models are trained mostly on women, so non-female characters are
  hit-or-miss and may need several tries — batches and Continuous
  make "several tries" cheap.
- **Identity reference + strength slider**, face-crop toggle (above).
- **Scene** — describe the picture in plain words. Weighted tags like
  `(thin_waist:1.3)` work if you know them (1.1–1.3 is the useful
  range); plain English works fine without. **Negative** — what to
  avoid. The **prompt preview** shows exactly what will be sent,
  including everything the toggles add. No surprises.
- **Pose lock (Generate):** None, standing A-pose, standing
  relaxed, sitting on a chair, sitting on the floor, kneeling,
  lying down, arms raised, walking, or a custom OpenPose skeleton
  image upload, with a strength slider (default 80%). Reuses the
  reference-set ControlNet wiring/model detection; applies to
  single images, Candidates, blend, and Continuous. Missing model
  → prompt-only generation plus a plain warning naming
  install_pose_lock.bat.
- **Wardrobe lock (Generate, saved per character):** preset
  outfits (charcoal yoga, casual jeans + tee, evening dress,
  business, cozy sweater, summer dress, athletic), custom locked
  outfit text, or None. The outfit is appended weighted
  (`(wearing …:1.35)`, same-outfit 1.25) with outfit-change
  negatives, shown in the prompt preview; evening/summer dress
  wording is SFW/adult aware. Optional wardrobe reference image
  (strength slider, default 55%) is torso-cropped and fed through
  IPAdapter PLUS style transfer — face-off as much as a crop
  allows — chained after any identity/blend reference. Preset,
  custom text, strength, and reference are saved on the character
  and restored on load. Honest limits: text lock biases strongly
  but details can still drift; a reference biases fabric, colors,
  and style rather than copying a garment exactly, and can drag
  pose/composition despite the crop; pose + identity + wardrobe
  reference together on 6 GB means more offloading and slower
  images. Adult-flagged wardrobe references are skipped in SFW
  mode with a plain warning.
- **Toggles:** direct eye contact by default (scene wording about
  gaze always wins — ideal for a first reference photo); more
  detailed photos (eyes/teeth/hands wording + glitch blockers, on by
  default); keep hands away from face; vary pose each image (rotates
  eight poses so batches don't fall into a rut).
- **Format** (portrait/square/landscape/wide/tall) and **resolution**
  (Native/Large/XL/4K, with exact dimensions shown — Large is the
  sweet spot, see Quality above).
- **Candidates** (1–12 or Continuous), **auto-refine passes**,
  **Quality** (Standard/High/Max), and an optional **seed** (the
  starting noise: same seed + same settings = same image; same seed +
  new scene = a related composition, not the same person).
- **Progress placeholders:** the moment you generate, placeholder
  cards appear in the gallery with live percentage, step count, phase,
  and elapsed timer, flipping to the finished image as each completes.
- Version at the very bottom of the left panel.

#### Gallery — the asset library (its own tab)

- **Row 1 tabs:** Gallery (newest 48 finished), Originals (grouped
  pass chains — one card per image with a badge like
  "3 passes grouped: original → auto-refine → detail"; the finished
  keeper lives in Gallery), Archive, Modified (Auto/Manual sub-tabs),
  Blended. **Row 2 tabs:** **LoRAs** (per-character training set),
  **Wardrobe**, **Hair**, **Settings**, **Poses**, **Faces**,
  ★ Favorites,
  Uploads. Asset bundles belong to the character picked on the left;
  tick images in any tab and Add selected to a bundle, or Remove from
  inside the bundle. Nothing is deleted by bundle add/remove, and SFW
  filtering applies everywhere.
- **Use this …:** Wardrobe sends the outfit to Generate's wardrobe
  reference lock; Hair biases the hairstyle (style transfer plus
  hairstyle wording when the asset carries a description); Settings
  biases the environment (and copies scene text when saved); Poses
  locks generation to the image's extracted OpenPose skeleton
  (**Extract skeleton** needs the ComfyUI controlnet_aux
  preprocessor on the engine — plain message if missing; built-in
  presets/custom skeletons still work); Faces biases facial
  expression (softer than pose lock). Locks stack:
  identity/LoRA + wardrobe + hair + setting + pose + face.
- **Default seed assets (v0.21.3):** eleven SFW starter references
  ship in `examples/default-assets/` — one fictional redhead across
  hairstyles, outfits, and settings (beach, forest, city, suburb,
  ballroom, club, cafe, library, winter, garden party, mansion
  patio dance). Each image joins the Hair, Wardrobe, and Settings
  bundles at once, so all three locks work out of the box. Fresh
  installs seed them onto Maia automatically; existing libraries
  are never touched on update — **Admin -> Import default assets**
  adds them to a chosen character, idempotently (matched by slug,
  never duplicated). Provenance: generated by the project owner on
  NightCafe (p-image-2) from text-only prompts, no input images, no
  real person; NightCafe's terms transfer IP in delivered artwork
  to the creator for personal or commercial use. Full note,
  caveats included, in `examples/default-assets/PROVENANCE.md`.
- **Provenance IDs (v0.21.3, disclosed):** every image Persona
  generates (generation, refine, detail, upscale, region edit) is
  stamped with an anonymized ID — `omnius-prov-v1-<32 hex>`, a
  one-way HMAC hash of this install + timestamp keyed by a secret
  salt that lives only in `config.json` (never shown in the UI,
  never exported in bundles or update zips). The ID is embedded in
  the file metadata (PNG text chunk; JPEG comment segment) and
  recorded in a local sidecar, `data/provenance.jsonl`. Self-hosted
  Persona has no backend and phones home to no one: the mapping
  never leaves this computer, and **Admin -> Provenance** resolves
  an ID against the local record only. Why: "Your ownership covers
  good behavior and bad behavior, act accordingly" (Chris,
  2026-12-22) — portability and ownership, not a shield for illegal
  use; if authorities ask, this install can resolve its own IDs.
  Honest limits: metadata can be stripped (screenshot, re-encode,
  scrubber); a robust invisible watermark that survives re-encoding
  is not feasible in stdlib Python and is not faked here — it is a
  design note for the hosted front-end, where a real watermarking
  model can run server-side.
- **Character LoRA:** the LoRAs tab is her training set (count +
  variety guidance; 5 can start, 10–15 varied images train better).
  **Train LoRA** is Remote-only — Persona packages images, captions,
  and config for the rented box and marks the job queued; run the
  trainer there (ai-toolkit/kohya), then **Upload LoRA .safetensors**
  and it becomes her next version. Versions/status/trigger/model
  family are stored per character, one active version, and travel in
  her bundle under `lora/` with asset images under `assets/<kind>/`.
  In Generate, **Use character LoRA** + strength applies the active
  version (trigger word added); ComfyUI must see the same filename in
  its `models/loras` folder. Same LoRA in SFW and adult mode is the
  same person — no model swapping, no identity seam.
- **General mode:** the **General mode** checkbox directly under the
  scene/prompt field turns Generate into a free prompt — cars,
  robots, cats, anything. No character description, identity, LoRA,
  wardrobe, or face reference is forced; pose lock and a Settings
  reference still work if picked; SFW/adult rules still apply.
  Results land in Gallery unassigned and can be assigned later.
  Uncheck for Character mode, unchanged.
- **Duplicates fixed:** refine/detail/upscale/edit passes no longer
  inherit the source image's "original"/favorite/imported flags
  (that inheritance put the polished pass in Originals beside its own
  source — the same picture twice). Exact duplicate records merge on
  load (files never deleted), content hashes are recorded, filenames
  are unique, and auto-pass intermediates group under their keeper.
- **Each image:** star to favorite (top-left), SFW/NSFW pill
  (top-right), click for a full-size lightbox with arrow-key browsing,
  and a caption with dimensions, generation time, seed, and how it was
  made.
- **Per-image buttons:** Use this person (identity + settings, scene
  unchanged), Use this setting (scene only, person unchanged) — mix a
  person from one image with a place from another — Refine, Detail,
  Upscale, Edit region, Copy to keepers, Set as character portrait,
  Blend A / Blend B.
- **Multi-select:** tick checkboxes (selection survives tab/page
  changes), then **Add selected to character**, **Copy selected to
  keeper folder**, or **Delete selected** (with a confirm count;
  character portraits/references are protected and skipped, never
  silently deleted).

### Edit

Two sub-tabs:

- **Edit → Image:** the gallery on the right, blend panel and guidance
  on the left. Per-image repair buttons (Refine/Detail/Upscale) live
  on the images themselves. **Edit region** opens a paint editor:
  paint where the change goes, describe only the addition ("red
  baseball cap"), set the change amount (75% default), generate. Only
  the painted area repaints. One region per pass works best — cap
  first, then the ball in her hand. This is paint-based editing;
  describe-it-in-words editing arrives with the remote engine.
- **Edit → Character:** character cards on the right; pick one and her
  name, age, personality, backstory, likes/dislikes, and **knowledge
  files** (attach, search, delete) are editable on the left.
- No user search or character list cluttering the left; version at the
  bottom.

### Upload

Bringing things in from outside:

- **Upload character package** (top, above blending) — import a
  `.character.zip`, same as in Characters.
- **Import image** — a PNG/JPG/WebP made elsewhere (another tool, an
  old favorite "collecting dust"), flagged SFW or NSFW. Imported
  images behave like native ones: favorite, identity reference,
  portrait, blend, refine, detail, upscale, edit region, SFW
  filtering. This is how a character born on another platform moves
  in.
- **Blend two references** — pick Blend A and Blend B from the
  gallery, set each strength (60%/60% default), generate someone new
  from the mix using the current scene and presets.
- Entering Upload shows the Uploads gallery tab, so imports land in
  view.

### Admin

The control room, kept out of the way of creating:

- **User search** at the top left; the right side is a clear account
  screen — results, then the **account detail view** when you click
  one (see Owners, above).
- **Image engine** first, right under user search: Local/Remote
  toggle, remote address + hourly rate + Save engine settings + Test
  connection + cost ticker, and Launch/Stop/Restart for the local
  engine, with live status including whether the identity and
  detailer add-ons are ready. Stopping the engine interrupts any
  generation in progress; the dashboard itself stays open.
- **Update UI / restart dashboard** directly below the engine
  controls, then the **Prototype update** button (zip picker) right
  under it — never pages down. Below those: **GitHub updates**, the
  **remote balance tracker**, and **Usage & rates**.
- **Keeper folder** setting.
- **Version** and the SFW switch with its PIN note.

---

## Maia, the example character

A fresh install starts with **Maia**, a fictional 28-year-old with four
SFW photos (cafe, forest, library, rainy city street), so Use this
person / Use this setting / blending can be tried immediately with
nothing at stake. She seeds once, only when no characters exist;
delete her and she stays deleted. Her package can be re-imported any
time. She is also the reference example for the portable format: if
you're building a tool that loads characters, Maia is your test file.

## What is *not* here yet (honest list)

- **No voice or video yet.** Text chat is built (see Chat tab and
  Stage 3 of the companion pipeline); voice style generation is
  future, and video presence is designed for the rented-GPU phase.
- **No accounts or website.** Owner search and the account view are
  plumbing for it; today it's a single-user studio on your machine.
  A public version additionally needs age assurance, moderation, and
  payment handling that a private tool doesn't.
- **Identity is strong, not perfect** (see Identity). Per-character
  training files on a rented machine are the planned top rung.
- **Anatomy is a lottery** on local models (see Quality). Generate
  plenty, delete mutants, keep stunners.
- **Packages carry one portrait**, not a gallery (planned upgrade).
- **Knowledge files are text-only** for now (no PDF yet). Chat is
  built (bring your own model; demo echo until configured), and
  knowledge files ground it.
- **Remote needs a rented box you arrange**, including checking the
  provider's rules; nothing remote is pre-configured or billed by the
  studio. The rented generator must do SFW and NSFW in **one model**
  (no swapping — separate models broke identity). Adult-use
  permission in writing is pending from JarvisLabs as of 2026-12-23;
  SaladCloud has said yes in writing and is the fallback.
- **Model licences:** community checkpoints are typically
  private/non-commercial. Fine for a private studio; a paid public
  service would need models whose terms allow it.

## The commitments behind it

User-owned characters in an open portable format; model-agnostic
architecture so characters outlive models; quality that aims to be
better *on average*, not hit-or-miss; and an unbreakable commitment to
open source — including, if this is broadly adopted, investing in
hardware to train models from scratch and releasing them openly for
the community. See `VISION.md` in the repo.

Persona is one module of **Omnius**, whose cornerstones (stated
2026-12-23) are **modularity, interconnectivity, and flexibility**,
alongside ownership/portability ("you put in the work, you get to keep
your work"), open source wherever possible, public disclosure, forks
welcome ("Don't like the rails? Get the fork out"), designing the
whole platform first, rewarding good-faith and small actors, extra
fun strictly opt-in, no crypto (internal credits only), fair credit,
provenance IDs advertised openly, and measure twice, cut once. The
family — Persona (characters), Gather (social), Freeport (game
store), Beatstorm (music creation), Tephra (AI-DJ radio), SongSense
(music packets for AI), Maxivisor (identity/SSO/credits/messaging/
admin), Collab (secure backend-frontend go-between), Vessara
(character-body packets and video perception), and Legal (unified
plain-English Terms/Privacy) — is partly design-stage, and every
module must work standalone. A shared **Omnius Packet Protocol**
(common envelope, capability negotiation, shared timeline, scoped
tokens/grants, signed packets) is planned to interconnect them;
spec v0.1 is design-stage, not built. Omnius's public face is
**Ember Wilde**, an AI character, always clearly labeled AI and SFW
in public.

**Planned, not built:** a Community Characters registry — browse free
public characters from a GitHub-hosted manifest and one-click import
them (SFW assets only in public; your copy is yours once imported),
with reviewed publishing, attestation, and report/quarantine/
revocation. Design only for now; see the design overview in the repo.

## The companion pipeline — from first image to video call (roadmap)

This is the whole journey Persona is being built for, in order. You do
not have to do every stage, and you can stop at any stage with a
character who is already yours. Each stage adds one layer to the same
portable character package, so nothing is thrown away as she grows:
face first, then voice, then personality, then body, then presence.
Statuses are honest as of v0.21.4 (audited 2026-12-23): **Built** means it works in the app
today, **Design** means it is specified but not built, **Future** means
the direction is chosen and the pieces are being evaluated.

### Stage 1 — Generate an image you like — **Built**

- **Where:** Characters (create/load her) and Generate.
- **You do:** reroll the face identity spec until a face feels distinct,
  lock it, generate candidates, refine/detail/upscale the keepers, and
  set the best frontal image as her portrait/reference.
- **Inputs:** your description, presets, and taste. **Outputs:** a
  character record (fictional adult, 21+), a locked identity, and a
  portrait/reference image that later stages lock onto.
- **Package gains:** manifest, identity spec, portrait/reference.

### Stage 2 — Generate a voice style you like — **Future**

- **Where:** planned voice section on the character (design only today;
  no voice controls in the app yet).
- **You will do:** audition generated voice styles for her — age feel,
  warmth, accent, pace, energy — pick or blend one, and save a short
  reference clip plus its settings. Voice cloning/design candidates
  (Chatterbox/Kokoro/Qwen3-TTS class) are evaluated for license and
  local/remote fit before anything ships; her voice is her own
  fictional voice, never a real person's.
- **Inputs:** character description and your ear. **Outputs:** a voice
  reference clip and voice settings she speaks with everywhere.
- **Package gains:** voice reference + settings (presence layer).

### Stage 3 — Flesh out her personality by chatting — **Built**

- **Where:** Characters (personality, backstory, likes/dislikes,
  knowledge files) and Chat (Continue Chat / Start New Chat on her
  card; many conversations per character).
- **You do:** seed who she is, then talk with her. Chatting is where a
  description becomes a person: notice what rings true, adjust her
  personality/backstory/knowledge, and let conversations accumulate.
  Bring your own chat model (Ollama/LM Studio/any OpenAI-compatible
  endpoint, set in Admin); until one is configured, replies are a
  clearly labeled demo echo. Memory today is transcripts plus a
  rolling-summary field; model-written summaries and deeper memory
  layers are planned, and chat export inside bundles arrives with
  package v2.
- **Inputs:** personality seed, knowledge files, conversation.
  **Outputs:** a tested, edited personality and saved transcripts.
- **Package gains:** personality/backstory/likes/dislikes and
  knowledge today; memory/transcripts with package v2.

### Stage 4 — Sculpt reference set — **Built**

- **Where:** Sculpt tab, "Reference set for Humanoit fitting".
- **You do:** pick her, run the queued shots (front full-body A-pose,
  side profile, back, face front, face profile — editable
  instructions, progress, cancel), keep the set that stays her from
  every angle, and download the labeled zip. Always SFW, identity-
  locked to her portrait with face-crop, neutral background and even
  light, because these images are fitting inputs, not art.
- **Inputs:** her portrait/reference and identity spec. **Outputs:** a
  labeled reference set (gallery cards under your characters in
  Sculpt; click a set for its gallery, Exit to return).
- **Package gains:** reference set + manifest (planned bundle home:
  package v2 `model/references/`).

### Stage 5 — Humanoit rigged model — **Built (manual) + Design (recipe)**

- **Where:** Humanoit (humanoit.dev, linked from Sculpt) for the
  sculpt; Sculpt tab for GLB import and the built-in 3D viewer.
- **You do:** load the reference zip into Humanoit References →
  Photos, Auto Align body and face, hand-sculpt the likeness the
  sliders miss, groom hair, dress her, then export a rigged GLB
  (and keep the body/face state files). Import the GLB back into
  Sculpt to view her in 3D inside Persona.
- **Inputs:** Stage 4 reference set. **Outputs:** a rigged 3D model
  stored per character, plus the recipe ingredients (control values,
  measurements, hair/garment data, textures).
- **Package gains:** today the GLB lives with Persona under
  `data/models/<character>/`; package v2 (design) carries the recipe
  plus a clean-stack GLB and license manifest, stripping restricted
  publisher parts at export so the shared bundle stays freely
  tradeable and rebuilds the original locally on import (see Sculpt
  tab section for the full why).

### Stage 6 — 3D/video presence: video chatting — **Design**

- **Where:** planned call modes growing out of Chat (text → voice →
  video), same character and memory at every level.
- **You will do:** type or talk; she video-chats back face-to-face —
  speech recognition, her chat mind, her Stage 2 voice, and real-time
  portrait/3D animation lip-synced to the audio, streaming with
  under ~1 second to first response and barge-in interruptibility
  like a real call. The SFW switch governs the whole call
  server-side, and per-minute cost is shown transparently.
- **Inputs:** everything above — portrait, voice, personality,
  memory, 3D model/recipe. **Outputs:** presence: a companion you
  can see, hear, talk with, and walk around in 3D.
- **Package gains:** nothing new to invent — this stage *uses* the
  package. Real-time avatar engines today need Linux and a
  4090-class GPU, so video belongs to the rented-GPU phase; engine
  licenses are checked (some are private-use only) and the call
  layer stays model-agnostic so engines swap underneath.

**The package, stage by stage:** manifest + identity + portrait
(1) → + voice (2) → + personality/knowledge/memory (3) →
+ reference set (4) → + 3D recipe/clean model + license manifest
(5) → presence on any machine that can run the call layer (6).
You put in the work at each stage; you keep the work at every stage.

---

## Chat tab — talk with your characters

**What it is:** a **Chat** tab between Characters and Generate. Pick a
character and talk with her. Every character card also has **Continue
Chat** (opens your most recent conversation with her) and **Start New
Chat** buttons, right above Load character. Each character can have
**many conversations**; switch between them in the conversation
list on the left, rename them, or delete them. The Chat tab opens
on the character cards (right side) when no chat is active; once a
chat starts, the conversation moves to the wide right side for full
reading room, and **Exit chat** returns to the character cards
(nothing is deleted by exiting). Transcripts are saved
in `data/chats.json` on this computer and survive restarts and updates.
Exporting chats inside portable character bundles arrives with package
v2 — until then they live with Persona, so back up `data/` as usual.

**How she knows who she is:** each reply is built from the character's
personality, backstory, likes, and dislikes, plus relevant chunks of
her knowledge files (simple keyword retrieval for now — embeddings
later), the recent conversation, and a rolling-summary field per
conversation (a placeholder note for very long chats today; model-written
summaries come later). Characters are fictional adults, 21+, and are
instructed never to claim to be real people.

**The chat model (bring your own):** Persona talks to any
**OpenAI-compatible** endpoint you configure in **Admin** (Chat model settings, just
above the JarvisLabs auto-pause and remote balance / Usage & rates
sections) — base
URL, model name, and an API key only if your endpoint needs one
(stored in `config.json`, never shown again, never logged). Examples:
**Ollama** at `http://127.0.0.1:11434/v1`, **LM Studio** at
`http://127.0.0.1:1234/v1`, or a rented/remote server. Local endpoints
keep chat private and free; remote ones may cost per message at their
rates and your messages leave the machine — that trade is yours to
choose, and the settings say so plainly. **Until an endpoint is
configured, replies are a clearly labeled demo echo** so the whole flow
can be tried safely. A typing indicator shows while she answers
(streaming replies come later).

**SFW mode governs chat too, server-side:** the system prompt orders
safe-for-work replies, adult-mode conversations are hidden, explicit
messages are not sent, and any reply that slips through is held back.
Age-ambiguous/minor content is blocked in both modes, same as images.

**Why text first:** this is step one of the video-first chat vision —
text now, voice next, then real-time video presence (LocAvatar-class)
on rented hardware. Same character, same memory, escalating presence.

---

## Sculpt tab — 3D characters, and why there are two kinds

**What it is:** a **Sculpt** tab between Generate and Edit. Pick a
character, open **Humanoit** (humanoit.dev — free, open-source 3D
character editor in the browser: body/face sculpting, hair grooming,
garments, animation), export a rigged **.glb**, import it here. Models
are stored per character under `data/models/<character>/`, carry an
SFW/NSFW flag, and SFW mode hides adult-flagged models server-side
(list and file both). A built-in offline viewer (drag to orbit, scroll
to zoom — no downloads, works without internet) renders the model
**textured**: embedded skin/hair/clothing textures, normal and
roughness maps, emissive, vertex colors, alpha (hair cards),
double-sided materials, unlit materials, node transforms, rig bind
pose (CPU skinning) and morph weights. **Textured / Clay /
Wireframe** buttons switch shading, and a diagnostics panel under
the viewer lists in plain English what the file contains — meshes,
parts, triangles, materials, textures found embedded/external/
missing — naming anything missing or approximated instead of
showing blank shapes. Missing textures fall back to a distinct
color per material. Animation playback comes later. (The old
viewer shaded only flat base color; Humanoit materials carry a
white factor plus a texture, so skin rendered blank — fixed
v0.20.10.)

## Clean Model Pipeline (v0.21.0) — license-clean 3D, one button

**What it is:** in Sculpt, **Build clean model** runs seven stages —
Reference set → Body fit → Face fit → Hair groom → Garments →
Rig/expressions → Export — with stage cards, progress, and Cancel.
The built-in engine is Persona's own parametric code (MIT, stdlib
only, CPU): proportions from her presets (body type, cup size, skin
tone), head mesh with portrait texture projection (SFW PNG/JPG
portrait embeds; WebP portrait = honest placeholder), procedural
hair guide curves (length/part/waves/color from hair presets,
adjustable) baked into hair-card geometry, fitted top + leggings
garment shell, a 13-joint skin, and blink/jawOpen/smile/aa/ih/ou
expression morphs. Output is a binary **.glb** (body/head/garments/
hair materials) registered in her Sculpt model list and viewable in
the built-in viewer, plus **recipe.json** (editable source of truth,
guide curves included) and **LICENSES.md**, stored under
`data/clean_models/<character>/<build>/` and carried in her portable
bundle under `model/` (export and import both restore it).

**Why:** every learned photo-to-hair/face/body model found carries
noncommercial dataset ancestry or field-of-use bans (SAFE-Hair,
FLAME, SMPL — see the clean-stack research). Persona refuses to lock
a character's body into someone else's license. Optional external
clean engines — NAVER **Anny** (Apache-2.0/CC0, body), Google **GNM**
(Apache-2.0, face), **SkinTokens/UniRig** (MIT, rig), **TRELLIS.2**
(MIT, garments/props) — are detected and shown with license and
status in Sculpt; they are **never bundled**, and without them the
built-in fallback still builds locally. Honest limit: v1 is a
parametric blockout, not a photoreal scan; external-engine adapters
and silhouette fitting are the next layers on the same recipe.

**Requirements transparency:** `REQUIREMENTS.md` states plainly
what runs where — the Persona app itself is tiny stdlib Python;
local tiers (dashboard only, SDXL image generation, chat model,
clean pipeline on CPU, optional engine downloads with sizes) vs
remote tiers (24 GB / A100 40 GB / A100 80 GB, storage, typical
costs), and an optional-packs table with size, license, and
required-or-optional per feature. No surprises after download.

**Assemble best-of reference set (v0.20.10).** When several sets
each got different shots right, Sculpt's **Assemble best-of
reference set** pieces one working set together: per shot slot
(front/side/back/face front/face side, plus any custom slots from
earlier sets) a picker grid shows that shot across **all** the
character's sets with thumbnails, set date, and compliance score;
any SFW gallery image can fill a slot instead. Chosen shots preview
as cards, the set gets a name, and **Save assembled set** copies the
files into a new set whose manifest records each shot's provenance
(source set/shot or gallery image). It downloads as a Humanoit zip
and deletes like a normal set — except gallery/source originals are
never deleted with it, because its shots are shared copies.

**Reference-set generator (v0.20.5).** Humanoit fitting
(References → Photos → Auto Align) wants aligned views — front
full-body, side profile, back, face front, face profile — that nobody
has lying around, least of all a true side view. The Sculpt tab now
queues exactly those shots: a batch queue where each shot carries its
own editable instructions (untick or rewrite any), generated one at a
time with progress and cancel. Each shot's header row reads left to
right — tick box, one-line left-aligned label, and a **Copy prompt**
button at the right end (v0.21.2) that copies the *full* prompt
exactly as Persona would generate it (character description +
your edited instructions + the common/nuclear blocks, same SFW
allowlist) so it can be pasted into another generator (e.g.
NightCafe) to build matching reference images elsewhere until
Persona's own generator does it all itself. Every shot shares the fitting recipe —
warm ivory studio background, even light, modest full-coverage
clothing (charcoal opaque high-neck fitted yoga top with long
sleeves to the wrists, hem overlapping the waistband with no gap,
and full-length high-waist yoga leggings — tight-fitting so her
figure reads clearly for fitting, full coverage, standing
straight in A-pose with both feet flat, arms relaxed at sides
away from clothing). Her hair colour is weighted in every shot
and the outfit/backdrop avoid grey wording, so colour does not
bleed into her hair as a grey streak (grey/silver/white-hair
negatives apply unless her hair is intentionally pale),
neutral
expression — and is identity-locked to the character's
portrait/reference with a tight face-only crop (top 30% / center
60%, so portrait outfit and pose cannot drag into the shot), so
she stays herself from every
angle. Identity strength is **locked at 75%**, quality at
**Max**, and **pose lock** is on for every shot — no selectors —
because these are fitting inputs and should use the cleanest recipe
automatically; the server enforces the values even if a client
sends different ones. Pose lock (v0.20.8) feeds a built-in
OpenPose skeleton image (front A-pose / side / back / face front /
face profile, drawn by Persona itself — no preprocessor node
needed) through an SDXL OpenPose ControlNet at locked strength
0.95, constraining her body to the alignment pose instead of
relying on prompt wording, which Lustify kept ignoring (kneeling
front shots, glaring front-facing "side profiles", dance poses).
Model choice for 6 GB VRAM, researched 2026-12-20: thibaud's
`control-lora-openposeXL2-rank256.safetensors` (~774 MB;
https://huggingface.co/thibaud/controlnet-openpose-sdxl-1.0)
loaded by ComfyUI core's ControlNetLoader, instead of a full SDXL
ControlNet (~2.5 GB fp16 — xinsir/controlnet-openpose-sdxl-1.0 or
the xinsir union ProMax, both Apache-2.0; either is accepted if
already installed, union gets SetUnionControlNetType=openpose).
A second depth/background control stacked beside SDXL + IPAdapter
is not viable on 6 GB, so background stays prompt-enforced.
One-time setup: run **install_pose_lock.bat** (downloads the
774 MB model into ComfyUI/models/controlnet), restart the engine.
Without the model, sets still generate prompt-only and the status
line plainly says pose lock is missing and how to install it;
the manifest records whether pose lock was ready.
**Always SFW**, enforced server-side whatever mode the studio
is in, because reference sets feed shareable 3D work; an
adult-flagged identity reference is refused with a plain message.
Results are labeled in the gallery and saved as a set under
`data/reference_sets/<character>/` with a manifest; **Download zip
for Humanoit** bundles the labeled images for References import.
Character description entering a reference prompt is allowlisted
(identity presets + face spec only): anatomy presets such as cup /
cock / booty size and any adult or scene phrases in free text are
stripped at construction, and every shot is weighted solo / one
person only / plain seamless studio background / full body head to
feet, with negatives against a second person, collage/grid, outdoor
scenery, and revealing clothing. On the right of Sculpt, character
cards sit on top and **all reference sets across characters** appear
underneath as cards; below those, starting a set shows one blank
shot card per image that fills in as each shot completes, with
queued / generating / done / failed status in the blank slots (the
left side keeps only a one-line progress summary). A generating
shot card shows an **estimated percentage and progress bar** with
its rendering phase (rendering step N of M, working, detailing
face + hands), wired from ComfyUI's sampler progress: the main
Max-quality pass maps to ~0–85% and the detail pass to ~85–100%,
so the bar never runs backwards; queued shots read ~0%, done
shots 100%. The same percentage/bar shows on a shot being redone
in the set gallery. Face shots are framed as a **tight
head-and-shoulders close-up** — face filling most of the frame,
cropped just below the shoulders, hands and arms completely out
of frame — using their own recipe block instead of the full-body
one (which told every shot "arms at sides, hands visible, full
subject in frame").
(thumbnail, character, date, image count, shot labels, newest
first). Clicking a set card opens a gallery of just that set's
images on the right, with **Download zip for Humanoit** and an
**Exit** button back to the default Sculpt screen (characters +
set cards). Bad sets can be deleted from the card (**Delete set**)
or from the set gallery (**Delete reference set**): a confirm
dialog explains that the set folder and manifest go permanently,
and by default the gallery originals stay (only their reference
labels are removed). Ticking **Also delete the gallery originals**
deletes those gallery images and files too — except a character
portrait/reference, which is always protected and reported. A set
still generating cannot be deleted. Every completed shot card —
in the progress strip and in the set gallery — has its own
**Redo** button: it queues just that shot again with a new seed
(status and **Cancel redo** on the card while it runs; cancelling
keeps the old image), and on success the new image replaces that
shot in the set folder, the manifest, and the gallery label (the
old gallery original stays, unlabeled). Clicking any finished
shot image — progress card or set gallery — opens the same
click-to-zoom lightbox as the normal galleries, with Prev/Next
(and arrow keys) stepping through the set. It
lives in Sculpt, not Generate, because it is not art generation — it
manufactures the inputs the 3D model is fitted from. Honest limit:
generated profiles are the model's best guess at her side/back;
Auto Align fits sliders to them, and likeness still benefits from
hand sculpting.

**Why two kinds of 3D — restricted vs clean assets.** This is the part
that matters, so plainly:

- **Restricted assets.** Humanoit's *code* is MIT — free for anything.
  But some character packs, base meshes, and rig data inside it belong
  to publishers (Epic/MetaHuman-linked), and their terms travel with
  anything exported. Using them **privately at home is fine**. Giving
  away or selling a model built from them may not be. Passing such a
  model through another tool (for example TRELLIS image-to-3D) does
  **not** wash the terms off: the result is still derived from
  restricted parts, the same way remixing a song doesn't make it yours.
- **Clean assets.** The MPFB/MakeHuman stack is **CC0**: its makers
  claim no rights over your output, so a model built that way is fully
  yours to share or sell. The honest trade is quality — parametric
  rather than photoscanned. Other clean pieces: UniRig/SkinTokens
  (MIT auto-rigging), GarmentCode (MIT sewing patterns), Blender hair
  curves. The good automated face-fitting models (FLAME/SMPL family)
  are non-commercial, which is the current gap.

**Recipe stripping — why it exists.** When a character is shared
(package v2, planned), the bundle **removes restricted mesh/rig parts**
and carries the **recipe** instead: body/face control values,
measurements, hair-grooming and garment-pattern data, your own
textures and reference images, and the Humanoit version used. Those
are *your work* and freely tradeable — a recipe card instead of a
shipped meal. A **clean-stack GLB** rides along so the receiver sees
her in 3D instantly, no Humanoit required.

**Round-trip — getting the original back.** On import, "Rebuild in
Humanoit" replays the recipe in the receiver's own Humanoit, using
*their* licensed assets, restoring the original sculpt. Nothing
restricted ever crosses the wire. Honest loss points: slider-driven
characters restore near-perfectly; freeform hand-sculpted detail
beyond the sliders travels as reference and is approximated; a
different Humanoit version may shift results slightly, which is why
the bundle records the version and warns on mismatch.

**License manifest.** Every v2 bundle lists each part and its terms
(recipe parts, clean GLB, textures), so nobody has to guess what they
may do with what they received.

**What to share / not share.** Share: recipes, clean-stack GLBs, your
textures, patterns, and references. Don't share: raw Humanoit exports
built on publisher packs, or derivatives of them, unless you have read
those publisher terms and they allow it. Private use is unrestricted
either way.

Home: **studio.omni.us.org** redirects to the public repo;
**persona.omni.us.org** is the new address once its subdomain is
added. Repo: github.com/Cere-Tech/Omnius-Persona (formerly
Omnius-Studio — GitHub redirects the old name, and existing installs
migrate their update-repository setting automatically).

## Change log

Newest first. Each entry: **what** changed, **how** it works, **why**
(when there was a reason worth recording), and **when**. The body of
this document always describes the current version; this log is the
history of how it got there.

### Documentation audit round 2 — 2026-12-23 (no version bump)

- **What/how:** the default PIN value was removed from all public
  documentation (README and this file). From the next release zip,
  the default PIN ships only in a private `SECURITY-PIN.txt` file
  inside the download; existing installs can read their current
  PIN from `adult_pin` in their own `config.json`. Either way,
  change it immediately. Age boundaries were also stated plainly
  in the README: AI generation 21+, non-generated adult material
  18+, general/SFW use any age, with Omnius Legal canonical.
- **Why:** a published default PIN protects nobody; the SFW switch
  is only as strong as a PIN only its owner knows.

### Documentation audit — 2026-12-23 (no version bump)

- **What/how:** every `.md` file in the repo reviewed against the
  current Omnius cornerstones (modularity, interconnectivity,
  flexibility, stated 2026-12-23), family roster, and status.
  README gained a current-release line (v0.21.4, Latest 2026-12-22)
  and a Part of Omnius section; this file's commitments section,
  honest list, and pipeline status date were brought current;
  VISION, REQUIREMENTS, design overview, and the portable-format
  spec gained cornerstone/roster/planned-protocol notes. The
  v0.21.1 entry's family list was corrected to the current public
  roster. No code changed; release history otherwise intact.

### v0.21.4 — 2026-12-22

- Fixed false "Version mismatch" banner: the page's baked-in version
  constant was not bumped in v0.21.3. The dashboard now injects its
  own version into the page when serving it, so page and dashboard
  can never drift; a genuinely stale cached page still triggers the
  banner correctly.

### v0.21.3 — 2026-12-22
- **What/how (default seed assets + Hair bundle):** eleven SFW
  starter references (one fictional redhead; NightCafe p-image-2,
  text-only prompts, IP transferred to the creator under
  NightCafe's terms — see `examples/default-assets/PROVENANCE.md`)
  ship as optimized WebP (1024x572, ~512 KB total) and seed the
  asset library out of the box. New **Hair** asset kind joins
  LoRAs/Wardrobe/Settings/Poses/Faces everywhere (tab, bundle
  add/remove, character-bundle export/import under `assets/hair/`,
  Generate hair lock via style transfer + hairstyle wording).
  Each default image joins Hair + Wardrobe + Settings at once.
  Fresh installs seed onto Maia; existing libraries untouched on
  update — Admin -> **Import default assets** (character picker,
  idempotent by slug). **Why:** Chris curated the set best-of-N and
  asked to bundle it so hair/outfit/setting bases are covered from
  first launch.
- **What/how (provenance IDs):** every Persona generation/pass is
  stamped `omnius-prov-v1-<hash>` in file metadata (PNG tEXt /
  JPEG COM, stdlib) with a local sidecar record
  (`data/provenance.jsonl`); salt + install ID only in
  `config.json`, never exported or shown; Admin disclosure +
  local lookup. **Why:** Chris's ruling — ownership covers good
  and bad behavior; Omnius will not shield illegal use. Honest
  limit: metadata is strippable; invisible watermarking is a
  hosted-front-end design note, not stdlib-feasible, not faked.
- **Held, not pushed** at build time — ready on Chris's word.

### v0.21.2 — 2026-12-22
- **What/how (reference shot rows + Copy prompt):** each Sculpt
  reference shot now has a proper header row — checkbox at the
  left, label left-aligned on one line, **Copy prompt** button at
  the right end. **Why:** Chris's nitpick, screenshot included —
  the global `input{width:100%}` rule stretched each checkbox
  across the row, squeezing labels to the right edge where they
  wrapped over two lines. Scoped `.refShotHead` CSS fixes the
  checkbox width and keeps labels single-line. Copy prompt asks
  the server to build the prompt exactly as generation would
  (character description allowlisted + edited shot instructions +
  common/nuclear blocks per the Nuclear toggle) and puts it on
  the clipboard (with a fallback for non-secure contexts), so
  matching reference images can be made in other generators
  (NightCafe etc.) and brought back as bundles. Button confirms
  "Copied ✓"; failures say so in the status line.
- **Held, not pushed** at build time.

### v0.21.1 — 2026-12-22
- **What/how (Omnius family brand):** Persona adopts the new
  Omnius family identity — gold hypercube frame + blazing red eye
  (the parent mark Chris chose 2026-12-22, bigger-eye standard)
  with Persona's half-mask glyph in gold. Header logo and the
  full favicon set regenerated from the brand pack: favicon
  16/32 PNG, multi-size ICO, Apple touch 180, 192/512 PNG, plus
  embedded data-URI fallbacks so the mark survives updates from
  older updaters. **Why:** one family, one frame — Persona,
  Freeport, Gather, Beatstorm, and Tephra share
  the hypercube and eye, each with its own glyph and accent, so
  the tab bar reads as one universe. SFW mode stays discreet:
  header, tab title, footer, and logo alt text read "Persona".
  README opens with the centered Omnius brand banner
  (`assets/banner-github-social.png`, 1280x640, alt "Omnius —
  Open tools. Owned by you."), chosen over
  `lockup-persona.png` because the lockup's off-white PERSONA
  wordmark disappears on GitHub's light theme while the banner's
  black background reads in both themes; the same file is the
  repo social-preview image (manual Settings upload). The banner
  is in the updater allowlist and the release zip.
- **Held, not pushed** at build time (v0.21.0 publish pending).

### v0.21.0 — 2026-12-22
- **What/how (Clean Model Pipeline):** Sculpt gains **Build clean
  model**: seven stage cards (Reference set, Body fit, Face fit,
  Hair groom, Garments, Rig/expressions, Export), progress + Cancel,
  built-in parametric engine in stdlib Python (proportions from
  presets, procedural hair cards from guide curves, garment shell,
  13-joint skin, expression morphs, binary GLB writer). Builds land
  in her Sculpt model list + `data/clean_models/`, with recipe.json
  + LICENSES.md, and travel in portable bundles under `model/`
  (import restores them). External clean engines (Anny/GNM/
  SkinTokens/TRELLIS.2) are detected/reported with licenses, never
  bundled; built-in fallback works with none installed. **Why:**
  Chris refused SAFE-Hair's noncommercial terms encumbering a whole
  character and asked for the clean multi-tool pipeline in one
  place under Sculpt. Honest limit: parametric blockout v1, portrait
  texture projection placeholder, adapters next.
- **What/how (requirements transparency):** new `REQUIREMENTS.md`
  + README/FEATURES sections: Persona app itself tiny stdlib; local
  tiers vs remote tiers; optional packs table (size/license/
  required-or-optional); disk/RAM/VRAM per feature. **Why:** Chris
  asked for transparent local-vs-remote requirements in the GitHub
  info so nobody downloads blind.

### v0.20.10 — 2026-12-21
- **What/how (legal footer, same version):** a small footer under
  every tab: © 2026 CereTech · Omnius Persona, MIT License link,
  Terms of Service and Privacy Policy links
  (https://cere-tech.github.io/Omnius-Legal/terms.html and
  .../privacy.html — the unified Omnius-wide documents, openness
  and transparency stance stated up front), GitHub repo link, and
  a Discord community note (plain text, invite coming soon; no
  public invite link exists yet). Links open in a new tab. SFW
  mode keeps it discreet — "© 2026 CereTech · Persona", Discord
  note hidden, legal links kept. **Why:** Chris asked to show off
  the copyright/MIT and link the new official legal documents
  from the app itself.
- **What/how (Admin order, same version):** the **JarvisLabs
  auto-pause** idle-watchdog section moved from under the engine
  controls to just above the **Remote balance tracker** and
  **Usage & rates** sections, so the rented-GPU idle/billing
  controls sit together with the other cost controls. Settings,
  buttons, and behavior unchanged. **Why:** Chris asked for the
  idle stuff down with the rate/balance parts.
- **What/how (robust Cancel + stuck-job recovery, same version):**
  Cancel now actually interrupts: whole reference set
  (**■ Cancel whole set** in Sculpt), per-shot (**■ Cancel shot**
  on generating/queued shot cards — queued shot skipped, rendering
  shot interrupted and the set moves on; redo cancel keeps the old
  image), Generate candidate batches (**■ Cancel generation** +
  per-card Cancel), and Continuous Stop all send ComfyUI
  `POST /interrupt` + queue-delete and flag every polling loop to
  raise a clean cancelled state (finished images stay, interrupted
  shot/set marked cancelled). A stall watchdog tracks last progress
  movement; frozen 3+ minutes (the stuck-at-99% case) shows a
  banner offering **Cancel generation now** / **Force-reset
  generation state** / Keep waiting. Admin gains **Force-reset
  generation state**: interrupts ComfyUI and clears progress /
  Continuous / reference-set state without restarting Persona or
  ComfyUI (gallery/characters untouched; Restart engine remains
  the next step if ComfyUI itself is wedged). **Why:** Chris had a
  reference gen freeze at 99% — old cancel only set a flag checked
  between shots, so a frozen render never reached it and restarting
  everything looked like the only cure. It isn't anymore.
- **What/how (Assemble best-of reference set, same version):**
  Sculpt gains an assemble flow: per shot slot (the five defaults
  plus custom slots seen in earlier sets) a picker grid of that shot
  across all the character's reference sets — thumbnails, set
  name/date, compliance score — or any SFW gallery image; preview
  cards, name field, **Save assembled set** copies files into a new
  set with per-shot provenance in the manifest, Humanoit zip
  download, ★ assembled badge on its card. Deleting an assembled
  set never deletes gallery/source originals (shared copies).
  **Why:** Chris ran six reference sets against a rebellious
  checkpoint and wanted to piece one accurate working set from the
  parts. Partial sets allowed; adult-flagged gallery images refused
  (reference sets are always SFW).
- **What/how:** Sculpt GLB viewer rebuilt textured. It decodes
  embedded (bufferView) and data-URI images, tries external texture
  URIs and reports them missing by name when the sibling file is not
  beside the GLB, and renders PBR base color factor × texture,
  normal maps (screen-space tangent), metallic-roughness maps,
  emissive, vertex colors, alpha MASK/BLEND, double-sided culling,
  KHR_materials_unlit, specular-glossiness diffuse, texture
  transforms, node scene-graph transforms, CPU skinning in bind
  pose, morph-target weights, interleaved/normalized/sparse
  accessors, hemisphere + key/fill lighting. **Textured / Clay /
  Wireframe** mode buttons and a plain-English diagnostics panel
  (meshes/parts/triangles/materials/textures embedded/external/
  missing, per-material texture status, approximated extensions
  named: KTX2/Basis, transmission, clearcoat, sheen…). Missing
  textures get a distinct fallback color per material — never
  blank. Package-v2 spec gains a `model/materials/` recipe folder
  (author PBR maps incl. Tatami-estimated sets) so skin/material
  detail survives exports that drop it. **Why:** Chris imported a
  Humanoit GLB and most of it rendered blank — root cause was the
  old viewer ignoring textures/UVs entirely (white baseColorFactor
  + texture = blank pale shape). **Honest limits:** bind pose only
  (no animation playback yet), KTX2/Basis textures need a
  transcoder (named in diagnostics, fallback color shown), exotic
  material extensions approximated.

### v0.20.9 — 2026-12-21
- **What/how (NUCLEAR reference mode, same version):** Sculpt reference sets now default to Nuclear mode (toggle + extra auto-retries 0–3, default 2): every instruction weighted 1.4–1.6, exhaustive weighted negatives naming every known rebellion (dancing, tongue out, bamboo, archways, holding a camera, arms crossed, purple outfit…), backdrop/outfit/pose locked in text, pose-lock skeleton strength **1.0 across the full sampling range**, CFG 5.0 for obedience (identity 75% + Max unchanged). Each shot auto-retries with fresh seeds when a backdrop/framing compliance heuristic (edge uniformity + warm-ivory closeness + aspect, no vision model) scores it non-compliant, keeps the best candidate, early-stops when compliant; losers stay in the gallery, attempts/scores recorded in the manifest. **Why:** Chris asked to go nuclear — zero wiggle room. **Honest limit:** narrows disobedience to near zero, cannot make it impossible on a biased checkpoint; per-shot Redo (also nuclear) remains.
- **What/how (Gallery asset library + LoRA + General mode, same
  version):** Generate and Gallery are separate tabs (Generate right
  side = progress/candidates; Gallery = asset library). Gallery row 2:
  LoRAs | Wardrobe | Settings | Poses | Faces | ★ Favorites | Uploads,
  per-character bundles with multi-select add/remove. LoRAs tab =
  training set with count/variety guidance; Train is Remote-only and
  packages dataset+captions+config for the rented box (queued status,
  honest trainer boundary); upload .safetensors as versioned LoRA
  (trigger/family/status/active stored per character); bundle export/
  import carries `lora/` versions + `assets/<kind>/` images with SFW
  enforcement. Generate **Use character LoRA** + strength stacks with
  identity/wardrobe/setting/face references and pose ControlNet in
  one workflow. Wardrobe/Settings/Faces wire to IPAdapter references;
  Poses extract skeletons via controlnet_aux when present, plain
  fallback otherwise. **General mode** checkbox under the scene field:
  free prompt, nothing character-forced, pose/setting optional,
  SFW/adult rules apply, results unassigned.
- **What/how (duplicate fix):** root cause was pass copies inheriting
  `collection="original"`/favorite/imported/blend flags via dict copy,
  so polished passes appeared in Originals beside their source.
  Passes now start clean with parent/root/pass labels; exact duplicate
  records merge safely on load (no file deletion), content hashes
  recorded, unique filenames, Originals shows one grouped card per
  chain with pass badge, and other tabs exclude auto intermediates.
- **Why:** Chris's design — Gallery as asset library, director's-kit
  reference bundles, LoRA identity that travels with the character,
  and Originals that stop showing the same image twice.
- **Honest limits:** no real ComfyUI/trainer here — first LoRA
  generation, skeleton extraction, and remote training run are the
  true tests; ComfyUI must see the LoRA filename in models/loras;
  expression transfer is a bias, not a copy.
- **What/how:** JarvisLabs idle auto-pause watchdog. Admin settings
  (API key in `config.json` only, never returned/logged; machine ID;
  idle minutes default 10; enable toggle), activity tracking across
  generate/chat/edit/Sculpt including job completion, background
  thread checks every 15 seconds, and — only while Remote is selected,
  idle time exceeded, and nothing is running — a JarvisLabs API pause
  (Bearer key, per-region backend, template lifecycle endpoint,
  following the official SDK contract at docs.jarvislabs.ai/sdk;
  stdlib-only, no new dependency). Status line + toast on pause,
  header **Remote GPU paused — Resume** indicator, Resume button in
  Admin that resumes via the API and polls until Running (saving a
  changed machine ID), manual Pause now / Check status, plain errors
  with 5-minute retry backoff, and the cost ticker/balance ledger
  stop accruing GPU cost while paused and restart on resume.
- **Why:** Chris has to leave for work often and is certain he will
  forget to pause a rented GPU manually; at A100-80GB rates one
  forgotten evening costs more than a session. Ten idle minutes caps
  forgetfulness at roughly a quarter.
- **Honest limits:** first real pause/resume happens on Chris's rented
  box (mocked API in tests here); wake takes a minute or two, models
  reload, the ComfyUI tunnel may need a restart after resume, storage
  still bills while paused, and only Persona activity resets the timer.

### v0.20.8 — 2026-12-20
- **What/how (Generate pose picker + wardrobe lock, same
  version):** pose lock also works for normal generation —
  Generate tab picker (None, standing A-pose/relaxed, sitting
  chair/floor, kneeling, lying, arms raised, walking, custom
  skeleton upload), strength slider default 80%, same ControlNet
  wiring and missing-model plain warning, applied to Candidates
  and Continuous. Wardrobe lock added beside it: preset outfits
  (charcoal yoga, casual jeans + tee, evening dress, business,
  cozy sweater, summer dress, athletic; SFW/adult-aware wording)
  or custom locked outfit text, appended weighted with
  outfit-change negatives and shown in the prompt preview;
  optional wardrobe reference image at a strength slider
  (default 55%), torso-cropped into IPAdapter PLUS style
  transfer chained after identity/blend. Wardrobe preset, custom
  text, strength, and reference save per character and restore
  on load; adult-flagged references skip in SFW mode with a
  warning. Honest limits documented in the body: neither text
  nor reference copies a garment exactly, reference can drag
  composition, and stacking pose + identity + wardrobe on 6 GB
  is slower.
- **Why:** Chris asked whether pose lock could serve normal
  gens too (yes — same skeleton law, everyday poses) and for
  wardrobe locking so an outfit survives scene changes.
- **What/how:** pose lock for reference sets. Persona draws a
  built-in OpenPose skeleton per shot (front A-pose, side, back,
  face front, face profile; stdlib PNG, no preprocessor/custom
  node), uploads it to ComfyUI, and wires ControlNetLoader +
  LoadImage + ControlNetApplyAdvanced (locked strength 0.95,
  active 0–85% of sampling) into the generation workflow;
  SetUnionControlNetType=openpose is added when the installed
  model is a union file. Model researched for 6 GB VRAM:
  thibaud control-lora-openposeXL2-rank256 (~774 MB) preferred
  over full ~2.5 GB fp16 SDXL ControlNets (xinsir openpose /
  union ProMax, Apache-2.0, both accepted if present); depth
  stacking rejected as not viable on 6 GB beside SDXL+IPAdapter.
  `install_pose_lock.bat` downloads the model into
  ComfyUI/models/controlnet (added to the updater allowlist).
  Graceful fallback: model missing → set still generates
  prompt-only, status line and manifest plainly say pose lock
  was not installed and how to fix it. Redo uses pose lock too.
- **Why:** Chris's evidence runs showed Lustify ignoring
  pose/background/outfit prompts despite heavy weighting —
  kneeling, sitting, dance poses, front-facing "profiles".
  Prompt begging had hit its limit; a skeleton constrains the
  body itself. First real pose-locked set is the true test;
  expect slower shots on 6 GB (extra model offloading).

### v0.20.7 — 2026-12-20
- **What/how (shot-card percentage + tighter face framing, same
  version):** reference shot cards now show an estimated
  percentage and progress bar while a shot renders, with its
  phase in plain English. The server merges the existing ComfyUI
  sampler progress (the Generate tab's placeholder plumbing) into
  the reference-set state per shot: main Max pass ~0–85%, face/hand
  detail pass ~85–100% (monotonic, never backwards), queued ~0%,
  done 100%; polling tightened to 1s so the bar moves smoothly,
  and a redoing shot in the set gallery shows the same
  percentage/bar. Face shots also tightened: they now use their
  own recipe block (the shared one said "arms at sides, hands
  visible, full subject in frame" and the shared negative banned
  "close-up crop" — why face-front came out waist-up with hands
  on her stomach), weighted tight head-and-shoulders close-up,
  face filling most of the frame, cropped just below the
  shoulders, hands/arms completely out of frame, with hand/torso/
  waist-up negatives; the framing terms append even to stored
  prompts, so Redoing an older set's face shot tightens it too.
- **Why:** Chris asked for an estimated percentage on the
  rendering job — a blank card saying "generating" for minutes
  gives no sense of progress — and noted the face close-up could
  be closer (a finger also went missing; hands out of frame
  removes that failure mode from face shots entirely).
- **What/how (hair-colour bleed + outfit/pose hardening +
  reference lightbox, same version):** a retest shot grew a
  grey/silver streak at the front hairline, came out sleeveless
  with exposed midriff, and posed as a yoga leg-stretch instead
  of standing A-pose. The outfit is now charcoal and the backdrop
  warm ivory (no grey wording near her hair), her hair colour is
  weighted `(… hair:1.35)` plus a no-streaks tag in every shot,
  and grey/gray/silver/white hair + streak negatives apply unless
  her hair is intentionally pale. Long sleeves to the wrists and
  top hem overlapping the waistband are weighted, full-body shots
  weight standing straight in A-pose with both feet flat, and
  negatives name bare arms/midriff, navel, hem gap, yoga pose,
  stretching, one leg raised, bent leg, lunge, sitting, and
  kneeling. Finished reference images (progress cards and set
  gallery) now click-to-zoom into the same lightbox as the normal
  galleries, Prev/Next stepping through the set.
- **Why:** Chris spotted the grey streak, sleeveless/midriff
  drift, and stretch pose in the evidence image, and asked for
  gallery-style zoom on reference cards — quality of life during
  use matters, and fitting inputs must be standing, covered, and
  true to her hair colour.
- **What/how (yoga outfit + per-shot Redo, same version):** the
  reference outfit is now a plain grey opaque high-neck
  long-sleeve fitted yoga top with full-length high-waist yoga
  leggings instead of the tracksuit — tight-fitting, full
  coverage, weighted `(fully clothed:1.4)`, negatives naming
  topless, off-shoulder, pulled-down, cleavage, midriff, and
  sheer variants. Each completed shot card (progress strip and
  set gallery) gained a **Redo** button queueing just that shot
  with a fresh seed at the locked 75% / Max recipe; status and
  **Cancel redo** show on the card, cancel/failure keeps the old
  image, and success replaces the set copy (same filename),
  updates the manifest entry (gallery id, seed, redo count), and
  moves the gallery reference label to the new image.
- **Why:** Chris wanted the outfit to show her figure as much as
  possible without being adult, so Auto Align reads her shape;
  and one disobedient shot should cost one redo, not a whole set.
- **What/how (docs):** README opening rewritten: Persona is built to
  run locally on your own machine's resources or plug into remote
  rendering hardware, switching back and forth easily with the
  header Local / Remote switch (same characters/gallery, remote
  costs tracked). One specific laptop's specs removed; honest local
  requirements kept generically (6 GB VRAM-class GPU runs SDXL with
  offloading at tuned defaults, slowly; more VRAM faster; Remote
  for bigger hardware). README version history reversed to newest
  first (this change log already was); maintenance rule above now
  says new entries go at the top of the change log.
- **Why:** Chris asked for the GitHub description to describe how
  Persona is meant to be used — local or remote, easy switching —
  rather than the machine it was first tuned on, and for update
  info newest-first so readers meet the latest changes first.
- **What/how (delete reference sets, same version):** **Delete set**
  on each reference-set card and **Delete reference set** in the
  set gallery open a confirm dialog with an unchecked-by-default
  **Also delete the gallery originals** checkbox. Default delete
  removes the set folder/manifest under
  `data/reference_sets/<character>/<set>/` and strips the reference
  labels from gallery entries, keeping the original images;
  ticking the box deletes the gallery originals and files too,
  except a protected character portrait/reference (skipped and
  reported). Server validates both ids and that the resolved
  folder sits inside the reference-set tree, and refuses to delete
  a set that is still generating.
- **Why:** Chris's first reference set came out wrong and there was
  no way to remove a bad set — testing the pipeline needs a clean
  way to throw a set away and rerun it.
- **What/how (logo rework, same version):** the Persona mark
  redrawn in bright gold linework with white-hot highlights on a
  pure black background, replacing the muted navy version.
  Regenerated at every size — favicon 16/32 PNG, multi-size ICO,
  Apple touch 180, 192/512 PNG, the embedded data-URI fallbacks,
  and the header logo — from a tight crop so the mask fills the
  frame instead of floating in dark margins.
- **Why:** Chris found the navy version worked but did not stand
  out even when he knew what to look for; black with bright gold
  punches through a crowded tab bar.
- **What/how (reference-set retest hardening, same version):**
  Chris's retest first shot held solo/studio/full-body but came out
  topless with the top pulled down against a green-splatter
  backdrop. Recipe strengthened: grey zip-up tracksuit jacket
  zipped fully closed to the neck over a turtleneck, opaque thick
  fabric, full-length tracksuit pants, arms relaxed at sides away
  from clothing, weighted `(fully clothed:1.4)` and
  `(jacket zipped to neck:1.3)`, background weighted plain
  seamless light-grey studio sweep only. Negatives now name
  topless, off-shoulder, pulled-down clothing, undressing, exposed
  chest, cleavage, hands on/pulling clothing, open/unzipped
  jacket, and green screen / splatter / textured / painted /
  patterned backdrops; the SFW sanitizer strips those phrases from
  edited shot prompts too. Identity audit: reference sets already
  forced face-crop on, but the loose crop (top 45% / center 70%)
  still included chest/shoulders from a waist-up portrait, letting
  portrait composition drag; forced-SFW generation now always uses
  a tight face-only crop (top 30% / center 60%) regardless of the
  caller's crop flag.
- **Why:** a soft fitted top is too easy for an adult-biased
  checkpoint to "remove" — a closed jacket over a turtleneck with
  hands away from it gives the model nothing to pull down, and
  fitting inputs must be SFW by construction, not by luck.

### v0.20.6 — 2026-12-20
- **What/how:** Persona logo/favicon: candidate 3 (mask half human
  face, half gold wireframe on navy) as favicon (16/32 PNG, ICO,
  Apple touch 180, 192/512 PNG) and as a larger header logo left
  of "Omnius Persona" (SFW mode still discreetly reads "Persona").
  Icon files live in `static/` and are in the updater allowlist;
  the page also embeds the mark as a data URI so it appears even
  when updating from an older version whose updater would skip
  new files.
- **Why:** Chris keeps 20-50 tabs open; at 16px this mark is the
  easiest to pick out. He asked for it larger in the header too.
- **What/how (docs, same version):** companion pipeline roadmap
  added to this document's body, the README, and the design docs:
  1 generate an image you like (Built), 2 generate a voice style
  (Future), 3 flesh out personality by chatting (Built),
  4 Sculpt reference set (Built), 5 Humanoit rigged model
  (Built manual + recipe Design), 6 3D/video video chatting
  (Design) — with where it lives in the app, inputs/outputs, and
  how the portable package grows at each stage.
- **Why:** Chris asked for the whole process documented end to
  end, so the path from first image to video call is visible in
  one place with honest status per stage.
- **What/how (reference-set fix, same version):** first real set
  came out explicit with an extra person, outdoor backgrounds,
  crops, and a collage. Audit: `force_sfw` did reach `generate()`
  (SFW mode/rating forced), but `character_description()` copied
  every preset prompt — cupSize, cockSize, bootySize — plus all
  free-text spec into each shot, and nothing stripped them.
  Description is now allowlisted + sanitized, shot prompts are
  sanitized, outfit is spelled out full-coverage, solo/studio/
  head-to-feet framing is weighted, negatives cover second person,
  collage/grid, outdoor scenery, revealing clothing. Sculpt right
  side gains visual shot cards under character + bundle cards;
  left status list replaced by a summary line.
- **Why:** Chris's first-set feedback: forced SFW must actually
  force, and humans read visual cards better than a text list.
- **What/how (reference-set recipe lock, same version):** Sculpt
  reference sets now lock identity strength to **75%** and quality
  to **Max**. The strength/quality selectors are removed and
  replaced with an explanation note; the server ignores any
  client-sent strength/quality values and records the locked recipe
  in the set state and manifest.
- **Why:** Chris asked for the cleanest possible fitting images:
  75% stays in the identity quality sweet spot, and Max gives the
  strongest sampling/detail pass for inputs the 3D model is fitted
  from.

### v0.20.5 — 2026-12-20
- **What/how:** Sculpt tab reference-set generator: queued batch
  generation (editable per-shot instructions, progress, cancel) of
  front/side/back full-body + face front/profile, neutral background,
  even light, fitted plain clothing, identity-locked to the
  character portrait with face-crop, SFW enforced server-side.
  Labeled gallery results, saved sets with manifest, download-all
  zip for Humanoit References import. Sculpt right side defaults to
  character cards with all reference sets underneath as cards
  (thumbnail/label/date/count); clicking a set opens a gallery of
  just its images with zip download, Exit returns to the default
  Sculpt screen.
- **Why (set cards):** Chris asked before publishing — sets should
  be browsable where they are made, not buried in the main gallery.
- **Why:** Chris, fitting his first Humanoit character, had no side
  view of her — nobody does. The studio should manufacture the
  aligned inputs 3D fitting requires, in Sculpt where the 3D
  workflow lives. Supersedes unpublished v0.20.4: one release
  carries rename + reference sets together.

### v0.20.3 — 2026-12-20
- **What/how:** Update feedback popup for both GitHub Download &
  install and manual zip: progress (downloading/verifying/installing),
  success "Updated to vX.Y.Z", automatic dashboard restart + UI reload,
  and a post-reload toast confirming the running badge version (pending
  notice persisted in sessionStorage across the restart). Failures show
  a plain-reason popup. Admin left reordered exactly: user search,
  Check for updates/Download, manual Update, Update UI/restart
  dashboard, Local/Remote engine + Launch/Stop/Restart, GitHub
  repository, Keeper folder, Costs (balance+usage) last.
- **Why:** Chris reported no feedback when clicking to update — no way
  to tell it had applied. Now the popup proves it and refreshes the UI
  so the new version displays without manual steps.
- **What/how (Chat, added same version before release):** new **Chat**
  tab between Characters and Generate; **Continue Chat** / **Start New
  Chat** buttons on character cards above Load character; multiple
  conversations per character with switcher, rename, delete; transcripts
  persisted in `data/chats.json` across restarts/updates (bundle export
  noted for package v2). OpenAI-compatible endpoint settings (base URL,
  model, API key stored in config, never returned/logged) for
  Ollama/LM Studio/remote; unconfigured = clearly labeled demo echo;
  typing indicator (streaming later). System prompt from personality/
  backstory/likes/dislikes + keyword knowledge chunks + rolling-summary
  placeholder; SFW mode enforced server-side (prompt, hidden adult
  conversations, blocked sends, held-back replies); fictional 21+.
- **Why:** Chris chose video-first chat as the direction — user types
  or talks, character video-chats back — and text chat is the
  foundation step that works today, before voice and video presence.

### v0.20.2 — 2026-12-20
- **What/how:** New **Sculpt** tab between Generate and Edit: character
  selector, Open Humanoit links, per-character GLB import
  (`data/models/<character>/`, glTF-validated, SFW flag enforced
  server-side), built-in offline WebGL viewer (orbit/zoom, simple
  shading), recipe export/import placeholders. Package-v2 3D recipe
  spec written into the portable format doc. studio.omni.us.org
  mentioned (redirect verified 2026-12-19).
- **Why:** characters should be able to have a 3D body they own.
  Humanoit (MIT code) is the best private sculptor, but its publisher
  packs/rig data are restricted for sharing; the recipe-bundle design
  (strip restricted parts, ship your recipe + clean CC0 GLB, rebuild
  locally) keeps sharing clean without losing the original. Full
  plain-English explanation in the Sculpt section above.

### v0.20.1 — 2026-12-19
- **What/how:** Admin left-panel reorder. The Image engine section
  (Local/Remote settings, Save engine settings, Test connection,
  engine status, Launch/Stop/Restart) and the Update UI / restart
  dashboard section now sit directly **above** the Update button,
  with user search still at the very top and GitHub updates, the
  remote balance tracker, Usage & rates, and the keeper folder
  below the Update button. No controls changed — same buttons, same
  behavior, new order; helper text and the update-installed message
  now point at Update UI directly above Update.
- **Why:** Chris asked for the engine controls and dashboard restart
  to be grouped right above the Update button, where the
  install-then-restart flow happens.

### v0.20.0 — 2026-12-19
- **What/how:** First official public release prep. The
  update-installed message now suggests pressing **Update UI /
  restart dashboard** (page reloads itself) alongside the manual
  close-window/run-`start_prototype.bat` alternative, and that button
  moved to its own section **directly under the Update button** in
  Admin, with the Image engine controls below it. The Community
  Characters registry (GitHub-hosted public manifest, SFW-only public
  assets, one-click checksum-verified import, reviewed publishing,
  attestation, report/quarantine/revocation) was written into the
  design docs as a future phase — design only, nothing built.
- **Why:** Chris asked for the easier restart path to be the one the
  message and layout point at, and for the registry idea to be
  captured before the v0.20.0 public push so the first GitHub release
  can verify the update-checker loop end to end.

### v0.19.9 — 2026-12-19
- **What/how:** **MIT license adopted.** A `LICENSE` file (MIT,
  copyright CereTech, 2026) now ships in the studio and the GitHub repo
  package, replacing the earlier license-choice placeholder; the
  updater delivers it with future updates. No functional changes.
- **Why:** Chris chose MIT on 2026-12-19 after comparing MIT, Apache
  2.0, GPL/AGPL, MPL, and source-available terms — maximum freedom and
  frictionless adoption best fit the unbreakable open-source commitment
  and the goal of an open character standard others can build on.

### v0.19.8 — 2026-12-19
- **What/how:** **GitHub update checking.** Admin gains a GitHub updates
  panel (repository setting, default `Cere-Tech/omnius-studio`; Check
  for updates; latest version + release notes; Download & install;
  opt-in automatic stable updates). The studio checks GitHub Releases
  on startup (cached, non-blocking, offline = plain status) and on
  demand; a newer release puts a yellow **<!>** beside the header
  version with a hover tooltip naming the version, and clicking the
  version jumps to Admin. Downloads verify sha256 when the release
  provides a checksum asset or notes line, then install through the
  existing updater with its version confirmation. Automatic updates
  (default off) install stable releases only and defer until no
  generation/Continuous job is running, then prompt a dashboard
  restart.
- **Why:** once releases live on GitHub, users should learn about and
  install them from inside the studio — informed, checksum-verified,
  and never interrupted mid-generation.

### v0.19.7 — 2026-12-18
- **What/how:** **Usage & rates by model/service** in Admin. Editable
  $/hr rate per category (Image generation, Video, Chat, Voice, 3D,
  Other / idle, plus add/remove custom rows; blank = engine rate).
  Remote time is attributed by job type — image jobs bank automatically,
  idle remote time banks as Other, future categories log manually in
  minutes — into a persistent per-category ledger (time + banked cost).
  The panel shows per-category minutes/hours/days and estimated past
  cost, totals, blended rate, estimated balance remaining (integrated
  with the v0.19.6 tracker), and runway at current burn. The old
  single-figure ledger migrates into Other / idle so estimates do not
  jump on upgrade; rate changes bank the live segment first and never
  reprice history.
- **Why:** different models/services can carry different rates, and
  users should have all the information possible to act in an informed
  manner — what each kind of work cost, what is left, and how long it
  lasts at the current burn.

### v0.19.6 — 2026-12-18
- **What/how:** **Remote balance tracker** in Admin. Type your current
  provider balance (plus storage $/month, default $7) and press **Set
  balance**; the studio records the balance and moment, banks every
  remote session's estimated GPU cost into a usage ledger (so Local/
  Remote flips and rate changes count each minute once, at the rate
  then in force), and shows a live **estimated balance** = typed
  balance − usage since set − storage accrued since set. Storage
  drains even in Local mode; GPU usage only in Remote. Under $5 warns,
  below $0 warns louder; the header Remote button's tooltip carries
  the estimate too. Re-setting the balance reconciles any time.
- **Why:** renting by the hour means keeping close tabs on the meter
  and the remaining credit, not just the session cost — and an honest
  estimate with a low-balance warning beats discovering an empty
  balance mid-session. The provider's figure remains the truth.

### v0.19.5 — 2026-12-18
- **What/how:** A **Local Enabled / Remote Enabled** button in the
  header, just left of the SFW switch, flips the image engine between
  your own machine and the rented box from any tab. It uses the same save
  path as the Admin toggle, so header button, Admin buttons, cost
  ticker, and header engine status always stay in sync. Switching
  *to* Remote (from the header or Admin) asks first with a billing
  reminder — the box bills until stopped at the provider, and
  switching back to Local does not stop it; switching to Local is
  immediate. Release zips are renamed `omnius-studio-v<version>.zip`
  (was `local-photoreal-prototype-v<version>.zip`).
- **Why:** renting by the hour means keeping close tabs on which
  engine is live and what it is costing; that switch and its warning
  belong in the header, not buried in Admin. And the studio has a
  name now, so the downloads should say it.

### v0.19.4 — 2026-12-18
- **What/how:** Every character card (Characters tab, and the same
  cards shown in Edit → Character) gained a prominent full-width
  **Load character** button above Select/Edit. Clicking it loads her
  through the existing load flow and jumps to Generate with the
  "generating as" banner; the loaded character's button reads
  **Loaded ✓** and is disabled. Select/Edit/Images/Export/Delete are
  unchanged, and loading also selects her.
- **Also:** the studio got its name — the header/title now reads
  **Omnius Studio** (was "Character Studio"); SFW mode still shows
  the discreet plain "Studio". Docs renamed to match.
- **Why:** clicking a card only selected her, and the actual way to
  load a different character (Select, then Generate assets at
  top-left) wasn't discoverable — there was no clearly defined Load
  button on the card itself.

### v0.19.3 — 2026-12-18
- **What/how:** Release zips now carry the version in the filename
  (`local-photoreal-prototype-v0.19.3.zip`). The updater reads the
  version inside the zip's `app.py` and compares it with the running
  version before installing: next sequential release proceeds; same
  version, older version (downgrade), or a jump skipping versions
  returns a confirmation prompt naming both versions and only
  installs after the user confirms; a zip with no readable version
  is refused in plain words.
- **Why:** every download used to be named
  `local-photoreal-prototype.zip`, so several iterations in a day
  were indistinguishable and picking the wrong file was easy.

### v0.19.2 — 2026-12-18 (documentation only)
- **What/how:** FEATURES.md maintenance rule (current info stays at
  the top/body, rewritten in place) plus this change log at the end,
  backfilled for major versions; CONTRIBUTING/README updated to match.
- **Why:** so releases (e.g. GitHub) can show both today's features
  and the progress made in each version.

### v0.19.1 — 2026-12-18 (documentation only)
- **What/how:** This FEATURES.md added — plain-English breakdown of
  every feature (what/for/how), shipped in the prototype zip and repo
  package, on the updater allowlist.
- **Why:** basis for release notes and public documentation.

### v0.19.0 — 2026-12-18
- **What/how:** Sweeping UI reorganization. One shared user-search at
  the top-left of Characters/Generate/Admin with results on the right;
  Admin account detail view (view-only, edit placeholder); character-
  package upload added to Upload; blank "+ Upload character" card
  first in Characters; version bottom-left; keeper/search/list clutter
  scoped out of Edit/Upload/Generate.
- **Why:** layout growing into the future website's admin shape;
  controls had been rendering under every tab.

### v0.18.8 — 2026-12-18
- **What/how:** Maia, a default SFW example character (4 images,
  portrait, knowledge notes), seeds on first run only — deleting her
  is permanent, existing libraries untouched. GitHub repo package
  prepared (clean code/docs, .gitignore, VISION.md; no license picked,
  nothing published).
- **Why:** new users can play with Use this person/setting out of the
  box; prepare for open-source releases under a CereTech account.

### v0.18.7 — 2026-12-18
- **What/how:** Face-crop identity reference (default on; only the
  head/shoulders region feeds the identity tool), "keep hands away
  from face" toggle, "vary pose each image" rotation for
  batches/Continuous.
- **Why:** full-body references dragged composition into generations,
  producing hands/hats/hair covering faces and mutant arms.

### v0.18.6 — 2026-12-18
- **What/how:** Quality selector Standard/High/Max (more steps,
  gentler settings, Max adds automatic face+hand detail pass);
  multi-select delete (portraits/references protected); Continuous
  verified to auto-refine each image before the next round; stronger
  anatomy negatives.
- **Why:** trade speed for quality; raw first-pass output had too many
  hand/arm mutants.

### v0.18.5 — 2026-12-18
- **What/how:** Admin declutter — update/engine controls at top,
  owner search shows counts + character rows only, images browsed in
  the gallery via owner filter.
- **Why:** search listed 1,437 images on the left, pushing the Update
  button pages down and duplicating the gallery.

### v0.18.4 — 2026-12-18
- **What/how:** Keeper folder setting with multi-select/single copy of
  keeper images to a local folder (copies only); Continuous candidates
  option generating one at a time until Stop or dropdown change.
- **Why:** keepers deserved a home outside the gallery; queue-and-walk-
  away generation beyond batches of 12.

### v0.18.3 — 2026-12-17
- **What/how:** Local/Remote engine switcher — point the studio at a
  rented machine's engine through a private tunnel, with connection
  test and session cost-ticker estimate.
- **Why:** bigger models (e.g. Krea) need a bigger GPU than the local
  laptop; same studio, characters, and gallery either way.

### v0.18.2 — 2026-12-17
- **What/how:** Edit region — paint over part of an image, describe
  what to add, only that region repaints.
- **Why:** add a hat, a ball in empty hands, fix one area without
  regenerating the whole picture.

### v0.18.1 — 2026-12-17
- **What/how:** Owner stamps on every character/image (admin for now),
  live Admin owner search, selected-character Edit/Generate actions,
  gallery multi-select assign-to-character.
- **Why:** future multi-user/website plumbing built now, not as
  placeholders.

### v0.18.0 — 2026-12-17
- **What/how:** Characters tab shows character cards on the right;
  Create renamed Generate (images only, personality moved to
  Characters); Edit split into Image | Character sub-tabs; Upload for
  images/blending only.
- **Why:** each tab does one job; less clutter.

### v0.17.2 — 2026-12-17
- **What/how:** Uploads and Blended gallery tabs.
- **Why:** find imported and blended images quickly.

### v0.17.1 — 2026-12-17
- **What/how:** Startup fix plus red version-mismatch banner and
  hardened page init (helpers first, isolated steps, plain errors).
- **Why:** v0.17.0 shipped with dead tabs — a script error killed the
  page. Lesson: execute the page headlessly before every release.

### v0.17.0 — 2026-12-17
- **What/how:** Five sections (Characters/Create/Edit/Upload/Admin),
  Modified Auto/Manual sub-tabs, SFW/NSFW toggle pill on each image.
- **Why:** one long cluttered page had outgrown itself.

### v0.16.1 — 2026-12-16
- **What/how:** Minimum character age 21 everywhere (validation,
  bundles, messages).
- **Why:** 25 was arbitrary; 18 invites questionable ambiguity; 21 is
  clearly adult.

### v0.16.0 — 2026-12-16
- **What/how:** Portable character packages — export/import a whole
  character (manifest, portrait, reference, knowledge) as one
  `.character.zip`, format v1, validated safely on import.
- **Why:** "You put in the work, you get to keep your work" — characters
  as user-owned files that can move between installs and services.

### v0.15.0 — 2026-12-16
- **What/how:** Per-character knowledge files (upload/search), image
  import with SFW/NSFW rating, two-reference blend into someone new.
- **Why:** characters generated elsewhere were collecting dust; memory
  beyond a small text field; blending was impossible on the old site.

### v0.14.0 — 2026-12-16
- **What/how:** Character library — saved characters with presets,
  face spec, personality, backstory, likes/dislikes, portrait and
  identity reference.
- **Why:** first step from image tool to character system.

### v0.13.0 — 2026-12-16
- **What/how:** Favorites (star), full-screen lightbox, Favorites and
  Modified gallery tabs.
- **Why:** find keepers and edited versions in a growing gallery.

### v0.12.1 — 2026-12-15
- **What/how:** Gender/cup/cock-size presets matching familiar
  creator options (non-female results hit-or-miss on the local model).
- **Why:** creator parity people already understand.

### v0.12.0 — 2026-12-15
- **What/how:** Gallery (newest 48) / Originals / Archive tabs, live
  views, nothing deleted.
- **Why:** auto-refine originals were flooding the gallery.

### v0.11.0 — 2026-12-15
- **What/how:** Detail face + hands pass (detector-guided repair),
  one-click installer for the add-on.
- **Why:** targeted repair of eyes/teeth/hands, the classic glitch
  spots. It helped quite a bit.

### v0.10.0 — 2026-12-15
- **What/how:** "More detailed photos" toggle (eyes/teeth/hands
  wording + glitch negatives, on by default) and auto-refine passes
  after each generation.
- **Why:** eyes looked unrealistic, teeth badly done.

### v0.9.0 — 2026-12-15
- **What/how:** Refine light/strong second passes, identity strength as
  a percentage, candidate batches up to 12 queued one at a time.
- **Why:** upscaling made artifacts glaring; queue work and check back
  less often. Double strong Refine became the keeper recipe.

### v0.8.x — 2026-12-15
- **What/how:** AI upscale 2x/4x, Update UI button (restart dashboard
  in one click), Generate moved to the top of the panel.
- **Why:** keepers deserve print-size versions; updates should be one
  sequence with a visible version proof.

### v0.7.x — 2026-12-15
- **What/how:** Format (portrait/square/landscape/wide/tall) and
  resolution tiers with exact dimensions; direct eye-contact default
  for new personas; captions with dimensions/time.
- **Why:** Large (~2MP) proved the direct-generation sweet spot; XL/4K
  direct warps anatomy — refine and upscale instead.

### v0.6.x — 2026-12-15
- **What/how:** Engine Launch/Stop/Restart buttons with live status;
  identity add-on node-name fix.
- **Why:** no batch-file hunting; own bugs plainly when they happen.

### v0.5.0 — 2026-12-15
- **What/how:** Progress placeholder cards with live percentage, step
  count, and elapsed timer per candidate.
- **Why:** see rendering happen instead of staring at a frozen page.

### v0.4.x — 2026-12-15
- **What/how:** Pixel identity reference (Use this person), Use this
  setting, version badge, per-image SFW/NSFW flags with server-side
  SFW enforcement.
- **Why:** description-only characters drifted; identity needed the
  actual face, and SFW mode needed to be real, not cosmetic.

### v0.3.0 — 2026-12-15
- **What/how:** Creator presets (Random or pinned, lockable face spec)
  and the in-page Update button preserving data/settings.
- **Why:** familiar creator controls plus painless updates from the
  start. First working local version: photoreal model on a 6GB laptop
  GPU, SFW switch with PIN, ~1 minute per image.

