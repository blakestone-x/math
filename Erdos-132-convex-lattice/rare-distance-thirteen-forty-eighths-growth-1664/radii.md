# The reciprocal radius obstruction for noncongruent triples

Use the assumptions of [the prefix proof](theorem.md). The list of all distances including zero has size at most $n$.

## 1. Fixing a center before choosing triples

There is an absolute constant $C$ such that:

1. A degree-two curve with no line or circle component contains at most $C n^{2/3}$ sites of $A$.
2. All circles of positive radius containing more than $C n^{2/3}$ sites of $A$ are concentric.

These are the degree-two cases of [Natarajan and Sheffer, *Distinct Distances on Pfaffian Curves*, Discrete & Computational Geometry 76 (2026), 2443–2464, Corollary 1.3 and Theorem 1.2](https://link.springer.com/article/10.1007/s00454-026-00872-4). Their hypotheses require absence of line and circle arcs for the single-curve bound and absence of pairs of parallel/orthogonal line arcs or concentric circle arcs for the two-curve bound. The present polynomials have uniformly bounded complexity (one may use a common trivial Pfaffian chain). A nonzero quadratic vanishing on a line or circular arc has the line as a factor or is proportional to the circle equation, by polynomial restriction or Fourier comparison. Empty and singleton real loci need no estimate. On a noncircular irreducible conic, $h$ sites therefore determine $\gg h^{3/2}$ distances. For two nonconcentric circles take the same number $h$ on each, discarding at most two intersection sites; the lower bound is again $\gg h^{3/2}$. Comparing with $n$ proves the claims. The constants are uniform because the degrees and chain complexity are fixed. An [optional proximity calculation](proximity.md) also derives these two inputs with an evaluated constant from the degree-two intersection estimates of batch 1651.

Call circles above this threshold heavy and choose their common center $O$ if there are any (the center of the sole one if unique). Otherwise choose an arbitrary $O$. Use this fixed $O$ throughout, writing $\rho(z)=|z-O|$. We use a separate, larger cut of order $n^{3/4}$ to shrink the initial owner pool in [selection.md](selection.md). No deletion at the $n^{2/3}$ threshold is assumed.

## 2. A weak orientation eliminates the exception

**Lemma.** Let the test set $P\subseteq A$ have at most $O(n^{2/3})$ sites on any line. For ordered triples of distinct sites in $A$, keep any records $(|z-p_0|,|z-p_1|,|z-p_2|)$ with tests $z\in P$ satisfying the same chosen weak inequality throughout:
$$
\rho(p_0)\le\rho(z)\quad\text{for all records},\qquad
\text{or}\qquad
\rho(p_0)\ge\rho(z)\quad\text{for all records}.
$$
Then any two ordered triples not taken to each other in order by a Euclidean isometry have $O(n^{2/3})$ common distinct records.

**Proof.** For two triples, denote the anchors by $p_j,p'_j$, $0\le j\le2$, and the tests by $z,z'$. If one triple is collinear, use the line calculation in [batch 1640, conics §1](../rare-distance-quarter-power-growth-1640/conics.md). Namely, translate the first anchor to zero for each triple. When its partners are $u,su$ with $s\ne0,1$, the differences of the partners' squared distances from the first squared distance satisfy $\delta_2=s\delta_1+s(s-1)|u|^2$. On a noncollinear triple this relation restricts its test to a line. For two collinear triples the relations either coincide, forcing congruence, or admit at most one common $\delta_1$, again a line restriction. Each test gives just one record at a given triple.

Otherwise subtract the first squared distance from the other two. The resulting two differences are invertible affine coordinates in the test variable for either noncollinear triple. Equality of the differences fixes an affine isomorphism
$$
z'=Tz=Mz+b .
$$
Every common record thus gives a zero of
$$
f(z)=|Tz-p'_0|^2-|z-p_0|^2 .
$$
By construction, $|Tz-p'_j|^2-|z-p_j|^2$ is this **same polynomial** for $j=1,2$, for every $z$ in the plane. If $f$ were identically zero, $M$ would be orthogonal and evaluation at each $p_j$ would give $Tp_j=p'_j$, contrary to noncongruence.

A line or two lines in the zero set give the required bound. The same holds for all remaining possibilities by §1 except a circle of positive radius $a$. In that case $f$ is a nonzero scalar times the circle equation. Its quadratic part $M^TM-I$ is a nonzero scalar multiple of the identity, so $M=\mu U$ for an orthogonal $U$ and $\mu>0$, $\mu\ne1$.

If more than $C n^{2/3}$ distinct retained records are common, each requires a distinct realized test on the first circle **and** a distinct realized test on its image under $T$: a fixed test determines its record, and both test sets lie in $P$. The image is a circle of radius $\mu a$. Both circles are thus heavy, so both have center $O$ and $TO=O$. This conclusion concerns actual retained tests, not just the algebraic loci.

Use $O$ as origin. For every unit vector $v$ and every anchor index $j$,
$$
|av-p_j|^2=|\mu aUv-p'_j|^2.
$$
The equality holds around the entire circle, since all three polynomial differences coincide with $f$. Comparing linear and constant terms in $v$ gives
$$
p_j=\mu U^T p'_j,\qquad
a^2+|p_j|^2=\mu^2 a^2+|p'_j|^2 .
$$
As $\mu\ne1$, it follows that $|p'_j|=a$, $|p_j|=\mu a$. Hence for each common realized pair of tests the radius pairs are swapped:
$$
(\rho(p_0),\rho(z))=(\mu a,a),\qquad
(\rho(p'_0),\rho(z'))=(a,\mu a).
$$
A common weak order in either direction forces $\mu a=a$. Since $a>0$, this is impossible. In particular neither owner-test tie can survive in the noncongruent circular case. If the similarity had ratio one and the equalities held around a whole circle, then $f$ would be affine and vanish identically, already the congruent case. This proves the lemma.

The orientation can be selected **after** all triples and short-width records are chosen: at least one weak order retains half the available ordered pairs. Ties need not be deleted and must only be counted once in the chosen set.
