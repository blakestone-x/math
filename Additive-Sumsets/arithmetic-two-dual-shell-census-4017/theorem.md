# A two-short-dual arithmetic census in every degree

Let \(d\ge3\), \(p\) be uniform among primitive residue \(d\)-tuples modulo \(b\) with distinct nonzero coordinates, for a modulus \(b\) with a nonempty sample (for example \(b\ge d+1\)). The existence-based marked event is the same for increasing tuples by coordinate-permutation symmetry. Put \(L_p=\{z\in\mathbb Z^d:p\cdot z=0\bmod b\}\). Write \(\mathcal D=b^{1/d}(\mathbb Z^d+\mathbb Z p/b)\) for its covolume-one normalized dual. Let \(u\) be any measurable selection of shortest nonzero vector in \(\mathcal D\), or use the event that some minimizing vector has the property. For \(t,s>0\), 
\[
 \Pr\big(\|u\|\le t^{-1},\ 
   \lambda_1(\operatorname{proj}_{u^\perp}\mathcal D)\le s^{-1}\big)
 \ll_d t^{-(d+1)}s^{-(d-1)}.
\]
Equivalently one can state it per dyadic \(R_1=1/\|u\|\) shell, with a harmless fixed constant in the first length threshold. In dimension five these are the \(R^{-6}M^{-4}\) powers of the corresponding double primitive Haar unfolding in 4010, but the arithmetic proof below is an exact marked census without conditional shape independence. It also holds in deterministic weight-dependent bounded charts after replacing \(t,s\) by constant multiples: a minimizing vector in a normalized chart still projects to a primitive lattice vector in the original lattice and generates its full line, and the count uses no additional shortest condition. More explicitly analyze any bounded linear embedding with uniformly bounded inverse, carrying both vector length and the quotient norm (distance to the marked line) up to constants. There is no generator-moment convergence or arithmetic angular-independence claim.

## A joint projected-integer census

For \(V\ge1,H>0\), sum over primitive integer vectors \(a\in\mathbb Z^d\) with \(0<\|a\|\le V\), and put \(\Gamma_a=\operatorname{proj}_{a^\perp}\mathbb Z^d\). Then
\[
 \sum_a \#\{0\ne y\in\Gamma_a:\ \|y\|\le H\}
 \ll_d V^{d+1}H^{d-1}.
\]
The projected lattice has covolume \(1/\|a\|\) by extending \(a\) to a unimodular integral basis, and covering radius \(O_d(1)\) because the projections of a subset of the coordinate vectors provide \(d-1\) linearly independent vectors of length at most one. Rounding that sublattice yields the bound for \(\Gamma_a\). If \(H\ge1\), Voronoi thickening of the ball gives \(O_d(\|a\|H^{d-1})\) per \(a\), as desired.

If \(H<1\), each \(y\) together with \(a\) determines a saturated rank-two integer lattice \(\Lambda = \operatorname{span}(a,z)\cap\mathbb Z^d\) for any integer lift \(z\) of \(y\). Projection of \(\Lambda\) along \(a\) is a one-dimensional lattice of spacing \(\det \Lambda/\|a\|\), since \(a\) is primitive in \(\Lambda\). Thus \(\det\Lambda\le VH\); for a given \(\Lambda,a\) there are \(O(VH/\det\Lambda)\) such nonzero projected vectors.

There are \(O_d(D^d)\) rank-two integer sublattices of determinant at most \(D\), for \(D\ge1\). To see this counting actual lattices (it suffices to count saturated ones), choose a shortest vector \(a_0\) of a lattice, length dyadically \(A\ge1\), and a basis extension \(z_0\) reduced along \(a_0\) so its parallel component has absolute value at most \(\|a_0\|/2\). Its orthogonal length is at most \(D/A\), and at least \(\sqrt3\,\|a_0\|/2\) because it is a lattice vector of length at least \(\|a_0\|\). Thus \(A\ll\sqrt D\). There are \(O(A^d)\) possible \(a_0\); for each, disjoint unit integer cubes centered at possible \(z_0\) fit in an enlarged cylinder, giving \(O(A(D/A)^{d-1})\) choices. Sum the product \(O(D^{d-1}A^2)\) over dyadic \(A\) to get \(O(D^d)\). A shortest vector is primitive in its lattice, so the asserted basis extension is legitimate. Every independent pair spans a lattice with determinant at least 1 by the integral wedge, so \(D<1\) gives nothing.

A rank-two lattice of determinant \(D_\Lambda\le VH\le V^2\) has \(O(V^2/D_\Lambda)\) primitive vectors in the radius \(V\) ball, with primitivity here in the lattice (ambient primitive vectors are a subset). Indeed choose a shortest vector \(a_0\) of length \(A\) and a reduced basis extension with projected length \(B=D_\Lambda/A\ge(\sqrt3/2)A\). If \(B>V\), only the first line can contribute, and only its two primitive generators. If \(B\le V\), bounding the second coefficient by \(V/B\) and, after fixing it, the first coefficient by an interval of length \(2V/A\), gives \(O(V^2/(AB))\), since \(A\ll V\). Therefore dyadic determinant summation yields
\[
 O_d\left(\sum_{D\le O(VH)} D^d (V^2/D)(VH/D)\right)
   =O_d(V^{d+1}H^{d-1})
\]
where \(d>2\). This proves the census; when \(V<1\) the count is zero.

## Exact arithmetic orders

Unscale \(u\) to \(a/\ell\) of exact order \(\ell\) modulo \(\mathbb Z^d\), with \(\ell\mid b\). Its numerator is primitive jointly with \(\ell\); it is moreover primitive in \(\mathbb Z^d\). Indeed, if \(g\) divides all coordinates of \(a\), then \(g\) is coprime to \(\ell\), and choosing an inverse of \(g\bmod\ell\) shows \(a/(g\ell)\) is also in the same dual lattice, contradicting primitivity as a shortest vector. More generally, apply this to any primitive marked lattice vector. The line subgroup of the unscaled dual is generated by \(a/\ell\) because the latter is primitive as a lattice vector. On the other hand the line subgroup of \(\mathbb Z^d\) is \(a\mathbb Z\). Taking the quotient of these groups along the line shows
\[
 [\operatorname{proj}_{a^\perp}(\mathbb Z^d+\mathbb Zp/b):\Gamma_a]
   =b/\ell=:q .
\]
For instance, this follows by noting that the original extension has index \(b\), and the kernel of the map on the finite quotients is the line subgroup modulo \(a\mathbb Z\), of size \(\ell\).

Pre-sort, work with uniformly primitive \(p\bmod b\); restricting to distinct nonzero coordinates costs only a dimension-dependent constant, as in 3998. Marking the given \(a/\ell\) restricts \(p\bmod\ell\) to its primitive unit line; its probability is \(\varphi(\ell)/J_d(\ell)\), using CRT with equal fibers. Conditional on each allowed residue class, take \(p=c a+\ell h\bmod b\) for the appropriate unit representative \(c\), so unrestricted lifts are uniform \(h\bmod q\). At retained primes, primitivity is automatic; the relaxed lifts at omitted primes are uniform modulo those primes, and reinstating primitivity bounds conditional probabilities by an additional factor at most \(\zeta(d)\). Under this relaxed lift distribution, \(\bar h=\operatorname{proj}_{a^\perp}h\bmod q\Gamma_a\) is uniform because this integer homomorphism is surjective. The projected lattice is \(\Gamma_a+\mathbb Z\operatorname{proj}_{a^\perp}(h)/q\).

On the original event this quotient is cyclic of exact order \(q\), hence \(\bar h\) is primitive modulo \(q\) in an integral \(\Gamma_a\) basis. A projected nonzero witness \(y/m\), \(y\in\Gamma_a\), of exact order \(m\) modulo \(\Gamma_a\) (where \(m\mid q\)) must therefore have \(y\bmod m\Gamma_a\) a unit multiple of \(\bar h\bmod m\Gamma_a\). This is also valid for \(m=1\), with the trivial group and \(\varphi(1)=1\). For fixed \(a,y,m\), after marking \(a/\ell\), the joint event that the marked vector is primitive and that the projected witness occurs thus costs at most \(C_d\varphi(m)/m^{d-1}\). Do not condition the relaxed lift on the exact-order-\(q\) event: the unit-line restriction holds on the event of interest, and bounding its relaxed mass is sufficient.

The length bounds give \(V=\ell b^{-1/d}/t\) and \(H=m b^{-1/d}/s\). Multiply the integer census \(O(V^{d+1}H^{d-1})\) by the two costs, using \(J_d(\ell)\gg_d \ell^d\). For each \(\ell,m\) the contribution is at most
\[
 C_d\,\frac{\ell\varphi(\ell)\varphi(m)}{b^2}\, t^{-(d+1)}s^{-(d-1)}.
\]
The sum over \(m\mid b/\ell\) replaces \(\varphi(m)\) by \(b/\ell\), and the sum over \(\ell\mid b\) replaces \(\varphi(\ell)\) by \(b\). This yields the advertised all-degree bound with no divisor loss. The rank-two determinant lower bound used in the census also yields the earlier large-radius obstruction separately, but the probability estimate is stronger in the accessible intermediate shells.

Sources/scope: deterministic relation-lattice framework and approximate first-dual bounds from 3998; shape-conditioning failure there remains valid. The census is proved directly; no shape-equidistribution, directional refinements, or transfer of Haar moments is claimed, and standard sublattice height-count estimates are not claimed novel. Independent cold audit checked the plane census, line index factorization and conditional lift over all composite orders. Run [`node check.cjs`](check.cjs) for a finite exact modulus and unit-class replay (18,560 exact projected marked cases and 78,170 projected-order tests); this is not a check of the asymptotic bound.
