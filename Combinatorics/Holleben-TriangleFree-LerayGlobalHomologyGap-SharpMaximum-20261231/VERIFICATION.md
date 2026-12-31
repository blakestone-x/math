# Research record

## Mathematical scope and exact checks

The minimal vertex-support lemma, deletion-link Mayer–Vietoris exactness, two-extra-vertices survival argument, exclusion of positive gap with global disconnected complex, and universal sharpness by connected bipartite extremizers are proved in the manuscript. Hypotheses: connected triangle-free simple graphs, order at least two, nonzero reduced global homology over the given field. The theorem is field-independent. The separate Holleben Problem 2 was solved by Bayer et al. and is not claimed here.

The standard Leray invariant uses **induced** subcomplexes, as the source's cited Faridi–Holleben Definition 3.7 specifies. The proof includes the flag-complex downward-homology argument showing the equivalent first-vanishing-degree convention. The source proposal abbreviates this as subcomplexes.

```
python3 check.py
PASS connected_trianglefree=3801 nonacyclic=2169 field_gap_checks=4338 theta_families=10 induced_types=4100
```

The diagnostic computes exact simplicial boundary ranks over GF(2) and GF(3), independently of the upper-bound proof. It exhausts all labelled connected triangle-free graphs of orders 2–6 and the extremizing family for m=2–6 with one or two attached leaves, exploiting only branch permutation symmetry for the induced subset tests. The proof is not limited to these fields or finite orders.

## Source and prior screening

Primary Thiago Holleben, "A large Leray number induces 3k cycles", 2024 GRWC proposal, Problem 1, p.2, downloaded from the workshop problem garden on 2026-12-31 UTC. Exact source PDF SHA256 73d359a4848fe6e17b7e06fc790b5e1335a39ea03bcaffc4eda85ed604c8cb98. Faridi–Holleben arXiv:2311.07727 Definition 3.7 and Corollary 3.8 checked directly. Bayer et al. arXiv:2509.21705 already resolves the separate Gorenstein question (Problem 2), explicitly credited. Standard induced Leray definition and Kim's ternary result credited.

Focused queries on Holleben/Leray gap, triangle-free global independence-complex homology versus regularity, minimal flag support and induced matching homology found adjacent bounds but not the sharp gap. Own repository exact Holleben/Leray query no matching packet. Direct current WRS catalog 14,045 records exact author/topic no matching resolution. Fresh independent AIRR catalog (5,019 records) exact Holleben/Leray triangle-free gap queries returned no matching result. An independent historical check found Barmak/Jonsson topology and adjacent connectivity/regularity results, not the sharp induced-versus-global gap. Two mathematical reconstructions confirmed the proof.
