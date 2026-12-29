# Exact doubled-subgroup omissions at length $2m-2$

Let $G$ be a finite abelian group, $H\le G$ of order $m\ge2$ with $G/H\simeq C_2^2$, and $W$ a zero-sum-free indexed sequence of length $2m-2$. We characterize exactly when $H$ is not covered by the subset sums (including the empty sum) of $W$:

1. $H$ must be cyclic; no term is in $H$ and exactly two of the three nonzero-coset multiplicities are odd.
2. There is a generator $h$ of $H$ such that every same-coset indexed pair and every triple across the three nonzero cosets sums to $h$.

The sole omitted element of $H$ is then $-h$.

For $G=C_2\oplus C_{2m}$ and $H=2G$, the number of exceptional **multisets of values, not ordered lists or automorphism classes**, is exactly
$$
E(m)=
\begin{cases}
(18m-27)\varphi(m),&m\ge3\text{ odd},\\
(24m-36)\varphi(m),&m\ge2\text{ even}.
\end{cases}
$$
This gives a basis-free local obstruction for the rank-three Emde–Boas problem, valid even when a selected cyclic projection is not zero-sum-free.

[Complete proof and rank-three application](proof.md) · [Audit and prior-art record](audit.md) · [Exact enumeration checker](check.py)

**Status:** two independent cold reconstructions of the local theorem and counting argument, plus independent exact enumeration through $m=8$. Subgroup lifting and pair/triple factorization are known techniques, especially [Savchev–Chen, INTEGERS 12 (2012), A51](https://math.colgate.edu/~integers/m51/m51.pdf), whose long minimal zero-sum classification strongly overlaps this setting. This is a specialized partial-sum-coverage refinement, not a new classification of all long rank-two sequences. Priority remains provisional. The [general rank-three or homocyclic question](https://arxiv.org/html/2609.17127v2) remains open.
