# Supplemental replay for batch 1009

The independent pure-JavaScript replay of the final step-five sector has completed. Both steps four and five now agree byte-for-byte with the frozen native terminal records. The final sector visited 10,631,810 terminal nodes and had zero cutoffs. This does not change the statement of batch 1009.

The original [nine-distance proof](../../notes/Fathom-proof-batch-2026-12-11-1009utc.md) contains the replay engine and exact geometric certificates. The [steps 4–5 packet](../n18-h10-nine-steps45-1009/theorem.md) can reproduce the pure check with `python3 verify.py --pure`. SHA-256 and counts for both sectors are recorded in `pure-match.json`.
