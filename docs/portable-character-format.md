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

## Planned extensions (not in v1)

SFW portrait variant, reference image sets, LoRA file + base-model
family, lorebook entries, pinned/summarized memory, chat transcripts,
media index, and multi-character `.cast.zip` bundles. Extensions will
be additive and versioned; v1 bundles must keep importing.
