# Sharp divergence of the finite terminal exponent cutoff at every fixed gap

Fix an integer gap \(g\ge4\). Use the pure-power all-anchor law of [4202](https://github.com/blakestone-x/math/blob/2702a5b80d28224ed9665568e459d06ceebc3d15/Permutation-Packings/terminal-power-laws-4202/theorem.md), with earlier exponent \(a\), terminal exponent \(b\), and normalized sequence \(R_n(a,b)\). [4203](https://github.com/blakestone-x/math/blob/58f612353c7cb27943fb99e72b4836516558cfad/Permutation-Packings/uniform-terminal-threshold-4203/theorem.md) gives the sharp threshold \(a_c=2g/(g-3)\) for admitting every \(b>-1\). For \(a\) below and sufficiently close to \(a_c\), write \(b_*(a)\) for the finite largest admissible terminal exponent. Define
\[
d=g+a,\quad r_0=(a+1)/d,\quad r=(b+1)/d,\quad
S=(g-1)a/(2d),\quad \delta=1-S=(g-3)(a_c-a)/(2d),\quad r_*=(b_*(a)+1)/d.
\]
Then
\[
 \lim_{a\uparrow a_c}\frac{\delta r_*}{\log(1/\delta)}=\kappa_g:=\frac{(g-2)(g+1)}{6g(g-1)},
 \qquad
 b_*(a)\sim \frac{g(g-1)(g-2)(g+1)}{3(g-3)^3}\,\frac{\log(1/(a_c-a))}{a_c-a}.
\]
In particular for gap four this gives \(a_c=8\) and \(b_*(a)\sim40\log(1/(8-a))/(8-a)\). The leading asymptotic does not determine the exact finite cutoff at a fixed intermediate \(a\). It concerns homogeneous pure powers, not the two-sided beta or raw BKS Conjecture 10.6.

## Lower bound: a nonnegative log-gamma kernel

The normalized gamma interpolation in 4203 is \(R_s(a,b)=rT(s)/(s+r)\), where \(T(s)\) has numerator shifts \(A=(2/g,\ldots,(g-1)/g,(g+1)/g)\) and denominator shifts \(B=((a+1)/d,\ldots,(a+g-1)/d)\). Its log-gamma kernel is
\[
K_a(t)=\sum_{v\in A}e^{-vt}-\sum_{v\in B}e^{-vt}.
\]
For the finite terminal multiplier, the full kernel is \(K_a(t)+e^{-rt}(1-e^{-t})\). If this is nonnegative, the digamma integral gives a compound-Poisson truncation limit on \([0,1]\) as in 4203, hence admissibility. The classical gamma-ratio kernel criterion is credited to [Karp–Prilepkina](https://arxiv.org/abs/1501.05388).

Write \(\kappa=\kappa_g\), and use a subscript \(c\) for evaluation at \(a_c\). At criticality \(\sum A_j=\sum B_{c,j}\); the other ordered prefix sums of \(B_c\) strictly exceed those of \(A\) by the formula in 4203. Hence \(\sum_j(u-A_j)_+\ge\sum_j(u-B_{c,j})_+\), strictly between the smallest shifts \(2/g\) and \(3/g\). Integrating this difference against \(t^2e^{-tu}\,du\) gives \(K_{a_c}(t)>0\) for every \(t>0\). Its quadratic coefficient is
\[
 \frac12\left(\frac{\sum_{j=2}^{g-1}j^2+(g+1)^2}{g^2}
 -\frac{\sum_{j=1}^{g-1}(2g+j(g-3))^2}{g^2(g-1)^2}\right)
 =\frac{(g-2)(g+1)}{6g(g-1)}=\kappa .
\]
Uniformly for \(a\) near \(a_c\) and small \(t\),
\[
K_a(t)=-\delta t+\kappa t^2+O(\delta t^2+t^3).
\]
Here \(a_c-a=2d\delta/(g-3)=O(\delta)\), and the exact linear coefficient is \(\sum B-\sum A=S-1=-\delta\).

For any fixed \(0<\epsilon<\kappa\), choose a sufficiently short interval \((0,t_0]\) and a sufficiently small \(\delta>0\) that \(K_a(t)\ge-\delta t+(\kappa-\epsilon/2)t^2\) there. On any compact interval away from zero the kernel is positive for \(a\) near \(a_c\), and this positivity is uniform also on a sufficiently far half-line: \(K_a(t)\ge e^{-2t/g}-(g-1)e^{-\underline B t}\) with a fixed \(\underline B>2/g\) bounding its denominator shifts. Thus \(K_a(t)<0\) can only occur for \(0<t\le\delta/(\kappa-\epsilon/2)\), with \(-K_a(t)/(1-e^{-t})\le 2\delta\) there. At \(r=(\kappa-\epsilon)\log(1/\delta)/\delta\), throughout that interval
\[
 e^{-rt}\ge\delta^{(\kappa-\epsilon)/(\kappa-\epsilon/2)}>2\delta
\]
for small enough \(\delta\). The full kernel is nonnegative for all \(t>0\), proving the lower asymptotic bound without asserting necessity of the kernel criterion.

## Upper bound: the actual signed density turns negative

The compact tied law \(R_s(a,a)\) is the product of \(g-1\) nondegenerate beta variables near \(a_c\); the paired shift 1 contributes only a point mass and is omitted. Write \(h_a(y)\) for its log density under \(y=-\log x\). The first parameters \(p_i\) are the ordered vector \(A\); the tied denominator vector is \(C=((a+2)/d,\ldots,(a+g-1)/d,1+r_0)\). The second beta parameters \(\beta_i=C_i-p_i\) are positive, sum to \(S\), and are bounded away from zero for the fixed gap as \(a\uparrow a_c\). Each individual log density, up to a positive constant, is
\[
 y^{\beta_i-1}\left(1+u_i y+O(y^2)\right),\qquad
 u_i=-p_i+(1-\beta_i)/2.
\]
The analytic factor is \(e^{-p_i y}[(1-e^{-y})/y]^{\beta_i-1}\) and its first few derivatives have uniform bounds on a common small real interval, since the removable quotient is positive there. Convolving with simplex scaling therefore gives
\[
 h_a(y)=C_a y^{-\delta}\bigl(1+c_a y+O(y^2)\bigr),
 \qquad c_a=\frac{\sum_i\beta_i u_i}{S},
\]
where the parenthesized remainder has first derivative \(O(y)\) and second derivative \(O(1)\), uniformly as \(a\uparrow a_c\). Indeed the nonnegative simplex weights are proportional to \(\prod t_i^{\beta_i-1}\) with \(\sum t_i=1\), and the mean of \(t_i\) is \(\beta_i/S\). Uniform derivative bounds descend by dominated integration against the resulting probability measure. From \(2\beta_i u_i=\beta_i-(C_i^2-A_i^2)\) it follows that \(c_a=1/2+(\sum A_i^2-\sum C_i^2)/(2S)\). At criticality \(S=1\) and \(C\) replaces \(r_0\) in \(B\) by \(1+r_0\); consequently \(c_{a_c}+r_{0,c}=\kappa\).

For \(r>r_0\) the exact moment multiplier of 4202 supplies the finite signed log density
\[
 \frac r{r_0}\left[h_a(y)-(r-r_0)\int_0^y e^{-rz}h_a(y-z)\,dz\right].
\]
Its pushforward to \([0,1]\) is the only compact signed measure with these integer moments, by polynomial density. Any positive Stieltjes representation would have support in \([0,1]\) because the root growth of the normalized gamma ratio is 1. Thus a negative value at any \(y>0\), by continuity, suffices to rule out positivity.

Fix \(\epsilon>0\), put \(r=(\kappa+\epsilon)\log(1/\delta)/\delta\), and take \(\lambda\) with \(1/(\kappa+\epsilon)<\lambda<1/\kappa\). Evaluate at \(y=\lambda\delta\). Choose \(\eta\in(0,1)\) so that \(\eta\lambda(\kappa+\epsilon)>1\). On \(0\le z\le\eta y\), the log-density expansion and its derivative bounds give
\[
 h_a(y-z)=h_a(y)-z h_a'(y)+O\!\left(z^2 h_a(y)/\delta\right).
\]
Indeed throughout \([(1-\eta)y,y]\) one has \(h_a(u)\asymp h_a(y)\), and differentiating \(u^{-\delta}\) twice costs at most \(O(\delta/u^2)=O(1/\delta)\). The ratio \(h_a'(y)/h_a(y)\) stays bounded. The remaining convolution tail satisfies
\[
 (r-r_0)\int_{\eta y}^y e^{-rz}h_a(y-z)\,dz
   =O\!\left(r y e^{-r\eta y} h_a(y)\right)=o(h_a(y)/r).
\]
For the first equality use \(h_a(y-z)/h_a(y)\le C(1-z/y)^{-\delta}\), whose integral over rescaled \(z/y\) is bounded; the second follows from the strictly larger than one exponent in \(e^{-r\eta y}=\delta^{\eta\lambda(\kappa+\epsilon)}\) and \(r^2y=O(\log^2(1/\delta)/\delta)\). Extending the first-order Taylor terms from \(\eta y\) to infinity also costs \(o(h_a(y)/r)\), and the quadratic error after multiplying by \(r-r_0\) costs \(O(h_a(y)/(\delta r^2))=o(h_a(y)/r)\). Integrating \(1,z\) against \(e^{-rz}\) now gives the bracket in the signed density as
\[
 \frac{h_a'(y)+r_0 h_a(y)}r+o(h_a(y)/r).
\]
But \(h_a'(y)/h_a(y)+r_0=-\delta/y+c_a+r_0+O(y)\to\kappa-1/\lambda<0\). This terminal exponent is inadmissible. Downward closure from 4203 excludes all larger \(r\). Combining both sides and letting \(\epsilon\downarrow0\) proves the claimed limit. Finally \(b_*=d r_*-1\), \(d_c=g(g-1)/(g-3)\), and \(2\kappa d_c^2/(g-3)=g(g-1)(g-2)(g+1)/(3(g-3)^3)\), giving the equivalent formula in \(a_c-a\).

**Scope and attribution.** The general log-gamma criterion is classical and supplies only the lower bound; the upper bound here uses direct signed-density negativity for the actual Stieltjes problem, not failure of a sufficient criterion. BKS [arXiv:2611.12829](https://arxiv.org/abs/2611.12829) and [Davis's transfer analysis](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/transfer/) concern the broader overlapping-packing motivation. No assertion is made for the nonlinear two-sided beta law, the raw combinatorial sequence, or exact finite cutoffs at fixed intermediate \(a\).

**Independent internal audit and reproduction.** A separate reconstruction checked the exact critical prefactor, strict kernel dominance, uniform simplex expansion including the differentiated remainder, and the exponentially small tail at the signed-density witness. The lower and upper bounds concern the same Stieltjes sequence; kernel sufficiency is not treated as necessity. Run `node check.cjs` for 1,530 exact coefficient and parameter checks. No external peer review.
