# Reproduce the batch 1109 enumerations

The checker expects Python 3 and Node.js. The terminal searches can be long; place temporary files on storage with sufficient space. The documented commands assume this directory is the working directory.

- `python3 audit.py ../n19-h14-m4-complete-1109 --recount`
- `python3 audit.py ../n19-h15-m5-eight-complete-1109 --recount`

The audit independently enumerates the entire universe of diameter graph types in Python and JavaScript, compares graph-specific caps and JavaScript mask counts, and verifies that the receipt table covers the selected type IDs exactly once. The CSV columns are type ID, necessary masks, grouped visits, residual rows, distinct terminal masks, C9 exclusions, first-search inputs, first-search visits, retry inputs, retry visits. No partial or cutoff terminal line is accepted. This table is a summary of exact solver runs, not a replacement for rerunning the solver.

Replay the exact search by running `python3 verify-finish.py` inside the fourteen-hull folder, or `python3 verify-stream.py` inside the fifteen-hull folder. Either takes `--indices i,j,...` for selected rows. The bounded temporary-file batches do not change the mathematical search. Earlier shards used different grouped chunk sizes, so grouped visit and resulting terminal counts can differ between a fresh replay and the aggregated receipt table. Each replay must close every required case. These are computer-assisted proofs, not Lean formalizations.
