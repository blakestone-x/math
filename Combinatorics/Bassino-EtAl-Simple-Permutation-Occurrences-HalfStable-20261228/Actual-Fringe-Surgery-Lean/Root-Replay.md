# Independent fresh root replay

December 27, 2026 UTC. After restoring the pinned compiler and all 8,286 Mathlib cache artifacts, a fresh source directory and the provided wrapper compiled `SimpleInflation.lean`, `FringeSurgery.lean` and the standalone `Check.lean`. Both compilation exit statuses were zero and the importer passed. 69 unique checked declarations: 54 report [propext, Classical.choice, Quot.sound], 5 [propext, Quot.sound], 7 [Quot.sound], 3 no axioms. No warning/error, no admission or custom axiom declaration in the actual source and importer. The fresh compiler version, dependency pins and exact four source SHA256s verified:

- SimpleInflation.lean d783a289f5f2afb22f0fe5c92d7a8c9062910ec85dc96cea02c6171623c05033
- FringeSurgery.lean 6eee221ad8da239a0438642e326844367c7fc452ec2f103dc59ba660c0eb0dae
- Check.lean 519b068137ccb253cb799561ce8784604ab847560aa137a8de8aa0aeece2c189
- build.sh bf6a63ac5613e506e89de984383104dfdf1b1128cdd1870e214639aeffb51db7

Root log SHA256 5468d889ccc2f8c8cb7ed7901ac90f2bfc9b1737ba23d903a59bace269b943e7 before formatting. No probabilistic or asymptotic theorem is asserted Lean-checked. Local pinned environment replay, not public CI.

