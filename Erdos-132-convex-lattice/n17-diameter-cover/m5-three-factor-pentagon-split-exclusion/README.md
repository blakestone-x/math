# The split-color projective pentagon in the N17 five-diameter matching

**Conclusion.** A hypothetical 17-point Erdős–Pach #132 counterexample with exactly five disjoint diameters must have at least **four** distinct retained monic pair-factor types among its ten two-diameter blocks. The [at-most-two-type exclusion](../five-disjoint-diameters-two-pair-types/README.md) and the [three-angle exclusion](../m5-three-factor-three-angle-exclusion/README.md) reduce the case of exactly three factor types to the two-projective-angle split-color pentagon. This note closes that last case. It does not rule out charts with four or more pair-factor types.

## Circular arrangement and exact midpoint roots

Use the [finite direction classification](../m5-three-pair-factor-dimension/README.md) and the same midpoint squared-distance and projection-energy invariants. There are five projective directions forming a regular pentagon. If they have two shorter angles and there are exactly three factor types, one angular class is monochromatic in factor type and the other is divided into two nonempty types.

Index the projective pentagon as \(0,\ldots,4\) by following the monochromatic cycle, with positive step \(\pi k/5\) for \(k=1\) or \(2\), modulo \(\pi\). Its sides all have the same squared midpoint distance \(x\); its diagonals \((i,i+2\bmod 5)\) take one of the two squared midpoint values \(y,z\), which are **allowed to coincide or vanish**. If \(x=0\) all midpoints coincide by the five-cycle, putting ten endpoints on one circle, impossible in N17. Otherwise normalize the midpoint metric to \(x=1\), preserving the angle classes and projection-energy equalities. Swap the two diagonal colors if necessary so the rarer has one or two occurrences. Dihedral symmetry of the five diagonal indices then gives three masks for the color \(y\), namely \(\{0\},\{0,1\},\{0,2\}\). This covers every nonconstant assignment; there is no assumption about the ordering of the actual values \(y,z\).

The doubled midpoint Gram matrix based at midpoint zero has entries \(d_{0i}+d_{0j}-d_{ij}\), with \(d_{ij}\) the assigned square. For each mask its four principal cubic minors vanish. The verifier computes the exact Gröbner basis in \(y,z\) at \(x=1\). Write \(\lambda_\pm=(3\pm\sqrt5)/2\). In each mask two solutions are \(y=z=\lambda_\pm\), the complete distance tables of a regular pentagon with the two possible shorter-step orderings. All other nonnegative candidates are:

| Mask | Additional candidates \((y,z)\) |
| --- | --- |
| \(\{0\}\) | none |
| \(\{0,1\}\) | \((0,1),(3/2,1/4)\) |
| \(\{0,2\}\) | \((\lambda_-,\lambda_+),(\lambda_+,\lambda_-)\) |

For the first and third masks the univariate factor is \((z+1)(z^2-3z+1)\), and the basis contains \((y-z)(y+z-3)\); the first mask also contains \((y-z)(z+1)\). For the second mask the univariate polynomial has factors \((z-1)^2(z+1)(4z-1)(z^2-3z+1)\), and the other basis polynomial is linear in \(y\) with constant coefficient of \(y\), giving the entries of the table at the nonnegative roots. The code checks these identities, rather than assuming generic midpoint separation. All-zero midpoint distances were handled separately; this root enumeration also includes the zero diagonal value \((y,z)=(0,1)\).

## Exact rejection of all anomalous phase choices

For each of the four anomalous tables, choose the midpoint representatives with \(m_0=0,m_1=1\). Their real coordinates are \(r_i=(d_{0i}+1-d_{1i})/2\). Find a reference \(v\) with \(D=d_{0v}-r_v^2>0\) and set
\[
 s_i=\frac{(d_{0i}+d_{0v}-d_{iv})/2-r_i r_v}{D}.
\]
The checker verifies positive \(D\) and the exact complete distance table for \(m_i=r_i\pm\mathrm i\sqrt D\,s_i\) in both orientations. This proves no collinear alternative is missed: the table determines the shape up to isometry, and some midpoint off the \(0,1\) line is certified in each anomaly. A zero distance merely repeats a midpoint and does not affect this reconstruction.

Put \(\xi=e^{2\pi\mathrm i/5}\). The mixed \(\lambda_\pm\) candidates have \(D=(5\pm\sqrt5)/8\); their \(\mathrm i\sqrt D\) is a signed \((\xi^j-\xi^{-j})/2\) for \(j=1\) or \(2\), so they are computed directly modulo \(\Phi_5\). The two rational candidates have positive rational \(D\) and use a formal \(h^2=-D\) over \(\mathbb Q(\xi)\). This is a genuine quadratic extension: any purely imaginary element of \(\mathbb Q(\xi)\) is \((\xi-\xi^{-1})a\) for real \(a\in\mathbb Q(\sqrt5)\), since these form a basis over the real subfield. If its square were \(-D\), then \(a^2=2D/(5+\sqrt5)\), whose norm to \(\mathbb Q\) is \(D^2/5\), not a rational square. Thus nonzero exact remainders in the indicated two-generator quotient cannot vanish at a relevant complex embedding.

For either orientation and either step \(k=1,2\), consider within-factor differences of the complex coefficients
\[
 (m_i-m_j)^2\bigl(\xi^{-ki}+\xi^{-kj}\bigr).
\]
Equal squared midpoint distances within a type cancel the constant term in its projection-energy condition. For a relative orientation \(\theta\) between midpoint shape and direction frame, each such difference \(A\) requires \(\operatorname{Re}(e^{2\mathrm i\theta}A)=0\). In all sixteen cases the checker finds two differences \(A,B\) with \(A\overline B-\overline A B\ne0\). The resulting real rank-two homogeneous system cannot hold at \((\cos2\theta,\sin2\theta)\). This excludes all anomalies.

## The regular midpoint shapes cannot split a type

For the two regular ratios, write \(m_i=R\exp(\mathrm i(\psi+2\pi r i/5))\), with some \(r\in\{\pm1,\pm2\}\) according to the midpoint ordering and orientation. The squared distances determine these shapes up to that finite choice, scale and orientation. The doubled relative phases in the energy formula for the consecutive pairs advance by \(2\pi(2r-k)/5\). The projection-energy coefficient \(\cos(k\pi/5)\) is nonzero and the midpoint differences have fixed nonzero length. If the advance is nonzero modulo \(2\pi\), the phase arguments are distinct for at least four starts and their cosines cannot all agree. Hence \(2r=k\bmod5\).

The rotation through \(2\pi r/5\) now moves both midpoint \(m_i\) and its unoriented direction to those at \(i+1\), so is an exact symmetry of the endpoint set with its matched diameter pairs. It is transitive on each of the two angle-edge classes. A pair-factor type with common squared-label names is unchanged by this symmetry, even when one swaps an endpoint ordering or the two diameter segments: the determinant is proportional to the squared volume Gram determinant, invariant under reordering the four points, and so is its uniquely retained monic factor. Thus neither angle class can split between factor types, contradicting exactly three.

This settles all exactly-three-factor possibilities in conjunction with the three-angle exclusion. Replay the companion script in SymPy 1.14; it checks the Gram bases and the 16 exact anomaly-energy exclusions. The dimensional and case-splitting arguments do not require any numerical root threshold or any assumption of distinct midpoints.
