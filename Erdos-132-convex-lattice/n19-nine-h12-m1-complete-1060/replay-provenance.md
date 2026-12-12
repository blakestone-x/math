# Replay provenance

The fresh raw767 census and full5650-visit grouped replay completed before terminal search. All29 newly attempted initial-cutoff masks closed at fixed20000 nodes per chamber (470184 visits); these were never used as a substitute for complete raw coverage.

The complete376-mask forward and reverse runs were interrupted by an environment restart after respectively321 and185 complete JSON rows. Each retained receipt was parsed and checked to be the exact prefix of the regenerated376-path list, with all recorded rows closed. Only the remaining55/191 paths were resumed at the same budget, appended in original order. Any interrupted unrecorded mask was rerun from its start. This is completion across a restart, not a claim of uninterrupted execution.

`verify.py` regenerates the entire census, grouped search and terminal inputs and runs fresh whole forward/reverse traversals by default. `--compact` still reruns the raw/grouped stage and all witness/source/coverage checks but reconciles saved terminal receipts instead of rerunning terminal searches; it labels that distinction in its output. Reverse traversal is not an independent solver implementation.
