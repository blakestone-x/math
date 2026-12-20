# Two comparisons among three samples characterize Lorentz cones

## Assumptions and observables

Let \(K\) be a closed, pointed, convex cone with nonempty interior in a real vector space of dimension \(D=d+1\ge2\). Write \(a\succeq b\) if \(a-b\in K\). Take any linear functional \(\ell\) in the interior of the dual cone. The section \(B=\{u\in K:\ell(u)=1\}\) is a compact convex body of dimension \(d\). Choose any affine coordinates on its hyperplane and let \(V=|B|\) be its volume. The uniform probability distribution on \(B\) is independent of this choice.

Let \(X,Y,Z\) be independent uniform samples from \(B\). Observe \(X\) in the upper layer and \(Y/2,Z/2\) in the lower layer. The two comparisons and their probabilities are

\[
 E=\{X\succeq Y/2\},\qquad F=\{X\succeq Z/2\},
 \qquad p=\Pr(E),\qquad q=\Pr(E\cap F).
\]

This experiment uses independent samples from two sections at a 2 to 1 ratio. Access to those layers requires justification in an application to a single observed order. No coordinates of individual samples are needed to record the two comparisons.

## Theorem

For the Euclidean unit ball \(U_d\), define
\[
 g(B)=\frac{\|\mathbf 1_B*\mathbf 1_B\|_2^2}{V^3},\qquad
 a(B)=\inf_{A\ {\rm ellipsoid},\ |A|=V}\frac{|B\triangle A|}{V}.
\]
The convolution uses affine coordinates on the section. Both ratios are invariant under invertible affine changes of coordinates. Then
\[
 p=2^{-d},\qquad
 \frac qp=\Pr(F\mid E)=\Pr(X+Y\succeq Z)=g(B)
 \le g(U_d).
\]
Equality in the inequality holds exactly when \(K\) is linearly isomorphic to the Lorentz cone \(\{(t,u):t\ge\|u\|_2\}\). Moreover, for a constant \(c_d>0\) depending only on \(d\),
\[
 g(U_d)-q/p\ \ge\ c_d\,a(B)^2 .
\]
Thus \(D=1-\log_2 p\) and the second statistic tests the cone type. The stability conclusion controls relative volume distance in the sampled section. It gives no explicit numerical value of \(c_d\).

## Proof

The event \(E\) says \(2X-Y\in B\). For fixed \(Y\), the permitted set of \(X\) is \((Y+B)/2\subset B\) by convexity, so its probability is \(2^{-d}\). In the other direction, write \(f=\mathbf 1_B*\mathbf 1_B\). For fixed \(X=x\) the probability of \(E\) is \(f(2x)/V\). Conditional independence of the two comparisons given \(X\) implies
\[
 q=\frac1{V^3}\int_B f(2x)^2\,dx
   =\frac{2^{-d}}{V^3}\int_{\mathbb R^d} f(t)^2\,dt ,
\]
since \(B+B=2B\). Also \(X+Y\succeq Z\) says \(X+Y-Z\in B\). In affine coordinates \(X+Y\) has density \(f(t)/V^2\), and the probability that \(t-Z\in B\) is \(f(t)/V\). Integration proves the remaining identity. The sum comparison is an alternative mathematical representation and need never be performed on the observed order.

The functional in the numerator is the fourth power of the Gowers \(U^2\) norm. Its sharp rearrangement bound and ellipsoid equality characterization follow from Christ [1], equation (1.4) and Theorem 1.1 with \(k=2\). The equality there is up to null sets. Full-dimensional closed convex bodies agreeing almost everywhere agree exactly, by separation and density of their interiors.

For quantitative stability rescale both bodies to volume one. Now \(0\le f\le1\) and \(\int f=1\), so Tonelli's theorem gives
\[
 \int f^2=2\int_0^1\left(1-\int_{\mathbb R^d}\min(f(x),t)\,dx\right)dt .
\]
Write \(f_*\) for the convolution of the equal-volume ball with itself. Christ [2], Theorem 3, gives
\(\int\min(f,t)-\int\min(f_*,t)\ge0\) for \(0<t<1\).
On \(1/3\le t\le2/3\), Theorem 4 of [2] bounds this difference below by \(c'_d a(B)^2\). Indeed, the two input sets are identical, the volume ratio is one and the threshold lies in a compact subinterval of the allowed range. The distance from the pair \((B,B)\) to the orbit of the pair of equal balls under a common volume-preserving linear map and independent translations is exactly \(a(B)\) in the maximum metric. Taking identical translations attains the single-body infimum in the limit, and each component separately has distance at least that infimum. Integrating proves the bound. For \(d=1\) every body is already an interval and the conclusion is immediate.

An affine map from an ellipsoidal section to the unit ball extends by homogenization to an invertible linear map onto the Lorentz cone. Conversely each compact positive section of that cone is an ellipsoid. Indeed, solving \(\alpha t+v\cdot u=1\) with \(\alpha>\|v\|_2\) and substituting into \(t^2\ge\|u\|_2^2\) gives an ellipsoid since \(\alpha^2 I-vv^\top\) is positive definite, and the negative sheet cannot meet that hyperplane. Thus equality in one section implies equality in every compact positive section. This completes the proof.

## Exact checks in four dimensions

For a unit ball section in dimension three, \(f(2x)/V=(1-r)^2(1+r/2)\) at \(r=\|x\|_2\le1\). This follows by adding the two spherical caps of height \(1-r\) in the intersection. Hence
\[
 q=3\int_0^1 r^2(1-r)^4(1+r/2)^2\,dr=\frac{17}{420}.
\]
For a cube the \(d\) coordinates separate, and the squared triangular convolution on each unit interval integrates to \(2/3\). Thus \(g=(2/3)^d\).

For the simplex, use \(d+1\) nonnegative barycentric coordinates summing to one. In the sum comparison the failure in coordinate \(i\) is \(Z_i>X_i+Y_i\). Given \(X,Y\), simultaneous failure in a subset \(S\) of \(s\) coordinates has probability \((1-X_S-Y_S)_+^d\), by translating and scaling the simplex, where \(X_S=\sum_{i\in S}X_i\). For \(1\le s\le d\), \(X_S,Y_S\) are independent beta variables with parameters \(s,d+1-s\), by slicing the simplex. Expanding their densities and integrating on the triangle \(x+y\le1\) yields
\[
 H_s=\left(\frac{d!}{(s-1)!(d-s)!}\right)^2
 \sum_{a,b=0}^{d-s}(-1)^{a+b}
 \binom{d-s}{a}\binom{d-s}{b}
 \frac{(s+a-1)!(s+b-1)!\,d!}{(2s+a+b+d)!}.
\]
All coordinates cannot fail together. Inclusion-exclusion gives
\(g=1+\sum_{s=1}^d(-1)^s\binom{d+1}s H_s\).

The companion script **three_check.py** evaluates these fractions and draws 800,000 independent triples per section with NumPy seed 400414. The last column is the direct sum comparison frequency.

| Section | Exact \(p\) | Exact \(q\) | Exact \(g=q/p\) | Sample \(p\) | Sample \(q\) | Sample sum |
|---|---:|---:|---:|---:|---:|---:|
| Ball | 1/8 | 17/420 | 34/105 | 0.125305 | 0.040548 | 0.323371 |
| Cube | 1/8 | 1/27 | 8/27 | 0.125128 | 0.036830 | 0.296513 |
| Simplex | 1/8 | 5/168 | 5/21 | 0.125316 | 0.029756 | 0.238640 |

For \(m\) independent triples in a given section, Hoeffding's inequality and a union bound give simultaneous errors at most \(\sqrt{\log(6/\delta)/(2m)}\) on these three frequencies with probability at least \(1-\delta\). This statement applies directly to the ideal section experiment. Layer selection and dependence from using one observed order call for separate analysis. Finite data can detect a separation or constrain a deficit, and cannot establish exact equality against all alternatives.

## Sources and scope

1. Michael Christ, [Subsets of Euclidean Space with Nearly Maximal Gowers Norms](https://arxiv.org/abs/1512.03355), equation (1.4), Theorem 1.1 and qualitative stability in Theorem 1.3.
2. Michael Christ, [A sharpened Riesz–Sobolev inequality](https://arxiv.org/abs/1706.02007), Theorems 3 and 4 on truncated convolutions.

The application here is the reduction of section comparisons to these established rearrangement results. The statement is conditional on a convex cone model and uniform sampling. It does not force nature to choose a Lorentz cone or identify physical passage with computation.
