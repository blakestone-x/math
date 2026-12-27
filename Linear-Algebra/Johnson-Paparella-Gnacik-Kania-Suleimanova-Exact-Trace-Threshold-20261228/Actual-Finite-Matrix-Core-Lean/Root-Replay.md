# Independent fresh Lean replay

December 27 2026 UTC. Exact pinned Lean 4.30.0-rc1 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Actual source compiled in a fresh directory, EXIT0, standalone importer PASS, 52 distinct axiom reports all [propext, Classical.choice, Quot.sound]. No warnings/errors, no `sorry`, `admit` or custom-axiom declaration. Exact SHA256:

- Suleimanova.lean 79d866958471374068a9760f3a14d86f149dc35304375605162df11262bf3d20
- Check.lean 78fd3c6416b0217976843d545bbb74d37bb147196c1f4260b7a57a064761b253
- build.sh abf05022883c4cca7d0ed6c307a4345d3a3b1a06b12a52fa13cd42b22cf1f01e
- root replay log ec32529bb9b381c2e1a07fbfdadbddc86c221549154ea46d1938e0ed4eafdd8c

The source includes actual majorization, conditional even PSD block and charpoly, odd matrix lifting, rank-one obstruction and sharp boundary witness, Fourier diagonal estimate. No unconditional Schur–Horn construction or orthonormality claim is made. The author's independent successful compile used the same exact source.
