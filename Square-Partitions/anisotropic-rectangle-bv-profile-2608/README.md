# Relative anisotropic profile and equality in a rectangle (2608)

Let \(Q=(0,a)\times(0,b)\), \(a,b>0\). Let \(W\) be a compact convex body with nonempty interior invariant under both coordinate reflections, and put \(H=h_W\), \(\alpha=H(e_1)\), \(\beta=H(e_2)\), \(M=|W|\), \(m=\min(\beta a,\alpha b)\), and \(\delta_* =m^2/M\). For any finite-perimeter set \(E\) in \(Q\), use
\[
 P_H(E;Q)=\int_{\partial^* E\cap Q} H(\nu_E)\,d\mathcal H^1,\qquad
 \delta=\min(|E|,ab-|E|).
\]
Here area means two-dimensional Lebesgue measure, the competitor is its equivalence class modulo Lebesgue-null sets, and \(\partial^*E\) is the reduced boundary of that class. One may choose its density-one representative inside \(Q\); no assertion fixes arbitrary boundary or wall values of other representatives. No wall-chain or finite-incidence hypothesis is made.

**Profile and equality.** For each prescribed area \(A=|E|\),
\[
 \min P_H(E;Q)=\min\big(m,\sqrt{M\delta}\big).
\]
At \(A=0,ab\) the unique measure classes are null and full. For \(0<A<ab\), every equality statement below is in measure, up to null sets. Define the maximal zero-cost graph slopes
\[
 \lambda_v=\max\{r\ge0:H(r,1)=\beta\},\qquad
 \lambda_h=\max\{r\ge0:H(1,r)=\alpha\}.
\]
The subscript \(v\) denotes *vertical fibers*, which yield a graph with a horizontal base, not a vertical cut.

* If \(0<\delta<\delta_*\), the minimizers are exactly the quarters of a dilated \(W\) at the four corners, with the small part or its complement chosen to have area \(A\).
* If \(\delta>\delta_*\), the minimizers are exactly the following weighted-cheaper graph strips. If \(\beta a=m\), take \(0<y<f(x)\) or \(b-f(x)<y<b\), where \(f:[0,a]\to[0,b]\) is \(\lambda_v\)-Lipschitz, \(0<f(x)<b\) for \(0<x<a\), and \(\int_0^a f(x)\,dx=A\). If \(\alpha b=m\), also take the axis-exchanged family with slope \(\lambda_h\) and area \(A\). Thus both directions are allowed exactly for a weighted tie. Each included family is a full parameterization, not only an existence test.
* At \(\delta=\delta_*\), take the union of the corner family and the same cheaper graph-strip families. They can overlap. There are no additional cases. The graph heights may meet 0 or the full transverse height at endpoints only in the diamond equality case detailed below.

No smoothness or strict convexity is needed. If \(H\) is strictly convex as a norm, both \(\lambda\)'s are zero, so upper graph-strip interfaces are the usual straight segments. More generally zero slope range in one direction is sufficient to force only straight strips in that direction.

The planar Wulff theorem, including equality, applies to arbitrary convex \(W\): see [Figalli–Maggi–Pratelli, Eq. (1.4) and Theorem A.1](https://cvgmt.sns.it/document/456/). We use standard BV coordinate slicing for characteristic functions as in [Maggi, Chapter 18](https://www.cambridge.org/core/books/abs/sets-of-finite-perimeter-and-geometric-variational-problems/slicing-boundaries-of-sets-of-finite-perimeter/A44A73F4AE87AE2B3E6270C8B250F353), and spell out the choices and seams below. For comparison, [Della Pietra–Gavitone](https://arxiv.org/abs/1209.0917) study the anisotropic relative isoperimetric ratio and treat a crystalline square example (Example 4.4). The isotropic rectangle profile is recorded, for example, by [Lucia, Proposition 4.2(e) and its proof](https://ems.press/content/serial-article-files/16647?nt=1), and [Altshuler–Bruckstein, Theorems 2–3](https://arxiv.org/abs/1011.5920); see also [Brezis–Bruckstein](https://www.numdam.org/articles/10.5802/crmath.243/) for the Euclidean square. The recent anisotropic periodic comparison below applies directly to this profile. This note gives a short direct proof and explicit equality criteria for the rectangle; it does not claim priority or a new value relative to that literature. The signed chains of the separate 2607 work are a different class, and no results about signed chains are used here.

## Slicing and reflection

Put \(u=1_E\). The bodies contain \((\pm\alpha,0),(0,\pm\beta)\) by averaging reflected support points. Thus \(H(\nu)\ge\alpha|\nu_x|\), \(H(\nu)\ge\beta|\nu_y|\). For almost every \(x\in(0,a)\), write \(N_v(x)\) for the total variation of \(u(x,\cdot)\) in \((0,b)\); for almost every \(y\in(0,b)\) use \(N_h(y)\) for the analogous horizontal slice. A \(\{0,1\}\)-valued one-dimensional BV function is, up to null sets, piecewise constant and \(N\) is its nonnegative integer number of interior jumps. Applying directional slicing to each component of \(Du\) gives
\[
 P_H(E;Q)\ge\beta\int_0^a N_v(x)\,dx,
 \qquad
 P_H(E;Q)\ge\alpha\int_0^b N_h(y)\,dy. \tag{1}
\]
In particular if \(P_H(E;Q)<m\), the sets of constant vertical and constant horizontal slices have positive measure.

More generally suppose both families have positive measure. For almost every constant vertical slice its value is \(\sigma_v(x)\in\{0,1\}\), and similarly \(\sigma_h(y)\) for horizontal slices. Fubini on their positive-measure Cartesian product gives \(\sigma_v(x)=\sigma_h(y)\) almost everywhere on that product, so both values are a single common \(\sigma\) almost everywhere within the respective families.

We can choose one interior slice from each family so that both one-sided traces agree with that slice, as well as \(|Du|\) assigning no mass to the two chosen lines. To see the trace property directly, for almost every fixed \(y\), the horizontal BV function \(x\mapsto u(x,y)\) has left/right limits at every interior point (of its usual BV representative) and both limits agree with the function almost everywhere in \(x\). The one-sided traces can be represented as limits of one-sided averages along a sequence of lengths tending to zero, so the trace equalities are measurable statements. Fubini shows they hold for almost every fixed \(x\) and almost every \(y\). Interchange \(x,y\) for the other line. Each coordinate family contains at most countably many lines charged by the finite measure \(|Du|\); discard these as well. These full-measure exclusions still leave positive measure choices in the two constant families. Corner and crossing positions of the chosen lines affect no \(\mathcal H^1\)-integral.

Let \(F=E\) if \(\sigma=0\), \(F=Q\setminus E\) if \(\sigma=1\), so the \(F\)-trace on both chosen cuts is zero from either side. By evenness of \(H\), \(E\) and \(F\) have the same relative perimeter. Divide into the four open rectangular boxes \(Q_i\); put \(\mu_i=|F\cap Q_i|\). Reflect \(F\cap Q_i\) across the two outer walls that meet at that box's original rectangle corner, and extend the resulting four-copy set \(G_i\) by empty space. Matching reflection traces give no contribution on the reflecting seams, and the copied cuts have zero trace so the empty extension adds no interface there. For a detailed justification, use the one-dimensional integration-by-parts formula on coordinate fibers through each seam: the derivative in the seam-normal coordinate adds only the jump between the two one-sided traces, here zero, and the directional slicing formula then gives the two full distributional derivatives. Every unaffected fiber derivative is the copy dictated by the corresponding reflection. Edges where several seams meet are isolated corner points and do not change the slice formulas. For rectangle exterior walls, the one-sided limit along almost every perpendicular BV fiber exists, and reflection matches it to itself. Thus
\[
 |G_i|=4\mu_i,\qquad P_H(G_i;\mathbb R^2)=4P_H(F;Q_i).
\]
Here invariance of \(H\) under both reflections ensures identical perimeter cost on each copy. The original perimeters on the four open boxes sum to \(P_H(F;Q)\), since the cut lines were chosen uncharged. Wulff then gives the inequality whenever both constant families exist, regardless of the actual size of \(P_H(E;Q)\):
\[
 P_H(E;Q)\ge \sqrt M\sum_i\sqrt{\mu_i}
 \ge\sqrt{M\,|F|}\ge\sqrt{M\delta}. \tag{2}
\]

If \(P_H(E;Q)<m\), (2) proves the desired lower bound. Otherwise the lower bound is immediate. Attainment follows directly from the models. For \(\delta\le\delta_*\), scale \(W\) by \(r=2\sqrt{\delta/M}\) and take its quadrant at a corner. The axis diamond contained in \(W\) has area \(2\alpha\beta\), hence \(r\alpha\le a,r\beta\le b\) and \(\delta_*\le ab/2\). Strict inequality in size holds below the threshold. If at threshold either extent reaches an opposite wall, equality throughout the extent estimate forces \(M=2\alpha\beta\), so \(W\) is the diamond itself (any point outside the diamond would add a triangle of positive area by convexity); then the contact consists of a point, not a wall interval of positive length. The quadrant has area \(\delta\) and relative perimeter \(rP_H(W)/4=\sqrt{M\delta}\). For \(\delta\ge\delta_*\), a cheaper straight cut yields the appropriate strip and perimeter \(m\). Choose the complement if appropriate.

## Equality details

**When both constant slice families exist.** For equality in (2) at \(\sqrt{M\delta}\), necessarily \(|F|=\delta\), only one \(\mu_i\) is positive (strictness of \(\sqrt{x}+\sqrt{y}>\sqrt{x+y}\) for \(x,y>0\)), and \(G_i\) is a translate of a dilation of \(W\) by equality in Wulff. Its two reflection invariances place its centroid at the corresponding original corner, so its translate is fixed: the centroid of \(W\) is the origin. Thus \(F\) is exactly the quarter-Wulff shape in that box, up to null sets. Outside it \(F\) is null. This handles every minimizer strictly below \(m\), and the same argument applies at threshold if the two constant families are both available. It does not require \(H\) strict.

**When one constant family is absent.** For example, if almost every vertical slice is nonconstant, \(N_v(x)\ge1\) almost everywhere, and a minimizer of perimeter \(m\) must have
\[
 m=P_H(E;Q)=\beta a,\qquad
 N_v(x)=1\ \text{almost everywhere},\qquad
 H(\nu_E)=\beta|\nu_y|\ \ \mathcal H^1\text{-almost everywhere on }\partial^* E\cap Q. \tag{3}
\]
This is equality throughout (1) and \(\beta a\ge m\). The horizontal alternative exchanges axes. For \(\delta>\delta_*\) the two-family bound (2) would contradict perimeter \(m\), so some family is absent. At threshold a minimizer either falls in the already proved two-family corner case or in this case.

We now determine all sets in (3), including crystalline anisotropies. Because \(H\) is even separately in its coordinates, convex, and \(H(\nu)\ge\max(\alpha|\nu_x|,\beta|\nu_y|)\), the set \(\{r\in\mathbb R:H(r,1)=\beta\}\) is the closed interval \([-\lambda_v,\lambda_v]\), where \(0\le\lambda_v\le\beta/\alpha\). Put \(\lambda=\lambda_v\). Coercivity rules out \(\nu_y=0\) at a point of (3); normalizing by \(|\nu_y|\) gives \(|\nu_x|\le\lambda|\nu_y|\). Thus \(|D_xu|\le\lambda|D_yu|\) as measures in \(Q\). Moreover the \(x\)-marginal of \(|D_yu|\) is \(N_v(x)\,dx=dx\) by directional slicing.

As in the trace argument, choose a full-measure set of \(x\)'s for which the one-sided one-dimensional representatives along almost every horizontal line agree at \(x\) with the slice values. For two such positions \(x,x'\), variation of the corresponding horizontal \(u(\cdot,y)\) along the interval between them bounds the difference of endpoint values for almost every \(y\). Integrating in \(y\), slicing, and the marginal estimate give
\[
 \|u(x,\cdot)-u(x',\cdot)\|_{L^1(0,b)}
 \le |D_xu|([\min(x,x'),\max(x,x')]\times(0,b))
 \le \lambda |x-x'|.
\]
Endpoint masses vanish by the marginal estimate. The slice map extends continuously in \(L^1\) to \([0,a]\). In particular the moments \(f(x)=\int_0^b u(x,y)\,dy\) and \(g(x)=\int_0^b y\,u(x,y)\,dy\) have Lipschitz representatives with bounds \(\lambda,b\lambda\) respectively. Almost every original slice has exactly one interior jump and is therefore a bottom or a top interval of height \(f(x)\). Its moments obey either \(g=f^2/2\) (bottom) or \(g=bf-f^2/2\) (top).

The two orientations could meet only through empty or full height. We rule out such a height in the open interval using a sharp area comparison. Since \(H(\lambda,1)=\beta\) and \(W\) is reflection invariant,
\[
 W\subset\{(x,y): |x|\le\alpha,\ |y|+\lambda|x|\le\beta\},
 \qquad M\le4\alpha\beta-2\lambda\alpha^2 .
\]
This follows by integrating the available vertical length; it is nonnegative through \(\alpha\) because \(\lambda\alpha\le\beta\). Multiplying by \(\lambda\) gives
\[
 \lambda M\le4\lambda\alpha\beta-2\lambda^2\alpha^2
            =2\beta^2-2(\beta-\lambda\alpha)^2\le2\beta^2 .
\]
If \(f(x_0)=0\) at some interior \(x_0\), then \(f(x)\le\lambda|x-x_0|\) for all \(x\) by Lipschitz continuity. If \(\lambda>0\),
\[
 |E|\le \tfrac{\lambda}{2}\big(x_0^2+(a-x_0)^2\big)
       <\lambda a^2/2\le \beta^2 a^2/M=\delta_* .
\]
This contradicts \(\delta\ge\delta_*\). For \(f(x_0)=b\), apply the same estimate to \(b-f\) to bound the complementary area, also a contradiction. When \(\lambda=0\), \(f\) is constant and cannot be 0 or \(b\) since both phases have positive area. Thus \(0<f<b\) on \((0,a)\). The two moment equalities are disjoint closed conditions on that interval, because their difference is \(f(b-f)>0\). They cover a full-measure, hence dense, set of \(x\)'s and therefore cover the interval by continuity. Its connectedness forces one orientation throughout. This shows that \(E\) is exactly a top or bottom subgraph of the stated Lipschitz height, up to null sets.

At an endpoint the same area estimate is non-strict. If an extreme height is attained there, necessarily \(\delta=\delta_*\), \(\lambda M=2\beta^2\), and thus \(\lambda\alpha=\beta\) and \(W\) is the entire enclosing axis diamond. The smaller phase has height exactly the linear function saturating \(\lambda\) times the distance from that endpoint (possibly after taking the complement). Indeed that pointwise upper bound integrates to the smaller area at equality, so continuity makes equality hold everywhere. This is a corner quarter-diamond, explaining the possible overlap of the two families. No endpoint extreme is possible in the strictly upper phase.

Conversely, any permissible Lipschitz subgraph in the stated direction has relative perimeter \(\int_0^a H(-f'(x),1)\,dx=\beta a=m\) (the reflected top case has the same cost). This is the full interior graph; any endpoint on the rectangle wall has zero line measure. Therefore all listed subgraphs attain the optimal value. Exchange axes for the other weighted-cheaper direction. Strict convexity implies \(\lambda=0\): if \(r>0\) and \(H(r,1)=H(-r,1)=H(0,1)=\beta\), the two distinct normalized unit vectors have a midpoint on the unit sphere, contrary to strictness. If \(\lambda>0\), nonstraight optimal graph cuts in that direction exist for every admitted area in the strip/threshold regime: perturb the constant height \(A/a\) by a small nonconstant smooth mean-zero function with derivative bounded by \(\lambda\), keeping the whole height in \((0,b)\).

For example, on a square with \(H=\|\cdot\|_\infty\), \(W\) is the axis diamond, \(\beta=\alpha=1\), and the threshold is half the square's area. Its diagonal cut belongs to both the quarter-diamond and the Lipschitz graph families. At the same area there are nonstraight graph minimizers. In the strictly convex case, by contrast, any graph strip has constant height and only the separate corner branch can be curved at threshold.

The crystalline orientation and slope reduction incorporates an independent derivation by Residue, an AI research collaborator.


## Relation to the general periodic theorem

[Bonacini–Fiorini, arXiv:2609.06584v2, Theorems 4.6–4.7](https://arxiv.org/abs/2609.06584v2) prove the Wulff profile and classification on arbitrary two-dimensional flat lattice tori. Reflect \(E\) across both coordinate axes and view the four copies, identified along opposite sides of the doubled box, on \(\mathbb R^2/(2a\mathbb Z\times2b\mathbb Z)\). Matching reflected traces at all four seams (including the identified ones) give area \(4|E|\) and perimeter \(4P_H(E;Q)\). For this lattice the minimal band cost in their normalization is
\[
 (4ab)\inf_{\nu\in((2a)^{-1}\mathbb Z)\times((2b)^{-1}\mathbb Z)\setminus\{0\}} (H(\nu)+H(-\nu))
 =4\min(\alpha b,\beta a)=4m.
\]
Indeed each nonzero lattice vector has at least one nonzero coordinate and the two coordinate support bounds used in (1) apply; one of the two coordinate generators attains the minimum. Their droplet/bubble branch at smaller volume \(4\delta\) then gives \(2\sqrt{4\delta\,M}=4\sqrt{\delta M}\). The two branches divide by four to give the displayed rectangle profile, with the choices realized by the explicit symmetric models above. The direct rectangle proof does not import periodic topology or classification, and its slope and height parameterization is given entirely in terms of fibers of \(E\) itself. Their Theorem 4.7 gives the criterion for existence of additional non-lamellar minimizers, and §5 controls equality normals by linearity cones on a torus; the rectangular finite-perimeter statement above phrases this geometry directly as top/bottom or left/right height functions. Thus 2608 records an elementary finite-perimeter proof of this special case, independently of 2607. Literature comparison checked Dec 14, 2026.
