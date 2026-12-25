# Factorial high-dimensional slowdown for a finite-memory convex-hull-avoiding walk

**Reviewed companion, December 25, 2026.** Two independent mathematical cold reviews (director and Geometry recovery) passed the exact predecessor (SHA256 08afd18339edc1acbc407aafa7300495734ab449092c7c1f2f020d139b1d633a). This revision changes status and attribution only; no mathematical edits. These are internal reviews, not external peer review. This concerns the source's informal dimension-uniform speed suggestion, not its formal memory-monotonicity conjecture. It uses the independently reviewed homogeneous increment chain characterization for both sphere and ball increments.

## 1. Statement and context

F. Comets, M. V. Menshikov and A. R. Wade, *Random walks avoiding their convex hull with a finite memory*, EJP24 (2019), article62, DOI [10.1214/19-EJP322](https://doi.org/10.1214/19-EJP322), [arXiv:1902.09812v2](https://arxiv.org/abs/1902.09812), §1 p.3, informally suggest a positive speed bound uniform over all dimensions \(d\) and memories \(k\ge d-1\). If read literally across changing dimensions this cannot hold even by the elementary one-step radial expectation bound \(O(d^{-1/2})\). We determine the much smaller logarithmic scale of the speed when memory is minimal, \(k=d-1\).

For the sphere or ball version of the finite-memory walk, denote its positive deterministic limiting speed by \(v_{d,k}^{(\mu)}\), where \(\mu=\mu_d\) is uniform sphere or ball measure in dimension \(d\). The previous reviewed proof establishes this speed for every fixed \(d\ge2,k\ge d-1\), including the source's sphere problem.

**Theorem.** There is an absolute constant \(C>0\) such that for both measures, all \(d\ge2\),
\[
 \frac{e^{-Cd}}{(d-1)!}\ \le\ v_{d,d-1}^{(\mu)}
 \ \le\ \frac{\mathbb E_{\mu}|U\cdot e|}{(d-1)!}, \tag{1}
\]
where \(e\) is any fixed unit vector. In sphere measure
\[
 \mathbb E_{\mu}|U\cdot e|=\frac{\Gamma(d/2)}{\sqrt\pi\,\Gamma((d+1)/2)}
 \sim\sqrt{\frac2{\pi d}},
\]
and in ball measure multiply by \(d/(d+1)\). In particular in either model
\[
 \log v_{d,d-1}^{(\mu)}=-d\log d+O(d),\qquad
 \lim_{d\to\infty}\frac{\log v_{d,d-1}^{(\mu)}}{d\log d}=-1. \tag{2}
\]
This is a sharp leading logarithmic scale, not an exact multiplicative equivalent. The bound does not address speed monotonicity in \(k\), the \(k=\infty\) process, or a positive lower bound uniform only over \(k\) for one fixed dimension. The source's informal sentence may have intended that latter scope; we do not interpret the literal all-\(d\) refutation as settling its numbered Conjectures 1.3 or 1.4.

## 2. Homogeneous representation and nonnegative radial drift

Fix \(d\ge2\), \(k=d-1\), a unit \(e\), and write the reverse-chronological shape \(z=(u_1,\ldots,u_k)\). The homogeneous chain of the companion proof has forbidden cone
\[
 K(z)=\operatorname{pos}(-e,-u_1,-(u_1+u_2),\ldots,-(u_1+\cdots+u_k)),
\]
where \(\operatorname{pos}\) denotes the nonnegative linear span. A state is proper if this cone is not all of \(\mathbb R^d\). The kernel chooses the next increment with the reference probability \(\mu\) conditioned outside \(K(z)\), appending it to the recent history. As proved previously, proper states are invariant, the admissible reference mass is at least \(1/2\), and the chain has a unique stationary law \(\pi_e\), with stationary mean increment \(v e\) and \(v=v_{d,k}^{(\mu)}\). Every conditional increment density relative to \(\mu\) is at most 2 and at least 1 on admissible increments, so the stationary \(k\)-increment history law is dominated by \(2^k\mu^{\otimes k}\) (start from stationarity and take \(k\) fresh transitions).

The conditional radial drift is
\[
 b(z)=\frac{-\int_{K(z)} (u\cdot e)\,\mu(du)}{1-\mu(K(z))}. \tag{3}
\]
The reference law has mean zero. This drift is nonnegative on every proper state: since \(K(z)\) contains \(-e\), if \(u\notin K(z)\) has \(u\cdot e<0\), its reflection across \(e^\perp\) cannot belong to \(K(z)\), or nonnegative addition of \(-e\) would imply \(u\in K(z)\). The positive and negative paired radial integrals cancel, leaving nonnegative outward contributions. In particular \(v=E_{\pi_e} b(z)\); also, if the entire cone lies in the backward half-space,
\[
 b(z)\ge \int_{-K(z)} (u\cdot e)\,\mu(du). \tag{4}
\]
This uses central symmetry of the reference law and \(1-\mu(K)\le1\).

## 3. Exact reference angular calculation and upper bound

Let \(U_1,\ldots,U_k,V\) be independent with law \(\mu\), with \(k=d-1\), and fixed \(e\). Almost surely \(e,U_1,\ldots,U_k\) form a basis. Write
\[
 V=a_0 e+\sum_{i=1}^k a_i U_i.
\]
The coefficient-zero and equal-magnitude events have probability zero, since conditionally on a nonsingular basis each is contained in a finite union of proper hyperplanes and the query \(V\) has a continuous uniform spherical direction. The same conclusion holds for ball measure. Membership in
\[
 P=\operatorname{pos}(e,U_1,U_1+U_2,\ldots,U_1+\cdots+U_k)
\]
is equivalent to \(a_0\ge0\) and \(a_1\ge a_2\ge\cdots\ge a_k\ge0\), by subtracting successive coefficients in the cumulative basis.

The joint reference distribution is invariant under independent sign flips of \(U_i\), permutations of the \(U_i\), and simultaneous reflection of \((U_1,\ldots,U_k,V)\) across \(e^\perp\). Sign-flipping \(U_i\) flips \(a_i\) only; permutation permutes \(a_i\) only; the simultaneous reflection flips \(a_0\) only since the fixed basis vector \(e\) is not itself changed. All these transformations preserve \(|V\cdot e|\). Off null hyperplanes they act transitively on the \(2^{k+1}k!\) disjoint possibilities of coefficient signs and relative order of absolute magnitudes of \(a_1,\ldots,a_k\). Therefore for any bounded nonnegative test function \(f\)
\[
 E[f(|V\cdot e|)1_{\{V\in P\}}]
   =\frac{E f(|V\cdot e|)}{2^{k+1}k!}. \tag{5}
\]
This is the usual signed-permutation chamber counting principle, applied to a random basis with one fixed column. The analogous equality for \(-P\) follows by query reflection \(V\mapsto -V\).

By (3), since the proper-state admissible mass is at least one half,
\[
 v\le 2 E_{\pi_e}\int_{K(z)}|u\cdot e|\,\mu(du)
 \le 2^{k+1}\,E_{\mu^{\otimes(k+1)}}[
            |V\cdot e|1_{\{V\in -P\}}]
 =\frac{E_\mu|V\cdot e|}{k!}.
\]
Here stationarity and reference law domination were justified in §2; (5) is a calculation under the independent reference distribution only. This proves the sharp logarithmic-scale upper bound in (1). The gamma function formula follows by the beta integral for a coordinate of a uniform sphere vector, and ball measure has independent radius with mean \(d/(d+1)\).

## 4. A matching logarithmic lower bound on a positive-history cone

Write \(\mu_+\) for \(\mu\) conditioned on \(u\cdot e>0\). We prove the dimension-uniform estimate
\[
 \mathbb E_{\mu_+^{\otimes k}}\int_{P}(v\cdot e)\,\mu(dv)
       \ \ge\ \frac{e^{-C_0 d}}{k!}. \tag{6}
\]
The cone \(P\) is built from these \(k\) independent positively oriented increments as in §3; it lies in the positive half-space. We give all probability estimates using absolute constants, with \(k=d-1\).

Identify coordinates \((z,w)\in\mathbb R\times\mathbb R^k\) along \(e,e^\perp\). Take independent pairs \(X_i=(|Z_i|,W_i)\), with \(Z_i\) iid standard normals, \(W_i\) iid standard \(k\)-dimensional normal vectors independent of the \(Z_i\). Let \(X=(Z,W)\) be a further independent standard normal vector in \(\mathbb R^d\). Write
\[
 U_i=R_i X_i/|X_i|,\qquad V=R X/|X|.
\]
Here \(R_i=R=1\) in the sphere model; otherwise these radii are independent of everything else with density \(d r^{d-1}\) on \((0,1)\). Thus \(U_i\sim\mu_+\) independently, \(V\sim\mu\) independently. For the ball case restrict to \(R_i,R\ge1/2\), a symmetric independent event of probability \((1-2^{-d})^{d}\ge e^{-C_1d}\), with no effect on the following Gaussian estimates.

There are unique coefficients \(B_i\) solving \(W=\sum_{i=1}^k B_i W_i\) almost surely. Their joint law is
\[
 (B_i)_{i\le k}\overset d=(-G_i/G_0)_{i\le k},
 \tag{7}
\]
where \(G_0,G_1,\ldots,G_k\) are iid standard normals: the \(k\times (k+1)\) matrix \([W_1,\ldots,W_k,W]\) of iid standard Gaussian entries has rank \(k\) a.s. and a right null-line invariant under every orthogonal transformation of \(\mathbb R^{k+1}\). This line is uniform (the unique invariant law), hence represented by the line through independent standard Gaussian coordinates. The ratio sign in (7) follows from the null relation, and the denominator is nonzero a.s. In particular the \(k\) signs of \(B_i\) are iid equiprobable and independent of all their absolute ratios (condition on the denominator's sign and magnitudes), and the independent \(Z_i\) retain their own laws. We do not assume the ratios are independent of the query vector \(W\) itself.

Under the ratio representation (7), the sufficient event
\[
 B_i>0\ (1\le i\le k),\qquad
 |G_0|\ge\sqrt d,\qquad \sum_{i=1}^k |G_i|\,|Z_i|\le 2d
\]
has probability at least \(2^{-k}\,\frac12\,P(|G_0|\ge\sqrt d)\). Indeed the numerator/denominator magnitudes are independent, their signs have the factor \(2^{-k}\), and by Markov the nonnegative sum has mean at most \(k\) and exceeds \(2d\) with probability at most \(1/2\). The auxiliary event implies \(\sum_i B_i|Z_i|\le 2\sqrt d\) for positive \(B_i\). The latter implication is an event in the actual Gaussian coefficients and \(Z_i\); by equality of laws we have proved its probability lower bound without needing a coupling of the auxiliary denominator to the actual vector \(W\). The elementary normal tail lower bound \(P(|G_0|\ge\sqrt d)\ge e^{-C_2d}\) follows by integrating its density over an interval of length one beginning at \(\sqrt d\). The independent query axial component \(Z\) can now be restricted to \(Z\ge3\sqrt d\), costing another factor at least \(e^{-C_3d}\). We have obtained
\[
 \mathbb P\{B_i>0\ \forall i,\ \sum_i B_i |Z_i|\le2\sqrt d,\
                           Z\ge3\sqrt d\}
 \ge e^{-C_4 d}. \tag{8}
\]
No order restriction on the coefficients has yet been made.

Augment (8) by \(|W|\le C_5\sqrt d\), with a fixed sufficiently large \(C_5\). The unconditioned \(W\) is standard \(k\)-dimensional normal, and a chi-square Chernoff bound gives \(P(|W|>C_5\sqrt d)\le \exp(-C_5^2d/4+(k/2)\log 2)\). Choose \(C_5\) to make this at most \(\frac12 e^{-C_4d}\) for all \(d\ge2\). Subtract this unconditional failure probability in (8); no independence of \(W\) and the ratios needed. Incorporate the independent radius event in the ball case, changing only the absolute constant. We now have an event of probability at least \(e^{-C_6d}\) on which the following all hold:
* \(B_i>0\), and \(a=Z-\sum_i B_i |Z_i|\ge\sqrt d>0\);
* \(V\cdot e=R Z/\sqrt{Z^2+|W|^2}\) is bounded below by an absolute positive constant, since \(R\ge1/2,\ Z\ge3\sqrt d,\ |W|\le C_5\sqrt d\);
* the vector \(X\) satisfies \(X=a e+\sum_i c_i U_i\) where \(c_i=B_i |X_i|/R_i>0\).

The entire event so far is invariant under permutations of the \(k\) columns \(X_i,R_i\) together with their corresponding \(B_i\). The positive coefficients \(c_i\) permute accordingly. Ties have probability zero: condition on nonsingular basis \(e,U_1,\ldots,U_k\); for the independent normally distributed query \(X\) equal coefficients define proper hyperplanes. Exactly one of the \(k!\) strict coefficient orders is the decreasing order. By permutation invariance, imposing \(c_1>\cdots>c_k>0\) loses exactly the factor \(1/k!\) and preserves the previously imposed lower bounds. With \(a\ge0\), this coefficient order is exactly membership of \(X\), hence \(V\), in the cone \(P\) generated by \(e\) and the cumulative sums of the \(U_i\). On this event \(V\cdot e\ge c_0>0\); the positive-history cone always has nonnegative radial component. Therefore
\[
 E[(V\cdot e)1_{\{V\in P\}}]\ge c_0 e^{-C_6d}/k!,
\]
which proves (6) after enlarging the absolute constant.

## 5. Entering the positive-history region and the lower speed bound

The stationary chain can reach a shape with entirely positive recent \(e\)-increments by a uniformly controlled \(k\)-step event. From any proper state choose a supporting unit normal \(h\) with \(h\cdot y\le0\) for every \(y\in K(z)\). Since \(-e\in K(z)\), \(h\cdot e\ge0\). The reference probability of the intersection of positive \(h\) and positive \(e\) hemispheres is at least \(1/4\), because the angle between \(h,e\) is at most \(\pi/2\); in the two-dimensional plane of their span rotational invariance gives precisely the angle fraction, with the parallel case giving \(1/2\). The ball has the same directional law. Force the next \(k\) increments into this fixed intersection. Each chosen increment has positive \(h\)-dot product and is admissible because all old cumulative relative-past generators remain behind the \(h\)-hyperplane after translation, and the fixed \(-e\) still has nonpositive \(h\)-dot product. By induction the same \(h\) works throughout the block; the corresponding conditional densities are at least 1 relative to \(\mu\). Hence this block event has conditional probability at least \(4^{-k}\) uniformly all starting states. After \(k\) steps all retained increments have positive \(e\)-projection.

From that state, force a second block of \(k\) increments to each have positive \(e\)-projection. They are all admissible because the entire old cone is then backward; this condition remains invariant on a positive-\(e\) path. Moreover the conditional law of the second block, restricted to the all-positive event, has density at least one relative to the \(\mu\)-product law restricted to those hemispheres. Equivalently for any nonnegative measurable function of that second history, its expected value on the block event is at least \(2^{-k}\) times its expectation for iid \(\mu_+\) increments. This follows by multiplying the sequential conditional densities on the admissible product set, not by assuming the actual increments are independent. At the end the negative of the forbidden cone is the \(P\) of the second block (reverse chronological order, which does not affect the iid reference law). The backward-cone radial drift inequality (4) therefore applies.

Start the homogeneous chain at its stationary law. Stationarity makes the expected conditional radial drift after the two blocks equal to \(v\); every other path also has nonnegative drift by (3). Restricting to the first favorable block, then applying the second-block dominated reference calculation (6), yields
\[
 v\ge 4^{-k}2^{-k}\frac{e^{-C_0d}}{k!}
    \ge \frac{e^{-Cd}}{(d-1)!}.
\]
All constants are uniform across \(d\) and the two reference measures. Together with the upper bound in §3 and Stirling's formula this proves (1)–(2).

## 6. Priority and scope

The speed representation and nonnegative radial reflection are credited to CMW's original homogeneous comparator ideas (Proposition 2.3 and Lemmas 2.4–2.5, including their radial reflection and two-block arguments) and the independently reviewed sphere/ball proof. Signed-permutation chamber angle counting is classical, and Gaussian null-line invariance is standard; e.g. the type-B Weyl chamber given by nonnegative decreasing coordinates is well known in conic integral geometry, including Kabluchko et al.'s random-walk cone work. The contribution here is applying those ingredients to the minimal-memory finite-memory stationary chain, obtaining both a factorial upper and a matching logarithmic-scale lower bound, not a new general angle formula. Indexed title/source and dimensional-speed searches found CMW's original paper and talks, no matching factorial slowdown theorem. Direct WRS exact 1902.09812 earlier returned zero; supplemental direct queries for finite-memory rancher walk high-dimensional factorial speed and convex-hull-avoiding walk minimal-memory speed also returned zero. The primary source and conventional indexed searches are separate checks. Priority remains provisional. No assertion about the full fixed-d memory monotonicity conjecture, the infinite-memory model or an exact speed equivalent beyond the two-sided logarithmic scale.
