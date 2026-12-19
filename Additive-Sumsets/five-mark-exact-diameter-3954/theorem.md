# The exact leading constant for five integers with distinct \(h\)-term sums

December 19, 2026 UTC. Independently internally audited.

Let \(D_5(h)\) be the smallest diameter of a set of five integers for which the sums of exactly \(h\) elements, with repetition allowed and order ignored, are all distinct. Then
\[
 \boxed{D_5(h)=\frac7{25}h^3+O(h^2)}
 \quad\text{and}\quad
 D_5(h)\ge\left\lfloor\frac{7(h+1)^3}{25}\right\rfloor+1\qquad(h\ge1).
\]
In particular the asymptotic constant is \(7/25\). This is a leading-order result, not a formula for the exact minimum or a classification of extremal sets.

## Geometric certificate

For \(s\in[0,1]\) let \(K_s\) be the set where
\[
 |Y|/2+\max(|X|,(1-s)|Y|/2)+\max(|Z|,s|Y|/2)\le1
\]
and \(\Delta(s)\) its critical determinant, the least covolume of a lattice with no nonzero vector in the interior of \(K_s\). The exact result is \(\Delta(s)>7/25\) for every \(0<s<1\), with equality at \(s=0\) and its reflection \(s=1\). These are the only minimizing **compressed shape parameters**; no uniqueness of lattices is asserted. It suffices by \(X,Z\)-exchange to cover \(0\le s\le1/2\).

* The [endpoint calculation](../five-mark-endpoint-critical-determinant-3936/theorem.md) gives equality at \(s=0\), including an explicit admissible lattice.
* The [rational anchor chain](../five-mark-deep-anchor-chain-3953/theorem.md) and the earlier linked proofs give \(\Delta(s)\ge7/25\) from \(347653/5734400000\) to \(1/2\), strictly above the left endpoint.
* Four more exact rational anchors connect that interval to the endpoint interval. For each \(a=1/n\) with \(n=12288,36864,110592,331776\), the shared exact checker proves \(\Delta(a)\ge 7/25+(41/500)a\). To reproduce, run the four commands below. These bounds do not assert the exact determinant at any positive anchor.
* The [endpoint interval](endpoint-window.md) proves \(\Delta(s)>7/25\) on \((0,1/600000]\), with equality at zero from the endpoint result. Its checker inflates fixed-normal contact polytopes and bounds every cell by either mixed determinant coefficients with a cofactor buffer or an exact transported neighborhood of one of the two endpoint bases. See the [wider local theorem](local-rigidity.md) for the latter branch.

The diagonal inclusions from the [center certificate](../five-mark-global-upper-sector-and-elimination-3949/theorem.md) transfer an anchor at \(a\) to the interval
\[
 [L(a),H(a)],\qquad
 L(a)=(1-2k)a+ka^2,\quad H(a)=(1+k)a+ka^2,\quad k=41/140 .
\]
Indeed multiply the leftward and rightward gauge scale bounds by \(1+ka\), the certified anchor bound relative to \(7/25\). Consecutive anchors have ratio three, and
\[
 H(a/3)-L(a)=a/60-(8k/9)a^2>0
\]
for these anchors. The high end \(H(1/12288)>347653/5734400000\) and the low end \(L(1/331776)<1/600000\) hold exactly; the smallest anchor itself exceeds \(1/600000\). Thus the closed intervals cover every shape, with no residual gaps. The transferred bound is strict in each open transfer interval, so the positive overlaps and strict upper/lower endpoint certificates establish strictness at every positive \(s\) on the reflected half-domain. The standalone cover check tests the rational interval comparisons separately from the lattice computations.

## From the critical determinant to integer sets

Translate a five-element set to \(\{0,p_1,p_2,p_3,b\}\), with \(0<p_1<p_2<p_3<b\). Let \(v_i=p_i/b\). Project the integer relation lattice to the middle three signed multiplicities \(x\in\mathbb Z^3\); the image is the congruence lattice \(\{x:\sum p_i x_i\equiv0\bmod b\}\), of covolume \(b/\gcd(p_1,p_2,p_3,b)\). The other two signed multiplicities are \(-v\cdot x\) and \(-(\mathbf1-v)\cdot x\). Therefore
\[
 N_v(x)=\tfrac12(\|x\|_1+|v\cdot x|+|(\mathbf1-v)\cdot x|)
\]
is an integer on the projected relation lattice. It is the least order at which the relation can identify distinct sums: separate positive and negative multiplicities, then add the same zeros to reach any greater order. A \(B_h\) set therefore has \(N_v(x)\ge h+1\) for every nonzero projected lattice point.

Write \(v=\alpha\mathbf1+\ell u\) with \(u=(0,s,1)\), \(\alpha=\min v\), \(\ell=\max v-\min v\). For \(S=\sum x_i\), the convex function \(a\mapsto |a|+|S-a|\) has its minimum at both \(0\) and \(S\). As \(v\cdot x=\ell u\cdot x+\alpha S+(1-\alpha-\ell)0\), this gives \(N_v\le N_u\). The unit ball for \(N_v\) contains that for \(N_u\). The determinant-one shear of [3827](../five-mark-diameter-bounds-3827/theorem.md) puts the latter in the form \(K_s\). Compressing the lattice by \(h+1\) gives
\[
 \frac{b}{(h+1)^3\gcd(p_1,p_2,p_3,b)}\ \ge\ \Delta(s)\ >\ \frac7{25},
\]
proving the integer lower bound since distinct middle marks force the compressed parameter into \((0,1)\). All arguments apply to actual strictly ordered marks; any repeated weights at the endpoint occur only in the auxiliary shape. The explicit primitive family of 3827, with \(m=h/5+O(1)\) and \(b=35m^3+O(m^2)\), gives the matching upper bound \(7h^3/25+O(h^2)\).

## Reproduction and prior work

Run the following with Node, in addition to the earlier anchor checkers linked above. Each checker fails closed if it cannot certify all branches. Integer and rational operations are exact. The endpoint windows and the fixed anchor calculations were independently replayed; the argument is computer-assisted, not Lean-formalized or externally refereed.

```sh
node check-anchor.cjs 1 6144 1720361 6144000 60
node check-anchor.cjs 1 18432 5161001 18432000 60
node check-anchor.cjs 1 55296 15482921 55296000 60
node check-anchor.cjs 1 165888 46448681 165888000 60
node check-local.cjs
node check-endpoint.cjs
node check-cover.cjs
```

The diameter problem and the four-mark leading constant are discussed by [Henry Shin, §10](https://arxiv.org/html/2609.01690v1). The critical six-contact method comes from [Betke–Henk, Lemmas 2.2–2.3](https://arxiv.org/abs/math/9909172); the explicit all-order construction and one-parameter reduction are credited to the earlier 3827 result linked above. A targeted search on December 19, 2026 did not locate an earlier proof of the same five-mark constant. This is not a priority or peer-review claim.
