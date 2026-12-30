# Gervacio repeated-degree Seidel switching: full all-order formalization

This package verifies exact labelled and graph-isomorphism dynamics for the **repeated-degree selector Q** in §7 of Severino V. Gervacio, *Seidel Switching of Connected Antiregular Graphs: Exact Dynamics and Self-Switches*, [arXiv:2612.42550v1](https://arxiv.org/abs/2612.42550v1). Start with the connected antiregular graph $A_n$, on labels $0,\ldots,n-1$, with adjacency $i\ne j$ and $i+j\ge n-1$. At every step, Seidel-switch exactly the vertices whose current degree occurs at least twice. The theorem answers which orders reach a fixed point and the exact transient and eventual cycle lengths for every order.

## Exact classification

Write $T$ for the least labelled preperiod, $P$ for the least positive labelled period, and $P_{\mathrm{iso}}$ for the least positive period up to arbitrary graph isomorphism. In every case the isomorphism preperiod is exactly $T$.

**Even order $n=2m$, $m\ge1$.** Put $k=\lfloor\sqrt m\rfloor$ and $r=m-k^2$, so $0\le r\le 2k$. Then

$$
T=k-1+t_r,\qquad P=p_r,\qquad P_{\mathrm{iso}}=\max(1,p_r/2).
$$

Here $t_r=0$ for $r=0,1,2,3$; for $r\ge4$, $t_r=r-1$ if $r\bmod8\in\{2,3,6,7\}$, and $t_r=r$ otherwise. The values of $p_r$, indexed by $r\bmod8=0,1,\ldots,7$, are

$$
(1,2,4,6,2,1,6,4).
$$

The even orbit is eventually labelled fixed exactly when $r\equiv0,5\pmod8$. When $p_r>1$, the half-period isomorphism is the explicit swap of the outermost reflected pair; distinct actual degree histograms exclude every smaller positive isomorphism period.

**Odd order $n=2m+1$, $m\ge1$.** For $k=\lfloor\sqrt m\rfloor\ge4$ and $r=m-k^2$, the labelled period is 1, and

$$
T=\begin{cases}
k & r=0\text{ or }r=2k,\\
k+2 & r=2k-1,\\
k+1 & 1\le r\le2k-2.
\end{cases}
$$

For the fifteen smaller orders $n=3,5,\ldots,31$, the exact $(T,P)$ are

$$
(1,1),(1,2),(1,1),(2,1),(3,1),(6,1),(4,1),(2,1),
$$

$$
(3,1),(4,1),(4,1),(4,1),(4,1),(6,1),(3,1).
$$

The isomorphism period is 1 for **every** odd order; for $n=5$ the two labelled states are isomorphic by swapping the extreme labels. The singleton is fixed.

## What is formally verified

- **Even labelled:** `EvenSwitchGraph.actual_even_labelled_classification` in `Graph.lean` proves the complete even labelled classification on the literal canonical threshold graph and actual repeated-degree selection.
- **Even isomorphism:** `EvenSwitchGraph.actual_even_iso_classification` in `IsoPre.lean` proves the exact even isomorphism cycle and preperiod for arbitrary vertex equivalences on the explicitly bijective centre-out paired representation; `Graph.lean` proves graph equivalence to canonical $A_{2m}$.
- **Odd labelled and isomorphism:** `OddSwitchGraph.actual_odd_labelled_classification` and `OddSwitchGraph.actual_odd_iso_classification` in `OddFinal.lean` prove the exact odd classifications on the literal canonical threshold graph; `odd_singleton_fixed` handles order one.
- The proofs are finite arbitrary-order mathematical theorems. They cover literal degree-based selection, switching and gauge equivalence, walk reductions, residual induction, graph degree histograms, all-square stages, terminal degree intervals and stabilization, and the fifteen small odd cases by kernel-checked exact trace transitions. They are not merely numerical spot checks.
- An isomorphism repeat cannot precede the labelled preperiod: the true selector is equivariant under arbitrary graph isomorphisms, so an isomorphism repeat and finiteness of vertex permutations yield a labelled repeat at a positive multiple of its gap.
- No `sorry`, `admit`, `native_decide`, additional mathematical axioms or external solver oracle is used. The source and standalone importers together provide 812 axiom reports for 406 declared theorems, using only `propext`, `Classical.choice`, `Quot.sound`, or fewer. A clean independent rebuild of all sixteen modules and their standalone importers completed successfully, with no warning or error. The 812 reports match exactly by name and axiom set.

Scope: the result is about Q from the specific connected antiregular initial graph. It does not claim novelty for the source's distinct rule R, classify arbitrary initial graphs, or resolve all modular degree selectors. Historical and source credit belong in the accompanying manuscript; formal verification is not evidence of priority or human peer review.

## Modules and replay

| Source | Imports within package | Theorems |
|---|---|---:|
| Full | — | 51 |
| Peak | Full | 51 |
| Graph | Peak | 103 |
| Iso | Graph | 7 |
| IsoLower | Iso | 18 |
| IsoPre | IsoLower | 8 |
| OddGraph | Graph | 42 |
| OddBlock | OddGraph | 18 |
| OddEarly | OddBlock | 16 |
| OddTerminal | OddEarly | 24 |
| OddBase | OddEarly | 10 |
| OddFinish | OddTerminal | 27 |
| OddLarge | OddFinish | 9 |
| OddIso | OddEarly, IsoPre | 7 |
| OddDynamics | OddBase | 6 |
| OddFinal | OddLarge, OddDynamics, OddIso | 9 |
| **Total** | | **406** |

Pinned Lean: **4.30.0-rc1**, commit `714601baf118066cbf3f282361339c6d06665b2a`. Pinned Mathlib commit: `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. Full imports `Mathlib.Tactic` and `Mathlib.Data.List.Nodup`.

Use a clean Mathlib checkout at the above commit with its dependencies and compiled caches prepared by its normal Lake workflow. Then run:

```bash
MATHLIB_ROOT=/absolute/path/to/mathlib LEAN_BIN=/absolute/path/to/lean bash build.sh
```

The build verifies the toolchain and all Mathlib manifest dependency revisions, uses a fresh output directory, compiles all sixteen source modules in dependency order and then separately re-imports each using its matching Check module. It asserts every per-module report count, rejects warnings and nonstandard axiom names, and leaves logs and fresh .olean files for inspection. The expensive exact small odd trace certificate is checked by ordinary kernel reduction; allow several minutes. No network is accessed by the script, and no existing source or pinned dependency tree is modified.


**Clean-source replay (30 December):** All 33 source, importer and build files matched immutable GitHub commit `cc33e14bea49420e6e3c38674086ccc475d05cfb`. The exact portable wrapper ran in a fresh local directory with the prepared pinned dependency tree, exit 0 and 812 matched reports. [Full replay receipt](clean-source-portable-replay.txt); no hosted CI claim.
