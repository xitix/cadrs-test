# Onshape adapter

The importer app in `app/onshape-desktop/` is the external tool. It logs into Onshape, scrapes a
document, runs the cadrs Onshape importer, and writes a `.cadrs` + STEP + report.

The harness consumes its outputs:

1. open the produced `.cadrs` via `open-cadrs`;
2. export STEP via `export-step`;
3. compare with Onshape's own STEP export (volume, area, bbox, faces);
4. optionally show the feature timeline and the reports.

The UI is not part of CADRS and should be published from a separate repository.
