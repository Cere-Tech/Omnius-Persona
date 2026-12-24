# Portable character format v1

A character is a file you own: `<name>.character.zip`, loadable by any
tool that implements this spec. No platform lock-in — you put in the
work, you keep your work, and she can grow with you across services.

## Bundle contents

```
<name>.character.zip
  manifest.json          (required)
  portrait.<ext>         (optional: png/jpg/jpeg/webp)
  reference.<ext>        (optional: identity reference image)
  knowledge/<files>      (optional: .txt/.md/.csv/.json, directly in folder)
```

## manifest.json

```json
{
  "format": "portable-character",
  "format_version": 1,
  "exported_at": 0,
  "character": {
    "name": "Maia",
    "age": 28,
    "presets": {},
    "face_spec": {},
    "personality": "",
    "backstory": "",
    "likes": "",
    "dislikes": "",
    "lora_filename": null,
    "lora_trigger": null
  },
  "portrait":  {"file": "portrait.webp",  "rating": "sfw"},
  "reference": {"file": "reference.webp", "rating": "sfw"},
  "knowledge": ["maia-notes.md"],
  "owner": {"username": "admin", "user_id": "admin"}
}
```

Rules:

- `format` must be `portable-character`; readers reject unknown
  `format_version` values rather than guessing.
- Characters are **fictional adults: `age` must be 21-120**. Bundles
  outside that range are refused on import.
- `portrait`/`reference` ratings are `sfw` or `nsfw`; SFW mode refuses
  to export or display NSFW-flagged assets.
- Knowledge files are plain text (txt/md/csv/json) so any tool can read
  them; they are data, never instructions, and importers must treat
  them that way (prompt-injection hygiene).
- Importers validate before writing anything: readable zip, manifest
  present and sane, no zip-slip paths, size caps (200 MB total,
  25 MB/image, 20 MB/knowledge file), real image magic bytes, listed
  files present. Import always creates a new character; it never
  overwrites an existing one.
- `owner` is optional in v1 (older bundles import as the local owner).


## Package v2 — 3D recipe bundle (planned, spec only; v1 unchanged)

v2 is additive: v1 bundles keep importing, and a v2 bundle without a
`model/` folder is just a v1 character. No format break.

### Why a recipe instead of shipping the sculpted mesh

3D editors mix ingredients with different terms. Humanoit's code is
MIT, but publisher character packs, base meshes, and rig data inside
it carry terms that travel with exports. Private use is unrestricted;
redistribution may not be, and derivatives (including meshes passed
through image-to-3D tools such as TRELLIS) inherit the restriction.
Meanwhile the creator's own work — proportions, control values,
measurements, hair grooming, garment patterns, textures, references —
is theirs and freely tradeable. So v2 ships the recipe, not the
restricted ingredients: a recipe card, with restricted ingredients
sourced locally by each receiver under their own licenses.

### Bundle layout

```
<name>.character.zip
  manifest.json            (format_version: 2)
  portrait.<ext> / reference.<ext> / knowledge/   (as v1)
  model/
    recipe.json            control values, measurements, Humanoit
                           version, sculpt notes, rating
    hair/                  grooming data created by the author
    garments/              sewing patterns created by the author
    textures/              author's own textures
    materials/             author's PBR material sets per part
                           (skin/hair/garments): baseColor, normal,
                           roughness, AO, emissive maps + material
                           parameters (roughness/metallic factors,
                           alpha mode, subsurface tint). Fills the
                           gap when an editor export drops skin or
                           material detail: the recipe carries the
                           maps, import reapplies them locally.
                           Maps may be authored, photographed, or
                           estimated from one flat texture (e.g.
                           Comfy Tatami, Apache-2.0, estimates
                           base/normal/roughness/AO); origin and
                           tool are recorded per set in LICENSES.md
    references/            front/side/back/face reference set
    clean.glb              clean-stack (MPFB/MakeHuman CC0) rigged
                           model fitted to the same measurements,
                           for instant viewing without Humanoit
    LICENSES.md            license manifest: every part + its terms
```

Restricted publisher mesh/rig data MUST NOT be included. Exporters
strip it; importers refuse bundles whose license manifest declares
restricted parts as redistributable.

### Round-trip rebuild

On import Persona shows `clean.glb` immediately and offers
"Rebuild in Humanoit": the recipe is replayed in the receiver's local
Humanoit (control values via its project/MCP interface), regenerating
the original sculpt with locally licensed assets. Loss points, stated
honestly: slider-driven characters restore near-perfectly; freeform
hand-sculpted detail beyond sliders is approximated from references;
Humanoit version mismatch may shift results — `recipe.json` records
the version and importers warn on mismatch.

### License manifest

`model/LICENSES.md` lists each part, its origin, and its terms
(e.g. recipe/textures/patterns: author's, shared under the bundle's
stated terms; clean.glb: CC0 base, author's output unclaimed).
Receivers must be able to tell, without guessing, what they may share.

### Sharing guidance

Share recipes, clean GLBs, author textures/materials/patterns/
references. Material maps estimated from the author's own images
are the author's to share; maps extracted from restricted publisher
packs are not — record origin per set.
Do not share raw exports built on restricted publisher assets, or
derivatives of them, unless those terms explicitly allow it.

## Planned extensions (not in v1)

SFW portrait variant, reference image sets, LoRA file + base-model
family, lorebook entries, pinned/summarized memory, chat transcripts,
media index, and multi-character `.cast.zip` bundles. Extensions will
be additive and versioned; v1 bundles must keep importing.

## Relationship to Vessara and the Packet Protocol (planned)

The v2 `model/` recipe direction is expected to align with
**Vessara**, Omnius's planned character-body packet layer (canonical
body packet plus per-consumer adapters; Persona is its first
consumer, design-stage). Character bundles are also a natural payload
for the planned **Omnius Packet Protocol** (common envelope,
capability negotiation, signed packets; spec v0.1 design-stage).
Neither changes v1: bundles stay plain, portable files that work
with no Omnius service running.
