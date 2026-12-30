# Verification

## Scope and source

- Döring et al., IPEC 2025, Article 10, DOI [10.4230/LIPIcs.IPEC.2025.10](https://doi.org/10.4230/LIPIcs.IPEC.2025.10), [arXiv:2509.10361v1](https://arxiv.org/html/2509.10361v1). Proceedings §1 lines 75–80 and §3 lines 218–233 give the exact open single-exponential target, formulation and obstacle. Definitions 2.3–2.5 require closed depot-to-same-depot walks; load/fuel constraints are distinct variants, not part of EVRP. Source Lemmas 3.6–3.7 credit even support and multiplicity cap. §5 lines 514–515 asks the capacitated XP question; Theorems 3.2 and 4.1 give the previous client-count exponent. ArXiv Lemma 42 gives per-vehicle multiplicity capping.
- Standard rank compression: Bodlaender, Cygan, Kratsch and Nederlof (2015); Schierreich and Suchý (2022). The contribution is the indivisible depot-pair reduction with separate count, not the generic rank identity. Classical PARTITION and Held–Karp techniques also credited.
- Exact current source/own-repository and live registry gate (14,045 entries) clear for the stated full EVRP bound. Focused historical/current search returned the original source, ordinary single-vehicle waypoint routing, and tree/approximation results, not this same full bound. The encoding boundary and subset-client bound use standard techniques and are scoped accordingly.

## Mathematical checks

Independent cold checks addressed the even-support equivalence, multiplicity caps, isolated-depot client and empty-client cases, exact pair count and reverse tour reconstruction, nice-decomposition transitions, rank row cut identity and compatibility preservation, sequential global replacement across joins, and polynomial counter/weight bit complexity. The companion was checked independently for binary PARTITION budget exactness, one-pair-per-vehicle restriction, unique client assignment at forget, unary counter ranges, and Held–Karp/subset-partition equivalence. Indexed vehicles may use identical walks. No result for full treewidth-plus-individual-capacities FPT is claimed.

## Exact diagnostic

Run `node verify.js`. The script compares normalized connected even walk-support families directly with artificial-pair optima, for every graph up to three vertices and deterministic sampled larger small graphs with varying capacities and zero/positive weights. It checks the cut-row identity on all partitions of sizes one through six, weighted representative minima on random row families, and client subset routing against direct route-order and labeled assignment enumeration. This is a finite diagnostic, not a substitute for the proof; it does not implement the entire treewidth algorithm. See [verification.log](verification.log).
