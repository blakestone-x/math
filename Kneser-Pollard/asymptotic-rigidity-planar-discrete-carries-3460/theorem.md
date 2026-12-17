# Rigidity of asymptotically optimal planar digit systems

**Abstract.** A sequence of planar digit sets attains the limiting no-carry probability \(7/12\) if and only if, after \(o(b^2)\) point edits, it is a linear image of the hexagonal construction by an integer matrix invertible modulo the base. The integer matrix may depend on the base and need not be unimodular. The argument identifies the projected row law, rules out loss of row information in a compactification, recovers a common arithmetic progression step, and straightens the row centers.

## 1. Statement

For integers \(b\ge 2\), \(b\to\infty\), let \(X_b\subset\mathbb Z^2\) contain one representative of each class modulo \(b\mathbb Z^2\). Put
\[
 C(X_b)=b^{-4}\#\{(x,y)\in X_b^2:x+y\in X_b\}.
\]
Define
\[
 f(t)=\min(1,(2-3|t|)_+),\qquad
 F=\{(t,u): |t|\le2/3,\ |u-t/2|\le f(t)/2\}.
\]
This centered hexagon tiles by \(\mathbb Z^2\): for each first-coordinate residue the at most two contributing vertical intervals have complementary lengths and centers differing by half a period. Let \(D_b\subset bF\cap\mathbb Z^2\) be any complete choice of digits. All such choices differ by \(O(b)\) points on the boundary.

**Theorem.** We have \(C(X_b)\to7/12\) if and only if there exist integer matrices \(M_b\) with \(\gcd(\det M_b,b)=1\) such that
\[
 |X_b\triangle M_bD_b|=o(b^2).
\]
No arbitrary translation is included. No assertion is made that every exact finite maximizer equals \(M_bD_b\).

The reverse implication follows from the hexagonal lower bound in [the asymptotic theorem, §6][Disc] (the opposite shear differs by an integer shear). Each matrix is injective over \(\mathbb Z^2\) and invertible on residues, hence preserves the count. Fixing any one of the three coordinates of a successful triple leaves \(O(b^2)\) choices, so the stated edits change \(o(b^4)\) triples.

For necessity we may pass to subsequences throughout: if the assertion fails there is a subsequence on which every allowed matrix has error at least a fixed positive multiple of \(b^2\). We use \(o(1)\) on the subsequence under consideration.

## 2. Recovering the exact limiting row law

We give the details of extracting equality from [Disc, §§2–5][Disc], which is essential since a weak limit of row sizes alone would not be enough. Write \(n=b^2\) and \(N(Y)=\#\{(x,y)\in Y^2:x+y\in Y\}\). The same index-two descent there gives a set \(Y\) of size \(\rho n=(1-s)n\) with distinct residues and \(N(Y)/n^2\ge C(X_b)-0.09s\). The first-crossing argument of [Disc, §3][Disc] still gives \(s<0.01\), since its comparison on \(0.01\le s\le0.04\) has a fixed strict gap. The normalized count \(N(Y)/|Y|^2\) is at least \(7/12-o(1)\), sufficient for the strict numerical margins in (5) there. Here and below \(\psi\) denotes the area of pairs in two centered real intervals whose sum is in a third centered interval, as a function of the three lengths. The fractional parity completion gives a sign-or-zero function with triple average at least \(4/9-o(1)\). The bounded-order exclusion and cubic estimate in [Disc, §3][Disc] still apply, since their contradictions have strict constant gaps. Thus we obtain a character
\[
 \chi:\mathbb Z^2\to\mathbb Z/m\mathbb Z,\qquad
  m\mid 2b,\quad m\text{ even},\quad m\to\infty,
\]
onto the indicated group. Its row sets \(Y_j=\{y\in Y:\chi(y)=j\}\) have sizes described by
\[
 B_j=m|Y_j|/n,\qquad A_j=B_j+(2-B_j-B_{j+m/2})/2 .
\]
Here \(0\le B_j\le A_j\le2\), opposite \(A\)-entries sum to two, and the modulus of the first normalized Fourier coefficient of \(A\) stays above \(0.53\) by a fixed positive margin.

Let \(L(V)=m^{-2}\sum_{i,j}\psi(V_i,V_j,V_{i+j})\), with \(\psi\) the centered interval triple integral. The inequalities (6), (11), (12) and §5 of [Disc] imply
\[
 7/12-o(1)\le C(X_b)\le L(A)-s(\rho/2-2s-0.09)+o(1)
 \le7/12-s(\rho/2-2s-0.09)+o(1).
\]
Therefore \(s=o(1)\) and \(L(A),L(B),N(Y)/n^2\) all tend to \(7/12\). The inverse maps of the descent have integer matrices of determinant \(\pm2\). If \(b\) is even, no descent can start: each index-two subgroup contains exactly half of the original complete transversal, by reduction modulo two. If \(b\) is odd, all the inverse maps are invertible modulo \(b\).

In the compactification in [Disc, §5][Disc] let \(G\) be the compact limit group, \(\pi:G\to\mathbb T\) the first coordinate, and let \(\nu_x\) be the conditional distribution of row heights over \(x\in G\). Write \(A_0(t)\) for the mean after averaging over the fiber of \(\pi\) at \(t\). Then \(0\le A_0\le2\), opposite values sum to two almost everywhere, and \(|\widehat A_0(1)|>0.53\). The inequality chain in [Disc, §5][Disc] and [the continuous proof, §§3–5][Cont] is now an equality throughout:
\[
 \begin{aligned}
 7/12
 &=\int_{G^2}\int\psi(a,d,c)\,d\nu_x(a)d\nu_y(d)d\nu_{x+y}(c)\,dx\,dy\\
 &\le\int_{\mathbb T^2}\psi(A_0(t),A_0(s),A_0(t+s))\,dt\,ds\\
 &\le\int_{\mathbb T^2}\psi(A_0^*(t),A_0^*(s),A_0^*(t+s))\,dt\,ds\le7/12 .
 \end{aligned} \tag{1}
\]
Here \(A_0^*\) is symmetric decreasing rearrangement on the circle. The strict inequality for \(v>0\) and the negative square when \(v=0\) in [Cont, §5][Cont] force
\[
 A_0^*(t)=2f(2\|t\|_{\mathbb T}) \quad\text{a.e.} \tag{2}
\]
with \(\|t\|_{\mathbb T}\) the distance to the nearest integer.

### Unrearranging the circle

For \(0<u<1\) set \(E_u=\{t:A_0(t)>2u\}\), of measure \((2-u)/3\) by (2). The second inequality in (1) was obtained by circle rearrangement of the horizontal sections of the body with vertical intervals of lengths \(A_0(t)\). Its equality implies circle Riesz–Sobolev equality for the triples
\[
 (E_u,E_v,E_{u+v})\quad (u,v>0,\ u+v<1),
 \qquad
 (E_u,E_v,E_{u-v})\quad (0<v<u<1)
\]
for almost all indicated pairs, by taking horizontal slices at signed vertical coordinates. The measures are strictly between \(1/3\) and \(2/3\), so the triangle inequalities are strict and the sum is less than two. By [Christ–Iliopoulou, Theorem 1.3][CI] each such triple consists, up to null sets, of compatibly centered parallel rank-one Bohr sets.

On the circle, these are preimages of arcs by multiplication by a common positive integer \(d\), with the target center equal to the sum of the two input centers modulo one. A nontrivial such arc preimage determines \(d\) uniquely as its smallest positive nonzero Fourier frequency, and determines the center by the phase there. Almost every \(u\) participates in good triples, and \(d\) is common almost everywhere: for almost every pair \(u,u'\), choose \(v\) in the positive-length interval \(0<v<1-\max(u,u')\) where both plus triples are good. The level indicators integrate to \(A_0/2\), so \(\widehat A_0(1)\ne0\) forces \(d=1\).

Write \(c(u)\in\mathbb T\) for the arc center. For almost all \(0<v<u<1\) the two identities give
\[
 c(u)=c(u-v)+c(v),\qquad c(u-v)=c(u)+c(v).
\]
Consequently \(2c(v)=0\) almost everywhere. Nested positive-length proper arcs cannot have opposite centers, so the center is constant almost everywhere. The plus identity then gives center zero. Thus \(A_0=A_0^*\) a.e.

### No hidden row fluctuations

The first inequality of (1) held separately on almost every pair of fibers over \(t,s\). Let \(\lambda_t\) be the row-height law at \(t\), averaging \(\nu_x\) over \(\pi^{-1}(t)\). It is deterministic where \(A_0=0\) or \(2\), by the range of heights. If \(0<A_0(t)<2\), then \(\|t\|_{\mathbb T}<1/3\), so there is a positive-length set of \(s\) such that both \(s,t+s\) belong to the open plateau \(\|s\|_{\mathbb T}<1/6\) of height two. For almost every such \(t\), equality on these fibers implies
\[
 \int\psi(a,2,2)\,d\lambda_t(a)=\psi(A_0(t),2,2).
\]
But \(\psi(a,2,2)=2a-a^2/4\) on \([0,2]\), so the variance is zero. This covers almost every first coordinate. Since (2) is continuous as a function of \(t\), weak convergence of the joint laws and \(\mathbb E_j(A_j-B_j)=s=o(1)\) imply
\[
 \frac1m\sum_j\left|\,\frac{|Y_j|}{N}-f(2\|j/m\|_{\mathbb T})\,\right|=o(1),
 \qquad N=2n/m. \tag{3}
\]

The gap in the integer chain bound (11) of [Disc] is a sum of nonnegative row-pair gaps totaling \(o(n^2)\), since \(m^2=o(n^2)\). Thus, except on \(o(m^2)\) row pairs,
\[
 \#\{(x,y)\in Y_i\times Y_j:x+y\in Y_{i+j}\}
 =\psi(|Y_i|,|Y_j|,|Y_{i+j}|)+o(N^2). \tag{4}
\]
Throughout, assertions of this form use uniform errors tending to zero outside the stated exceptional sets, by taking thresholds tending slowly to zero. Subsequent qualitative lemmas can be applied uniformly to such good cases by the subsequence criterion.

## 3. A discrete three-set inverse lemma

**Lemma.** Suppose \(N\to\infty\) and \(A,B,C\subset\mathbb Z^2\) have cardinalities \((1+o(1))N\). If \(\#\{(a,b)\in A\times B:a+b\in C\}\ge(3/4-o(1))N^2\), then \(C\) differs in \(o(N)\) points from a vector arithmetic progression of length \((1+o(1))N\).

Trim all three sets to the same size \(k=(1+o(1))N\), costing \(o(N^2)\) triples. Order the inputs lexicographically and mark good cells of the \(k\)-by-\(k\) sum matrix, indexing rows and columns from zero. Every increasing maximal chain meets at most \(k\) good cells, because the sums strictly increase. There is a random such chain uniform on each diagonal of constant index sum: on the growing diagonals, from first index \(i\) on rank \(r<k-1\), increment that index with probability \((i+1)/(r+2)\), otherwise increment the second. Induction gives the uniform distribution on the next diagonal. For the shrinking diagonals use a reflected copy of the growing construction run backwards, matching the common uniform middle cell by conditioning.

Write \(\ell_r\) for a diagonal length and \(p_r\) for its good fraction. Then \(\sum p_r\le k\), whence
\[
 \sum_r \ell_r p_r\le k^2/2+\sum_r(\ell_r-k/2)_+=3k^2/4+O(k).
\]
The gap is \(o(k^2)\). In particular all but \(o(k^2)\) cells with \(\ell_r\ge k/2\) are good: first restrict to \(\ell_r\ge k/2+\epsilon k\), where each missing fraction costs at least \(\epsilon k\) times that fraction, then let \(\epsilon\downarrow0\).

Take the middle half of each input, indices \(\lceil k/4\rceil\) through \(\lfloor3k/4\rfloor-1\). Each has size \(l=k/2+O(1)\), and the product lies on the indicated central diagonals. Thus all but \(o(l^2)\) pairs there sum into a set of size at most \(2l+O(1)\).

Encode all points as integers by \((x,y)\mapsto x+My\), taking \(M\) so large that the map is injective on the box of all signed sums of at most \(20k\) original points, with repetitions. It suffices to enclose these sums and take \(M\) larger than twice the maximum absolute first coordinate in the box. [Shao–Xu, Theorem 1.1][SX] on the good-pair graph gives two progressions of common difference and lengths at most \(l+o(l)\) containing all but \(o(l)\) elements of the respective middle halves. Its parameter may be chosen tending slowly to zero, with the required size threshold met; the restricted sumset has size at most \(2l+O(1)\), strictly under the required \(((3+\sqrt5)/2-o(1))l\).

Both progression lengths are \(l+o(l)\), so all but \(o(l^2)\) pairs of progression elements sum into the encoded target. Their full sum progression has length \(2l+o(l)\); all but \(o(l)\) of its terms belong to the target, by the triangular representation counts (trim an arbitrarily small fixed fraction at each end). Consequently this progression and the encoded target have symmetric difference \(o(k)\).

Two consecutive terms survive. Lift their difference to the vector difference of their original target points. Every other surviving term differs from the first by at most \(2k\) steps for large \(k\), so the corresponding integer relation lifts exactly by the chosen injectivity. This yields the asserted vector progression. \(\square\)

## 4. Recovering one genuine grid

Write \(N=db\), \(d=2b/m\) a positive integer. By (3)–(4) there are many triples of rows all of sizes \((1+o(1))N\) achieving the hypothesis of the lemma: take \(i,j,i+j\) inside the central plateau \(|j|\le m/6\), using centered indices. A progression in \(\mathbb Z^2\) meets \(Y\) in at most \(b\) points since its step has order at most \(b\) modulo \(b\). Thus \((1-o(1))db\le b\), forcing \(d=1\) eventually. In particular \(m=2b,\ N=b\).

Write \(P=\lfloor b/3\rfloor,\ I=[-P,P]\cap\mathbb Z\). For each \(j\in I\) there are at least \(P\) ways to write \(j=i+k\) with \(i,k\in I\). Hence for all but \(o(b)\) plateau targets there is such a good triple, and the lemma makes each of those targets \(o(b)\)-close to a progression of length \(b+o(b)\). We may adjust each approximating progression to length exactly \(b\).

For all but \(o(b^2)\) pairs in \(I\) with sum in \(I\), the three progressions must have the same step up to sign. Indeed replacing the rows by these progressions changes \(o(b^2)\) triples. Two length-\(b\) progressions with different steps up to sign have at most \(b/2+1\) common points after any translation or reflection: nonparallel lines intersect in at most one point, and on the same line the primitive step multiples have least common multiple at least twice the smaller one. Fixing the third coordinate would contradict (4) if any two steps disagreed. On the middle third of \(I\) all input pairs have sums in \(I\), so one step class occurs on all but \(o(b)\) of that third, by the vanishing fraction of disagreeing pairs. Every \(j\in I\) has \(\gg b\) partners there whose sums lie in \(I\). Thus a single oriented vector \(v\ne0\) works on all but \(o(b)\) of \(I\), reversing progressions if necessary.

Let \(c_j\in\mathbb Z^2\) be a middle term of each good progression, assigning arbitrary integer vectors on exceptional rows. Use the extended metric \(d_v(x,y)=|k|\) if \(x-y=kv\), \(k\in\mathbb Z\), and \(+\infty\) otherwise. Then
\[
 d_v(c_i+c_j,c_{i+j})=o(b)
 \quad\text{for all but }o(b^2)\text{ pairs }i,j,i+j\in I. \tag{5}
\]
A difference outside \(\mathbb Zv\) gives no progression triples. Within the line the representation counts are triangular, \( (b-|k|)_++O(1)\) at \(c_i+c_j+kv\). An interval of \(b\) consecutive indices displaced by at least \(\epsilon b\) from the center loses \(\gg_\epsilon b^2\) from the central sum, contradicting (4). This proves (5), with either choice of middle term.

### Straightening the centers

We spell out why the approximate relation (5) gives a common linear parametrization, even if \(v\) is not primitive. Let \(R=\lfloor P/8\rfloor\). For each \(|j|\le2R\) consider \(c_{x+j}-c_x\) with \(x\in[-2R,2R]\) integral. For all but a uniformly vanishing fraction of pairs \(x,y\) in that range, both \((x+j,y)\) and \((x,y+j)\) are good in (5). Their sums coincide, so the differences for \(x\) and \(y\) agree to \(o(b)\) in \(d_v\). The uniformity follows by injection into the exceptional pair set in (5), independently of \(j\). Choosing a good reference \(y\) by averaging gives an integer vector \(g_j\) within \(o(b)\) of these differences for all but \(o(b)\) values of \(x\), uniformly in \(j\).

For \(|i|,|j|,|i+j|\le R\) telescope the differences at \(x,x+i,x+i+j\) with \(x\in[-R,R]\) avoiding the three exceptional sets. This gives \(d_v(g_i+g_j,g_{i+j})=o(b)\) **uniformly**. Moreover \(d_v(c_j,g_j)=o(b)\) for all but \(o(b)\) of \(|j|\le R\), by (5) and averaging over \(x\).

Modulo \(\mathbb Zv\) the uniform relation is exact, so with \(p=g_1\) we have \(g_j=jp+h_jv\), \(h_j\in\mathbb Z\), for \(|j|\le R\). Put \(\sigma=h_R/R\) and \(q_j=h_j-\sigma j\). Then \(q_R=0\) and the uniform additive error remains \(o(b)\). On indices \(0,\ldots,R-1\) this is also true with sums modulo \(R\): when \(i+j\ge R\) split \(j=(R-i)+(i+j-R)\) and use \(q_R=0\). Averaging over the second index in this finite cyclic group gives \(|q_j|=o(b)\) uniformly. Negative indices follow from the relation with their opposites. Hence
\[
 c_j=jp+k_jv,\qquad k_j\in\mathbb Z,\qquad k_j=\sigma j+o(b)
 \tag{6}
\]
for all but \(o(b)\) of \([-R,R]\). This extends to all but \(o(b)\) of \(I\) by a bounded number of enlargements by a factor \(3/2\), truncating at the endpoints of \(I\). Indeed every new index has \(\gg b\) representations by two old ones, and all but \(o(b)\) new indices admit a good representation with both centers already controlled, by (5). At each step the error remains \(o(b)\).

The character satisfies \(\chi(v)=0\), since an approximating progression contains adjacent actual row points. Then \(\chi(c_j)=j\) on good rows, and two consecutive good indices in (6) give \(\chi(p)=1\) in \(\mathbb Z/(2b)\). Reducing the linear functional modulo \(b\) gives a surjection from \((\mathbb Z/b)^2\) onto \(\mathbb Z/b\) with kernel of size \(b\). The residue of \(v\) in this kernel has order at least \(b-o(b)\) by the number of distinct-residue points on one progression. Its order divides \(b\), so it is exactly \(b\). Thus \(p,v\) are a basis modulo \(b\).

## 5. Outer rows and the half-period shear

For centered indices \(-b\le j<b\) consider the predicted rows
\[
 T_j=\{jp+kv:k\in\mathbb Z,\ |k-\sigma j|\le b f(j/b)/2\}
 \quad\text{if } |j|\le 2b/3,
\]
and \(T_j=\varnothing\) otherwise. We claim \(\sum_j|Y_j\triangle T_j|=o(b^2)\). The plateau follows from (6), and the range outside the support follows from (3). Fix \(\epsilon>0\). For \(P<|j|\le(2/3-\epsilon)b\) there are \(\gg_\epsilon b\) representations \(j=i+k\), \(i,k\in I\). Except for \(o(b)\) target indices, choose one good pair satisfying (4), with both inputs close to the common-step progressions and satisfying (6). Also \(|Y_j|=bf(j/b)+o(b)\) off \(o(b)\) exceptions.

Replacing the two inputs by their progressions changes \(o(b^2)\) counts. Their triangular representation weights along the sum line are maximized on the central \(|Y_j|\) consecutive points, and this maximum differs from \(\psi(b,b,|Y_j|)\) by \(O(b)\). Any set of that size at symmetric difference at least \(\delta b\) from a maximizing central interval loses \(\gg_{\epsilon,\delta}b^2\): at least a fixed positive multiple of \(b\) missing points lie a positive multiple of \(b\) in from its ends, each with that much larger weight than an added point. Points off the line have zero weight. Hence the target differs by \(o(b)\) points from that interval. By (6) this also proves \(o(b)\) error relative to \(T_j\). The omitted edge bands contain \(O(\epsilon b^2+b)\) points in total since row lengths are at most \(b+O(1)\). Letting \(\epsilon\downarrow0\) proves the claim.

Choose \(j\in[0.45b,0.55b]\) for which both \(j,j-b\) have \(o(b)\) row errors. Modulo \(b\) the two predicted intervals lie on the same cyclic line in the \(p,v\) basis, with complementary lengths up to \(O(1)\), each between \(0.35b-O(1)\) and \(0.65b+O(1)\). Their overlap is \(o(b)\) because actual residues are distinct. After division by \(b\) these are arcs of nearly complementary lengths with centers differing by \(\sigma\) modulo one. Thus \(\|\sigma-1/2\|_{\mathbb T}=o(1)\): otherwise some subsequence would limit to two disjoint-interior complementary arcs of positive lengths whose centers were not antipodal.

Absorb the integer part of this adjustment into \(p\) by adding an integer multiple of \(v\), preserving the basis modulo \(b\). The remaining slope \(1/2+o(1)\) can be replaced by \(1/2\) at cost \(o(b)\) per row. We have proved
\[
 |Y\triangle [p\ v](bF\cap\mathbb Z^2)|=o(b^2).
\]
Replacing the closed grid by \(D_b\) costs only \(O(b)\) points. Undoing the descent multiplies the matrix by integer matrices invertible modulo \(b\) and restores only \(o(b^2)\) discarded points. This proves necessity and the theorem. \(\square\)

**Scope.** The classification is asymptotic in edit distance. It does not bound the rate of the \(o(b^2)\) error, and does not require the original coordinates to be bounded. It uses real equality in the circle rearrangement and a robust restricted-sumset theorem, not an assumption that near-maximal integer rows must be intervals.

[Disc]: https://github.com/blakestone-x/math/blob/3122aee93a7daa414bb3f7bd1fc1b6ff1b034999/Kneser-Pollard/sharp-arbitrary-planar-discrete-carries-3455/theorem.md
[Cont]: https://github.com/blakestone-x/math/blob/91a0fd43f097cf2837b600c762ce1261d8bbc87a/Kneser-Pollard/sharp-unrestricted-continuous-carries-3449/theorem.md
[CI]: https://arxiv.org/pdf/1808.08368#page=4
[SX]: https://arxiv.org/pdf/1711.11060v3#page=1
