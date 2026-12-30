# Verification scope and receipt

All mathematical source modules Support→Enumerate→Bound→Final→Layers→Domain→Exec→Search→Run were checked with pinned Lean 4.30.0-rc1 (commit 714601baf118066cbf3f282361339c6d06665b2a), Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Final Domain source cleaned and separately replayed EXIT0 without warning; executable last three combined source modules separately replayed from root-compiled preceding dependencies EXIT0 without warning (22 reports). The final independent whole-package source and importer replay is the publication gate.

Expected exact source axiom report distribution:
| Module | Standard three | propext, Quot.sound | propext alone | None | Total |
|---|---:|---:|---:|---:|---:|
| Support | 11 | 6 | 1 | 1 | 19 |
| Enumerate | 11 | 0 | 0 | 0 | 11 |
| Bound | 5 | 0 | 0 | 0 | 5 |
| Final | 5 | 2 | 0 | 0 | 7 |
| Layers | 6 | 0 | 1 | 0 | 7 |
| Domain | 5 | 7 | 0 | 0 | 12 |
| Exec | 7 | 0 | 0 | 0 | 7 |
| Search | 8 | 0 | 0 | 0 | 8 |
| Run | 6 | 0 | 1 | 0 | 7 |
| **Total** | **64** | **15** | **3** | **1** | **83** |

The standard three are propext, Classical.choice and Quot.sound. All reports standard or fewer; no sorry/admit/native_decide or added axiom. Independently re-importing the nine modules should yield the identical 83 reports, 166 total. build.sh syntax checked with bash -n and adapted from the previously validated exact report parser; no public CI claim.

Exact formal scope: actual nearest improving single-variable pivot path for arbitrary finite variable and value sets, explicit variable domains, feasible-state-only local dependency, degree-bounded undirected neighbourhoods, exact rational objective and effective improvement decision procedure. Deterministic support enumerator cardinal at eligible depth d ≤ choose((2Δ+2)d,d); actual finite state layer cardinal ≤ q^|S|; exact path recovery and first-success search return a shortest full path with genuine local optimum, universal finite-state bound for termination fuel rather than requiring ell as input. Machine-model complexity and PLS hardness are prose.

Independent verifier ran the exact portable wrapper on the pinned locally prepared dependencies: exit 0, 83 declarations and 166 matching source/importer standard-or-fewer axiom reports. [Replay receipt](portable-replay-receipt.txt). No hosted CI claim.
