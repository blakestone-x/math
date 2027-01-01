# Exact rigidity of optimal integer-centered octahedron packings and prime tiles with a Fourier cap

Blake Stone — January 1, 2027

## Abstract

The classical Minkowski lattice packing of regular octahedra has density \(18/19\). In the integer-centered, distance-six Lee-code formulation, the corresponding bound is the classical diameter-anticode bound \(1/38\) on center density. We classify **all** optimal periodic codes, without any linearity assumption, and all distance-six codes whose translates of one fixed double Lee sphere tile \(\mathbb Z^3\): every one is a translate of one of the eight classical Minkowski lattices. We also characterize stationary maximum-density packings and give a local stability bound for near-maximal density, from which we obtain a sharp-order finite-torus density deficit whenever the periods are incommensurable with 38. The new mechanism reduces exact equality to a 19-point prime tile on the even sublattice, then uses a Fourier support obstruction to exclude any nonlinear tiling complement. More generally, we prove a sufficient criterion for the Horak–Kim prime-tile lattice-tiling conjecture: when the admissible projective directions form a cap of size \(\ell\) and \(\binom{\ell-2}{2}<p-1\), every tiling by a generating prime-size tile of size \(p\) has a lattice complement up to translation.

## 1. Scope and results

Write \(\|x\|_1=|x_1|+|x_2|+|x_3|\) on \(\mathbb Z^3\). A distance-six code is a subset \(C\subseteq\mathbb Z^3\) such that
\[
\|c-c'\|_1\ge6 \quad\text{for all distinct }c,c'\in C.
\tag{1}
\]
The associated continuous packing puts octahedra \(\{x:\|x-c\|_1\le3\}\) at the centers; each has volume \(36\). For periodic \(C\), suppose \(\Lambda\subseteq\mathbb Z^3\) is a full-rank translation period lattice and \(C/\Lambda\) has \(k\) elements. Its center density is \(\rho=k/[\mathbb Z^3:\Lambda]\), and its octahedron density is \(36\rho\).

Let
\[
B=\{x\in\mathbb Z^3:\|x\|_1\le2\},\qquad
A_i^\pm=B\cup(B\pm e_i),\quad i=1,2,3.
\tag{2}
\]
All six double Lee spheres \(A_i^\pm\) have 38 points and diameter 5. By (1), their translates \(C+A_i^\pm\) are disjoint indexed by \(C\); thus the periodic bound \(\rho\le1/38\) is immediate. The same bound holds for upper Banach density by a finite-window count. This is the classical diameter-anticode bound, not a new density bound. Indeed the modern collection *Forgotten open questions*, Question 14.3, asks whether there is an index-\(D\) periodic code in this setting with \(D<38k\), and reports a finite search; the double-sphere bound answers that precise finite formulation negatively for every \(k\). The collection's unrestricted real-center parallel packing and arbitrary-orientation questions are distinct and are not addressed here.

Define the eight lattices
\[
L_{u,v}=\{(x_1,x_2,x_3)\in\mathbb Z^3:
x_1+u x_2+v x_3\equiv0\pmod {38}\},
\qquad 
(u,v)\in\{(\pm7,\pm11),(\pm11,\pm7)\},
\tag{3}
\]
with independent signs. These are the classical integer coordinate Minkowski packings in this orientation.

**Theorem A (exact discrete rigidity).** Let \(C\) be a distance-six code. If for any one of the six sets \(A_i^\pm\) the translates \(c+A_i^\pm,\ c\in C\), cover all of \(\mathbb Z^3\), then \(C\) is a translate of one of the eight lattices (3). Conversely all these translates are distance-six codes and tile \(\mathbb Z^3\) by any of the six translated double Lee spheres. In particular:
1. Every periodic distance-six code has \(\rho\le1/38\), with equality if and only if it is one of these affine lattice codes, even when no linearity is assumed initially.
2. If a random distance-six code has translation-invariant law and intensity \(1/38\), it is almost surely one of these affine lattice codes. Its law is a mixture of the uniform distributions on the 38 translates of each of the eight lattices; in the ergodic case it is exactly one such uniform distribution.

The hypotheses concern tiling by the fixed double sphere **centered at the codewords as its translate vectors**, rather than the more general infinite diameter-perfect definition that permits a code merely to be a transversal of an arbitrary maximum-anticode tiling. We do not assume or prove those definitions are equivalent for arbitrary nonperiodic codes. Nor do we say that every deterministic code attaining upper Banach density \(1/38\) is exactly a lattice: deleting even a single center shows why such a statement would be false.

**Theorem B (local stability).** For integer \(r\ge0\) set \(R=10r+300\) and write \(B_R^{(3)}=\{x:\|x\|_1\le R\}\). Let \(C\) be a periodic distance-six code of density \(\rho\). The fraction of points \(x\) in a period quotient at which the pattern \(C\cap(x+B_r^{(3)})\) is not the restriction of any affine lattice code (3) is at most
\[
\min\{1,\ 6|B_R^{(3)}|(1-38\rho)\}.
\tag{4}
\]
The same bound holds for the probability at the origin under a translation-invariant random distance-six packing of intensity \(\rho\). For fixed \(r\) the exceptional fraction tends to zero linearly in the density deficit. Since \(|B_R^{(3)}|=O((r+1)^3)\), this gives a quantitative local, not global, rigidity statement.

The proof of these two theorems reduces to the following more general prime-tile criterion.

**Theorem C (a sufficient criterion for the prime-tile lattice conjecture).** Let \(V\subset\mathbb Z^d\) have prime cardinality \(p\), contain 0, and generate \(\mathbb Z^d\) as an additive group. An admissible direction is a one-dimensional subspace \(\ell\subset\mathbb F_p^d\) such that for any nonzero \(a\in\ell\), the map \(v\mapsto a\cdot v\bmod p\) is a bijection from \(V\) to \(\mathbb F_p\). Suppose its set \(\mathcal D\) of admissible directions is a projective cap (no three distinct such directions lie in a two-dimensional linear subspace). Let \(m=|\mathcal D|\). If \(m\le1\), or if \(m\ge2\) and
\[
\binom{m-2}{2}<p-1 \quad\text{(with }\binom{n}{2}=0\text{ for }n=0,1),
\tag{5}
\]
then every tiling \(\mathbb Z^d=V\oplus C\) has
\[
C=\{x:a\cdot x=b\bmod p\}
\tag{6}
\]
for some admissible direction \(a\) and \(b\in\mathbb F_p\). Here \(\oplus\) denotes unique representation by one point of each summand. In particular all such tiling complements are affine lattices. If no admissible direction exists then there is no tiling. Each admissible direction does give a tiling of form (6).

Theorem C is a sufficient condition in the direction of Horak–Kim's [Conjecture 20, arXiv:1603.00051](https://arxiv.org/pdf/1603.00051#page=10), not the full conjecture. Their prime-period theorem is an essential known antecedent, re-proved locally below. The new part is the Boolean Fourier-support obstruction under the cap and cardinality condition.

## 2. General prime-tile rigidity

Let \(f:\mathbb Z^d\to\{0,1\}\) indicate a translation complement \(C\), and \(v=1_V\). The tiling identity is \(f*v=1\), with sums over the finite support of \(v\). We first recall the prime-period argument (Szegedy; Horak–Kim, Theorem 16). Convolving with \(v^{*(p-1)}\) gives
\[
f*v^{*p}=p^{p-1}.
\]
Over the characteristic \(p\) group algebra of the abelian group \(\mathbb Z^d\),
\(v^{*p}=\sum_{w\in V}\delta_{pw}\), because the \(p\)-th power is Frobenius. Consequently
\[
\sum_{w\in V} f(x-pw)\equiv0\pmod p
\tag{7}
\]
for every \(x\). A sum of \(p\) zeros or ones congruent to zero is either 0 or \(p\); all terms are equal. Since \(0\in V\), this implies that each \(pw\), \(w\in V\), is a period of \(f\). The generating property gives full period group containing \(p\mathbb Z^d\).

Reduce the tiling identity to the finite group \(G=\mathbb F_p^d\), allowing \(v\) to count multiplicities of any repeated residues of \(V\). Let \(\zeta=e^{2\pi i/p}\). Use normalized Fourier coefficients \(\widehat f(a)=|G|^{-1}\sum_{x\in G} f(x)\zeta^{-a\cdot x}\). The mean of \(f\) is \(1/p\); for \(a\ne0\), its coefficient must vanish unless
\[
\sum_{w\in V}\zeta^{-a\cdot w}=0.
\tag{8}
\]
The integer counts of the projected residues in this sum are nonnegative and total \(p\); the only rational relation among \(1,\zeta,\ldots,\zeta^{p-1}\) is proportional to the all-ones relation, by the prime cyclotomic polynomial. Thus (8) holds exactly when the proposed direction is admissible. As \(f\) has rational values, the Galois automorphisms \(\zeta\mapsto\zeta^k\) show
\[
\widehat f(a)\ne0\quad\Longrightarrow\quad
\widehat f(k a)\ne0\quad (k\in\mathbb F_p^\times).
\tag{9}
\]
In particular the nonzero Fourier support is a union of whole admissible directions, with their origins removed. We call such a direction active.

**Lemma 1 (exclusive-sum criterion).** Suppose for a pair of distinct active directions \(\ell_i,\ell_j\) there is a direction \(w\) in their two-dimensional span, different from either, which is neither admissible nor in the span of any other distinct active pair. This is impossible.

**Proof.** Choose any nonzero vector \(b\in w\). In the direct-sum span of \(\ell_i,\ell_j\), write \(b=a_i+a_j\) with nonzero \(a_i\in\ell_i\), \(a_j\in\ell_j\); these components are unique. By (9) both Fourier coefficients \(\widehat f(a_i),\widehat f(a_j)\) are nonzero. Since \(w\) is not admissible, \(\widehat f(b)=0\). But \(f^2=f\) implies
\[
\widehat f(b)=\sum_{a\in G}\widehat f(a)\widehat f(b-a).
\tag{10}
\]
Terms using the zero frequency or two frequencies from the same direction vanish (the sum would be in an admissible direction or at zero). The assumption on spans leaves exactly the two terms \((a_i,a_j)\) and \((a_j,a_i)\). Thus \(\widehat f(b)=2\widehat f(a_i)\widehat f(a_j)\ne0\), contradiction. \(\square\)

If \(\mathcal D\) is a cap and has \(m\ge2\) satisfying (5), any pair of distinct active directions admits an exclusive direction as in Lemma 1. Their two-dimensional plane has \(p+1\) projective directions, including the two endpoints. No other admissible direction lies in that plane by the cap property. Any other pair sharing one endpoint spans a distinct plane and intersects ours only in the shared endpoint (or, equivalently, its vector-space intersection is exactly that line). A disjoint pair spans a distinct plane, again by the cap property; its intersection with ours excludes at most one projective direction (possibly none). The number of disjoint pairs is at most \(\binom{m-2}{2}\), strictly smaller than the remaining \(p-1\) directions. One of those directions is therefore exclusive. This proves the assertion also when there are fewer active directions than the total admissible set.

Lemma 1 now forbids two active directions. If there are zero active directions, then Fourier inversion would make the indicator \(f\) constant equal to its mean \(1/p\), impossible. Thus exactly one direction is active. Fourier inversion shows \(f\) is a function only of the single linear form \(a\cdot x\), \(a\ne0\) on that direction. Its Boolean values and mean \(1/p\) force it to be 1 on exactly one of the \(p\) fibers of that form and 0 on the others, which is (6). Conversely, each such fiber is a translation complement because \(a\cdot V\) consists of all the residues exactly once. This proves Theorem C. The arguments for \(m\le1\) are the same without the pair step.

The proof works without modification for a free abelian lattice of any rank, with its quotient modulo multiplication by \(p\), and also directly in the finite group \(\mathbb F_p^d\) when a \(p\)-point tile is given there. It gives a practical exact criterion based on the admissible directions rather than an exhaustive search of possible complements.

## 3. Double Lee-sphere equality forces a single parity

The size of \(B\) is \(1+6+18=25\). Its intersection with \(B+e_1\) has 12 points: its successive first-coordinate slices at \(-1,0,1,2\) have sizes \(1,5,5,1\). Hence \(|B\cup(B+e_1)|=38\). The diameter is at most 5 by the triangle inequality between the two radius-two balls with centers at distance one, and this value is achieved, for example along the first axis. This verifies the anticode bound in Section 1 (no use of the shape classification of maximum anticodes is needed).

Eriksson (AIRR, Section 2) already derives the even-sublattice tiling after obtaining equality for all double-sphere orientations. The following local argument shows that just one fixed translate tiling suffices; we credit the earlier even-sublattice reduction.

Assume now equality in the strong sense that \(C\oplus(B\cup(B+e_1))=\mathbb Z^3\); rotating or reversing coordinates treats the other choices. Then \(C\oplus(B\cup(B-e_1))=\mathbb Z^3\) too, by translating the entire tiled union by \(-e_1\).

Call a point **covered** if it belongs to some radius-two ball \(c+B\), and a **hole** otherwise. Balls are disjoint by (1); a covered point has a unique associated center. Two adjacent covered points must have the same center, for distinct centers would be at distance at most \(2+1+2=5\). A covered point adjacent to a hole must be at distance exactly 2 from its own center, so the hole is at distance exactly 3 from that center. In particular the hole has parity opposite that center, where parity is the coordinate sum modulo 2.

Every hole has both neighbors in the \(e_1\) direction covered, by the two exact double-sphere tilings. There cannot be neighboring holes in that direction. Nor can holes be adjacent in another coordinate direction: if \(h,h'\) were adjacent holes, then \(h+e_1,h'+e_1\) would be adjacent covered points. They would have the same center \(c\), with \(\|h-c\|_1=\|h'-c\|_1=3\), impossible because adjacent holes have opposite parity. Thus holes are isolated in the nearest-neighbor graph of \(\mathbb Z^3\).

Assign to each covered site the parity of its center, and to each hole the parity opposite its own. Across any adjacent edge of the grid these assigned parities agree: covered-covered pairs have the same center, covered-hole pairs have opposite parity from the hole, and there are no hole-hole pairs. The grid is connected. It follows that all centers share one parity and all sites of that parity are covered. After translation of a chosen center to the origin, the code lies in the even sublattice
\[
E=\{x\in\mathbb Z^3:x_1+x_2+x_3\equiv0\pmod2\}.
\tag{11}
\]
The radius-two ball on this sublattice is the tile
\[
V=B\cap E=\{0,\ \pm2e_i,\ \pm e_i\pm e_j\ (i<j)\}.
\tag{12}
\]
It has 19 points. Since all even sites are covered exactly once and their differences from the even centers belong to \(V\), we have the exact tiling
\[
E=V\oplus C.
\tag{13}
\]

The vectors
\[
b_1=(1,1,0),\quad b_2=(1,-1,0),\quad b_3=(0,1,1)
\tag{14}
\]
belong to \(V\) and form an integer basis of \(E\): their determinant has absolute value 2 and they lie in this index-two subgroup, or their inverse coordinates are
\[
z_1=(x_1+x_2-x_3)/2,\quad
z_2=(x_1-x_2+x_3)/2,\quad z_3=x_3 .
\tag{15}
\]
Thus \(V\) generates \(E\), and Theorem C applies. The quotient \(E/19E\) identifies with \(\mathbb F_{19}^3\) by ordinary coordinate reduction: every residue admits an even-sum lift by adding 19 in a coordinate if necessary, and an even vector divisible coordinatewise by 19 is 19 times an even vector.

## 4. Exact finite certificate and the eight lattices

For the tile (12), the admissible projective direction representatives in \(\mathbb F_{19}^3\) are exactly
\[
\begin{array}{llll}
(1,7,8)&(1,7,11)&(1,8,7)&(1,8,12)\\
(1,11,7)&(1,11,12)&(1,12,8)&(1,12,11).
\end{array}
\tag{16}
\]
No three are linearly dependent. Both assertions are exact small finite computations reproduced in the companion certificate. Here is a fully reproducible minimal version, using only integer arithmetic modulo 19:
\[
\begin{array}{ll}
\text{1.}&V=\{x\in\{-2,\ldots,2\}^3:\|x\|_1\in\{0,2\}\}.\\
\text{2.}&\text{Enumerate representatives }(1,a,b),(0,1,b),(0,0,1),\quad a,b\in\{0,\ldots,18\}.\\
\text{3.}&\text{Keep }w\text{ if the 19 residues }w\cdot x\bmod19,\ x\in V,\text{ are distinct}.\\
\text{4.}&\text{For every triple of distinct kept vectors, test its determinant modulo 19.}
\end{array}
\]
There are \(19^2+19+1=381\) representatives, eight kept directions (16), and \(\binom83=56\) determinant tests. The histogram of the determinants in residues \(0,1,\ldots,18\), ordering each triple by the order in (16), is
\[
(0,4,4,4,4,4,0,4,4,0,0,4,4,0,4,4,4,4,4).
\tag{17}
\]
In particular none is zero. The companion JavaScript code enumerates all the representatives and all the triples, asserts the exact list, and checks the same zero exclusion. No numerical precision or omitted projective classes are involved. This is exactly a projective cap of \(m=8\) directions, and
\[
\binom{8-2}{2}=15<18=19-1.
\]
Theorem C now gives that every complement in (13) is an affine lattice code in \(E\) defined by one congruence \(w\cdot x=b\pmod {19}\) with \(w\) in (16).

Restoring the original parity coset, combine this congruence with the parity condition on \(x_1+x_2+x_3\). Each second or third coordinate of (16) has an odd lift modulo 38: \(7\mapsto7,\ 8\mapsto-11,\ 11\mapsto11,\ 12\mapsto-7\). The first coefficient is 1, also odd. By the Chinese remainder theorem the two congruences are precisely one congruence
\[
x_1+u x_2+v x_3=b_0\pmod {38},
\quad (u,v)\in\{(\pm7,\pm11),(\pm11,\pm7)\},\quad b_0\in\mathbb Z/38\mathbb Z.
\tag{18}
\]
This gives the eight families (3) and their individual 38 distinct translates.

Conversely, any code in (18) is a parity coset with an affine hyperplane congruence mod19 from the list (16), so its translates of \(V\) tile that parity coset. No distinct two of its centers can have Lee distance at most 4: any even-sum difference of norm at most 4 lies in \(V-V\), since an even-length signed coordinate-step path of length at most 4 splits into two pieces of even lengths at most 2 (and \(V=-V\)). Such a difference would contradict disjointness of the translated \(V\) tiles. Same-parity centers cannot have odd distance, so the code is distance six. Every point of the chosen parity is covered by a radius-two ball. A hole, if any, has opposite parity and hence has all six neighbors covered. Consequently every site belongs to some translate of each double sphere, either because it is covered by a radius-two ball already or because its neighbor in the relevant direction is covered. Disjointness follows from (1) and diameter 5. This proves Theorem A in its exact covering formulation.

## 5. Periodic and stationary maxima

If \(C\) is periodic with period lattice \(\Lambda\) and has \(k>0\) centers per period, then its translated double spheres are disjoint on the quotient as well: a collision on the quotient would lift to overlapping translates indexed by two codewords (or two different periodic copies of a center), contradicting diameter 5 and (1). Also a single double sphere maps injectively to the quotient, since otherwise a nonzero period vector of norm at most 5 would contradict (1). Thus there are exactly \(38k\) covered sites per quotient for any chosen double sphere, and coverage fraction \(38\rho\le1\). Equality forces exact covering, so Section 3 applies; the converse follows from (18). The empty code plainly satisfies the strict bound.

For completeness, the upper Banach density bound follows without periodicity: every double sphere copy centered in a large integer cube is contained in that cube enlarged by a fixed number of lattice steps in every direction, and copies are disjoint. Counting their 38 sites gives the density bound up to a boundary error tending uniformly to zero. This is the classical anticode argument, not a new packing-density estimate.

For a translation-invariant random code, stationarity gives
\(\mathbb E\sum_{v\in A_i^\pm}1_C(x-v)=38\rho\), and the inner sum is at most 1. At equality in intensity this is 1 almost surely at each \(x\); the countable intersection over \(x\in\mathbb Z^3\) gives a perfect translate tiling almost surely. By Theorem A the law is supported on the finitely many affine lattice codes (18). Each family with fixed \((u,v)\) is an orbit of 38 translates under the grid translations. Distinct direction pairs give distinct subgroups (normalize the first coefficient to 1 mod38); hence these orbits are disjoint. An invariant law on this finite set must be uniform within each orbit, and an ergodic invariant law must be supported on a single orbit. This proves the remaining assertions of Theorem A.

In particular the modern historical question's finite integer-lattice formulation admits no counterexample and at equality there is no new nonlinear orbit. This does not address centers that are arbitrary real points or rotated octahedra.

## 6. Quantitative local stability

We prove a deterministic finite-window implication, and then derive (4) by counting defects.

**Lemma 2 (local reconstruction).** Let \(r\ge0\) be an integer, \(R=10r+300\), and \(C\) be a distance-six code. Suppose all six translated double-sphere families cover every site in \(B_R^{(3)}(x)\) (global completeness is not assumed). Then there is a code of form (18) agreeing with \(C\) on \(B_r^{(3)}(x)\).

**Proof.** We use the same covered sites and holes as in Section 3, defined relative to the full code. Every hole in \(B_R^{(3)}(x)\) has all six neighbors covered, since the relevant translated double sphere covers that hole. The other two local facts hold everywhere by (1): adjacent covered sites have the same center, and a covered neighbor of a hole implies the hole has distance 3 from that center.

Choose a center \(c_0\) with \(\|c_0-x\|_1\le3\); such a center exists since a double sphere covers \(x\). Put \(S=R-4\). All centers in \(B_{S+3}^{(3)}(x)\) share the parity of \(c_0\). To see this, join any such center to \(c_0\) by a nearest-neighbor path via \(x\) inside \(B_{S+3}^{(3)}(x)\subset B_R^{(3)}(x)\), by decreasing the coordinate differences to \(x\) one at a time. Assign center parity to covered sites and the opposite of own parity to holes as before. The labels agree on every adjacent edge along the path, since holes here have all neighbors covered and cannot be consecutive. Thus the endpoint parities coincide. Moreover every site \(y\in B_S^{(3)}(x)\) having this common center parity is covered: if it were a hole, one of its covered neighbors would have a center \(c\) within distance 3 of \(y\), hence in \(B_{S+3}^{(3)}(x)\), of parity opposite \(y\), contradiction.

Translate coordinates by \(c_0\), so the common parity is even. Let \(f\) be the indicator on \(E\) of the translated code's even sites (there may be odd-parity centers far away, which are simply not counted by this function). All even sites in \(B_{R-7}^{(3)}(0)\) are covered, since their translates back into original coordinates lie in \(B_{R-4}^{(3)}(x)\). The cover centers are even and unique. Consequently
\[
f*1_V(y)=1
\qquad(y\in E,\ \|y\|_1\le R-7).
\tag{19}
\]
We retain this local tiling equation, without assuming it outside the given ball.

The proof of the prime-period relation in Section 2 works locally. For \(y\in E\) with \(\|y\|_1\le R-43\), convolving (19) with \(1_V^{*18}\) samples the local identity only at points at most \(36\) away from \(y\), since \(V\) has radius 2. It gives \(f*1_V^{*19}(y)=19^{18}\). The same Frobenius calculation modulo 19 implies
\[
f(y)=f(y-19v)\quad(v\in V,\ \|y\|_1\le R-43).
\tag{20}
\]
In particular these local period identities hold for the vectors \(v=\pm b_j\) of (14).

The quotient \(E/19E\) has the canonical representatives
\[
\mathcal R=\{z_1b_1+z_2b_2+z_3b_3:-9\le z_j\le9\},
\tag{21}
\]
all in \(B_{54}^{(3)}(0)\). For any \(y\in E\), formula (15) gives
\(\sum |z_j|\le2\|y\|_1\). Reduce each \(z_j\) into the interval \([-9,9]\) by repeatedly adding or subtracting 19, always decreasing its absolute value until it is in that interval. Each physical step is \(\pm19b_j\), and all intermediate points have norm at most \(2\sum |z_j|\le4\|y\|_1\). Hence (20) guarantees that \(f(y)\) equals \(f\) at its canonical representative whenever \(4\|y\|_1\le R-43\).

Define \(F:E/19E\to\{0,1\}\) by these representative values. If \(y\in\mathcal R\) and \(v\in V\), then \(\|y-v\|_1\le56\); since \(4\cdot56=224<R-43\), reduction of \(y-v\) is valid in (20). Also \(\|y\|_1\le54<R-7\), so (19) at every representative \(y\) says precisely that \(F\) is a Boolean translation complement of the projected 19-point tile on \(E/19E\). Sections 2 and 4, which after the period argument used only this finite identity, classify \(F\) as an affine hyperplane congruence with a direction from (16).

Finally, a point in \(B_r^{(3)}(x)\) in original coordinates translates to a point of norm at most \(r+3\) relative to \(c_0\). Those of even parity reduce using (20), since \(4(r+3)\le R-43\), so their indicators coincide with the identified torus complement. Odd-parity sites in this block cannot be centers by the local common-parity result proved above. Thus the original pattern coincides on the full block with a translate of one of (3), as claimed. \(\square\)

For a periodic code, each of the six double-sphere families has uncovered fraction \(1-38\rho\). Let \(H\) be the union of their uncovered positions on the periodic quotient, so its normalized cardinality is at most \(6(1-38\rho)\). The set of sites \(x\) whose radius-\(R\) block encounters \(H\) is contained in \(\bigcup_{z\in B_R^{(3)}}(H-z)\). Its fraction is therefore at most \(6|B_R^{(3)}|(1-38\rho)\), even if the large block wraps around the period quotient. On every other site Lemma 2 applies, proving (4). The same union bound works in probability for a stationary code, since each double sphere has event of noncoverage of probability \(1-38\rho\). This proves Theorem B.

One can also apply the local implication on large integer cubes for a deterministic, not necessarily periodic packing. Along cubes whose center densities approach \(1/38\), boundary errors of any fixed width \(2R+6\) are negligible, and their interior uncovered fractions tend to zero by the same disjoint-volume count. The fraction of fixed-radius blocks differing from all lattice codes therefore tends to zero along such cubes. This is a local-density statement and allows arbitrarily sparse defects; it is not an assertion of global periodicity for arbitrary density-optimal infinite sets.

## 7. A sharp-order finite-torus commensurability deficit

For integers \(q_1,q_2,q_3\ge6\), let
\[
\Lambda=q_1\mathbb Z e_1+q_2\mathbb Z e_2+q_3\mathbb Z e_3,
\qquad
\rho_*(q_1,q_2,q_3)=
\max\{|C/\Lambda|/(q_1q_2q_3): C\text{ is a distance-six code, periodic by }\Lambda\}.
\tag{22}
\]
The maximum exists over the finite quotient. Since each \(q_i\ge6\), this is equivalently the maximum code density in the product of the three cyclic groups with the coordinatewise Lee distance: the periodic lift of a torus code satisfies (1), including the pairs of points that are distinct lifts of the same torus codeword.

**Theorem D (commensurability gap).** Put \(I=\{i:38\nmid q_i\}\). If \(I=\varnothing\), then \(\rho_*=1/38\). Otherwise let \(Q=\min_{i\in I}q_i\). Then with the absolute explicit constant \(c_0=1/(6|B_{880}^{(3)}|)>0\),
\[
\frac{c_0}{Q}\le 1-38\,\rho_*(q_1,q_2,q_3)
\le 5\sum_{i\in I}\frac1{q_i}\le\frac{15}{Q}.
\tag{23}
\]
In particular for the cubic quotient of side \(q\), the maximum size \(N_q\) is \(q^3/38\) if \(38\mid q\); otherwise
\[
\frac{c_0}{38}\,q^2
\le \frac{q^3}{38}-N_q
\le \frac{15}{38}\,q^2 .
\tag{24}
\]
Thus the order of the count gap is quadratic, uniformly over all nonmultiples of 38 as \(q\) grows, rather than merely a bounded rounding error.

**Proof of the lower bound.** Call a site \(x\) **good** if its pattern in \(B_{58}^{(3)}(x)\) agrees with any affine lattice code (18), and **bad** otherwise. Its matching affine lattice, called its phase, is unique at a good site. In fact any \(B_{57}^{(3)}(x)\) contains a full set of representatives of \(\mathbb Z^3/38\mathbb Z^3\): each coordinate residue has a representative relative to the center in \([-18,19]\) and the sum of their absolute values is at most 57. All the affine lattice codes (18) are 38-periodic in all coordinate directions. Consequently if any two such codes coincide on \(B_{57}^{(3)}(x)\) they coincide globally. Moreover, adjacent good sites must have the same phase, since the intersection of their radius-58 balls contains the radius-57 ball about either first site.

Consider any axis \(i\in I\) and a coordinate cycle of \(q_i\) sites on the torus, with all other coordinate residues fixed. If every site on this cycle were good, the phases along its lifted path from a point \(x\) to \(x+q_i e_i\) would be constant, by the adjacent-site property. But the pattern at the endpoint is the translate by \(q_i e_i\) of the pattern at the initial site because the code is \(\Lambda\)-periodic. Uniqueness of the phase therefore says that the endpoint phase must be the initial phase translated by \(q_i e_i\). These two requirements imply a phase is invariant under this translation, which is impossible: the coefficient of coordinate \(i\) in every congruence (18) is one of \(1,\pm7,\pm11\), each a unit modulo 38. Thus each such cycle has at least one bad site. The fraction of bad sites is at least \(1/q_i\). Taking \(i\in I\) with \(q_i=Q\) gives a bad fraction at least \(1/Q\).

Apply Theorem B with \(r=58\), so \(R=10\cdot58+300=880\). For any code of density \(\rho\), the bad fraction is at most \(6|B_{880}^{(3)}|(1-38\rho)\). Combining the two bounds proves the left inequality in (23), for the optimum as well as for each individual periodic code. If \(I=\varnothing\), the \(\Lambda\) periods are contained in every lattice (3), and the equality code exists. If \(I\ne\varnothing\) the lower bound also gives strict nonattainment of the anticode equality.

**Proof of the upper bound.** Fix one of the directions \((u,v)\) in (3). In a fundamental integer box let the allowed ranges be
\[
J_i=
\begin{cases}
\{0,1,\ldots,q_i-6\}, &i\in I,\\
\{0,1,\ldots,q_i-1\}, &i\notin I.
\end{cases}
\]
Select those sites in \(J_1\times J_2\times J_3\) lying in an affine lattice code of this fixed direction, and extend periodically by \(\Lambda\). Averaging over its 38 translations gives one phase with at least
\(\prod_{i\in I}(q_i-5)\prod_{i\notin I}q_i/38\) selected sites, since each site of the box belongs to exactly one translate.

The periodic lift satisfies (1). Indeed a difference of lifted points has coordinates \(x_i-y_i+m_iq_i\) with \(x_i,y_i\in J_i\) and \(m_i\in\mathbb Z\). If some \(i\in I\) has \(m_i\ne0\), then
\[
|x_i-y_i+m_iq_i|\ge q_i-(q_i-6)=6.
\]
If no such shift occurs on the bad axes, all wrap translations are along axes whose full period vector belongs to the chosen lattice. The difference of the two original points is also a lattice difference, so any nonzero lifted difference is in that same lattice and has norm at least 6. This also treats distinct periodic copies of an identical original site. Thus the code density is at least
\[
\rho_*\ge \frac1{38}\prod_{i\in I}(1-5/q_i).
\]
The elementary inequality \(1-\prod_i(1-s_i)\le\sum_i s_i\) for \(s_i\in[0,1]\) gives the upper bound in (23); (24) follows on multiplying the deficit by \(q^3/38\) for cubic quotients. \(\square\)

The sharp-order gap in (23) is a finite-period effect in the integer Lee model: its lower bound uses the impossibility of keeping the locally determined lattice phase constant around a mismatched coordinate cycle. It is compatible with the arbitrary-code density theorem in the infinite setting and does not require that nonperiodic upper-density optimizers be exact lattice translates.

## 8. Prior results and exact scope

* H. Minkowski, *Dichteste gitterförmige Lagerung kongruenter Körper* and the 1904/1907 discussions of the regular octahedron. The lattice optimum \(18/19\) and its eight equivalent orientations are classical. The modern paper *Forgotten open questions* (F. Alderliefste, December 2026), [Hexagon 2612.07480, Question 14, printed pp. 29–30](https://hexagonmath.org/pdf/2612.07480v1#page=30), explicitly formulates the periodic integer-center search with \(D<38k\).
* P. Horak and B. F. AlBdaiwi, *Diameter perfect Lee codes*, [arXiv:1109.3475](https://arxiv.org/abs/1109.3475) (2011), IEEE Trans. Inf. Theory 58 (2012), 5490–5499. General diameter-perfect definition, lattice constructions, and nonlinear diameter-four codes.
* T. Zhang and G. Ge, *On linear diameter perfect Lee codes with distance 6*, J. Combin. Theory Ser. A (2023), DOI [10.1016/j.jcta.2023.105816](https://doi.org/10.1016/j.jcta.2023.105816), [arXiv:2212.12212](https://arxiv.org/abs/2212.12212), Definition 1.2, Theorems 1.4, 2.3, 2.4. The linear existence classification in dimensions 3 and 11, and the double Lee sphere anticode bound, are prior.
* L. Eriksson, *The distance-six Lee bound for arbitrary codes*, [AIRR ARR-2026-71EB296EM69APT52 v1](https://airr.science/papers/ARR-2026-71EB296EM69APT52/ARR-2026-71EB296EM69APT52-v1.pdf), Theorem 1 and Sections 2, 6–7. This recent work proves the arbitrary-code sharp density/existence statement in dimensions 3 and 11 and gives the known linear attainment, with the parity/FCC tiling reduction after simultaneous double-sphere coverage in Section 2; it expressly does not assert periodicity of every original center set. We credit that result and do not claim first arbitrary-code density bounds or existence. Our exact dimension-three equality classification is restricted as stated above and includes local stability.
* P. Horak and D. Kim, *Polynomial Method in Tilings* (also listed as *Algebraic Method in Tilings*), [arXiv:1603.00051v1, Theorem 16 and Conjecture 20](https://arxiv.org/pdf/1603.00051#page=9). Theorem 16 (following Szegedy) proves prime-period rigidity, and Conjecture 20 asks whether every tiling by a generating prime-size tile is lattice. Our proof of (7) is the standard prime-period argument; the sufficient Fourier-cap condition in Theorem C and its local version are the contributions beyond that antecedent.
* M. Kovačević, *An Isodiametric Theorem and Lattice Diameter-Perfect Codes in \(A_3\)*, [arXiv:2607.21037](https://arxiv.org/abs/2607.21037), addresses a different root-lattice distance and lattice diameter-perfect existence classification.

The exact nonlinear classification here concerns translational double-sphere perfection and periodic/stationary equality for the integer-centered distance-six code. It is not a nonlinear classification of all codes defined as transversals of arbitrary anticode tilings in the infinite setting, and no unrestricted Euclidean packing theorem is asserted.

## 9. Audit and source scope

Independent mathematical reconstructions checked the prime-period and Galois Fourier arguments, the parity reduction, integer projective certificate, finite-window reconstruction, and the sharp-order rectangular-period gap. The exact finite-field verifier recomputes every one of the 381 projective direction tests and 56 determinant tests. Current-literature and research-registry checks identify the classical density/anticode bound, Eriksson's general distance-six theorem and parity reduction, and Horak–Kim's prime-period theorem as antecedents. The nonlinear rigidity, Fourier-cap criterion, and finite-period/local-stability conclusions are the scope here; no general prime-tile conjecture, arbitrary-transversal infinite DPL classification, or unrestricted octahedron density solution is claimed.
