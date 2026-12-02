# SolidCraft adapter

The bridge is intentionally external. CADRS already has `import-step` and `export-step`; SolidCraft
JSON is only a container for an embedded STEP import feature.

Flow:

```
solidcraft.json  --(read embedded STEP)-->  import-step  -->  CADRS
CADRS  --(export-step)-->  solidcraft.json (format solidcraft/21, one import feature)
```

`solidcraft_json.rs` is the moved reference implementation. It only needs `serde_json`; replace
CADRS' internal `sanitize` helper with a local filename sanitizer.

Limits (kept explicit, not guessed):
- input must be `solidcraft/21` with exactly one active embedded STEP import;
- no parametric SolidCraft histories are translated;
- output carries geometry only, not CADRS feature history.
