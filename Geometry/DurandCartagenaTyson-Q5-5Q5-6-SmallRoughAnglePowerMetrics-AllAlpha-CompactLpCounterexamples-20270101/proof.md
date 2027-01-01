# Compact small-rough-angle sets in every \(\ell_p\) whose powered distances never become metrics

January 1, 2027. Complete answers to Durand Cartagena and Tyson, Questions 5.5 and 5.6 (J. London Math. Soc. September 2026).

## 1. Statements and source

Let \(d\) be a metric on \(X\). Following Zolotov and Durand Cartagena–Tyson [DT, Definition 2.1, formula (2.1)], say that \((X,d)\) satisfies the small rough angles condition \(\operatorname{SRA}(\alpha)\), \(0\le\alpha\le1\), if
\[
 d(x,y)\le\max\{d(x,z)+\alpha d(z,y),\alpha d(x,z)+d(z,y)\}
 \quad(x,y,z\in X).\tag{1}
\]
Equivalently, if the three side lengths of every triangle are sorted as \(0\le s\le a\le b\), then
\[
 b\le a+\alpha s.\tag{2}
\]
Necessity follows by putting the largest side on the left of (1), and sufficiency since the inequalities for the smaller two sides are automatic. In particular (1) with \(\alpha=0\) is exactly the ultrametric condition.

**Theorem.** For every \(1<p<\infty\) and every \(0<\alpha\le1\), there exists a compact countably infinite set \(X\subset\ell_p\), with exactly one accumulation point, such that the restricted norm distance \(d(x,y)=\|x-y\|_p\) satisfies \(\operatorname{SRA}(\alpha)\), but, for every real \(q>1\), the function \((x,y)\mapsto d(x,y)^q\) violates the triangle inequality on \(X\). For \(\alpha=0\) this is impossible in any metric space, since all positive powers of an ultrametric remain ultrametrics.

This answers [DT, Question 5.5] affirmatively for every \(1<p<\infty\) and \(0<\alpha<1\); and answers Question 5.6 exactly: every \(\alpha\in(0,1)\) works in Hilbert space. The additional compact single-accumulation-point property is not required by their questions. Compactness of a norm subset here refers to its actual inherited norm metric, not a weak or coordinate topology.

[DT, Example 2.12] already provided such abstract metric examples for every \(\alpha>0\). Their Appendix B provides a Hilbert subset for \(1/\sqrt2<\alpha<1\), using a family of unbalanced triangles in orthogonal two-dimensional subspaces near the points of an infinite equilateral simplex. The present proof retains the prior unbalanced-triangle power obstruction and disjoint-block idea, but chooses **equal norm** points within each block, making all mixed-block distances exactly controlled rather than perturbatively estimated. A further rapidly decreasing radius arrangement gives compactness while preserving (1) for arbitrarily small \(\alpha>0\). Neither the original \(\operatorname{SRA}\) condition nor the abstract metric obstruction is claimed as new.

## 2. Equal-norm unbalanced triples in two coordinates

Fix \(p,\alpha\) as in the theorem. In the two-dimensional \(\ell_p\) normed plane let
\[
 A=(1,0),\qquad B(v)=(-b(v),v),\qquad b(v)=(1-v^p)^{1/p},
 \quad 0<v<1.
\]
All these points have norm one. Write
\[
 D(v)=\|A-B(v)\|_p=\big((1+b(v))^p+v^p\big)^{1/p}.
\]
For \(0<v<1\),
\[
 b'(v)=-v^{p-1}b(v)^{1-p},\quad
 D'(v)=D(v)^{1-p}v^{p-1}
   \left[1-\left(\frac{1+b(v)}{b(v)}\right)^{p-1}\right]<0.\tag{3}
\]
As \(v\downarrow0\), \(b(v)\to1\), \(D(v)\to2\) and \(v^{p-1}\to0\); thus \(D'(v)\to0\). At the same time
\[
 \|B'(v)\|_p=(|b'(v)|^p+1)^{1/p}\longrightarrow1.
\]
Consequently we may fix \(v_0>0\) so small that
\[
 0<c:=\frac{-D'(v_0)}{\|B'(v_0)\|_p}<\alpha.\tag{4}
\]
For small positive \(t<v_0\), form the three unit vectors \(A,B(v_0),B(v_0-t)\). Their small side is
\[
 s(t)=\|B(v_0)-B(v_0-t)\|_p
      =\|B'(v_0)\|_p\,t+o(t)>0,
\]
and the remaining sides are \(a=D(v_0)>0\) and \(a+\Delta(t)=D(v_0-t)>a\) by (3). The derivative expansions give
\[
 \frac{\Delta(t)}{s(t)}\longrightarrow c.\tag{5}
\]
Choose a sequence \(t_n\downarrow0\), all small enough that \(s_n=s(t_n)<a\) and
\[
 (c/2)s_n\le\Delta_n:=\Delta(t_n)\le\alpha s_n.\tag{6}
\]
These triples all satisfy \(\operatorname{SRA}(\alpha)\) by (2).

For any fixed \(q>1\), convexity of \(r\mapsto r^q\) on positive radii and (6) give
\[
 (a+\Delta_n)^q-a^q
 \ge q a^{q-1}\Delta_n
 \ge \frac{q a^{q-1}c}{2}s_n
 > s_n^q
\]
for all sufficiently large \(n\), because \(s_n\to0\). Thus their powered sides violate the ordinary triangle inequality for that \(q\). The same sequence of triples works for every \(q>1\); the violating index may depend on \(q\). A common scaling of all three sides in any triple does not affect whether its \(q\)-powered triangle inequality holds.

## 3. Compact gluing with equal norms inside blocks

Choose \(\eta\in(0,1/4]\) and set \(N_p=(1+\eta^p)^{1/p}\). Replace each of the three plane vectors \(W\) in the \(n\)-th triple by the three-dimensional unit vector
\[
 T(W)=\frac{(1,\eta W)}{N_p}\in\ell_p^3.\tag{7}
\]
Their distances are multiplied by \(\eta/N_p\). In particular the intrablock diameter of these unit triples is at most \(2\eta/N_p<1\).

Let \(0<\theta<1\) be chosen with
\[
 \theta^{p-1}/p\le\alpha.
\]
Set \(r_n=\theta^{n-1}\). Identify successive disjoint coordinate blocks of \(\ell_p\) with \(\ell_p^3\), via isometric coordinate embeddings \(J_n\). Define
\[
 X_n=\left\{ r_nJ_n T(A),\ r_nJ_n T(B(v_0)),\
 r_nJ_n T(B(v_0-t_n))\right\},\qquad
 X=\{0\}\cup\bigcup_{n\ge1}X_n.\tag{8}
\]
Every point of \(X_n\) has norm exactly \(r_n\), with intrablock diameter strictly smaller than \(r_n\). If \(x\in X_n,\ y\in X_m,\ n\ne m\), their coordinate supports are disjoint, so
\[
 d(x,y)=(r_n^p+r_m^p)^{1/p}.\tag{9}
\]
Moreover \(d(x,0)=r_n\). The set is compact: all but finitely many blocks lie in an arbitrarily small norm ball around zero, there are only three points per block, and every sequence in \(X\) either has a constant subsequence or one whose block indices tend to infinity, hence converging in norm to zero. Every nonzero point is isolated, using its finite own block and positive lower distance to other blocks and zero. Thus zero is the only accumulation point, as asserted.

We check (2) for every triangle in this set, not just for the ones providing the failure of powered triangle inequalities.

* If all three nonzero vertices are in a single block, (2) follows from (6), since all sides of that triple have been scaled by the same positive factor.

* If exactly two vertices are in a block of radius \(r\), and the other is in a different block or is zero, then both mixed sides are equal by (9) or the norm identity, and they are at least \(r\), strictly greater than the intrablock distance. The two largest sides are equal, so the triangle is ultrametric and satisfies (2) even for \(\alpha=0\).

* If the vertices come from three different blocks, or from two different blocks with the third vertex zero, write the three radii \(r\ge s\ge t\ge0\), allowing \(t=0\) for the origin. They are distinct positive radii except for this possible zero. The largest, middle and smallest distances are
\[
 b_*=(r^p+s^p)^{1/p},\quad
 a_*=(r^p+t^p)^{1/p},\quad
 s_*=(s^p+t^p)^{1/p}.
\]
Their difference satisfies, by concavity of \(u\mapsto u^{1/p}\),
\[
 b_*-a_*
 \le(r^p+s^p)^{1/p}-r
 \le\frac{s^p}{p r^{p-1}}
 \le\frac{\theta^{p-1}}p\,s
 \le\alpha s_*.\tag{10}
\]
The penultimate comparison uses \(s/r\le\theta\) because different positive radii are distinct powers of \(\theta\), and the final one uses \(s_*\ge s\). This is exactly (2).

Triangles with repeated vertices satisfy (1) automatically. Thus the entire compact space \(X\) satisfies \(\operatorname{SRA}(\alpha)\).

On each \(X_n\) the sides of Section 2 have simply been scaled by \(r_n\eta/N_p>0\). For every \(q>1\), those sides violate the triangle inequality after the \(q\)-power transformation for all sufficiently large \(n\), as shown above. Homogeneity of the powered inequality means that the factor \(r_n^q(\eta/N_p)^q\) cancels exactly; the radii tending to zero neither repair that violation nor change its sign. Hence the norm distance restricted to \(X\) has the claimed failure for all \(q>1\).

Finally at \(\alpha=0\), (2) forces \(b=a\) in every triangle. The largest two sides of every ultrametric triangle remain equal for every power \(q>0\), so powers preserve the ultrametric and in particular the metric inequality. This supplies the sharp endpoint and proves the full theorem.

## 4. Prior work and exact problem scope

[DT] Estibalitz Durand Cartagena and Jeremy T. Tyson, *Metric spaces with small rough angles and the rectifiability of rough self-contracted curves*, Journal of the London Mathematical Society 114(3), e70691, first published 15 September 2026. https://doi.org/10.1112/jlms.70691. Actual primary full text: https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.70691. Definition 2.1/Eq. (2.1), Example 2.12, Questions 5.5 and 5.6, and Appendix B were directly checked. In particular the source's exact Hilbert partial result in Appendix B is only for \(1/\sqrt2<\alpha<1\). Its Example 3.4 also gives SRA examples using decreasing radii on mutually orthogonal axes. The present construction credits both the older orthogonal-block and decreasing-radius mechanisms; equal-norm unbalanced triples and geometric interblock spacing give the exact small-\(\alpha\) power-metric conclusion. The new assertion does not concern quantitative bi-Lipschitz equivalence to snowflake metrics, which the authors study separately.

The scope is only the actual restricted metric \(d=\|\cdot\|_p\) and its literal powered distances, exactly as Questions 5.5 and 5.6 request, not failure for every bi-Lipschitz equivalent metric. Nor is any of the authors' separate rough-curve rectifiability or Heisenberg questions asserted here.

## Verification and scoped prior receipt

Three independent proof reconstructions checked the unit-sphere derivative, strictly positive small-side ratio, all real powered distances, all mixed-block cases, compactness and the endpoint (alpha=0). The actual [DT] full text was checked directly, including the named two questions and Appendix B. Jonathan A. Noel, *The sharp threshold for rough self-contraction*, Hexagon:2612.02527v1, December 15, 2026, https://hexagonmath.org/pdf/2612.02527v1, was directly checked by a separate source reviewer across its actual body: it addresses the length threshold in Q5.1 and Q5.8, not Q5.5 or Q5.6. The live WRS (14,045 entries) and AIRR (5,284 entries) registry scans of SRA, small rough angle, and author-pair aliases found no matching exact result. Current exact searches lead to the original paper and its explicitly partial Hilbert answer; no claim of exhaustive priority is made.

