# A possible exact formula for the oscillation height

> **Follow-up, 19 December.** The [all-order analysis](../2026-12-19-elliptic/README.md) now proposes proofs of the height conjecture and an exact formula for optimal power. The original finite checks remain independent.

**Conjecture.** For the normalized maximizing profile at any fixed order $n\ge2$, put
$$
 q=\exp(-\pi\sqrt{n/2}),\qquad
 m=\left(\frac{\vartheta_2(0,q)}{\vartheta_3(0,q)}\right)^4.
$$
Here the theta functions use the nome $q$. The parameter $m$ is the modular lambda value at $i\sqrt{n/2}$. My candidate for the amplitude height in the alternating comparison is
$$
 \tau_n=\frac{2m\sqrt{1-m}}{(2-m)^2}.
$$
This predicts the height of $(x^2-1)PQ/(P^2+Q^2)$ at the alternating extrema, distinct from the power fraction $R_n$. It gives $2\sqrt2/9$ at $n=2$ and numerically gives the simple values $1/6,1/18,1/98,1/198$ at $n=3,5,9,11$, respectively. It predicts $\tau_n\sim8\exp(-\pi\sqrt{n/2})$.

The height is the absolute value of the final coefficient in the parity-reduced polynomial system. In the [diagnostic](elliptic_guess.py), the theta formula at 125-digit working precision agrees with its numerical box center rounded to 82 decimal places for **all nineteen orders from two through twenty**. See [values](elliptic_guess.txt). The integer proofs certify the algebraic solutions within $10^{-36}$ in each coefficient, far wider than the nominal center-rounding unit. The 82-place observation is numerical only. No all-order proof or direct formula for $R_n$ is claimed here.
