# The additive-family third logarithmic moment classifies the sharp branching-selection width

Consider the discrete-time branching random walk in which the \(N\) rightmost children survive each generation, with i.i.d. finite offspring families across parents and generations and arbitrary dependence within a family. Write \(J\ge1\) for the number of children, \(\mathbb E J>1\) finite, \(X_i\) for the child displacements, and \(X_*=\max_iX_i\). Use the critical tilt \(\theta>0\), \(v=\psi'(\theta)\), \(\psi(t)=\log\mathbb E\sum_i e^{tX_i}\), \(\psi(\theta)=\theta v\), and assume a finite moment generating function near \(\theta\), nonzero tilted displacement variance \(\sigma^2=\theta^2\psi''(\theta)\), and \(\mathbb E[(X_*^-)^2]<\infty\). Let
\[
 Y_i=\theta(v-X_i),\qquad B=\sum_i e^{-Y_i},\qquad
 W=\log N+3\log\log N,\qquad U_N=\sqrt{\frac{\pi^2\sigma^2}{2\theta(v-v_N)}} .
\]
Then
\[
 U_N=W+O(1)\quad\Longleftrightarrow\quad \mathbb E[B(\log_+B)^3]<\infty.
\]
When the moment is infinite, \(W-U_N\to+\infty\); the necessity alone only needs \(\mathbb E X_*^-<\infty\). No density, bounded jump, count-independence, conditional intensity, sibling independence, or factorial second-moment assumption is made.

The critical equation gives \(\mathbb EB=1\). The marked law is \(Q(G)=\mathbb E\sum_i e^{-Y_i}G(\text{family},i)\); in particular \(\mathbb E_Q(\log_+B)^3=\mathbb E[B(\log_+B)^3]\). The assumed moment generating neighborhood gives a two-sided exponential moment for \(Y\) under \(Q\). Existence of the fixed-\(N\) speed and the upper bound \(U_N\le W+O(1)\) are from [4238](../4238-unbounded-light-tail-upper/theorem.md).

## Sufficiency: first-trim charge on a free marked bridge

Use the free strip walk of [4241](../4241-independent-light-tail-width/theorem.md). The strip facts there use only the centered tilted increment law, not independent reproduction within a family. For width \(w\), use the second tilt \(Q_a\) with centered increment \(Z=Y-a\), \(\lambda=1-s\), \(s,a=O(w^{-2})\), mean-measure factor \(e^{\lambda Z+\gamma}\) and \(\gamma=K/w^2\), \(K=\pi^2\sigma^2/2\). Let \(K_t\) be the killed strip kernel multiplied by \(e^{\gamma t}\), \(D(x)=1+\min(x,w-x)\), and \(f_t=(1+\min(t,w^2))^{-3/2}\). For unit bins \(I_i\), the free bound is \(K_t(x,I_i)\le C D(x)D(i)f_t\). A macroscopically separated bin instead gains \(w^{-3}\) in place of \(f_t\). At a fixed terminal interval \(I_*=[0,A_*]\), \(K_h(0,I_*)\ge c w^{-3}\) for \(w^3/2\le h\le4w^3\). These are first-moment estimates for a real centered law and include \(t=0\) with its point mass.

At parent coordinate \(x\in[0,w]\), prune the whole family if \(B>\Lambda_A(x)=e^{A+x/2}\), in addition to spatial killing. The cutoff \(A\) is fixed large, independently of \(w\). Under the free marked path kernel, a pruned walk is obtained simply by disallowing these marked steps. No conditional intensity factorization is required. Sum the lost endpoint mass by charging each forbidden transition time, with free kernels before and after. At time \(t\), parent bin \(i\) and retained strip landing, use the upper factors \(C D(i)f_t\) and \(C D(x+Z)f_{h-t-1}\). The single-step discount \(e^\gamma\) is bounded. Since both positions are in the strip, \(|Z|\le w\), and \(Q_a/Q=\exp(sY-\chi(s))\le C\) on these transitions. Also \(B>\Lambda_A(x)\) implies \(B>e^{A+i/2}\) up to the fixed choice of unit-bin endpoints.

On \(|Z|\le1+x\), the product of the two distances is at most \(C(1+i)^2\), so the weighted bin sum is bounded by
\[
 C\sum_{i\ge0}(1+i)^2 Q(B>e^{A+i/2}).
\]
This tends to zero as \(A\to\infty\): at \(A=0\) the sum is integrable by exchanging the sum with \(Q\) and bounding the partial sum up to \(2\log_+B+O(1)\) by \(C(1+(\log_+B)^3)\). On \(|Z|>1+x\), bound the distances by \(C(1+i)(1+i+|Y|)\), and use \(|Y|\ge i-O(1)\) and the same bad-family indicator. The sum is dominated by a constant times an exponential moment of \(Y\) and tends to zero by dominated convergence, since each family has finite \(B\). These estimates are uniform over all sufficiently large widths. For the relevant \(h\), \(\sum_{t<h} f_t f_{h-t-1}=O(w^{-3})\) by splitting at the midpoint; one index is of order \(w^3\) and the sum of the other \(f\)'s is bounded. Thus total lost discounted endpoint mass is at most \(C\delta(A)w^{-3}\), with \(\delta(A)\to0\). Fix \(A\) so the pruned return is at least \(\tfrac12 c w^{-3}\). All upper bounds hold by domination.

## Correlated split estimates and the selected speed

For a pruned split, condition on the entire child list and use independent subsequent trees from distinct children. Every surviving child has \(|Z_i|\le w\). Its first-step weight satisfies
\[
 e^{-\lambda Z_i}=e^{-Y_i}e^{a+sZ_i}\asymp e^{-Y_i}.
\]
Let \(W_i=e^{-Y_i}\) and \(g_i=1+|Z_i|\). On \(B\le\Lambda_A(x)\), the weighted product needed after pulling out the two destination factors satisfies
\[
 \sum_{i\ne j}W_iW_jg_i g_j \le B\sum_i W_i g_i^2.
\]
Taking expectation, restricted to the cutoff, gives \(C\Lambda_A(x)\) by the marked exponential moment. For one designated candidate first jump with \(|Z_i|>w/16\), Cauchy–Schwarz in the weighted ordered-pair measure instead bounds its contribution by
\[
 \left(\mathbb E{\bf1}_{B\le\Lambda_A(x)}
       \sum_{i\ne j} W_iW_j{\bf1}_{|Z_i|>w/16}g_i^2\right)^{1/2}
 \left(\mathbb E{\bf1}_{B\le\Lambda_A(x)}
       \sum_{i\ne j} W_iW_jg_j^2\right)^{1/2}
 \le C\Lambda_A(x)e^{-cw}.
\]
The factor \(g_i\) accounts for \(D(x+Z_i)\le D(x)g_i\). When the ancestor is in bin \(i\le w/4\) and the candidate target bin is \(b\ge w/2\), the complementary small first jump leaves macroscopic separation for its free remaining kernel; hence one factor \(f_{h-1}\) can be replaced by \(Cw^{-3}\). For \(h=1\) that small-jump separated point mass is zero. The exponentially rare first jumps supply the same required bound. This establishes the correlated pair estimates of [4246](../4246-dependent-sibling-width/theorem.md) with extra factor \(\Lambda_A(x)\), even for unequal completion times.

For clarity, the time-summed ancestor kernel contributes \(e^{\lambda i}D(i)\); the split kernels supply \(e^{\lambda(b+l-2i)}D(i)^2D(b)D(l)\), and the candidate completion contributes \(e^{-\lambda b}D(b)\), where \(l\le b\) is the competitor bin. The remaining weight in the \(i\) sum is at most \(C e^{-(\lambda-1/2)i}(1+i)^3\), summable. The split-hit second moment is therefore bounded, and the pruned endpoint bound supplies the hit-count lower moment. For the first-selection-deletion charge, in the separated range gain \(w^{-3}\), while in \(i>w/4\) use the exponentially small ancestor tail. If \(b<w/2\), the competitor factor has \(e^{\lambda l}\le e^{w/2+O(1)}\) and the polynomial bin cost is harmless. Summing \(b\ge l\) at the far endpoint as in 4246 bounds the unrestricted bin sum by \(Ce^w\). Thus each seed-pair expected loss is \(O(e^w/(Nw^3))\), as in 4246. Separate-seed pairs use independent first moments; pruned forest rank coupling only deletes children from the family list. All window comparisons therefore persist, with fixed law-dependent constants.

Apply the best-child seeding and stopping blocks of 4246: retain best children and one designated second child only on a fixed positive-probability event with that jump bounded below. The negative-square aggregate seed estimate and the finite trailing-block loss use only the best-child negative second moment, not the cutoff or independence within a family. Consequently the lower speed is at least \(v-K/(\theta W^2)-O(W^{-3})\). Together with 4238 this is \(U_N=W+O(1)\).

## Necessity: the full additive mass funds the sine repair

Use the repaired-strip construction and integrated leakage of [4253](../4253-unbounded-log-moment-necessity/theorem.md), retaining its \(D\)-independent right-leakage constant and its padded positivity/derivative estimates. Here are the replacements that use the full additive mass, rather than its capped value. In particular choose the exponential slack scale \(\eta\) and padding \(d\) first, before any target improvement \(D\), and take \(r=\pi/(w+d-D)\), \(a= \sigma^2 r^2/2-O(w^{-4})\). The repair adds \(h(x)=\int(t-x)_+ b(t)\,dt\) to the sine, before subtracting both exponential boundary layers. The uniform strip bounds and bounded leakage of 4253 only need the positive compact curvature, its mass \(\int tb=D+d\), and \(\int b\le 0.1\); they do not depend on its particular tail formula.

**Repair curvature.** Write \(B_s=\sum_{Y_i\ge-s}e^{-Y_i}\) for \(s\ge0\). Define
\[
b(t)=\varepsilon(1+t)\mathbb E[B_{t/4}\mathbf1_{\{B_{t/4}\ge e^{2C(1+t)}\}}]\mathbf1_{[R,T]}(t).
\]
For each fixed \(C\ge1\), this allows the usual tuning \(\int tb(t)\,dt=D+d\). To prove it, write \(L=\log B\) on \(B\) large. A bad family is one with \(B_{L/(32C)}<B/2\). Its contribution to \(\mathbb E[B L^3]\) is finite, since on the bad event
\[
B L^3\le 2\sum_{Y_i<-L/(32C)}e^{-Y_i}L^3\le K_{C,\delta}\sum_i e^{-Y_i}e^{\delta|Y_i|}.
\]
For every good family with \(L\) sufficiently large, all \(t\in[L/(8C),L/(4C)]\) satisfy \(B_{t/4}\ge B/2\ge e^{2C(1+t)}\). For fixed \(R\), the entire interval lies above \(R\) once \(L\) is large, and contributes at least a constant times \(B L^3\) to \(\int_R^\infty t(1+t)B_{t/4}\mathbf1_{\{B_{t/4}\ge e^{2C(1+t)}\}}dt\). Tonelli gives divergence, and absolute continuity of the integral as a function of the finite upper endpoint permits exact tuning.

**Saturation.** Set \(g_x=c_d(1+x)e^{-\kappa x}\), with \(c_d>0\) a fixed strip constant. Choose \(C\) so \(g_x e^{C(1+x)}\ge4\) for all \(x\ge0\) and \(\kappa\le2\). After tuning \(T\), take a finite positive cutoff \(M\), and then \(w\gg T,M,D\). For \(x\in[0,2T]\) and \(-x/2\le Y_i\le M\), one has \(f(x+Y_i-a)\ge g_x e^{-Y_i}\). If the argument is nonnegative, it is at least \(x/2-a\), at most \(w/2\), and one uses the uniform linear lower bound on \(u\), the bound \(u(0)\le2d\), and \(|\kappa-1|\max(M,T)\le1\). If the argument is negative, then \(x/2<a\) and \(|Y_i|=O(a)\), so \(f=1\) gives the bound by decreasing the uniform \(c_d\). Let \(R_M=\sum_{Y_i>M}e^{-Y_i}\). On \(R_M\le1/2\) and \(B_{x/2}\ge e^{C(1+x)}\), retained weight is at least \(B_{x/2}/2\), so the deterministic family loss is at least \(g_xB_{x/2}/4\) by the same sum-versus-one argument. Define \(\phi(x)=(1+x)\mathbb E[B_{x/2}\mathbf1_{\{B_{x/2}\ge e^{C(1+x)}\}}]\). The scaled loss is at least \(c'_d\phi(x)-K_d(1+2T)\mathbb E[B\mathbf1_{\{R_M>1/2\}}]\). The last expectation tends to zero by dominated convergence, since families are finite and \(\mathbb EB<\infty\). After \(T\) is fixed, take \(M\) large enough to absorb this uniform error into a prespecified fraction of the left slack on \([0,2T]\).

**Repair absorption.** For \(x\ge0\), \(|Z|\le x/2\), and \(t\) between \(x\) and \(x+Z\), one has \(t/4\le3x/8<x/2\) when \(x>0\), and \(2C(1+t)\ge C(1+x)\). Thus \(b(t)\le1.5\varepsilon\phi(x)\), and the small-jump Taylor term is absorbed by the main saturation loss. The large-jump estimate is still \(O(\varepsilon)e^{-cx}\) because \(b(t)\le\varepsilon(1+t)\mathbb EB\) on its support. For \(x>2T\) the small-jump Taylor term vanishes. Terms involving \(h,h'\) are \(O_{D,T}(w^{-2})\) on \([0,T]\) and zero beyond, and may be absorbed by a further fraction of left slack on the finite interval for sufficiently large \(w\); no lower bound on \(\phi\) is needed. The slack fractions can first reserve one half for clipping by choosing \(d\), then split the balance among large-jump Taylor, truncation, and \(h,h'\) errors by choosing \(\varepsilon\), then \(M\), then \(w\). This proves the same strip supersolution with \(D\)-independent leakage. The uniform leakage and arbitrary effective-width shift imply \(W-U_N\to+\infty\) as in 4253.



## Example outside both earlier sufficiency classes

Let \(J\ge2\) have probabilities proportional to \(j^{-5/2}\), let \(G\) be independent standard normal, and give every sibling the same jump \(X_i=G+\mathbf1_{\{J\ \mathrm{odd}\}}\). Then \(\psi(t)=t^2/2+\log\mathbb E[J e^{t\mathbf1_{\{J\ \mathrm{odd}\}}}]\). Its critical equation has a unique positive solution by strict convexity, value \(-\log\mathbb EJ\) of \(t\psi'(t)-\psi(t)\) at zero, and quadratic growth at infinity. The Gaussian tilt and \(\mathbb E[J(\log J)^3]<\infty\) give the finite additive third logarithmic moment; to check this, \(B=J e^{\theta(G+\mathbf1_{\{J\ \mathrm{odd}\}}-v)}\) and \((\log_+ B)^3\le C(1+(\log J)^3+|G|^3)\). The weighted factorial second moment is infinite and the conditional displacement intensity differs between even and odd family sizes. Thus neither 4246's pair-moment assumption nor 4249's fixed conditional intensity assumption holds, while the theorem applies.

## Relation to prior work

The bounded-width prediction is recorded in [Mallein’s Habilitation, §5.1 Eq. (5.2)](https://www.math.univ-paris13.fr/~mallein/publications/hdrBMallein.pdf#page=103). [Bérard–Gouéré](https://arxiv.org/abs/0811.2782) and [Mallein](https://arxiv.org/abs/1503.03762) prove leading selection-speed results. [Buraczewski–Iksanov–Mallein](https://arxiv.org/abs/2002.05215) develop related log-moment conditions for truncated expectations of a limiting derivative martingale, a different observable. The present result concerns the fixed-(N) long-time selection speed, followed by (N oinfty). No claim is made for extinction regulation, unbounded tilted exponential tails, or a divergence rate in the infinite-moment case. Independent internal reconstructions checked the bridge trim, correlated split, and full-mass nonlinearity; not externally peer reviewed.
