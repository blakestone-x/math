# Exact line-graph adjacency signature maximum at cyclomatic number 27

**Theorem.** The maximum line-graph adjacency signature among all finite connected simple graphs of cyclomatic number 27 is **14**. This proves the rank-27 case of Paone–Paone Conjecture 5.4.

The [cubic expansion and bridge separator](forest-bounds.tex) apply as in the [rank-25 proof](rank-twenty-five-exact-max.md). An expansion bridge yields opposite-parity positive ranks $a+b=27$ and the established exact values give $f(a)+f(b)=14$. Without a bridge, compression yields a connected simple bridgeless unit graph with $1+O/2+R=27$. An acyclic matching of twelve edges gives $s(L(G))\le27-1-12=14$.

For $O=0$ it is a 26-cycle; match 24 consecutive vertices. For $R=0$ it is cubic on 52 vertices, and the [Fürst–Rautenbach bound](https://arxiv.org/pdf/1710.10076) suffices. Otherwise apply the same odd-step local proof. A removable degree-two unit gives rank 26 and the [constructive twelve-edge matching theorem](rank-twenty-six-exact-max.md); reinserting it restores the matching without loss. If none is individually removable, a $(0,1)$ doubled bundle exists (chains returning to the same ordinary vertex would force a bridge, and a whole triple bundle cannot accommodate the required units). Use the certified rank-drop-two replacement chosen by the adjacency of its exterior ports. The [rank-25 constructive eleven-edge unit matching theorem](rank-twenty-five-exact-max.md) and the one-edge gain on restoration suffice.

The thirteen-module amplifier yields a 122-vertex, 148-edge root of cycle rank 27. Its line graph has exact inertia $(81,0,67)$ and signature 14. Both rational congruence and an independent integer characteristic polynomial verify it.

```sh
python3 verify_rank27_witness.py
python3 verify_rank27_witness_charpoly.py
```

The coefficient stream has SHA-256 `c47e5c40a804bbc64923cad9f12eaa6cd10091e457303507bbc33eca30b58922`.
