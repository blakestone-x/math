# Sharp variable-profile classification and a physical sign-cone obstruction

For fourth-order transfer, the proportional family \(p=Ph,q=Qh\) is Stieltjes for every positive analytic profile \(h\) exactly on the diagonal \(P=Q\ge0\). The proof below also gives an exact-factorization obstruction and a separate positive first-order result for beta weights. None resolves [Blitvić–Kammoun–Steingrímsson Conjecture 10.6](https://arxiv.org/abs/2611.12829).

**Physical obstruction.** There exists a strictly positive, real-analytic, strictly log-concave weight \(f\) on an interval of optical length \(\int f^{1/4}=1\) whose all-anchor gap-four moments have no Stieltjes representation. Its conjugated potentials obey \(q<0\) and \(p+3q=3a^2\ge0\) pointwise, with the exact physical factorization \(p=9a^2/4-3a'/2,\ q=a^2/4+a'/2,\ a=(\log V)'\), \(V=f^{1/4}\) in optical coordinate. The counterexample violates \(M_1\ge M_2\), which every Stieltjes law for this sequence would have to satisfy. This is a method barrier, not a counterexample for beta weights or to the original packing conjecture.

## Construction

Let \(h(u)=u^{30}(1-u)^{30}/B(31,31)+1/100\) for \(0\le u\le1\), and set \(J(u)=\int_{1/2}^u h(s)ds\), \(a=-\epsilon J\), \(V(u)=\exp(\int_{1/2}^u a(s)ds)\). Set \(x(u)=\int_0^u V^{-1}(s)ds\), \(f(x(u))=V(u)^4\); analyticity follows from the nonvanishing derivative of \(x\), including on neighborhoods of the endpoints. The optical length is one by substitution. Here \(|J|\le101/200\) by symmetry and \(h\ge1/100\). Thus for \(0<\epsilon\le1/100\), \(a'+a^2=-\epsilon h+\epsilon^2J^2<0\), and \((\log f)''_x=4V^2(a'+a^2)<0\). Also \(q=a^2/4+a'/2<0\), and \(p+3q=3a^2\). The same calculation works on the unit \(x\)-interval by scaling \(x\) and \(V\) inversely, preserving \(a,p,q\) in optical coordinates.

The conjugated initial-value problem, derived in repository batch 4190, is
\[
Y''=pY+W,\quad W''=qW+wY,\quad (Y,Y',W,W')(0)=(0,1,0,0).
\]
The scaled all-anchor moments differ from \(M_n=(4n+1)![w^n]Y(w,1)\) by the same positive endpoint multiplier for all \(n\), which cannot affect existence of a Stieltjes law.

## Support restriction for arbitrary bounded potentials

Choose \(C\ge\sup(|p|,|q|)\). Picard expansion of the four-state first-order system (states \(Y,U=Y',W,Z=W'\)) as products of \(w\)-polynomial matrices supplies coefficientwise absolute domination by the analogous system with \(p=q=C\), because replacing \(p,q\) entrywise by \(C\) makes each integrand nonnegative. The entire coefficient expansion converges uniformly on bounded sets of \(w,\epsilon\) since the Picard series is dominated by an exponential series in any matrix norm. For constant \(C\), the time Laplace transform of \([w^n]Y\) is \((\zeta^2-C)^{-2n-1}\). Expanding this at infinity and reading its time Taylor series gives normalized moments
\[
\sum_{m\ge0}\frac{C^m}{m!}\frac{(2n+1)_m}{(4n+2)_{2m}}
=\sum_{m\ge0}\frac{(C/2)^m}{m!}\frac1{(4n+3)(4n+5)\cdots(4n+2m+1)}
\le e^{C/2}.
\]
The expansion follows equivalently from the formal time Taylor recurrence, and the displayed series converges absolutely. Therefore \(|M_n|\le e^{C/2}\) for all \(n\). A positive Stieltjes representing measure would have no mass on \((1,\infty)\): any mass on \([1+\delta,\infty)\) for fixed \(\delta>0\) eventually violates the uniform bound. In particular it would integrate \(x(1-x)\) nonnegatively, requiring \(M_1\ge M_2\).

## Exact first variation

At \(\epsilon=0\) the free first-order system has chronological cycle \(U\to Y\to Z\to W\to U\) with one factor \(w\) on \(Y\to Z\). Thus \(M_n(0)=1\). For a single perturbation insertion at \(u\), the \(p\)-edge is \(Y\to U\); the free-edge blocks on its left and right each have lengths \(1\bmod4\). For the \(q\)-edge \(W\to Z\) they each have lengths \(3\bmod4\). In both cases a monomial \(w^n\) requires a total \(N=4n+2\) free edges: in the \(p\)-case the \(w\)-count is the sum of the floors of the two block lengths divided by four, and in the \(q\)-case it is one more. Each block of length \(r\) or \(N-r\) contributes \(u^r/r!\) or \((1-u)^{N-r}/(N-r)!\), respectively. Differentiation at zero inserts exactly one perturbation, with \(p_\epsilon(0,u)=3h(u)/2,\ q_\epsilon(0,u)=-h(u)/2\). Hence
\[
M_n'(0)=\frac1{2N}\sum_{\substack{1\le r<N\\r\text{ odd}}}c_r\binom Nr
 \int_0^1 h(u)u^r(1-u)^{N-r}\,du,\quad c_r=3\ (r\equiv1\bmod4),\quad c_r=-1\ (r\equiv3\bmod4).
\]
Uniform local convergence, or the usual Duhamel derivative for parameter-dependent finite linear systems, justifies differentiation and coefficient extraction. For the normalized beta term \(u^m(1-u)^m/B(m+1,m+1)\), twice this derivative is obtained by substituting the exact integral
\[
\frac{(m+r)!\,(m+N-r)!\,(2m+1)!}{(2m+N+1)!\,(m!)^2}.
\]
For \(m=30\), this gives twice the derivatives \(5611/109746\) for \(n=1\) and \(1048947/19912802\) for \(n=2\); for \(m=0\) the corresponding values are \(5/42,7/110\). The full derivative of \(M_1-M_2\) for the stated \(h\) is
\[
\frac12\left(-\frac{19840}{12801087}+\frac{64}{115500}\right)
=-\frac{61343768}{123210462375}<0.
\]
Since the difference is zero at \(\epsilon=0\), it is strictly negative for all sufficiently small positive \(\epsilon\). This proves the theorem.

**Interpretation and prior art.** Dec 20 searches checked BKS [Part II, Conj. 10.6](https://arxiv.org/html/2611.12829v1), Davis's [third-order transfer](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/transfer/) with additional holomorphic inequalities, and the repository's 4185 (physical endpoint normalizations), 4190 (fourth-order conjugation), 4193 (complete frozen classification). This barrier contrasts with the frozen \(p\ge|q|\) classification: even the stronger physical differential relation and strict log-concavity are insufficient when the coefficients vary. No claim that the explicit non-beta profile arises from a permutation. A beta-specific higher-order shape inequality or two-free-anchor argument remains necessary. In the point-mass limit of the first variation, \((1-u+iu)^{4n+2}\) contributes a negative-support term proportional to \((-1/4)^n\) at \(u=1/2\); a proof method must control this oscillatory channel, not merely real pointwise potential signs.


## Stronger pointwise-comparison barrier (independent corollary)

No fixed strict ordered ray \(p=\epsilon P h,\ q=\epsilon Q h\), with real constants \(P>Q\) and \(P\ge |Q|\), guarantees a Stieltjes law for variable nonnegative analytic profiles \(h\). This includes \(Q=0\) and \(0<Q<P\), even though the entire ray works in the constant case. To see this, first put a unit point mass at \(u=1/2\) only in the first-variation formula. The root-of-unity filter for the two odd binomial residue classes then gives the first variation
\[
 D_n=\frac{P+Q+(P-Q)(-1/4)^n}{4(4n+2)}.
\]
Indeed \(z=(1+i)/2\) has \(z^{4n+2}=(i/2)(-1/4)^n\); on \(r\equiv1\) the filter is \((1+2\Im z^N)/4\), and on \(r\equiv3\) its sign reverses. Equivalently, \(D_n\) is the \(n\)th moment of the sum of two positive finite measures, one on \([0,1]\) and the other on \([-1/4,0]\), obtained from \((1/16)x^{-1/2}dx\) on \([0,1]\) by the identity and dilation \(x\mapsto-x/4\), with weights \(P+Q\) and \(P-Q\). For \(g_k(x)=x(1-x)^k\), the first measure contributes at most a bounded constant; the second contribution is negative and grows without bound in magnitude, already when restricting to \([-1/4,-1/8]\). Fix a finite \(k\) with negative derivative. Replace the point mass by normalized \(h(u)=u^m(1-u)^m/B(m+1,m+1)+\eta\) with \(\eta>0\) sufficiently small and integer \(m\) sufficiently large. The beta component converges weakly to the midpoint (its variance is \(1/[4(2m+3)]\)), and the derivative depends on only finitely many polynomial integrals against \(h\), so it remains negative. At \(\epsilon=0\) the formal evaluation of \(g_k\) is zero because all moments are one; it is therefore negative for sufficiently small positive \(\epsilon\). The uniform bounded-support argument applies to this smooth analytic profile, again contradicting a Stieltjes law. This corollary only uses proportional potentials; except in the main theorem above, it does not assert they are simultaneously realized by an exact weight gauge.


## Complement: beta-specific all-ranks positivity of the first variation

Let \(h\) be analytic on a neighborhood of the closed triangle with vertices \(0,1,c=(1+i)/2\), real and nonnegative on the base. For the formula for \(D_n=M_n'(0)\) above with \(p_\epsilon=3h/2,\ q_\epsilon=-h/2\), replacing \(h\) by \(h_s(u)=(h(u)+h(1-u))/2\) leaves \(D_n\) unchanged: \(N-r\equiv r\bmod4\) for odd \(r\), since \(N=4n+2\). For using this replacement assume \(h_s\) is analytic on a neighborhood of the stated triangle (automatic in the application), and now write \(h=h_s\). An exact compact signed law for the first variation is
\[
 D_n=\int_0^1 x^{4n+1}\left\{
 \frac14\int_{(1-x)/2}^{(1+x)/2}h(u)\,du
 +2\Im\int_0^{c(1-x)} h(u)\,du
 \right\}dx. \tag{*}
\]
In particular, a nonnegative imaginary primitive on the diagonal segment from \(0\) to \(c\) suffices for the *first variation* to have a positive representing measure on \([0,1]\). The measure is the pushforward by \(x\mapsto x^4\) of \(x\,dx\) times the bracket.

To prove formula (*), put \(z=1-u+iu\). The root-of-unity filtered polynomial from the two odd binomial classes weighted \(3,-1\) is \(\tfrac12[1-(1-2u)^N]+2\Im z^N\) for \(N=4n+2\). Dividing its integral by \(2N\) gives \(D_n\). Rewrite \([1-(1-2u)^N]/N=\int_{|1-2u|}^1 x^{N-1}dx\) and exchange integrations to obtain the real part of the bracket. For the other term, change coordinates \(u=c(1-z)\) and deform the \(z\) segment from \(1\) to \(i\) into \(1\to0\to i\). The mapped triangle is exactly the triangle of analyticity. Since \(i^N=-1\), the deformed integral is
\[
 c\int_0^1 x^N h(c(1-x))\,dx+ci\int_0^1 x^N h(c(1-ix))\,dx
 =2i\int_0^1 x^N \Im(c h(c(1-x)))\,dx .
\]
For the equality use \(ci=-\bar c\), \(c(1-ix)=1-\overline{c(1-x)}\), the symmetry of \(h\), and conjugacy on the symmetric neighborhood of the base and upper/lower triangles. The needed relation can equivalently be imposed directly as \(h(1-\bar u)=\overline{h(u)}\) in the upper triangle; it holds by analytic continuation from the base for analytic \(h_s\) (by reflecting \(h_s\) across the real base as needed). Finally \(x^N/N=\int_0^x s^{N-1}ds\) gives the imaginary primitive in (*).

**Actual beta application at first order.** Fix \(0<x_0<x_1<1\), \(A,B\ge0\), \(A+B>0\), and let \(f_\epsilon(x)=x^{\epsilon A}(1-x)^{\epsilon B}\) on this fixed interval. Write \(t(\epsilon)=\int_{x_0}^{x_1} f_\epsilon^{1/4}\), and divide the optical-transfer moments by \(t(\epsilon)^{4n+1}\). This is precisely the \(M_n\) above in optical coordinate \(u=(v-v_0)/t(\epsilon)\) with potentials multiplied by \(t(\epsilon)^2\), as checked by using \(\widetilde Y(w,u)=Y(w/t^4,v_0+tu)/t,\ \widetilde W(w,u)=t\,W(w/t^4,v_0+tu)\). Since \(a=0\) at \(\epsilon=0\), the first variations of the normalized potentials are \(3h/2,-h/2\), with \(L=x_1-x_0\) and
\[
 h(u)=\frac{A/4}{(x_0/L+u)^2}+\frac{B/4}{((1-x_1)/L+1-u)^2}.
\]
This follows by differentiating \(\log V=\tfrac\epsilon4[A\log x+B\log(1-x)]\) twice in \(v\) at zero, at which \(v-v_0=x-x_0\); the shift of \(x\) has no extra first-order term since the zeroth-order \(\log V\) is zero. The symmetric average of \(h\) is a positive combination of the symmetric functions \(g_b(u)=(b+u)^{-2}+(b+1-u)^{-2}\) for \(b>0\). They have no poles on the triangle, and for \(y=(1-x)/2\) each of the two primitives from \(0\) to \(y+iy\) has positive imaginary part:
\[
 \frac{y}{(b+y)^2+y^2},\qquad
 \frac{y}{(b+1-y)^2+y^2}.
\]
Thus (*) is a strictly positive density on the interior for this normalized beta first variation, at every rank. This is an infinitesimal theorem and a precise separation from the counterexample, not positivity of the nonlinear beta moment law at any fixed nonzero \(\epsilon\). For each fixed order both ordinary and shifted Hankel forms are positive definite for sufficiently small positive \(\epsilon\): at zero their rank-one base form is nonnegative, while on its kernel each derivative form is strictly positive by the positive interior density. Block elimination of the positive rank-one direction proves the assertion. The threshold need not be uniform in the order.


## Sharp universal classification for proportional variable profiles

**Theorem.** Fix real constants \(P,Q\). The normalized fourth-order transfer sequence has a Stieltjes representation for every interval length \(t>0\) and every strictly positive real-analytic bounded profile \(h\) with \(p=P h,\ q=Q h\) **if and only if \(P=Q\ge0\)**. In the positive direction, any bounded measurable nonnegative \(h\) works, with support \([0,t^4]\) and endpoint atom exactly \(t\). Outside the frozen cone \(P\ge|Q|\), constant profiles already fail by 4193; in that cone the strict-ray corollary above applies unless \(P=Q\).

For sufficiency write \(p=q=r\ge0\). Let \(y_\lambda\) solve \(y_\lambda''=(r+\lambda^2)y_\lambda\), \(y_\lambda(0)=0,\ y_\lambda'(0)=1\). Then
\[
 Y(\lambda^4,t)=\tfrac12(y_\lambda(t)+y_{i\lambda}(t)),\qquad
 W(\lambda^4,t)=\tfrac{\lambda^2}2(y_\lambda(t)-y_{i\lambda}(t)).
\]
This follows by direct substitution and the unique Volterra solution with bounded measurable potentials. In particular \([w^n]Y(w,t)=[\lambda^{4n}]y_\lambda(t)\). The free kernel is \(G_s(\lambda)=\sinh(\lambda s)/\lambda=\frac12\int_{-s}^s e^{\lambda x}dx\), continuously extended at zero. Successive substitutions in \(y_\lambda(t)=G_t(\lambda)+\int_0^t G_{t-u}(\lambda)r(u)y_\lambda(u)du\) write \(y_\lambda(t)\) as a sum of positive mixtures of products of \(G_s\) over consecutive spacings \(s\) summing to \(t\). All series converge locally uniformly in \(\lambda\) by \(|G_s|\le s e^{|\lambda|s}\), the ordered-simplex volume \(t^k/k!\) for \(k\) insertions and boundedness of \(r\). In measure terms the products of \(G_s\) correspond to convolutions of box densities \(\frac12{\bf1}_{[-s,s]}\), supported on \([-t,t]\). Each convolution is symmetric and nonincreasing on \([0,\infty)\): convolving an even nonincreasing density \(g(|x|)\) with a box of half-width \(s\) gives an even function with a.e. derivative \(\frac12(g(x+s)-g(x-s))\le0\) for \(x>0\), since \(|x+s|\ge|x-s|\). The positive mixture thus gives a bounded even density \(F(x)\) nonincreasing for \(x>0\), supported on \([-t,t]\), whose bilateral Laplace transform is \(y_\lambda(t)\). For boundedness one can use \(\|G_s^\vee\|_\infty\le1/2\) for one box and multiply by the \(L^1\)-masses \(\le t\) of all others, then use the same simplex factorial.

The layer-cake representation expresses \(F\) as a positive mixture of uniform probability densities on \([-s,s]\), \(0<s\le t\): for each height \(z>0\), its superlevel set is a centered interval of radius \(s(z)\), up to null endpoints; mix with mass \(2s(z)\,dz\) and omit zero length. Hence if \(\eta\) denotes the finite mixing measure on \([0,t]\), then \((4n+1)\int x^{4n}F(x)dx=\int s^{4n}d\eta(s)\). The left side is \((4n+1)![\lambda^{4n}]y_\lambda(t)\), giving the desired law as the pushforward under \(s\mapsto s^4\). The free box has density \(1/2\) throughout \((-t,t)\), hence yields endpoint atom \(t\). Each contribution with at least one insertion is continuous and zero at the boundary \(\pm t\) after convolution of at least two boxes, for almost all ordered insertion times. The uniform \(L^\infty\) bounds above justify dominated passage to that boundary and summation, so the rest of the density has zero boundary limit and contributes no extra endpoint atom.

Even more directly, the same box-mixture proof gives \((2n+1)![\lambda^{2n}]y_\lambda(t)\) as moments after pushforward by \(s\mapsto s^2\); only its even subsequence is needed here. The proof uses the elementary classical closure of symmetric unimodality under convolution with boxes and a scale-mixture identity, and makes no novelty claim for either ingredient. This universal proportional-profile classification does not say that every individual nonconstant off-diagonal profile fails, nor does it decide physical beta profiles.

## Reproduction and audit

Run `node check.cjs` for 861 exact rational contour-versus-Duhamel comparisons and the explicit negative witness. An independent internal referee reconstructed the transfer operator, exact derivative, support bound, off-diagonal obstruction and beta first variation. The diagonal box-convolution, scale-mixture and endpoint-atom argument was separately reconstructed before publication. No external peer review. See [Davis’s related tail results](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/tail-audit/) for the original counts' asymptotic positivity, rather than this transfer classification.
