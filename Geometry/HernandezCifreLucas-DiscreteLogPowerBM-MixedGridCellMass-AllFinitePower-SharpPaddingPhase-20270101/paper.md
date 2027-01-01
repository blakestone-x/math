# Discrete logarithmic and power Brunn–Minkowski inequalities: mixed grids and the sharp padding phase

## 1. Historical source and statements

Hernández Cifre–Lucas, *On discrete log-Brunn-Minkowski type inequalities*, SIAM Journal on Discrete Mathematics (2022), DOI 10.1137/21M1451725, Theorem 2.1, Eq. (2.1), prove a lattice-counting logarithmic Brunn–Minkowski inequality with an input half-unit cube and open output half-unit cube, but for unconditional convex bodies or the two-dimensional centrally symmetric case. Their proof explicitly uses the lattice-cell/volume sandwich (Eq. (3.1)) and the then-available continuous logarithmic Brunn–Minkowski theorem. They already establish restrictions on removing the padding, including that completely removing input padding cannot be rectified by any fixed enlarged output cube, and that if the input cubical pads are retained the output padding radius cannot be decreased (Remark 3.1). Their positive-p Theorem 3.1 uses the stronger coordinatewise \(\oplus_p\) combination for unconditional bodies; that operation is distinct from the Wulff \(p\)-sum used here. The actual primary authors' manuscript is https://webs.um.es/mhcifre/preprints/lucas%20log_BM.pdf , pp. 5,7–10.

The new continuous logarithmic inequality unlocks their full origin-symmetric Wulff formulation in every dimension. We give not just that direct consequence but a mixed-grid and weighted extension and an exact three-parameter padding tradeoff for every common centrally symmetric convex lattice tile. The scalar tradeoff includes the original necessity examples, explicitly credited, and has a discontinuous transition at p=1. Section 6 completes the finite-power universal classification, including a different superlinear regime: the output factor is forced to be at least one, as witnessed on basis parallelotopes.

For \(0\le p\le1\), \(0<t<1\), write
\[
 M_{p,t}(a,b)=
 \begin{cases}((1-t)a^p+t b^p)^{1/p},&p>0,\\ a^{1-t}b^t,&p=0,\end{cases}
\]
for \(a,b\ge0\), with the usual zero-continuous extension of the geometric mean for an interior t. For compact convex origin-symmetric sets K,L, possibly of lower dimension, define
\[
 W_{p,t}(K,L)=[M_{p,t}(h_K,h_L)]
 =\{x:\langle x,u\rangle\le M_{p,t}(h_K(u),h_L(u))
            \text{ for all unit }u\}.
\]
When K,L have interior and p=0 this is exactly the standard logarithmic Wulff combination. The bracket definition makes sense also at degenerate inputs. At p=1 it is the Minkowski weighted sum. No coordinatewise operation is used.

A convex fundamental tile of a full-rank lattice \(\Lambda\) means here a compact convex set \(P=-P\) with nonempty interior whose translates by Λ cover \(\mathbb R^n\) with disjoint interiors. Any centered lattice Voronoi cell qualifies. Its volume \(v_P\) equals the lattice covolume (by counting tile multiplicities almost everywhere, or integrating their periodization). Let \(\mathcal O_\alpha(P)=\alpha\,\operatorname{int}P\) when \(\alpha>0\), and \(\mathcal O_0(P)=\{0\}\).

**Theorem A (mixed-grid transfer).** Assume the all-dimensional logarithmic Brunn–Minkowski (LBM) inequality for symmetric bodies. Let \(\Lambda_i,P_i,v_i\), i=0,1,2, be three independent such lattices, tiles and covolumes. Let \(S_i\subset\Lambda_i\), i=1,2, be arbitrary finite nonempty origin-symmetric sets. Put \(K_i=\operatorname{conv}S_i+P_i\). Then for every \(0\le p\le1,\ 0<t<1\),
\[
 v_0\#\{\Lambda_0\cap(W_{p,t}(K_1,K_2)+\operatorname{int}P_0)\}
 \ge M_{p/n,t}(v_1|S_1|,v_2|S_2|).
\tag{1}
\]
For p=0 with \(\Lambda_i=\mathbb Z^n\) and \(P_i=[-1/2,1/2]^n\), this gives Hernández Cifre–Lucas Eq. (2.1) for every origin-symmetric convex pair in every dimension (take all lattice points in each body as S_i and use Wulff monotonicity). Conversely that exact all-pairs discrete log version implies (LBM) by vanishing mesh, as in their original restricted-class converse. Thus this is a credited transfer of the new continuous theorem, not an independent proof of (LBM).

The weighted version replaces each \(v_i|S_i|\) or output volume-normalized count by the sum of masses of the corresponding translates \(z+P_i\), for any absolutely continuous even log-concave Radon measure \(\mu\) on \(\mathbb R^n\), using the same \(M_{p/n,t}\) bound. This includes correlated Gaussian cell masses. For a possibly singular even log-concave Radon measure, the same assertion holds with any measurable disjoint assignment of each tile boundary point to an incident tile and with the closed output pad \(P_0\) instead of \(\operatorname{int}P_0\). This is a statement about exact cell masses, not pointwise evaluation of a density at the lattice centers.

**Theorem B (sharp scalar padding phase).** Fix any single full-rank lattice \(\Lambda\) in \(\mathbb R^n\), n≥1, with any centered symmetric convex fundamental tile P. Let parameters \(\beta_1,\beta_2,\alpha\ge0\) be finite. For arbitrary finite nonempty symmetric \(S_1,S_2\subset\Lambda\) define
\[
 K_i(\beta_i)=\operatorname{conv}S_i+\beta_i P,\quad
 W_\beta=W_{p,t}(K_1(\beta_1),K_2(\beta_2)).
\]
Consider the assertion, simultaneous for all such S_i and all \(0<t<1\),
\[
 \#\{\Lambda\cap(W_\beta+\mathcal O_\alpha(P))\}
 \ \ge M_{p/n,t}(|S_1|,|S_2|).
\tag{2}
\]
For \(0\le p<1\), the exact universal admissible region of scalar parameters is
\[
\boxed{\quad \beta_1\ge1,\quad \beta_2\ge1,\quad
                  \alpha+\min(\beta_1,\beta_2)\ge2.\quad}
\tag{3}
\]
Necessity is unconditional, for every such lattice tile. Sufficiency is conditional on (LBM) in dimension n (unconditional wherever the required continuous inequality is already known). In particular each input pad must have at least a full tile's scalar size even if the output pad is made arbitrarily large but fixed. Conversely larger input pads permit a precisely specified decrease of the output padding, down to zero when both input pads have factor at least two.

At p=1 the exact region changes to
\[
\boxed{\quad \alpha+\min(\beta_1,\beta_2)\ge2,\quad}
\tag{4}
\]
without the separate lower bounds on the two input factors. This endpoint result for unweighted counts is entirely unconditional by ordinary Brunn–Minkowski; the weighted extension uses the conditional dimensional Brunn–Minkowski inequality stated below. The conditions in (3)–(4) are also the exact universal regions for the corresponding weighted inequality if one asks it to hold for *every* even log-concave absolutely continuous Radon measure (Lebesgue necessity), or for every such probability measure (by broad Gaussian approximation of the finitely many cells in a strict counterexample). The common-tile hypothesis is important for the necessity classification; (1) already supplies a general mixed-tile sufficient theorem. No exact tradeoff for arbitrary different pad shapes or for a single prescribed interpolation parameter is claimed.

Sources: OpenAI family 091, *The logarithmic Brunn–Minkowski conjecture*, Sept. 23, 2026, Theorem 1.1, pinned primary https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-logarithmic-Brunn-Minkowski-conjecture-September-23-2026/paper.pdf and formal scope https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/lean/docs/091.md . This is the explicit geometric input; no separate kernel replay or proof thereof is claimed. For even log-concave measures the nonstrict log transfer is due to Saroglou, arXiv:1409.4346, Theorem 3.1 (2016); the stronger \(M_{p/n}\) measure consequence for p∈[0,1] follows from Hosle–Kolesnikov–Livshyts, *On the \(L_p\)-Brunn–Minkowski and dimensional Brunn–Minkowski conjectures for log-concave measures*, arXiv:2003.05282v2, Proposition 1.4 and Conjecture 1.2, https://arxiv.org/pdf/2003.05282 . This already established conditional implication is credited, not a new measure-concavity theorem.

## 2. Continuous inputs and the cell sandwich

From (LBM) and volume homogeneity one immediately obtains
\[
 |W_{p,t}(K,L)|\ge M_{p/n,t}(|K|,|L|), \qquad 0<p\le1
\tag{5}
\]
for symmetric bodies. For explicit verification set \(a=|K|^{1/n}, b=|L|^{1/n}, c=M_{p,t}(a,b)\), and \(t'=t b^p/c^p\). The normalized body \(W_{p,t}(K,L)/c\) is the Wulff \(p\)-combination of \(K/a,L/b\) at \(t'\), by the exact support-data expression. Their volumes are one. The power mean dominates the geometric mean, so this normalized body contains the logarithmic combination, of volume at least one by (LBM). This proves (5). At p=1 the standard Brunn–Minkowski theorem gives (5) without any other input.

For the weighted version, apply the stated Saroglou + Hosle–Kolesnikov–Livshyts consequences of (LBM) for every positive even log-concave density and 0≤p≤1:
\(\mu(W_{p,t}(K,L))\ge M_{p/n,t}(\mu(K),\mu(L))\).
For singular even log-concave Radon measures their affine support is an origin-containing vector subspace E, and the measure there is either a multiple of a point mass or has an even log-concave density in the relative dimension k (by the standard Borell characterization). Intersect K,L with E, both retain relative interior since they contain a centered ball. The relative Wulff \(p\)-combination of these intersections lies in the intersection of the ambient Wulff combination with E: for x∈E and any ambient unit normal u, \(\langle x,u\rangle=\langle x,\operatorname{proj}_E u\rangle\), and the supports of the intersections in that projected direction are at most the ambient supports, with homogeneity allowing nonunit projected directions. Hence apply the relative inequality at exponent p/k, which is stronger than the p/n mean by monotonicity of power means. In dimension zero the measure concentrated at the common origin is trivial. This extends the measure inequality to the needed singular case.

The cell sandwich generalizing Hernández Cifre–Lucas Eq. (3.1) is elementary:
\[
 v_i |S_i|\le |\operatorname{conv}S_i+P_i|,\qquad
 |W|\le v_0\#\{\Lambda_0\cap(W+\operatorname{int}P_0)\}.
\tag{6}
\]
For the first inequality each selected tile is inside that padded hull; distinct tile interiors are disjoint and convex tile boundaries are Lebesgue null. For the second, almost every x∈W lies in the interior of a unique tile z+P_0. Symmetry of the tile means \(z=x-(x-z)\in W+\operatorname{int}P_0\). Thus the listed whole tiles cover W up to a null set. The sets involved are compact or bounded, hence only finitely many centers matter. Apply (5) or (LBM) between the two sandwiches and get (1).

For absolutely continuous μ the same proof works verbatim with exact tile masses and μ-null boundaries. For a general singular measure, enumerate the countably many lattice centers and assign each point to the first tile containing it; the resulting Borel cells are disjoint, cover space, and each is contained in its respective compact tile. If a centrally symmetric cell assignment is wanted, choose 0 at the origin, choose the first candidate on the Borel half-space determined by the first nonzero coordinate being positive, and extend by reflection; this is possible by tile symmetry. No such choice affects the inequalities. All assigned input cells lie in their padded hulls; the output centers covering W lie in W+P_0, with the closed pad. The volume comparison from the first paragraph applies to μ, and proves the singular weighted version. The use of the closed pad cannot in general be replaced automatically by the open pad for singular support, because mass may be carried by tile seams.

The converse for the log version follows exactly the old sandwich limit. For arbitrary full-dimensional origin-symmetric K,L, scale the lattice \(\mathbb Z^n\) and its tile by \(1/m\), taking their centers in K,L. The discrete cell volumes approximate the continuous volumes: input and output sandwich in enlargements/shrinkages by O(1/m) cells gives the usual lattice-count Riemann sums for convex bodies whose boundaries are null. More explicitly use the all-body discrete theorem on mK,mL and homogeneity of the log combination; after division by \(m^n\) its left side is the count at mesh \(1/m\) in \([h_{K+C_n/m}^{1-t}h_{L+C_n/m}^t]+ \operatorname{int}(C_n/m)\). The prescribed support functions tend uniformly to the positive data \(h_K^{1-t}h_L^t\). Because their infimum is positive, uniform convergence implies multiplicative sandwich by 1±o(1) dilates of the limiting Wulff body. The additional output pad is negligible by the same inner ball. Consequently the lattice-count limit is exactly its volume; the right limits are |K| and |L|. This proves (LBM). The shape convergence reasoning is the one in their original Eq. (3.4) argument.

## 3. Sufficiency of the sharp padding region

We prove (3) first. Write \(K_i=K_i(1)\) and assume β_i≥1. For every \(0\le p\le1\) the nonnegative power mean is superadditive on pairs:
\[
 M_{p,t}(x+a,y+b)\ge M_{p,t}(x,y)+M_{p,t}(a,b).
\tag{7}
\]
For p∈(0,1) it follows from the concavity of the function \(s\mapsto s^p\): normalize each vector (x,y) and (a,b) by its positive mean, then their weighted convex combination with weights proportional to those means has weighted p-th power average at least one; multiply back. Zero-mean cases follow by continuity, for p=1 the identity is linear, and for p=0 take the limit p↓0 (or ordinary Hölder).

Apply (7) pointwise to the common tile support function:
\[
 M_{p,t}(h_{K_1}+(\beta_1-1)h_P,\ h_{K_2}+(\beta_2-1)h_P)
 \ge M_{p,t}(h_{K_1},h_{K_2}) + b h_P,
\quad b=M_{p,t}(\beta_1-1,\beta_2-1).
\]
Actual support of \(W_{p,t}(K_1,K_2)\) is no larger than its prescribed data. The Minkowski sum of this body with bP has support equal to the actual support plus \(b h_P\), so is contained in \(W_\beta\). This step remains valid for p<1 when the prescribed Wulff data need not themselves be support functions. We have
\[
 W_\beta\supset W_{p,t}(K_1,K_2)+ bP .
\tag{8}
\]
Since \(b\ge\min(\beta_1-1,\beta_2-1)\), condition (3) guarantees \(b+\alpha\ge1\). Then
\(bP+\mathcal O_\alpha(P)\supset\operatorname{int}P\):
for α>0 this follows by splitting each point of int P into proportional factors at total scale b+α≥1; for α=0 it is just bP containing int P. Therefore the output with the modified pads contains the output in (1) with original unit pads. Apply Theorem A for common tile and lattice and cancel the shared covolume to obtain (2).

The same argument applies to weighted tile counts because the output inclusion is literal, and with a closed pad in the singular version since \(bP+\alpha P=(b+\alpha)P\supset P\) (the α=0 case still uses \(\{0\}\)). At p=1 no lower constraint β_i≥1 is needed: the Wulff body is exactly the Minkowski weighted sum, so
\[
 W_\beta=(1-t)\operatorname{conv}S_1+t\operatorname{conv}S_2
          +((1-t)\beta_1+t\beta_2)P.
\]
Condition (4) gives \(\alpha+((1-t)\beta_1+t\beta_2)\ge2\). With α>0 the padded body contains the original hull sum plus \(P+\operatorname{int}P\) (the latter equals \(2\operatorname{int}P\)), and likewise for α=0 with a closed total pad of size at least 2. Apply Theorem A at p=1. This sufficiency uses only classical Brunn–Minkowski, and for even log-concave weights the dimensional measure concavity input discussed above (the unweighted theorem at p=1 is unconditional).

## 4. Necessity for every common convex lattice tile

We prove the scalar classification sharp, without any continuous conjecture. Two elementary properties of the common tile suffice.

First, for every r≥1, counting centers of rP and covering the smaller body by their tiles gives
\[
 (r-1)^n\le \#(\Lambda\cap rP)\le(r+1)^n .
\tag{9}
\]
Indeed the selected tiles lie in (r+1)P, giving the upper bound by disjoint interiors. For the lower bound, almost every point x∈(r−1)P lies in z+P with z∈rP, because \(z=x-(x-z)\) and symmetry imply \((r-1)P+P=rP\). Thus the tiles cover (r−1)P and the result follows after canceling volume. The upper bound remains valid for 0≤r<1 by the same containment. Second,
\[
 \Lambda\cap\operatorname{int}(2P)=\{0\}.
\tag{10}
\]
If a nonzero lattice vector z lay in int(2P), then both z/2 and −z/2 lie in int P by symmetry, so z/2 lies in the two distinct tile interiors int P and z+int P, contradiction.

### 4.1. Each input factor must be at least one for every p<1

Suppose \(\beta_1<1\), with the output factor α and other input factor β₂ any fixed finite nonnegative numbers. Fix once and for all t∈(0,1). Take \(S_1=\{0\}\) and \(S_2=\Lambda\cap MP\) for M→∞. Write \(m_M=|S_2|^{1/n}\); (9) yields \(m_M=M+O(1)\). Since \(\operatorname{conv}S_2\subset MP\), the Wulff body is contained in the homothetic tile
\[
 W_\beta\subset R_{\beta,M}P,\qquad
 R_{\beta,M}=M_{p,t}(\beta_1,M+\beta_2).
\tag{11}
\]
The required count on the right of (2) is the n-th power of
\[
 R_{\mathrm{req},M}=M_{p,t}(1,m_M),
\]
by direct computation of the p/n mean (also at p=0). Meanwhile the actual output count is at most \((R_{\beta,M}+\alpha+1)^n\) by (9) upper bound and output containment. We show that for p<1, \(R_{\mathrm{req},M}-R_{\beta,M}\to+\infty\).

For p=0,
\[
R_{\mathrm{req},M}=m_M^t,\qquad
R_{\beta,M}=\beta_1^{1-t}(M+\beta_2)^t.
\]
Since \(\beta_1^{1-t}<1\), their ratio asymptotic gives the required divergence, including β₁=0. For 0<p<1, subtract their p-th powers:
\[
 R_{\mathrm{req},M}^p-R_{\beta,M}^p
 =(1-t)(1-\beta_1^p)+t\big(m_M^p-(M+\beta_2)^p\big)
 \longrightarrow (1-t)(1-\beta_1^p)>0.
\]
The second term tends to zero because its two arguments differ by O(1), and the derivative p x^{p−1} tends to zero. Both radii tend to infinity of order M (the large input has fixed positive weight). By the mean value theorem, the difference of their radii therefore grows at least a positive constant times \(M^{1-p}\). Hence in either case, for all large M the required count is strictly greater than the actual upper bound, no matter how large the fixed output α was. Interchanging indices proves β₂≥1 as well.

The original Remark 3.1 proves failure of completely removing input padding even with a larger output cube. This argument strengthens it to every strictly deficient scalar input factor, all convex lattice tiles, and all p∈[0,1), using arbitrary finite symmetric input sets. If one insists on full-dimensional convex input bodies as in the source, the same counterexamples are obtained by replacing each singleton hull by a tiny positive centered dilate of P with no other lattice point and strict parameter deficit preserved; the other input can be MP itself. Thus the obstruction is not due to our allowing degenerate hulls.

### 4.2. The endpoint-in-weight obstruction \(\alpha+\min\beta\ge2\)

Suppose \(\alpha+\beta_1<2\). In case p<1 we may already assume β₁,β₂≥1 from the preceding argument (otherwise failure is proved). Take \(S_1=\{0\}\) and \(S_2=\{-z,0,z\}\) for any nonzero lattice vector z. As t↓0, their Wulff support data converge uniformly to \(\beta_1 h_P\), for all p∈[0,1]. For p=0 here β₁>0 and β₂≥1 ensure positivity; for p=1 and β₁=0 ordinary Minkowski convergence also holds. Since h_P has a strictly positive infimum, for small positive t the Wulff body lies within \((\beta_1+\varepsilon)P\), with \(\varepsilon>0\) chosen so \(\alpha+\beta_1+\varepsilon<2\). Hence the output is contained in int(2P), and by (10) its lattice count is exactly one (it contains zero). But \(M_{p/n,t}(1,3)>1\) for every t∈(0,1), including p=0. This contradicts (2). By taking t↑1 after exchanging the inputs, \(\alpha+\beta_2\ge2\) is also necessary. Again if full-dimensional bodies rather than finite sets are required, add tiny centered dilates of P to those hulls without changing the chosen singleton and with a strictly smaller margin than the displayed strict deficit. For the three-point hull its perturbed version could include extra lattice points along that segment; this only increases the already >1 required count, and no part of the strict output containment argument changes.

For p=1 this endpoint argument gives the full necessity of (4), even allowing β_i=0. For p<1 it adds exactly the remaining required condition (3). This proves the complete tradeoff. For the universal probability-weighted version, take the same finite strict counterexamples and use normalized centered Gaussian densities with variance tending to infinity: on the finitely many relevant compact tiles their masses, after dividing by the common normalization factor, tend to the common tile volume. Homogeneity and continuity of the positive means preserve the strict violation for a sufficiently broad probability Gaussian. With closed output pad the same upper containments in strict counterexamples remain valid.

## 5. What this does and does not settle

The origin-symmetric higher-dimensional form of the 2022 logarithmic discrete inequality follows from the new continuous theorem by their credited cell sandwich. The mixed-grid and exact-mass versions widen the scope without changing that elementary mechanism. The exact scalar padding region and its p=1 transition are separate results: the sublinear-power phase forces full input tiles even if output padding grows, whereas the linear phase allows input padding to be traded entirely into output padding. Necessity is constructive and independent of any contemporary conjecture. The original input-removal and output-shrinkage examples in Remark 3.1 are credited rather than claimed as new.

For 0<p<1 this paper uses the Wulff p-sum throughout. It therefore does not resolve a possible extension of the authors' coordinatewise-unconditional \(\oplus_p\) inequality to arbitrary nonunconditional sets, since that operation is generally smaller than the Wulff sum. Nor do we assert a characterization of arbitrary nonscalar pad shapes, optimal padding for one fixed t rather than all t, or an exact superlinear classification for each fixed arbitrary non-parallelotope tile. Section 6 supplies the exact universal-over-all-tiles superlinear phase.


## 6. Superlinear completion of the universal padding phase

This section extends the preceding shared-tile scalar classification from p≤1 to every finite p>1, with the important distinction that the necessity counterexample is explicit for the cubic lattice (and every lattice-basis parallelotope), hence proves necessity for the assertion universal in lattices and tiles; it does not assert that the additional condition α≥1 is necessary for each particular non-parallelotope tile.

### 6.1. Exact additional theorem

For the same notation as the preceding sections, take finite p>1 and consider (2) with the p/n-power mean, for all nonempty finite symmetric input sets and all 0<t<1. The assertion holds for every full-rank lattice and every centered symmetric convex fundamental tile if and only if
\[
\boxed{\alpha\ge1,\qquad \alpha+\min(\beta_1,\beta_2)\ge2.}
\tag{19}
\]
Here all three padding factors are finite and nonnegative. The sufficiency is unconditional for unweighted counts and also suffices for the corresponding cell-mass weighted inequalities under the same conditional dimensional Brunn–Minkowski input as in the preceding sections. The necessity is already witnessed on every basis parallelotope tile \(P=\sum_i[-1/2,1/2]v_i\), \(\Lambda=\sum_i\mathbb Z v_i\), by affine transport from the cubic lattice. Thus (19) is also necessary and sufficient for each such fixed pair. For a general fixed convex tile (19) is sufficient, and \(\alpha+\min\beta_i\ge2\) necessary; we make no claim about the additional necessity of α≥1 in that setting.

Combining this with the preceding exact phases gives the following universal-over-all-tiles classification for every finite p≥0:
- 0≤p<1: both β_i≥1 and α+min β≥2, conditional suff as in the preceding sections.
- p=1: α+min β≥2, unconditional unweighted.
- 1<p<∞: α≥1 and α+min β≥2, unconditional unweighted.
This is a genuine change of phase at one. At p=1 the entire padding can be moved into the output or the inputs, whereas sublinear powers force the individual input factors and superlinear powers force the output factor. At p=∞ (if included by the usual max convention) common-grid count inequalities need no padding at all, since the Wulff max is the convex hull of the union of the inputs and the required count is the larger input count. This limiting observation is not a finite-p statement.

### 6.2. The continuous p>1 inequality including weights

For p≥1 the Wulff p-support data are genuine support functions, even if inputs have empty interior: extend their nonnegative even support functions homogeneously to all vectors, then
\[
M_{p,t}(h_K(u+v),h_L(u+v))
\le M_{p,t}(h_K(u)+h_K(v), h_L(u)+h_L(v))
\le M_{p,t}(h_K(u),h_L(u))+M_{p,t}(h_K(v),h_L(v)).
\]
The first step is monotonicity and ordinary subadditivity of supports, the second the weighted two-coordinate p-norm triangle inequality. Thus the data are continuous sublinear positively homogeneous, so are the support of their Wulff body. For Lebesgue measure the standard p-Brunn–Minkowski inequality follows from the argument for (5) (normalize volumes and dominate the arithmetic/geometric support mean, using ordinary BM at equal volumes) or the following duality proof.

Let µ be an absolutely continuous even log-concave Radon measure and \(F(K)=\mu(K)^{1/n}\). The already established conditional dimensional Brunn–Minkowski inequality says \(F((1-t)K+tL)\ge(1-t)F(K)+tF(L)\) (p=q=1 in Hosle–Kolesnikov–Livshyts Proposition 1.4, following the measure logarithmic BM from Saroglou). In addition \(F(cK)\ge c F(K)\) for 0≤c≤1, because an even log-concave density is ray-decreasing:
\(\mu(cK)=c^n\int_K w(cx)\,dx\ge c^n\mu(K)\).
For c=0 the trivial inequality holds by nonnegativity.

Let \(p'=p/(p-1)\). For nonnegative scalars a,b with
\[
 a^{p'}(1-t)^{-p'/p}+b^{p'}t^{-p'/p}\le1,
\]
Hölder's inequality in the two coordinates gives \(a+b\le1\) and the pointwise inequality
\(a h_K+b h_L\le M_{p,t}(h_K,h_L)\).
Thus \(aK+bL\subset W_{p,t}(K,L)\). If a+b>0 use the scalar shrinkage and the dimensional concavity at weights a/(a+b),b/(a+b) to get
\[
F(W_{p,t}(K,L))\ge F(aK+bL)\ge aF(K)+bF(L).
\]
Taking the supremum over the displayed dual ball gives exactly \(M_{p,t}(F(K),F(L))\) by equality in Hölder. Hence \(\mu(W_{p,t}(K,L))\ge M_{p/n,t}(\mu(K),\mu(L))\) for every finite p>1. For Lebesgue this is unconditional using ordinary BM and exact volume homogeneity. For singular even log-concave measures, the same relative-support reduction as in the main proof applies: use the relative-dimensional inequality and monotonicity of power means. This argument makes the p>1 weighted consequence explicit without extending the local-global range of an older theorem by assumption. The mixed-grid full-unit padding estimate therefore holds for every finite p≥0.

### 6.3. Sufficiency of (19) for every tile

Let \(\gamma=\max(0,1-\beta_1,1-\beta_2)\). For \(K_i(1)=\operatorname{conv}S_i+P\) we have
\[
h_{K_i(1)}\le h_{K_i(\beta_i)}+\gamma h_P.
\]
Taking the power mean and using the p-norm triangle inequality gives
\[
h_{W_{p,t}(K_1(1),K_2(1))}
\le h_{W_\beta}+\gamma h_P ,
\]
where the support identity of Section 2 is valid for both bodies at p>1. Thus the original full-input Wulff body is contained in \(W_\beta+\gamma P\). By (19), α≥1+γ. Therefore its original open output pad is contained in the new one:
\[
 W_{p,t}(K_1(1),K_2(1))+\operatorname{int}P
 \subset W_\beta+\gamma P+\operatorname{int}P
 =W_\beta+(\gamma+1)\operatorname{int}P
 \subset W_\beta+\alpha\operatorname{int}P.
\]
The equality in the middle follows directly from convexity and nonempty interior: each point on the right splits into proportional interior points in the two summands, and conversely adding any point of γP to a point of int P stays in the interior of their Minkowski sum. It remains valid when γ=0. The cell sandwich and the unconditional continuous volume inequality from Section 2 yield the desired count bound. For weighted cell counts the same argument gives sufficiency (using closed pads for the singular case), with the conditional weighted dimensional inequality noted above. At p=∞, the trivial common-grid assertion follows from \(W_\infty=\operatorname{conv}(K_1\cup K_2)\) and its containment of both S_i, even for α=0.

### 6.4. Necessity: exact cubic-scale tuning for p>1

The endpoint-in-weight argument of the main proof, using a singleton input, a three-point opposite input and the absence of nonzero lattice centers in \(\operatorname{int}2P\), works for every finite p>1 without change. Indeed the prescribed power-mean data tend uniformly to those of the selected endpoint, including a possible zero endpoint, and the required mean of counts 1 and 3 is strictly greater than one at any interior t. Thus \(\alpha+\beta_i\ge2\) for both i is necessary on every fixed tile.

It remains to prove α≥1 for the assertion universal in tiles, and this is the new superlinear obstruction. Work first on \(\Lambda=\mathbb Z^n\), \(P=[-1/2,1/2]^n\). Suppose α<1, with arbitrary fixed nonnegative β₁,β₂. Choose a number \(\epsilon>0\) smaller than \((1-\alpha)/4\), and then a large integer k. Set \(R=2k+1+\epsilon\). For integers M sufficiently large take
\[
 S_1=\{0\},\quad S_2=[-M,M]^n\cap\mathbb Z^n,\qquad
 t_M=\frac{R^p-1}{(2M+1)^p-1}\in(0,1).
\]
The required count is exactly
\[
 M_{p/n,t_M}(1,(2M+1)^n)=R^n.
\]
The two input hulls are homothetic to P, so the Wulff body is exactly \(r_M P\), where
\[
 r_M=((1-t_M)\beta_1^p+t_M(2M+\beta_2)^p)^{1/p}
   \longrightarrow r_\infty=(R^p+\beta_1^p-1)^{1/p}.
\]
Here \(t_M\to0\) and the product of its denominator inverse with \((2M+\beta_2)^p\) tends to one, proving the limit. For p>1 and R→∞, \(r_\infty-R=O_{\beta_1,p}(R^{1-p})\to0\), by the mean value theorem even when β₁=0. Choose k so \(|r_\infty-R|<(1-\alpha)/4\). Then \(r_\infty+\alpha<2k+2\), with a fixed positive margin. For all large M the output body, even with closed padding, lies in a centered cube of scalar size strictly less than \(2k+2\). Such a cube has no lattice point with any coordinate of absolute value k+1, so contains at most \((2k+1)^n<R^n\) centers. This is the required strict failure. It is unconditional and holds regardless of how large the fixed input pads are.

Under an invertible linear map sending the cubic lattice basis to a lattice basis, Wulff p-sums commute with the map because their support functions compose with the adjoint, with the standard homogeneous extension in the normal variable. Thus the same counterexample works for every basis parallelotope tile. It proves necessity for the assertion over all lattice/tile pairs. No argument is given that would impose α≥1 for each arbitrary fixed non-parallelotope tile: large homothetic lattice-count discrepancies may differ there, and the exact necessity above deliberately uses the cube's discrete shells.

The counterexample can also be made with full-dimensional origin-symmetric input bodies by replacing the singleton with a sufficiently small centered dilate of P with exactly the same one lattice point, maintaining the strict inequality for the chosen finite M by continuous dependence of the homothetic Wulff bodies. For any claim universal over even log-concave probability weights, the strict finite-cell counterexamples persist for normalized very broad centered Gaussian densities after multiplying all masses by their common reciprocal scalar, as in the main proof.

### 6.5. Scope

The extension adds the sharp finite-p superlinear regime to the shared-grid theory. For p≥1 the earlier theorem of Hernández Cifre–Lucas–Yepes Nicolás, *On discrete L_p Brunn–Minkowski type inequalities*, arXiv:2105.11441, DOI 10.1007/s13398-022-01309-2, Theorem 1.1 and Remark 3.2, https://arxiv.org/pdf/2105.11441 , already establishes the no-input-padding cube (-1,1)^n and its sharpness. This is exactly the special case β₁=β₂=0 with α=2, and the sharpness in that special case is credited. The new tradeoff includes nonzero unequal input pads, shows the α≥1 constraint for superlinear p even with arbitrarily large finite input pads, and gives sufficient conditions for all centrally symmetric convex lattice tiles and necessity for every basis parallelotope. Neither the earlier Hernández Cifre–Lucas theorem on 0≤p<1 nor the new continuous (LBM) theorem is relied on for the superlinear necessity argument. The unweighted p≥1 result uses only ordinary BM, the p-norm support operation, and exact lattice counting. The weighted assertion remains conditional on the cited dimensional BM transfer. The exact fixed arbitrary tile classification is confined to p≤1, and the superlinear phase is exact as a universal-over-tiles statement and individually for basis parallelotopes. 
