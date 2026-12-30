# Exact finite-precision lifting of polynomial symplectic maps

Gao's recent work gives the exact last attainable mixed-characteristic precision of a determinant-one polynomial map. We extend the mechanism to the stronger symplectic-form equations, including complete **ramified** discrete valuation rings and residue characteristic two.

For a prescribed symplectic map $F$ modulo $\pi^r$, its integral divided two-form coefficients $C_\alpha(F)$ determine the exact last precision:

$$
M(F)=\min_{C_\alpha(F)\ne0}\bigl(v_\pi(g_\alpha)+v_\pi(C_\alpha(F))\bigr),
$$

with the empty minimum infinite. Here $g_\alpha$ is the gcd of the positive multidegree coordinates. A polynomial symplectic lift exists exactly for $m\le M(F)$; infinite $M$ gives compatible lifts and one restricted-power-series map. The proof solves the vector equations using the saturated image of a primitive Koszul differential. Explicit finite-precision degree bounds and a sharp single testing precision are given.

In dimension at least four, the shear $x_1\mapsto x_1+\pi^{r-1}x_2^{p^h}y_1^{p^h-1}$, other coordinates fixed, is a determinant-one polynomial automorphism over the whole ring, but no map agreeing modulo $\pi^r$ can be symplectic after precision $r-1+v_\pi(p)h$. This distinguishes symplectic lifting from determinant lifting.

[Manuscript](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact checker](checker.py).

Primary: [Gao arXiv:2612.47084v1, §13](https://arxiv.org/abs/2612.47084v1). The source determinant theorem, divided coefficients, and degree induction are credited. Dimension two in the unramified case recovers the source. We do not claim an all-precision uniform degree bound, an unrestricted characteristic-zero polynomial lift, or a solution of the plane Jacobian conjecture. Two independent internal analytic audits passed. Historical priority is provisional.

**Companion:** [Integral restricted Darboux criterion](Integral-Restricted-Darboux-Criterion/README.md), including exact finite target tests and the extra normalized restrictedness obstruction.
