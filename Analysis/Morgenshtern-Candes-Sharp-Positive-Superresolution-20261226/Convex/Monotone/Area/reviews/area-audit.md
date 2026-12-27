# Independent audit of the metric area criterion and sharp subdifferential bounds

26 December 2026. Statement-level check, literature comparison, and a proposed extension. No repository edits.

## Verdict

The statement is correct for a **nonempty** compact coordinatewise lower set. Otherwise the empty set at a minimizer is an immediate counterexample. The positive-area equality case holds on every complete metric space. For originality, the entire metric implication follows from Turinici's weighted variational principle with one preliminary strict descent. The geometric converse, general sharp product-norm estimates, and especially a finite-order analogue deserve separate evaluation. I located no exact match for these conclusions, subject to literature limitations below.

I wrote a separate manuscript fragment named area-stairs.tex giving **sharp bounds at each finite Fitzpatrick order** for maximally monotone operators of type (NI). The usual Haraux estimate and the full area estimate are the first and limiting cases. A finite-order equality criterion distinguishes reflexive from nonreflexive spaces, even for scalar convex Lipschitz functions composed with one functional. This draft passed my own checks and two TeX runs in isolation, and needs independent review.

## Direct metric proof

Write \(R=\max\{r:(r,0)\in D\}\), \(b(r)=\max\{s:(r,s)\in D\}\) on \([0,R]\), extended by zero to the right. This is bounded nonincreasing upper semicontinuous and left continuous at positive arguments. Put \(B(r)=\int_0^r b(t)\,dt\), so \(B(R)=|D|\). Let \(s(y)=\sup_{z\ne y}[u(y)-u(z)]_+/d(y,z)\) on the finite domain, taking the empty supremum as zero.

Start at \(y_0=x\), \(t_0=0\). If \(s(y_i)\le b(t_i)\), stop. Otherwise choose a strict descent
\[
 u(y_i)-u(y_{i+1})>b(t_i)d(y_i,y_{i+1}),
 \qquad t_{i+1}=t_i+d(y_i,y_{i+1}).
\]
Every such choice satisfies
\[
 u(y_{i+1})+B(t_{i+1})<u(y_i)+B(t_i)\le u(x)
\]
by monotonicity of b. In particular \(t_{i+1}<R\) since \(u(x)\le\inf u+B(R)\). Hence all admissible lengths are bounded. Take a strict descent of length exceeding half their supremum at each nonterminal step. If infinitely many are taken then \(t_i\uparrow t\le R\). Therefore \(y_i\) is Cauchy and has a limit y with \(u(y)+B(t)\le u(x)\), strictly if at least one step was taken. A fixed z witnessing \(s(y)>b(t)\) would, by upper semicontinuity of b and lower semicontinuity of u, witness the same strict descent for \(y_i\) for all large i. This contradicts convergence of the selected lengths to zero. Thus \(s(y)\le b(t)\). The identical conclusions hold at a finite stop. Now \(d(x,y)\le t\) gives both requirements.

This covers jumps, a vertical spike at zero, and a final horizontal segment where b vanishes. If the area is zero then the gap is zero, the starting point minimizes u, and \((0,0)\in D\) suffices.

## Precisely how much follows from earlier weighted principles

I read M. Turinici, [Almost Metric Versions of Zhong's Variational Principle](https://arxiv.org/abs/1005.1403), v2, §3, Theorem 5, formulas (3.2)–(3.4). For a positive nonincreasing weight \(b\) of infinite integral and \(\Gamma(w)=d(x,w)\), from z it gives a point y with
\[
 B(\Gamma(z)+d(z,y))-B(\Gamma(z))\le u(z)-u(y),
 \qquad b(\Gamma(y))d(y,w)>u(y)-u(w)\quad(w\ne y).
\]
All assumptions hold on an ordinary complete metric space for proper lsc bounded-below u, with this normal weight. No continuity assumption on b appears in (a05)–(a06).

If x qualifies, use it. Otherwise take any strict descent z with \(u(x)-u(z)>b(0)d(x,z)\). Put \(r=d(x,z)\), so that \(u(z)-\inf u+B(r)<B(R)\). Choose \(r'>r\) with \(u(z)-\inf u+B(r)<B(r')\) and \(b(r')>0\), possible by continuity of B and monotonicity of b. Extend b constantly from \(r'\) on. This gives a normal weight in Turinici's sense. His first inequality forces \(r+d(z,y)<r'\). Hence both conclusions use the original profile and the triangle inequality gives the required bound, with strict energy decrease. It also gives strict pointwise comparison with all competitors at the resulting y. The supremum of the ratios need not be strictly smaller than the bound.

I also read Turinici, [Zhong's variational principle is equivalent with Ekeland's](https://www.math.ubbcluj.ro/~nodeacj/download.php?f=051turinici.pdf), Fixed Point Theory **6** (2005), 133–138, Theorem 2, (308)–(315). Its localization inequality also suffices after the strict step. With \(\varepsilon=\lambda\) put \(\psi(w)=B^{-1}(B(\Gamma(w))+u(w)-\inf u)-\Gamma(w)\). Then \(d(z,y)\le\psi(z)-\psi(y)\) implies \(\Gamma(y)+\psi(y)\le\Gamma(z)+\psi(z)\), so \(B(\Gamma(y))+u(y)\le B(\Gamma(z))+u(z)\).

C.-K. Zhong's original 1997 principle, [DOI](https://doi.org/10.1016/S0362-546X(96)00180-0), is stated in Turinici 2011, Theorem 2. It gives weighted slope control and localization for normal weights. Turinici explains after Theorem 5 the stronger integral decrease supplied by his formulation. I could verify Zhong's statement through this source, without obtaining the original full text. The historically earlier related work of Ray–Walker and Park–Bae is cited by Turinici.

## Sharpness and Banach-space applications

For \(\delta>|D|\) there exists a convex differentiable bounded-below u on the real line at \(x=0\) with gap \(\delta\) for which no graph point qualifies. Extend b constantly left of zero and by zero after R. For small \(\eta>0\) take
\[
 h(t)=\eta^{-1}\int_{t-\eta}^t b(s)\,ds+
       \eta\min\{1,(R+1-t)_+\}.
\]
This continuous nonnegative nonincreasing profile exceeds b on \([0,R]\), including all jumps. Its integral on the positive axis tends to \(|D|\). Rescale it upwards to have integral \(\delta\) and set \(u(y)=-\int_0^y h(t)\,dt\). Then the descending slope is \(h(y)\) and all points miss the tested set in absolute coordinates. Thus area is the exact threshold uniformly over all spaces, even without demanding energy decrease.

For a proper closed convex \(f:X\to(-\infty,\infty]\) on a real Banach space and finite gap \(f(x)+f^*(p)-\langle x,p\rangle\), apply the metric result to \(u=f-p\). A slope bound \(s(y)\le b(\|x-y\|)\) means y minimizes \(u(\cdot)+b(\|x-y\|)\|\cdot-y\|\). The continuous convex sum rule gives \(q\in\partial f(y)\) with \(\|q-p\|\le b(\|x-y\|)\), including zero slope. For nonconvex functions the metric statement works as stated. Its combination with a Fréchet subgradient can fail. For \(u(t)=t^2-|t|\), \(x=0\), \(D=[0,1/4]\times[0,1]\), area equals the gap, but the energy inequality forces \(y=0\), where the Fréchet subdifferential is empty.

For any absolute norm N take its first-quadrant unit ball D. The sharp estimate on product-norm distance is
\[
 f(x)+f^*(p)-\langle x,p\rangle\ \ge |D|\,d_N((x,p),\operatorname{gra}\partial f)^2 .
\]
When the distance is positive and equality holds the graph distance is attained, even on nonreflexive spaces. For the sharp example \(u(y)=-\int_0^y b(t)\,dt\), the profile is concave and continuous on \([0,R]\), with the preceding extensions on the half-lines. Every derivative graph point on the interior has product norm one. The potential vertical segment at R still lies at distance one. For the weighted Euclidean norm the coefficient is \(\pi/4\) in every Banach space. The \(1/2\) estimate remains sharp for the smaller Haraux function.

If two such convex functions have the same effective domain and value differences in an interval of length \(\epsilon\), the area result in both directions gives Hausdorff distance \(\le\sqrt{\epsilon/|D|}\) between subdifferential graphs in every Banach space. At a point in the first graph use its exact subgradient p as a near-supporting slope of the second function. The scalar example and \(\max(u,0)\) realize equality.

## Higher-order result supplied separately

In area-stairs.tex, \(G_k=F_{T,k+1}-\langle\cdot,\cdot\rangle\) is the order-\(k+1\) Fitzpatrick gap, so \(G_1\) is the Haraux function. Put
\[
 S_k(D)=\max_{0=t_0\le\cdots\le t_k\le R}
           \sum_i(t_i-t_{i-1}) b(t_i).
\]
For all maximally monotone \(T\) of type (NI), missing D forces \(G_k\ge S_k(D)\). The constants are best for every D even on the line. The same extremizer for the absolute-norm area estimate attains all the finite-order constants simultaneously. The Euclidean constants increase from \(1/2\) to \(\pi/4\). For the sum norm they are \(k/(2(k+1))\) and for the maximum norm always 1. I include the first-order asymptotic for the deficit from area for absolute norms.

The proof picks a prescribed displacement in a resolvent chain by interpolating approximate resolvent lengths from weighted quasidensity. For fixed center c and p with finite Haraux gap, along residual-minimizing sequences at parameter \(\lambda\), the two displacement lengths approach unique numbers \(r_\lambda=\lambda s_\lambda\). Monotonicity gives \((r_\lambda-r_\mu)(s_\lambda-s_\mu)\le0\), hence continuity in \(\lambda\). A missed rectangle with width a and height b then allows a step of displacement at most a and pairing as close to \(ab\) from below as desired. This can be repeated because finite higher-order gap implies finite Haraux gap at the endpoint of every shorter chain. In reflexive spaces exact resolvents give strict inequality when D has positive area.

In the endpoint implication \(G_k\le S_k(D)\Rightarrow\) a graph point in D, all spaces work precisely when \(S_k(D)=S_{k-1}(D)\), equivalently when D agrees almost everywhere with a union of at most \(k-1\) anchored rectangles. An extra step allows a strict gain near the first rectangle by weak-star compactness. If \(S_k>S_{k-1}\), this endpoint property already for continuous convex Lipschitz functions bounded below is equivalent to reflexivity. For a non-norm-attaining functional use a scalar profile increased at all expendable radii without increasing the best k-step lower sum. The construction in the TeX file handles jumps and axes. This is the part most deserving a separate adversarial review.

The file uses bibliography keys bsw and yang only. Include James's norm-attainment characterization and the classical reflexive surjectivity theorem, e.g. Combettes–Mayrand Theorem 3.6(i), if more citation detail is wanted. A local two-run pdflatex check of the standalone wrapper succeeds without undefined labels.

## Equality rigidity for strict profiles

Here is a further check specific to equality in the Fenchel–Young estimate. Normalize the product distance to one. Suppose the absolute unit ball has continuous strictly decreasing height b on \([0,R]\) with \(b(R)=0\), for instance the Euclidean disk. Put \(u=f-p\) and assume \(u(x)-\inf u=\int_0^R b\). The minimum value profile
\[
 m(t)=\inf_{\|x-y\|\le t} u(y)
\]
is forced to be \(m(t)=u(x)-B(t)\) for all t. Indeed m is finite, nonincreasing and convex by approximate minimizers and interpolation, right continuous at zero by lower semicontinuity of u there, and tends to \(\inf u\). For \(0<t<R\), take \(-s\in\partial m(t)\). Then \(u+s\|\cdot-x\|\) is bounded below by \(m(t)+st\), approached by approximate minimizers in the t-ball. Ekeland at such a point, with value error \(\epsilon^2\) and radius \(\epsilon\), gives z with \(\|z-x\|\le t+\epsilon\) and global slope of u at most \(s+\epsilon\). The convex sum rule gives a subgradient of this size. By graph distance one, \(s+\epsilon\ge b(t+\epsilon)\). Letting \(\epsilon\) decrease gives \(s\ge b(t)\). Integration and equality of total drop force the asserted formula.

In a reflexive space the infima defining m are attained for all t. In a strictly convex reflexive space the minimizer \(y_t\) is unique for \(0<t<R\), because any two distinct ones have midpoint strictly inside the t-ball and m decreases strictly. It has distance exactly t from x. The same supporting-line calculation with \(s=b(t)\) gives \(q_t\in\partial u(y_t)\) with \(\|q_t\|=b(t)\) and \(\langle x-y_t,q_t\rangle=t b(t)\).

These minimizers form one straight segment. At \(y_t\), the translated graph avoids the interior of the lower region with height \(b(t+a)\) at radius a by the triangle inequality. The remaining gap is exactly the area of that region. The preceding proof applied at \(y_t\) shows that the minimum on its ball of radius \(a<R-t\) is \(m(t+a)\). Its minimizer belongs to the \((t+a)\)-ball about x and hence equals \(y_{t+a}\). Thus \(\|y_{t+a}-y_t\|=a\), and strict convexity gives \(y_t=x+t v\) for a fixed unit v. In Hilbert space the graph contains
\[
                  (x+t v,\ p-b(t)v),\qquad 0\le t\le R
\]
by the equality in the pairing and closedness. In particular equality at positive distance for the Euclidean product is impossible if f is \(C^{1,1}\) near the terminal point \(x+Rv\), since \(b(t)=\sqrt{1-t^2}\) is not Lipschitz there. The sharp inequality remains valid.

## Primary sources and limits of the search

I queried arXiv, Crossref, OpenAlex including citation sets, and zbMATH metadata. Search terms included variations of Zhong, Turinici, Deville, Simons, Ekeland, Brøndsted–Rockafellar, graph distance, subdifferential approximation, Fenchel–Young, Haraux, higher-order Fitzpatrick functions, sharpness and weighted principles. The following are the closest sources I could check.

* Brøndsted–Rockafellar, [On the subdifferentiability of convex functions](https://doi.org/10.1090/S0002-9939-1965-0178103-8) (1965), pp. 608–609, gives the area rule for a rectangle. I verified the statement via Simons–Wang [arXiv:1412.4386](https://arxiv.org/abs/1412.4386), Fact 4.1. In the following application, those authors explicitly use the rectangular consequence \(\|(\Delta x,\Delta p)\|_2^2\le 2\epsilon\). The sharper disk coefficient does not follow by picking a better single rectangle.
* S. Simons, [Maximal monotone multifunctions of Brøndsted–Rockafellar type](https://doi.org/10.1023/A:1008779514159) (1999), concerns the operator approximation property. Simons [Faces of quasidensity](https://arxiv.org/abs/2407.00479), v7, Theorem 11.1, is a modern source on the type (NI) and quasidensity equivalence. For absence of a rectangle the first-order implication with strict comparison is the standard (BR) property. At higher orders the proof in area-stairs.tex uses weighted quasidensity. It does not assume existence of an exact duality-map resolvent on an arbitrary Banach space.
* R. Deville, [Stability of subdifferentials of nonconvex functions in Banach spaces](https://doi.org/10.1007/BF01027098) (1994), Set-Valued Analysis **2**, 141–157, is a relevant older reference on perturbations. Its full text was unavailable to this search. I found metadata and later references in convergence and Hamilton–Jacobi work. I cannot rule out overlapping quantitative estimates there. Smooth variational principles of Deville, Godefroy and Zizler concern perturbing functions to produce minimizers. They do not supply the proof above.
* Correa–Hantoute–Pérez-Aros [DOI](https://doi.org/10.1007/s10107-017-1110-2) extends the Brøndsted–Rockafellar–Borwein theorem to epi-pointed functions on locally convex spaces, per the zbMATH review. Amahroq–Oussarhan [DOI](https://doi.org/10.1016/j.jmaa.2023.127810) addresses paraconvexity and generalized approximate subdifferentials, per metadata. I could not retrieve those full texts. Lassonde [arXiv:1306.5466](https://arxiv.org/abs/1306.5466) treats prox-bounded functions with a subdifferential approximation property.
* Carlier [SIAM J. Optim. 2023](https://doi.org/10.1137/22M150839X), Lemma 1.1 and Theorem 4.1, gives the Hilbert resolvent estimate and constructive rectangle result, as stated in later works. H. H. Bauschke, S. Singh and X. Wang, [On Carlier's inequality](https://arxiv.org/abs/2206.14872), J. Convex Anal. **30** (2023), 499–514, §7, (84), Theorem 7.3 and Corollary 7.4, give the higher-order chain convention, a Hilbert resolvent-chain bound, and an infinite series bound. This is the nearest precursor to the finite-order proof. Their resolvents step in dual coordinates, with no sharp optimization over prescribed distance regions in that paper. Yao [arXiv:0905.4056](https://arxiv.org/abs/0905.4056), Theorem 3.10, gives explicit higher-order formulas for symmetric linear relations.
* Burachik–Martínez-Legaz [arXiv:2507.02285](https://arxiv.org/abs/2507.02285) extend Carlier to reflexive Banach settings. Combettes–Mayrand, [Lower Bounds on the Haraux Function](https://arxiv.org/abs/2508.15735), v4, Theorems 3.6 and 4.4 and Remark 3.7, give the weighted \(1/2\) squared graph-distance estimate in reflexive spaces for the Haraux function and consequently for the Fenchel–Young gap. The identity-operator equality is for Haraux. §8 asks about lower bounds for type (NI) in nonreflexive spaces. W. Yang, [Sharp Lower Bounds on the Haraux Function Beyond Reflexivity](https://arxiv.org/abs/2608.13139), v3, Lemma 3.1, Corollary 3.1, Theorem 3.1 and Corollary 4.2, answers the Haraux bound in that setting. Its (51) again gives \(1/2\) for the Fenchel–Young gap by passing through Haraux. It contains neither the \(\pi/4\) graph-distance estimate for Fenchel–Young nor the higher-order staircase rule.
* Domínguez Corella–Villegas-Acuña [arXiv:2606.00283](https://arxiv.org/abs/2606.00283), Theorems 1.1 and 1.7, derive constructive geodesic versions with rectangular tolerances. Domínguez Corella [arXiv:2608.01262](https://arxiv.org/abs/2608.01262), Theorems 2.3 and 2.8, treats the analogous rectangular estimates via upper gradients and metric flows. The latter requires a trajectory from the prescribed initial point, potentially on an incomplete space. §2.4.3 explains why a strict supremum bound can fail when an energy inequality is required. Aubin-Frankowski–de Castro [arXiv:2609.17629](https://arxiv.org/abs/2609.17629) use constructive Brøndsted–Rockafellar in inverse problems, with a separate mirror-prox refinement.

The distinction for priority is important. Turinici subsumes the upper metric estimate after a short localization. The recent sharp Haraux lower bounds are at the first Fitzpatrick order. They do not settle the sharp constant for the larger Fenchel–Young gap. The finite-order manuscript takes the same quasidensity input as Yang and the higher chain formula of Bauschke–Singh–Wang. Its proposed contributions are geometric optimization at every order, sharp simultaneous scalar examples and the endpoint/reflexivity criterion. Worldwide priority remains unverified.
