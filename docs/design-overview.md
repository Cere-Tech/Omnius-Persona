# Design overview

Direction: a character creator first, then per-character chat and
image/video generation, built around one idea — **characters are
user-owned portable packages** (manifest, portrait, identity assets,
knowledge, memory), not rows in someone else's database. The current
dashboard is the admin/Persona UI; a simpler public front-end comes
later, invite-only first, with age assurance before any public adult
access.

## Principles

- **Fictional adults only (21+).** Age-ambiguous terms are blocked in
  every mode. No real-person likeness models, imports, or blends —
  fictional/generated characters only.
- **Local-first.** Generation runs on your own GPU (ComfyUI) or a box
  you rent and control; the dashboard just sends jobs to an engine
  address, so Local/Remote is a switch, not a migration.
- **SFW switch is server-enforced**, not cosmetic: gallery filtering,
  direct-URL refusal, prompt blocking, and export refusal all happen
  server-side.
- **Memory you can read.** Per-character knowledge files today;
  retrieval, lorebooks, rolling summaries, and pinned memories later —
  all user-visible and editable, exported in the bundle.
- **Transparent by default.** The format spec, what a bundle contains,
  what leaves the device, and known limitations are documented here in
  the open.

## Roadmap sketch

1. Character library, knowledge files, image import/blend (done)
2. Portable export/import bundles (done, format v1)
3. Local/Remote engine switcher (done)
4. Per-character LoRA training on rented GPU
5. Chat layer (hosted open models first), group chats with a visible
   speech queue, cast bundles
6. Video, voice, 3D presence

## Trust & safety posture (for any future public version)

Reporting with auto-quarantine pending review, false-report weighting,
bundle flagging/revocation via content hashes, layered public-figure
likeness checks, upload scanning (magic bytes, size, zip-slip), and
age assurance before public adult signup. An open format cannot be
remotely disabled everywhere; the defense is every participating
platform refusing flagged content.


## Community Characters registry (future phase, design only)

Persona installs will be able to browse and one-click import free public
characters through a GitHub-hosted public manifest (name, thumbnail,
description, tags, creator, bundle URL, sha256 checksum, status) —
the same mechanism as update checking. Public assets are SFW only,
enforced by the SFW export path; once imported, the copy is yours.
Publishing starts as a reviewed pull request to the registry repo,
with creator attestation (fictional, 21+, no real-person likeness),
automated format/SFW checks later, and the reporting +
auto-quarantine + hash-revocation system above applied to listings:
Persona installs refuse flagged/revoked bundle hashes at import. GitHub first
(free, versioned, transparent); the manifest format is the standard,
so hosting can move if it outgrows GitHub. Not built yet.

## Commitments / vision

See [../VISION.md](../VISION.md) for the full statement. In short:

- **Model-agnostic:** swap in a new/better model with a minor change as
  models improve; characters, gallery, and bundles outlive every model.
  We build the layer above the model, not a product that is one model.
- **Quality:** better on average across the board, with a commitment to
  eventually surpassing everyone else.
- **Open source, unbreakably:** open-source technology and resources —
  code, format spec, documentation, and eventually models.
- **Give back:** if broadly adopted, invest in our own hardware good
  enough to train our own models from scratch and release them open
  source, like Lustify, so the whole community shares the benefits.

## Video-first chat (future phase, design only)

Chat is envisioned as a **video call**, not a texting thread: the user
types or talks, the character answers face-to-face. Pipeline: local
speech recognition (Whisper-class) -> chat model grounded in the
character's personality, knowledge, and memory -> streaming TTS in the
character's own fictional voice -> real-time portrait animation
(LocAvatar-class) lip-synced to the audio. Streaming end to end with
under ~1s to first response, and barge-in interruptibility like a real
call. Modes escalate by presence — video, voice, text — same character
and memory, with per-minute cost shown transparently in every mode.
The SFW switch governs the whole call server-side (prompt, voice,
avatar, memory separation). Real-time avatar engines currently need
Linux + a 4090-class GPU, so video presence belongs to the rented-GPU
phase; some engines' model licenses are private-use only, so the call
layer stays model-agnostic with clean-license alternatives evaluated
before anything ships. The character package carries every sense:
portrait, voice, personality, knowledge, memory, and 3D model/recipe.
