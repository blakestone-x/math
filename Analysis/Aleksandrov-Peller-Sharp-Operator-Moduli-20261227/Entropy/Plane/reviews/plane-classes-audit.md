# Trace Lipschitz continuity on the plane without operator Lipschitz continuity

**Independent internal audit, 28 December 2026.** I first looked for an obstruction to the proposed separation and worked out a route using a tree of smooth cutoffs. I then reviewed `plane-classes.tex` against the revised variation proof in `rotating.tex`. I found no substantive error. The stated estimates apply to arbitrary bounded normal pairs on a common Hilbert space. The construction gives one real compactly supported $C^1$ function of two real variables and one upper constant on $1\le p\le2$. The operator-norm counterexamples can be taken in the unit disk.

## Why usual duality does not rule it out

The input to the variation argument consists of the two real coordinate commutators with a common skew-adjoint generator. For a normal difference $A-B$ both coordinate differences are controlled because taking adjoints preserves singular values. A general intertwiner $R$ offers no such simultaneous control from $AR-RB$ alone. Theorem 3.6.3 of Aleksandrov and Peller, arXiv:1611.01593, identifies the two unrestricted commutator classes on closed planar sets. Their Theorem 3.6.5 identifies the ordinary classes on the real line. Neither proves the analogous ordinary equivalence for the plane. Their Theorems 3.1.4 and 3.1.5 show the distinction in the trace-norm formulations. I checked these statements in the local text of that source. This is a consistency check, not a priority search.

## Variation with errors

The proof can start with an arbitrary column $T$ of two selfadjoint $S_p$ operators. The identities of the pinchings only require nested finite partitions. An unchanged branch contributes no new off-block entries. The losses still telescope to at most $\|T\|_p^p$, even when the last pinching is nonzero. Normalize $\|T\|_p=1$ when nonzero. For a window $(a,b]$ put $C=E_aT$ and $C_0=E_b C$. Use the polar factors of the finite-dimensional argument. The revised singular-basis identity yields $\|F\|_p\le2\sqrt\epsilon$ uniformly, including singular $C_0$. The blockwise depth-$b$ polar extension commutes through multiplication inside both pinchings defining $D_i$ for $a<i\le b$. Consequently
$$
V D_i|C|-u_i\otimes B_i=D_i F+G_i.
$$
Each of the three recovery errors gains an additive term at most a constant times $\|G_i\|_p$ because the powers of $W_i$ are contractions. The power sum has $2m^2$ indices. The scalar error term coming from $F$ gives $O(m^{5/2}\sqrt\epsilon)$ per window. Carrying through the positive compression factor $m^{1/p'}$ gives total bound
$$
C\left(\lceil h/m\rceil m^{1/p'} +m^{5/2}\sqrt{\lceil h/m\rceil}
                    +m^2\sum_i\|G_i\|_p\right).
$$
The middle term is $O(h/m)$ for $m=\lceil h^{1/6}\rceil$. Restoring the norm and adding $\sum_i\|G_i\|_p$ when replacing $B_i$ by $D_iT$ yields (19). There is no need for $p'\ge h/m$ once the term $m^{1/p'}$ is retained.

For arbitrary Hilbert spaces, compress the already constructed Schatten columns in each final spectral block by finite-rank projections whose direct sum approaches the identity strongly. They commute with every coarser partition projection. Compression preserves the identities for $D_i$, selfadjointness and $B_i=u_i\cdot D_iT$. Convergence in $S_p$ follows from finite-rank approximation for each of the finitely many columns. A directed net suffices on nonseparable spaces. No compression of the original coordinate operators or of $K$ is needed for this step. In particular there is no assumption that polar partial isometries on arbitrary infinite-dimensional spaces extend to isometries.

## Geometry and rectangle estimates

The choices $\lambda=1/(100h)$ and $\rho=\lambda/100$ give $r_{i+1}=\rho r_i$. The current child disks are disjoint. A level-$i$ bump is supported within distance $1.25r_i$ of the parent center, strictly inside the parent when $i>1$. Its values on the two children are zero and one before scaling. Every subsequent bump belonging to a given child is supported within $2r_{i+1}$ of that child's center. Consequently all gradient supports are disjoint and the $C^1$ norms of $f_h$ are uniformly bounded. The root can be the whole plane since the first bump and all descendants are supported in the disk of radius two.

For any Borel spectral projections $P,Q$, the Fourier formula underlying (21) has integrands involving
$$
P[e^{\mathrm i \xi\cdot X/r},K]Q
=\frac{\mathrm i}{r}\int_0^1 e^{\mathrm i(1-t)\xi\cdot X/r}
\left(\sum_a\xi_a P[X_a,K]Q\right)e^{\mathrm i t\xi\cdot X/r}\,dt .
$$
Translation of the scalar function only adds a scalar phase. The integrals converge in $S_p$ by the finite first Fourier moment of the fixed cutoff. The identity holds for bounded $K$ by operator-norm differentiation. Thus (21) controls precisely the restricted input rectangle and has no dependence on its dimension or on the Schatten norm of $K$.

For sibling blocks $P,Q$ the current cutoff difference is $\pm1$, so (21) controls $PKQ$ by $C/r_i$ times the sum of the two local coordinate norms. The perpendicular coordinate agrees at the centers because their difference is $r_i u_i$. Subtract that common value on both sides. Each deviation costs at most $\lambda r_i$ in operator norm. This gives the claimed $C\lambda$ perpendicular error. For any fixed ordered pair of pieces, the rectangles over distinct parents have orthogonal domains and ranges. Their $S_p$ norm is the $\ell^p$ sum of the block norms. Minkowski combines the two inputs without a factor counting the parents. The direct sum of these rectangles is the left and right compression of $D_iT$ by the unions of the relevant pieces. Cross-parent terms vanish in $D_iT$.

Let $P_i$ now be the union of the new exits at depth $i$. Every remaining rectangular pair in $D_iT$ has precisely one component in a new exit. For a selfadjoint coordinate input $Y$, the reversed part is the adjoint of the forward part. Since $P_iD_iY=D_i(P_iY)$ each direction costs at most $2\|P_iY\|_p$. Exit projections at distinct depths are mutually orthogonal. With $Y=AB$, $A=U_Y|Y|^{p/2}$, $B=|Y|^{1-p/2}$, and $q=2p/(2-p)$, one has
$$
\sum_i\|P_iY\|_p
\le\sqrt h\left(\sum_i\|P_i A\|_2^2\right)^{1/2}\|B\|_q
\le\sqrt h\,\|Y\|_p.
$$
At $p=2$ take $B=I$. This proves the claimed bound on the directional residuals because $\|D_iT\|_p\le2\|T\|_p$ and the perpendicular component has the same norm as the residual column. In particular the exit contribution is charged additively through the error term in (19).

## Mixed rectangles for the output

Earlier levels are constant on the whole parent. The current bump costs $O(1)$ on every rectangular pair by (21) after multiplying by $r_i$. The subsequent scalar tail $a$ on a row child $P$ has norm at most $2r_{i+1}$ and support within $2r_{i+1}=\lambda r_i/50$ of the center. Put $\chi$ equal to the cutoff $\psi$ centered there and scaled by $\lambda r_i$. It equals one on this support and vanishes on any other piece $Q$ of the same parent, including the entire exit. The key identity is
$$
P a(X)K Q=P a(X)[\chi(X),K]Q.
$$
It does not require $PKQ\in S_p$ for touching child and exit sets. The two sides agree since $a\chi=a$ on the row and $\chi Q=0$ on the column. The opposite tail term follows by adjoints or by applying the corresponding column cutoff with the opposite commutator sign. Thus each tail costs at most $C r_{i+1}/(\lambda r_i)$ times the local coordinate input. The ratio is $1/100$. There are at most six ordered types of distinct pieces per parent. Direct sums and Minkowski as above give $\|D_i[f_h(X),K]\|_p\le C\|D_iT\|_p$.

The terminal pinching includes all exits at all depths. On each exit only a constant and that exit's own current bump remain. The last child blocks carry constant values. Applying (21) on each exit diagonal rectangle and summing the $p$th powers gives a bound by the terminally pinched coordinate inputs, hence $O(\|T\|_p)$ by contractivity. Each rectangle is proved to be in $S_p$ before assembling the finite sum, so there is no circular assumption about the output. Equation (19) now gives (20), using $h\lambda=1/100$.

## Ordinary differences and the limit

The skew-adjoint dilation with off-diagonal identity gives selfadjoint coordinate commutators with off-diagonal blocks $\Re(A-B)$ and $\Im(A-B)$. Their norms cost at most $2^{1/p}\|A-B\|_p$ each. The scalar upper-right corner is exactly $f_h(A)-f_h(B)$. The bound in (20) is $O(h^{5/6})$ at $p=1$ and $O(h^{11/12})$ uniformly through $p=2$, since $1/p'\le1/2$. All constants are uniform for bounded normal pairs with no uniform bound imposed on their individual norms.

For the lower test, at most two unfinished coefficients per prefix in the signs construction can change later, each by at most two in magnitude. This gives the claimed prefix bound four. On the finite centers the function has exactly the signed binary values. The matrices $T_i$ average over the opposite child and anticommute with $2J_i-I$, so the displayed generator is real skew. The leading terms have the stated signs. Their coordinate eigenvalues on a Haar vector splitting at $j$ are a tail sum minus the $j$th coefficient, bounded by the prefix estimate. On constants the output leading term equals $h$. The geometric tails cost at most $2h\rho/(1-\rho)$, an absolute small constant. The commutator with the normal matrix has bounded norm and cannot vanish because the output commutator is nonzero. Taking the ratio of the two orbit derivatives therefore produces actual unitarily equivalent pairs with ratio at least $ch$ after decreasing the constant if needed.

The translated supports of radii $2a_j$ are disjoint and contained in the unit disk. The $C^1$ norms of the scaled functions are summable. Their sum is compactly supported, including the possible accumulation point at zero, and is $C^1$ there by uniform derivative convergence. At the operator level the $S_p$ differences are summable with bound $C\sum_j2^{-j}\|A-B\|_p$, uniformly for the stated exponents. Their limit equals the functional-calculus difference by uniform scalar convergence. Each rescaled lower test sees only its own summand. Its ratio is bounded below by $c2^{-j}h_j^{1/12}=c2^j$. This proves the announced separation, conditional only on the audited variation argument and the standard operator and Fourier facts used above.
