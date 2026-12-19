# Independent audit of the height and power formulas

I checked the contour and period arguments of *An elliptic formula for the optimal alternating height* against the stated structure, symmetry, spectral factorization and phase identities. I found no counterexample or missing branch adjustment. The power continuation in `optimum.md` uses the same first-kind periods and a second-kind integral. The simplified differential removing endpoint poles was suggested in a second review.

## Contour choices

* The positive derivative at 1 fixes $t(1)=0$ after choice of the additive multiple of $2\pi$. The $n+1$ interior extrema between the two endpoint zeros give $t(-1)=-(n+1)\pi$. Evenness of $t'$ and the total phase increase $2n\pi$ then give $t(\infty)=(n-1)\pi/2$. At $n=2$ the first exterior extremum may be at infinity, which still gives $t(b)<\pi/2$.
* The quartic has simple roots throughout the open quadrant, including the fibers for which a section meets a branch point. Its leading and constant coefficients are both $\kappa^2/4\ne0$. Square-root coordinates at a ramification and $1/u$ at infinity suffice to continue first-kind integral germs. The endpoint section has second coordinate $\lambda B(P^2-Q^2)/\Delta^2$, analytic when $T=0$. The second-kind integral can be defined by the form $\kappa^2(u^2-1)\omega/2$, which is also regular there.
* At a nonsingular boundary fiber the continued integral is real analytic along the boundary. This gives a short alternative to transporting fixed-locus paths along the whole imaginary axis. Compute the desired real part on a neighborhood of $i\infty$, where the last short segment is in the fixed locus, then continue the resulting equality of real analytic functions on $v>0$. This also covers points at which the imaginary-axis section passes through $u=0$.
* On the real transition, $s(b)<\pi/2<s(a)$. The substitution to the $s$ variable is first valid near $b$, and continues through $B=0$ without any singularity of the resulting integrals. Near $a$ replace the final part by the short integral ending at $\pi-s$. Its reverse substitution gives the real analytic incomplete integral with the phase $t(x)$, with no modular reduction. The remaining complete terms cross to the lower bank in $B^2/\kappa^2$, since $B<0$ there and $\operatorname{Im} B>0$ in the quadrant. The signs are negative for $\operatorname{Im}K$ and positive for $\operatorname{Im}(\mathsf E-K)$.
* The singularity at $a$ is logarithmic. At infinity both first-kind and regularized second-kind forms are $O(|z|^{-2})$ on the chosen arc and terminal segment. These are the two needed contour estimates. No residues are picked up on a branch sheet.

## Period normalization

The Mellin transform of $\mathcal A$ has the ratio
$$
 \frac{\widehat{\mathcal A}(s+1)}{\widehat{\mathcal A}(s)}
 =\frac{2s(2s+1)s^2}{(2s+1/2)(2s+3/2)(s+1/2)^2}
 =\frac{s^3}{(s+1/4)(s+1/2)(s+3/4)} .
$$
The formal adjoint must apply the product of three Euler factors to $w p(w)$ in the second term. On $p=w^{s-1}$ this gives the stated shift. Polynomial approximation in the $C^3$ norm suffices because $\mathcal A$ is integrable. In the logarithm of $8s^3\widehat{\mathcal A}(s)$ the first two derivatives at zero are $4\log4$ and $-2\pi^2$. This fixes all three constants in the projective product solution space of the differential equation.

The symbolic calculation `audit_height.py` checks the parameter transformation, product equation and the pole-removing exact differential. Independent quadratures compare the first- and second-kind contour formulas with complete elliptic expressions at orders 2, 3, 4, 7, 11 and 20. The numerical checks are diagnostics. The independent integer bounds in `series.py` verify agreement of the final formula with the nineteen previously certified intervals and check selected integer pole thresholds exactly, conditional on the analytic formula.
