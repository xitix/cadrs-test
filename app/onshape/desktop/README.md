
## Building/running the importer separately

This repository does not vendor the 124 MB `cadrs-onshape` binary. Build it from a cadrs checkout:

```sh
cargo build -r -p cadrs_onshape
```

Then point the app at it:

```sh
CADRS_ONSHAPE_BIN=/home/xitix5r/Documents/business/admin_local_tools/CADrs_linux_buids/cadrs/target/release/cadrs-onshape \
  npm start
```

Without `CADRS_ONSHAPE_BIN`, the app falls back to `target/{release,debug}/cadrs-onshape` relative to
this project, then to `cargo run -p cadrs_onshape`.
