# Isometric Ahlfors regular extensions and uniformly rectifiable dimension-reduction obstructions

## 1. Statement and context

Let \(X\) be a nonempty compact metric space with finite Assouad dimension. Here \(\dim_A X\) is the infimum of \(a\ge0\) for which there is \(C_a<\infty\) such that every radius-\(R\) ball, \(0<s\le R\), is coverable by at most \(C_a(R/s)^a\) balls of radius \(s\), with centers in \(X\).

**Theorem 1 (exact isometric extension).** For every real \(q>\dim_A X\), there exists a compact Ahlfors \(q\)-regular metric space \(Y\) containing \(X\) isometrically, constructed as a subset of the finite-coordinate extension
\[
 X\times\mathbb R^{1+\lceil q\rceil},
 \qquad
 d_\times((x,t,z),(x',t',z'))=
 \sqrt{d_X(x,x')^2+|t-t'|^2+|z-z'|^2}.
\]
The embedded \(X\) is closed and has \(\mathcal H^q\)-measure zero. Its complement is a countable union of pairwise disjoint compact relatively open copies of a single fixed Euclidean \(q\)-regular model, each copy scaled by a scalar. Every ball in \(Y\) contains, at its own scale up to a factor independent of the ball, a relatively open portion of one such model copy, of \(q\)-measure at least \(c r^q\). For positive integer \(q\) we can choose the model to be a Euclidean closed \(q\)-disk, and every ball of radius \(0<r\le\operatorname{diam}Y\), centered in \(Y\), contains an isometric Euclidean \(q\)-disk of radius \(c r\). In particular \(Y\) has big pieces of Lipschitz images and of bi-Lipschitz images of \(\mathbb R^q\) in the usual metric definitions of uniform \(q\)-rectifiability. When \(X\) lies isometrically in a Hilbert space \(H\), \(Y\) lies isometrically in \(H\oplus_2\mathbb R^{1+\lceil q\rceil}\), retaining the original metric on \(X\).

The constants may be taken to depend only on \(q\), an intermediate exponent \(\dim_A X<a<q\), and a corresponding Assouad covering constant. Projection onto the first factor gives a \(1\)-Lipschitz retraction from \(Y\) onto the embedded \(X\). Furthermore the infimum of regularity exponents of Ahlfors regular isometric superspaces of \(X\) equals \(\dim_A X\): the upper bound follows from the construction for every \(q>\dim_A X\), and the lower bound follows from inheritance of Assouad dimension by subsets and the equality of Assouad dimension with \(q\) in an Ahlfors \(q\)-regular space. The latter equality follows by packing disjoint equal-radius balls for the upper covering exponent, and by comparing their total masses with the mass of a fixed positive-radius ball for the reverse exponent. There is no assertion that the strict dimension inequality can be dropped or that this infimum is attained.

**Theorem 2 (application to Lang–Plaut).** Use the compact nonembedding theorem in OpenAI, *A doubling Hilbert subset with no finite-dimensional bi-Lipschitz embedding*, September 25, 2026, Corollary 6, as a geometric input. Then there is a universal \(q_0<\infty\) such that for every real \(q>q_0\) there is a compact Ahlfors \(q\)-regular subset of a Hilbert space that admits no bi-Lipschitz embedding into any finite-dimensional real normed space. For every integer \(q>q_0\) it can moreover be chosen uniformly \(q\)-rectifiable, in the stronger sense that all its balls contain isometric Euclidean \(q\)-disks of comparable radius. The nonembedding remains true of every subset of full \(\mathcal H^q\)-measure. For these examples the set outside a closed null subset is locally isometric to relatively open subsets of a Euclidean closed disk.

More generally for every infinite-dimensional real Banach space there is a compact Ahlfors \(q\)-regular nonembedding subset for the same range \(q>q_0\), uniformly \(q\)-rectifiable for integer \(q\). The uniform constants in this latter statement may depend on \(q\) only (and the universal constants of the geometric input). For a general Banach ambient the local pieces need only be uniformly bi-Lipschitz to disks, rather than isometric.

Theorem 1 is independent of the 2026 theorem. Theorem 2 is an explicitly credited downstream result, not an independent solution of the original Lang–Plaut problem. The latter asked about arbitrary doubling subsets of Hilbert space: Lang–Plaut, *Bilipschitz embeddings of metric spaces into space forms*, Geometriae Dedicata 87 (2001), 285–307, DOI 10.1023/A:1012093209450; in the algorithmic formulation see Gupta–Krauthgamer–Lee, FOCS 2003, Section 6, Question 1. The new input is the published OpenAI manuscript at the pinned primary source
https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/A-doubling-Hilbert-subset-with-no-finite-dimensional-bi-Lipschitz-embedding-September-25-2026/main.pdf
and its scope note
https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/docs/098.md
which records the compact Banach-space obstruction as one of its formalized statements. The source Corollary 6 expressly constructs compact obstructions in all infinite-dimensional Banach spaces with one universal doubling constant. We use exactly this compact version.

A recent related conditional result is M. J. Kang, *Doubling rectifiable curves with no finite-dimensional bi-Lipschitz embedding*, October 25, 2026, Zenodo DOI 10.5281/zenodo.23432132, described in the author's public MathDB submission https://mathdb.com/p/b2b22d91b14b/bi-lipschitz-embeddings-hilbert-spaces-vs-finite-dimensional . The self-post states compact connected doubling Lipschitz curves of finite Hausdorff length using the same upstream input; its linked manuscript was not retrievable in this check. No connectivity or curve-parametrization improvement over Kang is asserted here. The separate construction below addresses Ahlfors regular and uniformly rectifiable superspaces of *arbitrary* compact metric spaces with finite Assouad dimension.

An older related regular-superset result is Järvenpää et al., *Packing dimension and Ahlfors regularity of porous sets in metric spaces*, Theorem 5.3, https://cc.oulu.fi/~vsuomala/jjkrrs.pdf . Their construction uses scaled regular measures in porous holes to place uniformly porous subsets of an already complete s-regular ambient space in a t-regular superset for some t<s. Here the starting ambient is arbitrary compact doubling, an arbitrary prescribed exponent q above its Assouad dimension is allowed, and the finite-coordinate enlargement preserves the metric exactly. The earlier porous-hole technique is closely related in its multiscale measure assembly.

The distinction here is that Ahlfors regularity and even quantitative Euclidean pieces do not rescue finite-dimensional reduction. In the nonuniform or merely countable rectifiable setting it is elementary that a negligible exceptional subset may encode obstructions; the construction below provides quantitative big pieces in every ball, including every ball centered at that exceptional subset.

## 2. Model and construction

Normalize distances so that \(\operatorname{diam}X\le1\), with equality unless \(X\) is a singleton (the singleton case is also included). The final construction can be rescaled back to the original metric and original finite coordinate units. Fix \(a\) with \(\dim_A X<a<q\). A maximal finite \(s\)-separated set \(A_s\subset X\), with distinct points at distance at least \(s\), is an \(s\)-net, meaning every point of \(X\) is at distance at most \(s\) from an element of \(A_s\). Compactness gives existence and finiteness. The Assouad bound implies, for \(0<s\le1\), \(R>0\), and \(x\in X\),
\[
 \#(A_s\cap B_X(x,R))\le C\max\{1,(R/s)^a\}.
 \tag{1}
\]
Indeed cover the indicated ball by balls of radius \(s/3\) using the Assouad estimate with \(R\) enlarged to at least \(s\). Any such covering ball contains at most one \(s\)-separated point since its diameter is at most \(2s/3<s\). The constant absorbs the factor \(3^a\). For large \(R\) the same bound follows by using the ball of radius \(\max(R,s)\) as usual, or by using the whole set of diameter at most one.

Let \(m=\lceil q\rceil\). Choose a fixed nonempty compact \(F\subset B_{\mathbb R^m}(0,1)\) with a probability measure \(\sigma\) such that for each \(z\in F\), \(0<\rho\le1\),
\[
 c_F\rho^q\le \sigma(B(z,\rho))\le C_F\rho^q .
 \tag{2}
\]
For integer \(q\), take the closed unit Euclidean \(q\)-disk and normalized \(q\)-Lebesgue measure. For noninteger \(q=k+b\), \(k=\lfloor q\rfloor\), \(0<b<1\), take a scaled Cartesian product of the unit \(k\)-cube and the binary self-similar Cantor set of ratio \(2^{-1/b}<1/2\) in the remaining coordinate. The Bernoulli measure on the Cantor set is \(b\)-regular: at a radius comparable to the level-\(j\) cylinder length, a ball meets a bounded number of such cylinders by their separation and contains an entire cylinder of a boundedly finer level around its center; each level-\(j\) cylinder has mass \(2^{-j}\), equal to the \(b\)-power of its length. Products of this measure with normalized cube measure are \(q\)-regular by interposing between Euclidean balls and products of coordinate-block balls of comparable radius. This justifies (2) including \(k=0\); the harmless rescaling puts \(F\) in the closed unit ball.

For every dyadic scale \(s=2^{-j}\), \(j=0,1,2,\ldots\), fix a net \(A_s\) as above. Set
\[
 Y_0=\{(x,0,0):x\in X\},\qquad
 Y_{s,x}=\{(x,s,sz):z\in F\}\quad(x\in A_s),
 \qquad
 Y=Y_0\cup\bigcup_s\bigcup_{x\in A_s}Y_{s,x}.
 \tag{3}
\]
The first-coordinate metric on \(Y_0\) is exactly \(d_X\). Different copies in the union are disjoint: if the heights differ they are separated by the vertical difference, while if both heights are \(s\), their first coordinates have distance at least \(s\). Each individual copy at height \(s\) is in fact a relatively open and closed subset of \(Y\), since every point of it is at distance at least \(s/2\) from the rest of \(Y\) (different positive dyadic heights differ from \(s\) by at least \(s/2\), and distance from height zero is at least \(s\)).

The finite-coordinate product uses a genuine metric by the triangle inequalities in the factors and the triangle inequality for the Euclidean norm on the list of factor distances. Compactness of \(Y\) follows sequentially: a sequence visiting finitely many positive levels has a subsequence in a fixed compact copy or in \(Y_0\); a sequence with levels tending to zero has a subsequence of first coordinates converging in \(X\), and its height and Euclidean vector both converge to zero, so the limit lies in \(Y_0\). The diameter of \(Y\) is positive and at most \(3\).

Define a finite Borel measure \(\mu\) on \(Y\) by giving \(Y_0\) zero mass, and on \(Y_{s,x}\) using \(s^q\) times the pushforward of \(\sigma\) under \(z\mapsto (x,s,sz)\). Total mass is bounded by \(\sum_s C s^{q-a}<\infty\) by (1). In particular it is a Radon measure on the compact metric space \(Y\). We prove
\[
 c r^q\le\mu(B_Y(y,r))\le C r^q
 \qquad(y\in Y,\ 0<r\le\operatorname{diam}Y).
 \tag{4}
\]
Open balls are used; the same estimates up to constants hold for closed balls by enlargement or shrinking. Constants below do not depend on the nets or the ball.

## 3. All-ball estimates

Write \(y=(x,t,z_0)\), where \(t=0,z_0=0\) on \(Y_0\), and otherwise \(t=s_0>0\), \(|z_0|\le t\), with \(x\in A_t\). For the upper bound, first suppose \(t>0\) and \(r<t/4\). The separation established after (3) shows the ball meets only \(Y_{t,x}\). Inside this set the induced metric is exactly the Euclidean metric in the last coordinate. Its measure in the ball is at most \(t^q C_F(r/t)^q=C_F r^q\), using (2).

In all remaining cases \(t\le4r\). Every positive level encountered by the ball has height \(s\le t+r\le5r\); each first-coordinate anchor encountered is in \(B_X(x,r)\). The total contribution of level \(s\) is at most \(C\max(1,(r/s)^a)s^q\) by (1), even when a whole copy is counted. For \(s>r\) there are at most three dyadic levels in \((r,5r]\), each contributes at most \(C(5r)^q\). For \(s\le r\) the sum is at most
\[
 C r^a \sum_{s\le r}s^{q-a}
 \le \frac{C}{1-2^{-(q-a)}}\,r^q .
 \tag{5}
\]
Thus the upper bound in (4) is proved for every center.

For the lower bound, suppose first that \(t>0\) and \(r\le8t\). Restrict to the indicated copy \(Y_{t,x}\), normalize its last coordinate by \(t\), and use (2) with radius \(\min(r/(2t),1/2)\). This produces a positive mass bounded below by
\[
 c_F t^q \min(r/(2t),1/2)^q\ge c' r^q
 \tag{6}
\]
since \(r\le8t\). The radius was chosen strictly inside the required ball, so boundary conventions do not matter.

In the remaining cases \(0\le t<r/8\). Choose a dyadic \(s\in[r/32,r/16]\), which exists with \(s\le1\) because \(r\le3\), and choose \(x'\in A_s\) with \(d_X(x,x')\le s\). For each \(z\in F\),
\[
 d_\times((x,t,z_0),(x',s,sz))
 \le d_X(x,x')+|t-s|+|z_0-sz|
 \le 3s+2t<r .
 \tag{7}
\]
An entire copy \(Y_{s,x'}\) therefore lies in the open ball, with mass \(s^q\ge32^{-q}r^q\). This includes the center at height zero. Equations (5)–(7) prove (4).

To verify the measure statement for Hausdorff measure directly, \(\mathcal H^q(Y_0)=0\) because by (1) the whole compact \(X\) has cover numbers \(O(s^{-a})\), with \(a<q\). The model \(F\) has \(q\)-Hausdorff measure comparable to \(\sigma\) on all Borel subsets by its Ahlfors bounds (or the direct Cantor covering and mass-distribution arguments). Each model copy carries the correspondingly scaled measure, and distinct copies are Borel disjoint, so countable additivity gives comparability of \(\mu\) and \(\mathcal H^q|_Y\) on all Borel sets. Equivalently, the standard Ahlfors measure comparison can be applied directly to (4). Thus \(Y\) is Ahlfors \(q\)-regular in either formulation, and \(X\) is a closed null subspace.

## 4. Quantitative disk pieces and uniform rectifiability

For integer \(q\ge1\), choose \(F=B_{\mathbb R^q}(0,1)\) closed. In the case (7) the ball contains the full copy, an isometric Euclidean \(q\)-disk of radius \(s\ge r/32\).

In the case (6), the ball contains the intersection of the Euclidean closed \(q\)-disk of radius \(t\) with the open disk of radius \(r\) about its given center \(z_0\), \(|z_0|\le t\). Put \(u=\min(r/4,t/2)>0\). The closed disk of radius \(u\) centered at \((1-u/t)z_0\) lies in the closed radius-\(t\) disk, since the distance of its center from the origin is at most \(t-u\). Every point of that smaller disk is at distance at most \(2u<r\) from \(z_0\). Since \(r\le8t\), one has \(u\ge r/16\). This proves a uniform embedded \(q\)-disk of radius at least \(r/32\) in every ball. The same lower bound shows the piece has \(q\)-Hausdorff measure at least a constant times \(r^q\).

In particular the usual metric big-pieces condition holds with an isometric image of a subset of \(B_{\mathbb R^q}(0,r)\), and not merely a Lipschitz image of comparable diameter. There is also a single \(1\)-Lipschitz map from the whole radius-\(r\) Euclidean disk into \(Y\) whose image is the small piece, by composing the metric projection onto the corresponding smaller Euclidean disk with its isometric inclusion; Euclidean convex projection is nonexpansive. Thus the example meets directly the standard BPLI and BPLIs definitions, without invoking equivalences specific to a Euclidean ambient. For the general metric terminology see Bate–Hyde–Schul, *Uniformly rectifiable metric spaces: Lipschitz images, bi-lateral weak geometric lemma and corona decompositions*, arXiv:2306.12933, and the subsequent metric uniform rectifiability literature. We do not claim the resulting space is quasiconvex, supports a Poincaré inequality, or is a topological manifold: the positive-height pieces here are deliberately relatively open and mutually separated.

For real noninteger \(q\) the analogous statement is that the ball contains a full comparable scaled copy of the fixed \(q\)-regular model in case (7), or intersects a relatively open portion of such a copy in case (6) with comparable measure. We do not use integer-dimensional rectifiability terminology in that case.

## 5. Nonembedding consequences and ambient Banach extension

From the cited compact obstruction, choose in a Hilbert space a compact doubling set \(X\) that has no bi-Lipschitz embedding into any finite-dimensional normed space. Its Assouad dimension is finite, bounded by a universal \(q_0\): for instance if the source universal doubling constant is \(\Lambda\), repeated dyadic halving gives the standard estimate \(\dim_A X\le\log_2\Lambda\), so one can take \(q_0=\log_2\Lambda\). We may work in a separable Hilbert space since the closed linear span of a compact set is separable.

Apply Theorem 1 with any \(q>q_0\). Its product extension is naturally a subset of the Hilbert direct sum; if this sum is not the original Hilbert space, it can be linearly isometrically identified with real \(\ell_2\), or with the corresponding infinite-dimensional separable closed Hilbert subspace. The embedded \(X\) remains isometric. A bi-Lipschitz map of \(Y\) into a finite-dimensional normed space would restrict to one of \(X\), impossible. This proves the asserted example, with integer-dimensional uniform rectifiability as in Section 4.

If \(E\subseteq Y\) is any subset of full \(\mathcal H^q\)-measure (in particular if it is Borel conull), (4) implies that \(E\) is dense in \(Y\). Any bi-Lipschitz map from \(E\) into a finite-dimensional normed space extends uniquely to \(Y\) by completeness of the target, using that Lipschitz maps send Cauchy sequences to Cauchy sequences. The upper and lower Lipschitz inequalities persist on taking limits, so the extension is bi-Lipschitz. This is again impossible. In particular the explicitly Euclidean pieces comprising \(Y\setminus Y_0\), which is conull and even is a countable disjoint union of compact sets each embedding isometrically into one fixed Euclidean dimension when \(q\) is an integer, cannot be jointly embedded with any finite distortion and dimension.

For any infinite-dimensional real Banach space \(B\), choose an \((m+1)\)-dimensional linear subspace \(V\), where \(m=\lceil q\rceil\), with an Auerbach basis \(v_0,\ldots,v_m\) and biorthogonal norm-one functionals on \(V\). Extend the functionals to \(B\) by Hahn–Banach with the same norms. The resulting map \(P:B\to V\) given by their linear combination with the \(v_i\)'s is a bounded projection of norm at most \(m+1\). Its kernel \(B_0\) is a closed infinite-dimensional Banach space. In its norm choose a compact nonembedding doubling subset \(X\) by the very same cited Corollary 6, with the same universal doubling constant.

Form \(Y\subset X\times\mathbb R^{m+1}\) as above, and place it in \(B\) by
\[
 (x,t,z)\longmapsto x+t v_0+\sum_{i=1}^m z_i v_i .
 \tag{8}
\]
This map is the restriction of a linear isomorphism \(B_0\oplus_2\mathbb R^{m+1}\to B\) with distortion bounded only in terms of \(m+1\). For explicit bounds, write \(\xi=(t,z)\) and \(L\xi=\sum\xi_i v_i\). Then \(\|L\xi\|\le\sqrt{m+1}|\xi|\) and \(|\xi|\le\sqrt{m+1}\|L\xi\|\) by the Auerbach functionals. The forward norm bound follows by the triangle inequality and Cauchy–Schwarz; for the inverse, \(\|x\|=\|(I-P)(x+L\xi)\|\le(m+2)\|x+L\xi\|\) and \(|\xi|\le\sqrt{m+1}(m+1)\|x+L\xi\|\). Thus (8) is bi-Lipschitz quantitatively with controlled constants, retains \(X\) isometrically as a subspace, and preserves Ahlfors regularity by measure pushforward with the usual comparison between balls of radii differing by the distortion factors (for radii comparable to the full diameter the total mass gives the same bound). Integer-dimensional big pieces of disks become big pieces of uniformly bi-Lipschitz disk images. The image is compact, still has no finite-dimensional bi-Lipschitz embedding, and the argument for conull subsets is unchanged. The constants depend on \(q\) and the universal source doubling constant only.

This completes the exact extension theorem and the downstream nonembedding consequences. The finite-coordinate enlargement is part of the construction; it is not a claim that every prescribed compact Hilbert subset admits an Ahlfors regular enlargement in its original affine span or in finite-dimensional Euclidean space. The obstruction theorem from 2026 remains the only input needed for the nonembedding application, and the extension construction is independent of that theorem.
