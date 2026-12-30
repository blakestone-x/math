# Verification

Full.lean 11624 bytes SHA-256 af8d2bdee32406f80e289aaf543b16fa1b91f07353aece15c69a7ebf86cbd7f5. Check.lean 1185 bytes SHA-256 4920344e3b5dd0bedff586c401a7c329c55fb1a1d6c652b12aeb6b799805e68d.

Full source compiled cleanly by Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. 23 reports, 13 standard all three, four propext+Quot.sound, three Quot.sound, three none. No warnings, errors, admissions, new axioms or native_decide. Reproducible fresh-build script checks dependency pins and exact theorem/axiom report matching with the separate importer.

This is the full mathematical Q10 classification for finite and infinite sets, empty and singleton included, under the maps-on-right and even nonunitary right-act convention. Positive embedding extension works in arbitrary carrier universes. The source's historical priority correction and unrelated left/order-preserving questions remain outside formal scope.

Independent verifier ran the exact portable wrapper on the pinned locally prepared dependencies: exit 0, 23 declarations and 46 matching source/importer standard-or-fewer axiom reports. [Replay receipt](portable-replay-receipt.txt). No hosted CI claim.
