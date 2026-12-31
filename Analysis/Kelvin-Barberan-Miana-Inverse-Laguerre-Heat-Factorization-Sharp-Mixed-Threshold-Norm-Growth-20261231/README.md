# Exact inverse discrete Laguerre heat thresholds and sharp mixed norm growth

Consider either inverse factorization $T_p(t)=F W_p(\varepsilon)$ or $S_p(t)=F W_p(\varepsilon)$, in the normalization of Barberán–Miana. For fixed $t>0$ with $r=e^{-t}$, the exact critical parameters are

$$
\varepsilon_T=(1-r)/2,\qquad
\varepsilon_S=(1-r)/(2r).
$$

For the relevant critical value $\varepsilon_*$, a bounded linear factor $F:\ell^p\to\ell^q$ exists exactly in these cases:

| Heat parameter | Admissible exponents |
|---|---|
| $0\le\varepsilon<\varepsilon_*$ | $p\le q$ |
| $\varepsilon=\varepsilon_*$ | $p\le 2\le q$ |
| $\varepsilon>\varepsilon_*$ | None |

These necessity statements allow arbitrary bounded factors, including on $\ell^\infty$ without weak-star continuity. The finite-p factor is unique; all infinite-p candidates agree on $c_0$. At p = q = 2 the endpoint factor is unitary and the factor norm is exactly one throughout the admissible interval.

## Quantitative critical growth

For $p\le q$ and $d=\varepsilon_*-\varepsilon\downarrow0$, the infimum of the factor norms satisfies

$$
\inf_F\|F\|_{\ell^p\to\ell^q}
\asymp d^{-\max\{1/q-1/2,\ 1/2-1/p,\ 0\}}.
$$

The constants depend on fixed t, p, q but not d; the source explicit matrix factor achieves the same order. No exact leading multiplicative constant is claimed.

The proof uses forced analytic row identities on geometric vectors, critical weighted disk automorphisms, uniform Gaussian-Schur estimates for all rows and columns, and a semiclassical interior-frequency lower bound.

## Primary literature and limits

- R. Barberán and P. J. Miana, [arXiv:2612.48219v1](https://arxiv.org/abs/2612.48219), Theorem 4.4: strict same-exponent factors, their rational symbols and source boundedness are prior.
- H. Bahajji-El Idrissi, H. El Azhar and Y. Omari, [arXiv:2612.32726v1](https://arxiv.org/abs/2612.32726), and S. Charpentier and R. Zarouf, [arXiv:2611.17392v1](https://arxiv.org/abs/2611.17392): the general mixed composition-operator classification, including the critical automorphism range, is prior.
- O. Szehr and R. Zarouf, [arXiv:1701.02358](https://arxiv.org/abs/1701.02358), [DOI](https://doi.org/10.1007/s11854-020-0090): classical sharp Blaschke power norm asymptotics are prior.

The specific additions are the sharp inverse heat parameter thresholds, arbitrary-factor obstruction, and uniform mixed norm growth as the symbols approach automorphisms. No claim of a new general composition-operator theorem, uniqueness on all of $\ell^\infty$, or exact leading norm constant is made.

## Files

- paper.tex — standalone proof manuscript
- paper.pdf — compiled manuscript
- VERIFICATION.md — independent mathematical reviews and source checks

Both theorem components passed independent internal mathematical review. The proof is analytic, not computational or formally verified, and has not been externally peer reviewed.

