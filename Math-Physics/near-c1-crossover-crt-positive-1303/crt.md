# Strict positivity by a single prime refinement

This supplements the [crossover local law](../near-c1-crossover-local-law-1302/README.md), under exactly
its hypotheses. The nonnegative density there is in fact **strictly
positive** for every residue at every positive crossover parameter.

Fix the whole subsequence on which the thermal scalar measures tend
weakly to $\lambda$. Write $D_{Q,r}(t)$ for the density coefficient
in that law with parameter $t>0$. For any fixed $Q,r,t$ it is
nonnegative: apply the local law at $X=t/a$ along this same subsequence.
Neither the scalar measure nor its limit depends on $Q,r,X$.
Moreover

    D_{Q,r}(0+) = A_r (1+λ([0,∞))) > 0,

where the atom at infinity is excluded. Indeed for each finite $u$
the kernels tend to one as $t\downarrow0$ and are bounded by one
for $u\ge2$, and uniformly bounded for $u\le2$ and $0<t\le1$.
Apply dominated convergence and the positive divisor formula for
$A_r$ in §4.

For any prime $\ell\nmid Q$, select $r'\equiv r\pmod Q$,
$r'\equiv1\pmod\ell$ by CRT. For $d\mid Q$, the unit residues
modulo $d\ell$ are represented exactly once by
$\ell j+d k$ with $j,k$ unit residues modulo $d,\ell$ respectively.
Thus $c_{d\ell}(r')=c_d(r)c_\ell(1)=-c_d(r)$ by separating
the two phases. The kernel for $d\ell$ at $t$ equals the one for
$d$ at $t/\ell^2$, so

    D_{Qℓ,r′}(t) = D_{Q,r}(t) − D_{Q,r}(t/ℓ²)/ℓ.

For the given $t$ choose a sufficiently large prime $\ell\nmid Q$
so the last coefficient is strictly positive. This is a **fixed**
modulus $Q\ell$ when taking the local limit; no uniformity in growing
moduli is invoked. Nonnegativity on the left proves the claim.

Consequently the window in (1) has positive limiting mass after
division by $\sqrt X$ on each such subsequence. This argument by
itself does not compare that mass to a moving circle reference.
