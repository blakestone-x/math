# Research evidence

## Primary and prior work
- Rahmati-Asghar, arXiv:2612.47795v1 (30 December 2026), Question 4.3 explicitly asks both all-field rank questions after checking s=2,3,4,5,7,8. Section 3 and Question 3.8 distinguish minimum direction count from optimal column participation. Lemma 4.1 normalization, Theorem 4.2 vertical nonspanning witness, and Proposition 3.7 sparse consecutive check construction are credited.
- Ballico–Ravagnani arXiv:1203.3162 Theorem 17(1) actual statement checked: d≤q−1, a=0, dual minimum weight d+2 and precisely collinear supports. Here d=1. This classification is a prior input.
- López–Malmskog–Matthews–Piñero-González–Wootters Hermitian-lifted codes arXiv:2006.05558 and Matthews–Morrison–Murphy (2024) curve-lifted codes using lines are prior approaches to line restrictions, not the exact three-direction d=1 rank theorem.
- 31 December 2026: historical/current author and terminology screening, own repository exact source and author queries, WRS 14,045 and AIRR 5,021 record scans returned no exact matching rank theorem. Prior screening scoped to the two stated Q4.3 claims. No exhaustive external priority certification.

## Reproduction
The ordinary mathematical proof handles every prime power including s=2 by a separate symbolic coefficient argument. verify.py is independent standard-library Python exact finite-field arithmetic: irreducible polynomial search, direct point enumeration, direct consecutive collinear triple checks, sparse modular Gaussian elimination, and norm-graph connectedness. It checks all normalized slopes for s=2,3,4,5; selected slopes for s=7,8,9,11 (7,10,10,11 slopes respectively). Every vertical rank is s³−4 and every checked nonvertical rank is s³−3. The finite diagnostics are supporting checks, not the all-field proof.
