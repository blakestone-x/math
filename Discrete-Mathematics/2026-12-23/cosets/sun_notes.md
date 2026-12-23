# Sun 20.99 — decisions, searches and failed approaches

**PARTIAL** · 2026-12-23. The claim, if correct, concerns one tuple across arbitrary groups. No claim of priority.

## What led to the tuple

The December 14 [Notebook](https://arxiv.org/abs/1401.0300v52) warns that recent AI solutions may be unconfirmed. I searched arXiv for “Disjoint cosets Sun conjecture”, “disjoint coset conjecture”, “Herzog Schönheim conjecture” and “Sun disjoint residue classes gcd”. I checked DataCite (including Zenodo) and GitHub repository search for 2026 records mentioning “disjoint cosets” + “Sun”, “disjoint coset conjecture”, “Kourovka” + “20.99”, “disjoint cosets” + “k=7” and “cosets” + “6,6,6,6,6,12,18”. Two leads addressed cases through six. The [December 22 repository](https://github.com/zianyan233/sun-disjoint-cosets-k6/tree/84eec6ed2391696d49057358afc625817e523d5f) describes finite group checks and explicitly names the tuple left open. Its double-coset calculation informed the inversion filter. The additional idea tried here is the autocorrelation of the uncovered portion after the five equal indices.

After obtaining the argument I repeated DataCite and GitHub searches without the date restriction. The exact tuple + “cosets” returned zero metadata matches on both. “Disjoint cosets” + “Sun” returned Zhu, the Lu–Veilleu Zenodo records and the December 22 GitHub repository. A separate web search for the tuple, “Kourovka” + “20.99” + “seven” + “AI” and “disjoint cosets” + “Sun” + “k=7” was inconclusive because several engines returned bot challenges or irrelevant results. Metadata searches can miss full-text results, including the very repository that named the tuple. No priority inference follows.

## Dead ends and decisions

- **FAILED** — A search for counterexamples in the integers found none for $2\le k\le7$ with moduli in $[2,18]$. The checker enumerates nondecreasing moduli, removes families having a coprime pair or a pair with gcd at least $k$, then tries residues. This is a sanity check in a known range. It cannot rule out nonabelian examples.
- **FAILED** — Keeping only total densities and pairwise gcds on each slice leaves 33 sorted support vectors after inversion. Adding only the gcd bound for subfamilies through four still leaves 11. The stronger Theorem B of Margolis and Schnabel reduces the count to four. I deliberately stopped the residue-class test at subfamilies of size four.
- **PARTIAL** — The surviving four vectors alone allow local packings. The triangle argument and parity calculation in [the proof](sun_proof.md) use compatibility across pivots. Neither assumes that a complete seven-term group packing could be transferred to the integers.
- **Next check.** Determine whether a similar parity constraint survives when the index-12 and index-18 subgroups are replaced by subgroups of larger indices having the same pairwise gcds. The uncovered set then need not have size $|G|/36$, so the present argument does not immediately extend.

Run **python3 sun_check.py** using the standard library. The second part lists the seven vectors before inversion, four after inversion and six local trace patterns. Only this second part enters the proof.

A subsequent GitHub pull request search for “6,6,6,6,6,12,18” with “cosets” returned no hits. A search for “disjoint cosets” with “Sun” found statement formalizations. The [fresh review](sun-audit.md) rechecked the use of Theorem B and the [full enumeration](computation.txt).
