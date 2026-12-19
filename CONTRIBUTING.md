# Contributing

Thanks for your interest. The project is young; issues and small,
focused pull requests are welcome.

## Ground rules (non-negotiable)

- Characters are **fictional adults, 21+**. No features, examples, or
  test data involving minors or age-ambiguous characters.
- **No real-person likeness** replication: no celebrity/public-figure
  models, LoRAs, reference packs, or lookalike tooling.
- Example/screenshot imagery in the repo must be SFW and fictional.
- Never commit personal data: no `data/`, `config.json`, galleries,
  character bundles (except the bundled Maia example), model files,
  PINs, tokens, or credentials. `.gitignore` helps; check anyway.

## Development notes

- The app is stdlib-only Python (`app.py`) plus a single-page UI
  (`static/index.html`); keep it dependency-free.
- Every change must preserve: SFW server-side enforcement, the
  updater's allowlist + data preservation, and page init hardening
  (helpers before use, isolated init steps, version-mismatch banner).
- Bump `VERSION` in `app.py` and `PAGE_VERSION` in `static/index.html`
  together, add a README section describing the change, and **update
  `FEATURES.md`** whenever a change is significant — it is the basis
  for release notes and public documentation. Keep the most current
  info at the top/body (rewrite changed sections in place) and add a
  dated entry to the Change log at the end recording what changed,
  how, and why (when applicable); update its version/date stamp.
- Test by actually executing the page headlessly and running the
  server against fixture data — syntax checks alone have shipped
  broken pages before.
