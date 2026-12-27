# Independent fresh combined Lean replay

December 27 2026 UTC. Exact module sources compiled in a fresh source/object directory, both EXIT0 and standalone importer PASS. 112 distinct checked declarations: 104 standard propext, Classical.choice, Quot.sound; eight propext and Quot.sound. No warnings/errors or admission/custom axiom tokens. SHA256:

- Suleimanova.lean 79d866958471374068a9760f3a14d86f149dc35304375605162df11262bf3d20
- SuleimanovaFourier.lean 3a4c93b16b5cbbd80cabbcc39798d55b5ca96d068380fa3fad7049439fc5238b
- Check.lean 62767b3dcbfaeb4d7053c39e15c8a8c0b92bc8b8976b773345f8a6d1d716dacf
- build.sh 20df9f7cbdb78844a664dc79ece8d8fa29b04dae001e5bbe613cb50dda9c4e8d
- root log a69f364314718f8220ad06d4fbda4699d8b6d4e83770d292e8e3dd410b5bfb80

Actual final `conditional_even_spectrum` has a classical real HornContract argument and explicit pair/gap conditions; output A.IsHermitian, Mathlib doublyStochastic membership, exact charpoly product and strict positivity if total negative magnitude <1. Real Fourier basis orthogonality now proved, not assumed. Remaining classical existence and assignment are not formalized; full theorem remains written proof. Local pinned replay, not public CI.
