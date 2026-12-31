# Verification

Author exact checker (Python 3 with SymPy): 126 all-alpha symbolic subset-weight comparisons across n=1..6; three symbolic Rayleigh SOS identities; four symbolic eigenpairs; exact strict counterexamples at alpha=1/10, 1/4, 49/100, 499/1000 in n=4, 4, 52, 502 respectively.

Run the accompanying Python checker with Python 3 and SymPy. It performs exact symbolic/rational assertions, no floating-point inference. The finite checks supplement the analytic proof; they do not establish unlimited n by enumeration.

Independent internal cold audit: independently reconstructed cycle deletion and disjoint-arc contraction, Pfaff and Jacobi root argument, unit probability and factorial moments, residual quadratic conditioning, and all three Rayleigh identities. Replayed the author's checker successfully; independently compared coefficients of the three identities exactly in V8 with zero residual. Credited Féray (2013), Lemma 2.1, for the already-known partial-arc law. A separate root analytical audit also passed. Factorial moments are only written as the ratio for j<=min(k,m); higher moments are zero.

Prior-art searches: primary source latest v1, original Féray paper, classical Borcea–Brändén/Brändén/Liggett and NIST DLMF references, recent and older Ewens subset/stability and two-list/permanent searches; direct ProofXiv queries and canonical source ID search yielded no exact match at selection. Indexed World Research State lookup yielded no relevant hit, but direct search was inaccessible and is not negative evidence. No external review or first-priority guarantee.
