# Omnius Persona — requirements, stated plainly

No surprises after download. Persona is built to run **locally with
your own machine's resources or plugged into remote rendering
hardware**, and to switch easily between the two. This page says
exactly what each feature needs, what is optional, how big the
optional downloads are, and what license each piece carries.

**The Persona app itself is tiny:** Python 3 standard library only,
no pip installs, about 2 MB plus ~0.5 MB of bundled default seed
assets (eleven SFW Hair/Wardrobe/Settings starter references in
`examples/default-assets/`, with provenance note). Everything heavy
is an engine or model *you* choose to add. Nothing optional is ever
downloaded silently. Provenance ID stamping is built in (stdlib,
no download, no network): a local sidecar file only.

## Local tiers

### Tier 0 — Dashboard only (any computer)

Characters, Gallery/asset library, Chat UI, portable bundles,
Sculpt viewer, and the **Clean Model Pipeline** (parametric body,
procedural hair cards, GLB export — CPU, seconds).

- CPU: any modern processor · RAM: 2 GB free · GPU: none
- Disk: ~100 MB app + your images/models (grows with your library)
- Network: none required; fully offline

### Tier 1 — Local image generation (SDXL via ComfyUI)

Photoreal generation, identity reference, refine/detail/upscale,
reference sets, pose lock.

- GPU: NVIDIA with **6 GB VRAM minimum** (low-VRAM mode, one image
  at a time, ~1–2 MP sweet spot); 8–12 GB noticeably faster/larger
- RAM: 16 GB recommended · Disk: ComfyUI ~2 GB + checkpoint
  ~6.5 GB (SDXL) + optional packs below; budget ~15 GB
- CPU-only generation is technically possible and practically
  miserable (tens of minutes per image). Not recommended.

### Tier 2 — Local chat model (optional)

Character chat through any OpenAI-compatible endpoint; the easy
local route is Ollama with a small model (e.g. a ~4B model, ~3 GB
download, or ~3B, ~2 GB for speed).

- GPU: shares VRAM with image generation — on 6 GB they take turns
- RAM: 8 GB+ · Disk: 2–5 GB per chat model
- Without a chat model, Chat runs a built-in demo echo.

### Clean Model Pipeline (included, Tier 0)

Built-in parametric engine: CPU only, no downloads, seconds per
build, ~250 KB GLB. Optional external clean engines below upgrade
individual stages; none is required.

## Remote tiers (rented GPU, pay per hour)

Persona's Local/Remote switcher, cost ticker, balance tracker, and
idle auto-pause exist so remote power never bills by surprise.
Prices vary by provider and change often — treat these as orders of
magnitude, verify before loading credit, and note credits at most
providers are **non-refundable** and storage usually bills a little
even while paused (roughly $0.10/GB/month; 100 GB ≈ $10/month).

| Tier | Typical hardware | What it unlocks | Rough cost |
|---|---|---|---|
| Remote 24 GB | RTX 4090 / A30 / L4 class | Krea-class image models, character LoRA training (~1 hr/character), identity edit, video/3D experiments one at a time | ~$0.30–0.60/hr |
| Remote A100 40 GB | A100 40 GB | Bigger models resident, faster LoRA/video, TRELLIS.2 image-to-3D | ~$0.80–0.90/hr |
| Remote A100 80 GB | A100 80 GB | Everything resident at once — image + identity + ControlNet + chat + voice + 3D, no model swapping | ~$0.90–1.50/hr |

Remote disk: budget 60–100 GB for models (image checkpoint,
encoders, LoRAs, voice/video/3D weights). Download keepers and
trained LoRAs home every session; a zero balance can delete the box.

**Adult-use note:** if you generate adult content, confirm in
writing that your provider permits it *before* loading credit.
Several well-known GPU clouds ban it in their terms. The rented
generator must do **SFW and NSFW in one model**, no swapping
(separate models caused endless identity mismatch). Status as of
2026-12-23: written adult-use permission is pending from
JarvisLabs; SaladCloud has said yes in writing (fallback).

## Optional packs

| Pack | Size | License | Required? | What it does |
|---|---|---|---|---|
| ComfyUI | ~2 GB | GPL-3.0 (separate program) | For local images | Image engine Persona talks to |
| SDXL checkpoint (e.g. Lustify v9) | ~6.5 GB | Check the checkpoint's own terms | For local images | Photoreal SFW+adult in one model |
| IPAdapter Plus Face + CLIP Vision | ~3.4 GB | Apache-2.0 / model terms | Optional | Identity from a reference photo |
| Impact Pack detailer + detectors | ~200 MB | GPL-3.0 / detector terms | Optional | Face + hands detail pass |
| 4x-UltraSharp upscaler | ~67 MB | Model terms | Optional | AI upscale 2×/4× |
| Pose-lock ControlNet (OpenPose SDXL) | ~774 MB | Model terms | Optional | Skeleton-locked poses/reference sets |
| Ollama + small chat model | 2–5 GB | MIT / model terms | Optional | Real character chat locally |
| NAVER Anny (external) | ~1 GB class | Apache-2.0 code / CC0 assets | Optional | Parametric body fitting upgrade |
| Google GNM Head (external) | ~3.5 GB checkpoints | Apache-2.0 | Optional | Photo-fitted parametric face |
| SkinTokens / UniRig (external) | GPU weights, 8–14 GB VRAM | MIT | Optional | Auto-rig arbitrary meshes (rented GPU) |
| TRELLIS.2 (external) | 24 GB+ VRAM | MIT (gated dependencies) | Optional | Image-to-3D garments/props (rented GPU) |
| Humanoit (browser) | ~186 MB companion | MIT code; some packs publisher terms | Optional | Manual 3D sculpting; recipe bundles strip restricted parts |

External engines are **detected, never bundled** — their licenses
and notices stay theirs, and Persona's built-in fallbacks keep
working without them. Persona deliberately never bundles
noncommercial-weights tools (SAFE-Hair, FLAME, SMPL and kin) that
would encumber your characters.

## Per-feature summary

| Feature | Runs on | VRAM | Disk |
|---|---|---|---|
| Dashboard / characters / bundles | CPU | — | ~100 MB + library |
| Clean Model Pipeline | CPU | — | ~250 KB/build |
| Sculpt GLB viewer | CPU/browser | — | model size |
| SDXL generation + identity + detail | Local GPU | 6 GB+ | ~15 GB with packs |
| Reference sets (pose lock) | Local GPU | 6 GB+ | +774 MB pack |
| Chat (small local model) | CPU/GPU | 0–6 GB | 2–5 GB |
| LoRA training | Remote GPU | 24 GB class | dataset + 50–300 MB/LoRA |
| Krea-class generation | Remote GPU | 24 GB class | ~20 GB models |
| Voice / video / image-to-3D | Remote GPU | 24–80 GB | varies, budget 60–100 GB total |

*Last updated 2026-12-23 (documentation audit; current release
v0.21.4, published as Latest 2026-12-22). Prices are indicative; provider
terms and model licenses are the source of truth — read them before
spending or sharing.*
