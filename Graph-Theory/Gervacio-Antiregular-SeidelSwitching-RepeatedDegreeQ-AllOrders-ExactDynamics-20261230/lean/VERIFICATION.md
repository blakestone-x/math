# Verification report

Pinned Lean 4.30.0-rc1, commit 714601baf118066cbf3f282361339c6d06665b2a. Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Root independent clean build/source and separate importer replay all passed; I separately checked the actual source/importer log pairs with the exact same name/axiom-set matching code supplied in build.sh. 406 unique theorem reports within source modules and 406 matching import reports, 812 total. No warning, error or untrusted axiom in any of those logs.

| Module | Standard three | propext, Quot.sound | propext only | Quot.sound only | None | Total |
|---|---:|---:|---:|---:|---:|---:|
| Full | 20 | 11 | 3 | 0 | 17 | 51 |
| Peak | 31 | 12 | 8 | 0 | 0 | 51 |
| Graph | 66 | 17 | 14 | 0 | 6 | 103 |
| Iso | 3 | 2 | 2 | 0 | 0 | 7 |
| IsoLower | 15 | 2 | 1 | 0 | 0 | 18 |
| IsoPre | 8 | 0 | 0 | 0 | 0 | 8 |
| OddGraph | 31 | 3 | 4 | 1 | 3 | 42 |
| OddBlock | 17 | 0 | 1 | 0 | 0 | 18 |
| OddEarly | 14 | 2 | 0 | 0 | 0 | 16 |
| OddTerminal | 20 | 0 | 4 | 0 | 0 | 24 |
| OddBase | 6 | 2 | 2 | 0 | 0 | 10 |
| OddFinish | 24 | 1 | 2 | 0 | 0 | 27 |
| OddLarge | 6 | 0 | 3 | 0 | 0 | 9 |
| OddIso | 7 | 0 | 0 | 0 | 0 | 7 |
| OddDynamics | 6 | 0 | 0 | 0 | 0 | 6 |
| OddFinal | 9 | 0 | 0 | 0 | 0 | 9 |
| **Totals** | **283** | **52** | **44** | **1** | **26** | **406** |

“Standard three” means exactly propext, Classical.choice, Quot.sound. Importer distribution identical; combined totals respectively 566,104,88,2,52.

The Mathlib manifest dependency revisions were checked directly:
- plausible 264309b5c0c10e569025a53ab6440a45c03133e4
- LeanSearchClient c5d5b8fe6e5158def25cd28eb94e4141ad97c843
- importGraph 4411c5f89c797401c609b3a946c8874569e69731
- proofwidgets 82d457fb3bdd9efadbae06608ff337d689efdddf
- aesop f74c7555aaa94eadd7b7bff9170f7983f92aac21
- Qq 7aa86cb20b8458748dc24d55dab2d7ea01161057
- batteries bf597c77bf9b8e66720d724928207f5911533113
- Cli f7d0ca7c926cdde0562af20394dd25d028b839a5

Portable build.sh syntax checked with bash -n; its report validator was independently executed against all actual root replay logs and passed exact per-module report counts and equality. The script itself was not rerun end-to-end by this read-only worker; root's separate fresh replay is the actual compile evidence. No network operations in build.sh; requires prepared Mathlib cache and package dependencies.

Complete mathematical scope: actual canonical graph initial condition and Q selector, labelled T/P all orders n>=2, arbitrary graph isomorphism T/P all orders n>=2, fixed singleton. No proof of unrelated selector R or arbitrary initial graphs; human review and novelty remain separate.


Subsequent independent verifier replay: fresh local source directory with all 33 Git blob IDs matched against immutable public commit `cc33e14bea49420e6e3c38674086ccc475d05cfb`. The exact portable wrapper exited 0 using locally prepared pinned dependencies. Its validator passed all 406 theorem declarations and 812 matching source/importer reports. [Full receipt](clean-source-portable-replay.txt). This is a local clean-source reproduction, not hosted CI.
