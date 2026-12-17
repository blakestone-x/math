# A width theorem for measurable symmetric star packings in the plane

A star condition on a planar lattice packing forces a narrow projection in lattice units. Neither continuity of the radial function nor the existence of interior points is assumed.

## Theorem

Let \(L\subset\mathbb R^2\) be a full-rank lattice and let \(F\) be a measurable set of positive area whose \(L\)-translates have pairwise null intersection. Suppose that for some \(c\in\mathbb R^2\), the set \(E=F-c\) satisfies
\[
 |E\triangle(-E)|=0,\qquad |sE\setminus E|=0
 \quad\text{for every }0<s\le1 .
\]
Let \(D\) be the set of Lebesgue density-one points of \(E\), and \(K=\overline D\). Then \(K\) is compact, and there is a real linear functional \(\pi\) with \(\pi(L)=\mathbb Z\) such that
\[
 K\subseteq\{v:|\pi(v)|\le1\}.
\]
If \(K\cap(L\setminus\{0\})=\varnothing\), this inclusion holds with strict inequality. The latter hypothesis holds in particular when \(E\) contains an open disk about zero up to a null set.

## Proof

Use linear lattice coordinates so that \(L=\mathbb Z^2\); density-one points are preserved by invertible linear changes since an image ball lies between two comparable concentric balls. By the Lebesgue density theorem \(E\) and \(D\) agree almost everywhere. We have \(D=-D\) and \(sD\subseteq D\) for **every** \(s\in(0,1]\): scaling sends a density-one point of \(E\) to a density-one point of \(sE\), and the latter is one of \(E\) by the null inclusion. This pointwise implication does not remove an uncountable union of null sets.

No two points of \(D\) can differ by a nonzero lattice vector, since then a translate of \(E\) and \(E\) would both have density one at the same point. For any \(u,w\in D\), it follows that
\[
 R(u,w)=\{\alpha u+\beta w:|\alpha|,|\beta|\le1\}
\]
contains no nonzero lattice point. For nonzero coefficients, write the combination as the difference of \(\alpha u\) and \(-\beta w\). If one coefficient vanishes, split the other summand as a difference of its two opposite half multiples.

Thus \(|\det(u,w)|\le1\): otherwise \(\tfrac12 R(u,w)\) has area greater than one, so two of its points differ by a nonzero lattice vector by integrating the multiplicity modulo \(\mathbb Z^2\), a contradiction. Taking two fixed linearly independent points of \(D\) in this determinant bound shows that \(D\) is bounded. The determinant bound passes to \(K\). Also, when \(u,w\in K\) are independent, the **interior** of \(R(u,w)\) contains no nonzero lattice point, since strict inequalities on both coefficients persist under approximation by points of \(D\).

Choose \(q\in\mathbb Z^2\setminus\{0\}\) minimizing
\[
 H=\max_{v\in K}|\det(q,v)|.
\]
The expression is a norm in \(q\) because \(K\) is bounded and spans the plane, so a minimum exists and \(q\) is primitive. In a unimodular basis with \(q=e_1\) the height is \(H=\max_K|y|\). Choose \(u\in K\) at height \(H\) by symmetry, then shear horizontally by an integer multiple of the height coordinate to write \(u=(\alpha,H)\) with \(0\le\alpha<H\). By minimality, applying the definition to \(e_1+e_2\) supplies \(w=(x,y)\in K\) with
\[
 y-x\ge H,\qquad y\le H,\qquad x\le0 .
\]

Suppose \(H\ge1\). We show that this forces \(H=1\) and a nonzero lattice point in \(K\). If \(\alpha=0\), then \(u=He_2\); for \(H>1\) the point \(e_2\) lies inside \(R(u,w')\) for any independent \(w'\in K\), which is impossible. Otherwise \(H=1\) and \(u=e_2\), as required.

Take \(0<\alpha<H\) and put \(d=\det(u,w)=\alpha y+H|x|\). If \(y\le0\), then
\[
 d\ge H^2+(H-\alpha)(-y)\ge1.
\]
The determinant bound forces \(H=1,y=0,x=-1\). If \(y>0\), then
\[
 d-|x|=\alpha y+(H-1)|x|>0,\qquad
 d-\alpha\ge(H-\alpha)(H-y)+\alpha(H-1)\ge0 .
\]
If \(d>\alpha\), then
\[
 e_2=(-x/d)u+(\alpha/d)w
\]
lies in the interior of \(R(u,w)\), again impossible. Equality \(d=\alpha\) forces \(H=y=1\) and \(x=0\). Thus always \(H\le1\), with equality possible only if \(K\) contains a nonzero lattice point. The height coordinate in the chosen basis gives the asserted functional. Finally an essential disk about zero would put a neighborhood of every nonzero lattice point inside a translate of \(E\) up to null sets, disjoint from \(D\) by packing. This proves the strict version. \(\square\)

## No-carry consequences

Apply [the two-section theorem](two-sections.md) in the original coordinates, **not** after translating the tile. The width conclusion puts \(F\) up to null sets in \(\pi(c)+[-1,1]\). If \(F\) tiles, Theorem A there gives
\[
 |F|^{-2}\int_{F\times F}1_F(u+v)\,du\,dv\le7/12 .
\]
For \(L=\mathbb Z^2\) and strict width, any complete representative set \(X\subset b(c+K)\cap\mathbb Z^2\) modulo \(b\mathbb Z^2\) satisfies Theorem B there, hence has no-carry probability at most \(7/12+5/(4b^2)\). The integer projection takes at most two values per residue because its span is strictly less than \(2b\). No symmetry of the boundary tie choices is required.

The width assertion uses packing only; applying the no-carry bounds uses the stated additional hypotheses. No unrestricted classification of measurable tiles or digit sets is asserted.
