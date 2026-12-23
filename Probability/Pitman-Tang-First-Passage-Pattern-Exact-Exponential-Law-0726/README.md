# Exact exponential waiting law for first-passage patterns

**Status:** Complete proof of Pitman–Tang Open Problem 1(2), including stronger distribution and moment limits. Independently internally mathematically audited; not external peer review or formal verification.

For a simple symmetric walk, scan every length-n segment for the first one that reaches a prescribed negative level for the first time exactly at its endpoint. Let k_n be that level's positive magnitude, with parity matching n and k_n/sqrt(n)→a>0. Let F_n be the first start index and T_n=F_n+n the detection time.

We prove:

- F_n/(n log n) converges to an exponential law with **rate u(a)=2 sqrt(2π) a exp(−a²/2)**.
- Every fixed positive real moment converges to the corresponding exponential moment.
- The exact mean detection time is asymptotic to **exp(a²/2)/(2 sqrt(2π) a) · n log n**.

This resolves the exact asymptotics requested in [Pitman and Tang, 2015, printed p. 65, Open Problem 1(2)](https://www.columbia.edu/~wt2319/Patterns.pdf), and strengthens Peres' order conjecture on the same page. The key is a uniform concentration bound for the path-dependent overlap sum in the first observed occurrence, coupled with an exact counting equation and an elementary Volterra/Gronwall argument. The proof explicitly handles selection bias; it does not assume overlapping occurrences are independent.

The [earlier order proof](https://github.com/blakestone-x/math/tree/cc5a6043e45af034686f079b36829d2b6a7483cb/Probability/Pitman-Tang-Peres-First-Passage-Waiting-Conjecture-0722) establishes the needed uniform exponential tail, and covers the named n log n conjecture separately.

- [Proof PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Independent cold audit](AUDIT.md)
- [Prior-art comparison](PRIOR-ART.md)
- SHA256SUMS: exact file hashes

Scope: fixed strictly negative scaled target and simple symmetric increments; no zero-target excursion or arbitrary-step claim.
