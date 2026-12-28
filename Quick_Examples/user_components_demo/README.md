# User-Defined JSON Components Demo

This demo shows how to plug a custom ("black-box") component into a Fluigi
design without modifying the 3DuF primitives server.

## Files

- `lib/MyGadget.json` — user-defined component `MyGadget` (ParchMint v1.2).
  The filename stem (`MyGadget`) is the entity name that top-level designs
  reference. Every `entity: "PORT"` component inside the JSON becomes an
  external terminal of the black box; the top-level `x-span` / `y-span`
  (or `params.width` / `params.length`) is the black-box bounding box.
- `TopDesign.mint` — a MINT design that instantiates `MYGADGET gadget_1`
  and connects three flow channels plus one control line to its terminals
  `1`, `2`, `3` and `4`.

## Expected terminals

`MyGadget.json` declares four ports (matched by their `name` field):

| label | layer    | offset (x, y) |
| ----- | -------- | ------------- |
| 1     | FLOW     | (0, 2500)     |
| 2     | FLOW     | (0, 7500)     |
| 3     | FLOW     | (20000, 5000) |
| 4     | CONTROL  | (10000, 0)    |

Bounding box: `x-span = 20000`, `y-span = 10000`.

## Running the demo

```bash
poetry run fluigi compile_mint TopDesign.mint \
    --component-library lib/ \
    -o out/
# → out/TopDesign/TopDesign_fromMINT.json
```

The compile step:

1. Parses `TopDesign.mint`.
2. For every component, consults `lib/` first; if a matching
   `<Entity>.json` file exists, its `x-span`, `y-span`, and external
   ports are used. Otherwise it looks in the default `user_components/`,
   then the 3DuF primitives server, then the local fallbacks.
3. Raises `UnsupportedComponentGeometry` if an entity could not be
   resolved, naming the component and its missing ports.

## Negative example

Remove the `--component-library lib/` argument (or point it at an empty
directory) and re-run. The compile stops with
`UnsupportedComponentGeometry` for `gadget_1 (MYGADGET)`.

## Notes

- This is a *black-box* integration: Fluigi uses the component's bounding
  box, params, and terminals to place and route, but does not expand or
  merge the internal features of a multi-terminal part such as MyGadget.
  Parts with one FLOW terminal and internal geometry are expanded after PR
  (Neptune `docs/LIBRARY_TAP_PARTS.md`).
- Port labels must match between the custom JSON and the top design: the
  top design's `CHANNEL ... to gadget_1 1` reaches the terminal whose
  label is `1`, which is derived from the `name` of the PORT component
  inside `MyGadget.json`.
