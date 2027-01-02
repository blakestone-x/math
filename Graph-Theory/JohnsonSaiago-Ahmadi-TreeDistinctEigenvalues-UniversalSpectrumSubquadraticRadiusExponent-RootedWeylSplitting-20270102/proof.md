# A factorial diameter bound for the fewest distinct eigenvalues of trees via universal rooted spectral pools

## Abstract

Johnson and Saiago (2015/2016) proved that the minimum number \(q(T)\) of distinct eigenvalues possible for a real symmetric matrix with tree \(T\) as its exact off-diagonal support is bounded by some function of the diameter. Their seed and branch-duplication argument leaves the growth of this function unspecified, and they explicitly ask for further information on its growth. Earlier discussion described the bound as possibly super-super-exponential. We give an explicit diameter-only bound
\[
q(T)\le \exp\{(d/2)\log d+O(d)\}
\]
for edge diameter \(d\), with the sharper factorial bound \((e-2+o(1))\lceil d/2\rceil!\) and parity-sensitive integer estimates. The construction does not enumerate seeds. Its stronger input is that on every rooted tree of height \(h\), any prescribed positive \((h+1)\)-atomic probability measure is realizable as the root spectral measure by a matrix with positive edge entries. Moreover the eigenvalues invisible at the root can all be drawn from one finite pool depending only on that prescribed measure and \(h\), not on the tree, its degrees, or its order. The pool is produced by recursively splitting reciprocal Weyl-function residues across child heights. This establishes a quantitative improvement to the diameter-only upper-bound mechanism, not the exact maximum or diameter-minimal classification.

## 1. Statements and source distinction

Let \(S(T)\) denote real symmetric matrices indexed by vertices of a finite simple tree \(T\) such that \(A_{uv}\ne0\) if and only if \(uv\) is an edge, for distinct \(u,v\); diagonal entries are free. Let \(q(T)=\min_{A\in S(T)}|\operatorname{spec}(A)|\), counting distinct eigenvalues. Diameter \(d=d(T)\) throughout this note is measured in edges, and height of a rooted tree is its largest root-to-vertex distance in edges. Johnson–Saiago [JS] use diameter in vertices; their \(C(d)\) consequently corresponds to our maximum at edge diameter \(d-1\). The well-known lower bound is \(q(T)\ge d(T)+1\) [JS, A]. Their Theorem 5 proves a finite diameter-only upper bound via combinatorial branch duplications from finitely many seeds, with a bound in terms of the number of vertices in a large unfolding. They explicitly invite further information about its growth, and the earlier Ahmadi et al. paper [A] describes the suggested bound as possibly “super-super-exponential.” We supply a new explicit upper bound; no claim that all trees are diameter-minimal is intended (known counterexamples and later classifications are credited).

For a real symmetric \(A\) and root coordinate vector \(e_r\), its root spectral measure is
\[
\mu_{A,r}=\sum_{\lambda\in\operatorname{spec}(A)}\|\Pi_\lambda e_r\|^2\delta_\lambda,
\]
where \(\Pi_\lambda\) denotes orthogonal projection onto the eigenspace. This is a probability measure. An eigenvalue is invisible at the root if \(\Pi_\lambda e_r=0\). For the pool estimates it is convenient to require a pool for the *whole invisible subspace*, including eigenvalues that may also occur on the visible subspace: let
\[
 {\mathcal V}(A,r)=\operatorname{span}\{A^j e_r:j\ge0\},\qquad
 {\mathcal I}(A,r)={\mathcal V}(A,r)^\perp .
\]
Both subspaces are invariant and the restriction to \({\mathcal V}\) has one copy of each atom of \(\mu_{A,r}\). A repeated eigenvalue may occur in both restrictions.

Define a purely integer sequence
\[
 D_0=0,\qquad
 D_h=h+\sum_{j=0}^{h-1}(j+1)D_j\quad(h\ge1).                 \tag{1}
\]
An empty sum is zero. Its first values are \(0,1,4,17,86,517\).

**Theorem 1 (universal rooted pool).** For every \(h\ge0\) and every probability measure \(\mu\) on the real line having exactly \(h+1\) distinct atoms with positive masses, there exists a finite set \(I_h(\mu)\) of at most \(D_h\) real numbers, depending only on \(\mu\), with the following property. Every finite rooted tree \(T\) of height exactly \(h\) admits \(A\in S(T)\), with strictly positive edge entries, such that
\[
 \mu_{A,r}=\mu,\qquad
 \operatorname{spec}(A|_{\mathcal I(A,r)})\subseteq I_h(\mu).             \tag{2}
\]
All values in \(I_h(\mu)\) lie in the closed interval spanned by the atoms of \(\mu\). In particular the same fixed set of at most \(h+1+D_h\) real numbers contains the entire spectrum of at least one such matrix on every rooted tree of height \(h\). The number \(h+1\) of root atoms is exactly the minimal possible for any matrix in \(S(T)\).

**Theorem 2 (diameter bounds).** Every nontrivial tree has
\[
\begin{split}
q(T)&\le 2h+1+\sum_{j=0}^{h-1}D_j &&\text{if }d(T)=2h,\\
q(T)&\le 2h+D_{h-1} &&\text{if }d(T)=2h-1 .
\end{split}                                                           \tag{3}
\]
Here \(h\ge1\), and the one-vertex tree has \(q(T)=1\). Moreover
\[
 D_h=(h+1)!\sum_{k=1}^{h}\frac1{(k+1)!}<(e-2)(h+1)!\quad(h\ge0),                                 \tag{4}
\]
and hence, with an absolute implicit constant, \(q(T)\le\exp((d(T)/2)\log d(T)+O(d(T)))\). More precisely, with \(h=\lceil d(T)/2\rceil\), \(q(T)\le(e-2+o(1))h!\) as \(h\to\infty\). All constructions are explicit and yield matrices of norm at most one by choosing initial atom locations in \([-1,1]\).

The universal common pool in Theorem 1 is stronger than a bound on the minimum separately for each tree. We make no claim that the recurrence (1) is optimal, that the upper bounds in (3) are attained, or that the exact \(C(d)\) growth rate is known.

## 2. Root Stieltjes functions and a reciprocal expansion

For a probability measure
\[
 \mu=\sum_{i=0}^{h} a_i\delta_{\lambda_i},
 \quad \lambda_0<\cdots<\lambda_h,\quad a_i>0,\quad\sum_i a_i=1,
\]
put \(m(z)=\int(z-x)^{-1}\,d\mu(x)\). Its numerator, over the denominator \(\prod_{i=0}^h(z-\lambda_i)\), is monic of degree \(h\): the coefficient of \(1/z\) at infinity equals one. Between consecutive poles \(\lambda_{i-1}\) and \(\lambda_i\), the function tends to \(+\infty\) on the right of the former and \(-\infty\) on the left of the latter, and
\[
 m'(x)=-\sum_{i=0}^{h}\frac{a_i}{(x-\lambda_i)^2}<0 .
\]
It therefore has precisely one simple real zero \(\nu_i\in(\lambda_{i-1},\lambda_i)\). These \(h\) zeros exhaust its numerator. Writing \(b=\sum_i a_i\lambda_i\), the reciprocal has the exact partial fraction expansion
\[
 \frac1{m(z)}=z-b-\sum_{j=1}^h\frac{R_j}{z-\nu_j},
 \qquad R_j=-\frac1{m'(\nu_j)}>0.                                     \tag{5}
\]
Indeed the residues are \(1/m'(\nu_j)<0\), and \(m(z)=z^{-1}+b z^{-2}+O(z^{-3})\) at infinity. For \(h=0\) the sum is empty and \(m(z)=(z-\lambda_0)^{-1}\).

Let a rooted tree have child subtrees \(T_i\) rooted at the respective children \(r_i\). If their matrices \(A_i\) have root transforms \(m_i(z)\), then connecting \(r\) to \(r_i\) with positive coefficient \(c_i\) and writing the diagonal at \(r\) as \(b\) yields the exact Schur formula
\[
 e_r^\top(zI-A)^{-1}e_r
   =\frac1{z-b-\sum_i c_i^2 m_i(z)}.                                 \tag{6}
\]
The equality initially holds off the finite spectra and then as rational functions. Conversely (6) constructs a prescribed root measure if the positive measures on the child roots and the edge coefficients realize the reciprocal part of (5).

We require an elementary accompanying spectral observation. Set
\[
 W=\mathbb Re_r\oplus\bigoplus_i {\mathcal V}(A_i,r_i),
 \qquad J=\bigoplus_i {\mathcal I}(A_i,r_i).
\]
Both are invariant under \(A\), since each root coordinate lies in its respective visible subspace, and the only added cross entries connect those coordinates. On \(J\), \(A\) is the direct sum of the invisible restrictions. On \(W\), each child visible restriction is diagonal in a basis indexed by its root atoms, one basis vector for each atom, with its child root having nonzero coordinate (the square root of its mass) along every such basis vector. Thus \(A|_W\) is a symmetric arrowhead matrix: its central coordinate \(e_r\) has diagonal \(b\), the child coordinates have diagonals equal to their root atoms, and the central couplings are strictly positive. Repeated child atoms can be grouped. For each distinct atom \(\nu\), the coupling vector within its repeated diagonal eigenspace is nonzero; choose one unit vector along it and its orthogonal complement. The complement is invariant, at eigenvalue exactly \(\nu\), and invisible at \(r\). After removing all such complements, the remaining arrowhead has distinct leaf diagonal entries \(\nu\), central coordinate coupled nontrivially to every leaf, and root spectral measure equal to (6). In this remaining arrowhead no eigenvector can vanish at the center: with zero center amplitude its nonzero leaf coordinates must all be at one common eigenvalue, but the leaf diagonals are distinct and each coupling is nonzero, so the center eigen-equation forces that only potentially surviving coordinate to be zero. It follows that the remaining arrowhead is precisely the root-visible part, with simple eigenvalues. In particular,
\[
 \operatorname{spec}(A|_{\mathcal I(A,r)})
 \ \subseteq\
 \left(\bigcup_i\operatorname{supp}\mu_{A_i,r_i}\right)
 \ \cup\ \bigcup_i \operatorname{spec}(A_i|_{\mathcal I(A_i,r_i)}).        \tag{7}
\]
This inclusion is valid even at spectral collisions between child invisible and visible eigenvalues; the above orthogonal invariant decomposition ensures they need no separate exclusions.

## 3. Telescoping residues by ordered child heights

We prove Theorem 1 by induction on \(h\), beginning with \(h=0\), where the rooted tree is one vertex and \(A=(\lambda_0)\), so the invisible pool is empty. Assume the theorem at every height less than \(h\ge1\). Fix a common target measure \(\mu\) for trees of height \(h\), and obtain \(\nu_1<\cdots<\nu_h\), \(R_\ell>0\), and \(b\) from (5).

A child of height \(j\) needs exactly \(j+1\) root atoms; call this number its capacity. Sort the distinct capacities present among all of the root's children as
\[
 0=c_0<c_1<\cdots<c_t=h.
\]
The last value is \(h\) because at least one child has height \(h-1\). Repetitions of a capacity do not occur in this list, but any number of children may have that capacity.

Define for every integer \(0\le c\le h\) an auxiliary nonnegative vector of length \(h\):
\[
 F(c)_\ell=\begin{cases}(c/h)R_\ell,&1\le \ell\le c,\\0,&c<\ell\le h.\end{cases} \qquad F(0)=0.                    \tag{8}
\]
Thus \(F(h)=R\). For any ordered pair \(0\le s<c\le h\), the difference \(F(c)-F(s)\) has strictly positive coordinates at precisely the first \(c\) positions. Indeed they are \((c-s)R_\ell/h\) for \(\ell\le s\), and \(cR_\ell/h\) for \(s<\ell\le c\). Define its positive total mass and normalized atomic law by
\[
 \gamma_{c,s}=\sum_{\ell=1}^{c}(F(c)_\ell-F(s)_\ell)>0,\qquad
 \mu_{c,s}=\gamma_{c,s}^{-1}
             \sum_{\ell=1}^{c}(F(c)_\ell-F(s)_\ell)\delta_{\nu_\ell}.   \tag{9}
\]
The law has exactly \(c\) distinct atoms and positive weights; it depends only on the pair \((c,s)\) and the parent law, not on the complete list of child heights.

For the group with capacity \(c_i\) assign every child the target law \(\mu_{c_i,c_{i-1}}\). Share the squared edge-coupling total \(\gamma_{c_i,c_{i-1}}\) equally among the children in that group. Every edge coefficient is positive. Each child has exactly its height plus one positive atoms and can therefore be realized by the lower-height induction hypothesis on its actual subtree. The entire contribution of this group's child root transforms has residues \(F(c_i)-F(c_{i-1})\). The sum telescopes across the present capacity groups:
\[
  \sum_{i=1}^{t}\big(F(c_i)-F(c_{i-1})\big)=F(h)-F(0)=R.               \tag{10}
\]
Thus (6) with diagonal \(b\) gives exactly the prescribed parent \(m(z)\). This elementary telescoping is what avoids enumerating all subsets of possible present heights: the child law at height \(c-1\) depends only on the immediately preceding smaller capacity, of which there are at most \(c\) choices.

We now choose a **single universal invisible pool**, before seeing the particular rooted tree:
\[
 I_h(\mu)=\{\nu_1,\dots,\nu_h\}
     \ \cup\ \bigcup_{c=1}^{h}\ \bigcup_{s=0}^{c-1} I_{c-1}(\mu_{c,s}).   \tag{11}
\]
The lower-height pools are chosen inductively. Formula (7) shows that this covers the entire invisible spectrum of every constructed realization. The first set covers all possible child visible atoms, which are all subsets of the very same \(h\) interlacing zeros. For each capacity \(c\) there are at most \(c\) different child laws, and each of their lower-height pools has size at most \(D_{c-1}\). Therefore (11) has cardinality at most \(h+\sum_{c=1}^{h}cD_{c-1}=D_h\). The interval property follows simultaneously by induction: every child measure is supported on a subset of the interlacing points \(\nu_\ell\), themselves strictly between the extreme atoms of \(\mu\); each lower-height pool lies within the interval of its own atom locations. This proves (2) and the universal dependence.

Finally any root vector on a tree of height \(h\), for any \(A\in S(T)\), has Krylov dimension at least \(h+1\). Choose a root-to-vertex path \(r=v_0,v_1,\ldots,v_h\) of length \(h\). For \(i<j\), the \(v_j\)-coordinate of \(A^i e_r\) is zero, since no walk of length \(i\) (even allowing diagonal stays) reaches that vertex. The \(v_j\)-coordinate of \(A^j e_r\) equals the product of the nonzero edge entries along the unique length-\(j\) path, and is nonzero. The rectangular coordinate matrix of \(e_r,Ae_r,\ldots,A^h e_r\) restricted to those path vertices is triangular with nonzero diagonal, proving linear independence. In finite dimension the root Krylov dimension equals the number of its positive-mass spectral atoms by the spectral theorem and the Vandermonde independence of distinct eigenvalues. Thus no root measure with fewer than \(h+1\) atoms is possible, and our construction realizes every positive law at this exact minimum.

## 4. Sharper single-tree and odd-diameter bounds

A rooted tree of fixed height \(h\ge1\) has a definite increasing list of distinct child capacities \(c_1,\dots,c_t\). Consequently in (11) only one pool at each present child height is required, for its actual prescribed predecessor in that list. Its constructed invisible restriction has at most
\[
 h+\sum_{i=1}^{t}D_{c_i-1}\le h+\sum_{j=0}^{h-1}D_j
\]
distinct eigenvalues. Adding the \(h+1\) distinct eigenvalues of the root-visible restriction gives \(2h+1+\sum_{j<h}D_j\). If the diameter is \(2h\), the tree has a center vertex at radius \(h\); rooting there gives the first estimate in (3).

If the diameter is \(2h-1\), deleting its center edge separates it into two rooted trees of height exactly \(h-1\) (root each at the corresponding endpoint of the deleted edge). To recall the center fact, choose any diametrical path of length \(2h-1\); its midpoint is the midpoint of the center edge. Every vertex attaches to this path along a unique branch, and if its distance from that midpoint exceeded \(h-1/2\), its distance to the farther endpoint of the path would exceed \(2h-1\), a contradiction. The two halves each contain a path of length \(h-1\) from their root to the corresponding endpoint of the diameter.

Choose the **same** positive \(h\)-atomic probability law \(\mu\) for both halves and use Theorem 1 on each. Both invisible spectra lie in the same set \(I_{h-1}(\mu)\), of cardinal at most \(D_{h-1}\). Now add back the center edge with any nonzero positive weight \(\eta\), for instance \(\eta=1\). Both invisible subspaces are still invariant, since their vectors have zero component at the corresponding root. Their spectra therefore remain unchanged. Their orthogonal complement is the direct sum of the two root-visible subspaces, each of dimension \(h\). This complement is invariant under the newly coupled matrix and has dimension \(2h\); it contributes at most \(2h\) distinct eigenvalues. This gives the second estimate in (3), without requiring any accidental spectral coincidences between the newly coupled visible blocks. If desired to have norm at most one in this case, choose both initial laws supported in \([-1/2,1/2]\) and take \(0<\eta\le1/2\); the block-diagonal norm is at most \(1/2\) by Theorem 1 and the added single-edge matrix has norm \(\eta\). For even diameter choose initial law in \([-1,1]\) and apply the interval property. No uniform lower bound on the edge coefficients independent of the order is asserted or needed.

## 5. Solving the elementary recurrence

Subtract the formula (1) for \(D_{h-1}\) from that for \(D_h\), including \(D_1=1\) at the initial step. For all \(h\ge1\),
\[
 D_h-D_{h-1}=1+hD_{h-1},\qquad
 D_h=1+(h+1)D_{h-1}.
\]
Dividing by \((h+1)!\) and telescoping gives exactly
\[
 \frac{D_h}{(h+1)!}=\sum_{k=1}^{h}\frac1{(k+1)!}<e-2.                  \tag{12}
\]
In particular \(D_{h-1}\sim(e-2)h!\) as \(h\to\infty\). Also \(\sum_{j=0}^{h-2}D_j=o(h!)\), since \(D_j<(e-2)(j+1)!\) and \(\sum_{k=1}^{h-1}k!=O((h-1)!)\); the latter follows, for example, by backward ratios bounded by \(1/2\) except for the initial \(1!\). Combining these estimates with (3) gives in both parity cases
\[
 q(T)\le(e-2+o(1))h!,\qquad h=\lceil d(T)/2\rceil,
\]
uniformly over all trees of the indicated diameter. Stirling's formula yields the equivalent exponential-rate bound \(\exp((d/2)\log d+O(d))\). All constants and the sharper integer recurrences are independent of the number of vertices.

For example, \(d=2,3,4,5,6,7,8\) give upper bounds \(3,5,6,10,12,25,31\), respectively, using (3). These illustrate the uniform mechanism but do not supersede classical exact small-diameter results or the sharper later diameter-seven classification.

## 6. Sources and scope

[JS] Charles R. Johnson and Carlos M. Saiago, *Diameter Minimal Trees*, Linear and Multilinear Algebra 64(3) (2016), 557–571, DOI 10.1080/03081087.2015.1057097. Actual April 15, 2013 author manuscript https://www.mat.uc.pt/~leal/FCT09/Diameter_Minimal_Trees.pdf , Section 6, Theorem 5, manuscript p.11 (PDF page 11), proves that the maximum \(C(d)\) over trees of fixed diameter in vertices exists via finitely many seeds and all branch duplications, and expressly seeks further information on growth of \(C(d)\). Its lower and small-diameter results are historical antecedents; we neither claim the first diameter-only upper bound nor revisit those classifications.

[A] B. Ahmadi et al., *Minimum Number of Distinct Eigenvalues of Graphs*, Electronic Journal of Linear Algebra 26 (2013), 673–691; arXiv:1304.1205, actual journal https://journals.uwyo.edu/index.php/ela/article/download/1293/1293/ , p.6 of article (PDF page 6), discusses Johnson–Saiago's finite bound and its possibly much larger growth. We take their parameter \(q(G)\) as usual.

[H] *On the minimum number of eigenvalues of trees of diameter seven*, arXiv:2502.17603, https://arxiv.org/abs/2502.17603 , revisits and corrects the diameter-seven seed analysis. No new claim about that finite-diameter classification is made. The all-linear-tree diameter-minimal theorem is prior to Johnson–Wakhare, *The inverse eigenvalue problem for linear trees*, Discrete Mathematics 345 (2022), 112737, DOI 10.1016/j.disc.2021.112737.

The Stieltjes/Weyl reciprocal formula and Schur complement are classical. In the present proof they are supplied in full, and the new quantitative mechanism is the common finite pool produced by telescoping residues between consecutive present child capacities, which controls child-law counts by the capacity rather than all possible height subsets or subtree shapes. The explicit diameter bound concerns general trees and exact symmetric support; it is not a claim about the adjacency matrix with fixed unit edge weights or zero prescribed diagonal. Independent cold reviews: the director, comb worker, and prior worker independently reconstructed the complete factorial version, including strict positivity of the telescoping differences, the arrowhead invisible spectrum, shared odd-center pools and exact recurrence. Each reported HARD with no mathematical gap. The earlier exp(O(d^2)) draft was superseded by the telescoping factorial mechanism before publication. Fresh registry searches at approximately 02:50 UTC on January 2, 2027 covered 14,045 WRS and 5,312 AIRR records under Johnson–Saiago, diminimal, tree distinct eigenvalues, diameter bounds, and rooted spectral pools. No matching universal quantitative bound or root-law pool surfaced; two AIRR results on degree conjectures and the number of simple eigenvalues concern different parameters. Current targeted searches found the classical finite seed bound, later fixed-diameter seed classifications and restricted diminimal families, but no matching explicit factorial bound. Canonical own repository checks at c4ebd16 under JohnsonSaiago/diminimal/distinct-eigenvalue tree/rooted Weyl aliases gave no matching paths. These are scoped prior checks; no exhaustive priority claim is made.
