# cadrs-test

External test/diagnostic harness for CADRS importers and exchange formats. It is deliberately
**not** part of `rvdende/cadrs`: CADRS should stay clean, and import formats change faster than the
CAD kernel.

## Why

Onshape is tolerant and keeps working around geometry/topology errors; CADRS is stricter. The
useful question is not only “does the part import?”, but **where the two approaches diverge**.
This project records that difference, so a kernel/developer fix can be reproduced from a fixture.

It also gives future formats (FreeCAD, SolidCraft, other CAD systems) one adapter contract instead
of adding each one to the CADRS application.

## Layout

```
app/onshape-desktop/       Onshape transfer app (Electron UI) — separate from CADRS
app/onshape-tools/         importer CLI/scripts copied from tools/onshape (no desktop app)
host/                      browser host harness using the CADRS `cadrs.api` postMessage API
adapters/solidcraft/       SolidCraft JSON bridge (STEP-level exchange, external)
fixtures/                  test documents, e.g. test_filet.cadrs
reports/                   generated comparison reports (ignored)
docs/                      API notes and wrapper testing guide
```

## Adapter contract

```
prepare(input) -> { cadrs?: File, step?: File }
compare(reference, actual) -> report
```

- **Onshape**: external importer produces a `.cadrs` and/or STEP file; the harness opens it through
  `open-cadrs` / `import-step` and compares geometry with Onshape's STEP.
- **SolidCraft**: JSON → embedded STEP → `import-step`; CADRS → `export-step` → SolidCraft JSON.
  No `solidcraft_json` code is required in CADRS.
- **FreeCAD** (future): same contract; one adapter, no CADRS changes.

## CADRS host API used

`cadrs.api` version 1, operations: `create-new`, `open-cadrs`, `import-step`, `save-cadrs`,
`export-step`. See `docs/web-wrapper-testing.md`.

## Wrapper decision

- The **generic host API** (`cadrs.api`, `host-controls`, viewer mode) belongs to CADRS/the wrapper
  and can stay in the CADRS fork.
- The **make3d-specific wrapper page** already has a separate home: `development/cadrs-wrapper`.
  This test project does not depend on it; it uses its own `host/host.html`.
- The Onshape desktop UI must not be added back to CADRS. It lives in `app/onshape-desktop/` and can
  be pushed to its own GitHub repository.

## First fixture: test_filet

`fixtures/test_filet.cadrs` (Sketch 1 → Extrude 1/2 → Fillet 1 → Chamfer 1) is the case where
CADRS' chamfer stops under the existing fillet while Onshape's chamfer cuts over the fillet.
Add the matching Onshape STEP export next to it and use it as a regression/report fixture.

## Not done yet

- headless runner and report schema;
- Onshape adapter wiring to the external importer binary;
- SolidCraft CLI/round-trip tests;
- FreeCAD adapter.
