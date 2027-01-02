# Common-spectrum rigidity for compact changes of confining half-line Schrödinger operators

## Abstract and exact scope

We establish a quantitative rigidity theorem for arbitrary complex integrable changes on a compact initial interval of a half-line Schrödinger operator, with a common real confining tail and general separated left boundary conditions (including complex Robin). Unless the two potentials and boundary conditions are identical, their common spectrum, counted with the minimum of the algebraic multiplicities, has at most ((2a/π+o(1))sqrt(r)) eigenvalues in a disk of radius r, where a is the last point at which their potentials differ. More precisely the complete auxiliary Wronskian has exact Cartwright zero density determined by this last point. For conjugate pairs the theorem makes the real eigenvalues of a genuinely non-real compact modification sparse: on a power-law confining tail their fraction tends to zero. We give an explicit non-real smooth-on-the-core modification for which the order sqrt(r) of the number of real eigenvalues is attained, by matching an exactly isospectral complex Dirichlet core to a shifted quadratic real tail. No optimal coefficient for the number of actual common eigenvalues is claimed.

Shin's AIM 2015 problem [1] asks for a non-self-adjoint nonpolynomial Schrödinger potential with infinitely many real eigenvalues and only finitely many non-real eigenvalues, allowing the whole line or half-line. Positive examples from PT symmetry, and complex isospectral transformations which do not have compactly supported changes, are not the novelty asserted here. Our theorem is a *restricted obstruction on the half-line*: within the compact-change class, an entirely different picture holds. The whole-line case need not share this rigidity. The inverse spectral method is related to the classical Hochstadt–Lieberman theorem and the more general Gesztesy–Simon partial-data theorems [2,3]; the latter deal with real potentials on finite intervals and with full-line common spectrum under confining assumptions. We prove the complex half-line common-spectrum count, including algebraic multiplicity, directly. In particular we give an elementary Fourier-measure Volterra proof of the requisite inverse uniqueness, without assuming real coefficients or a self-adjoint finite-interval inverse theorem.

## 1. Definitions and statements

Fix a>0. Let v be real-valued, locally Lebesgue integrable on [a,∞), bounded below, with essential infimum on (R,∞) tending to +∞ as R→∞. Let q₁,q₂∈L¹(0,a;C), identifying each with its concatenation with v on (a,∞). Allow either a Dirichlet condition u(0)=0 or a Robin condition u'(0)=h_j u(0), h_j∈C, independently for the two operators H_j.

The operators are the standard maximal half-line realizations subject to the indicated boundary condition at zero, equivalently the operators of the closed sectorial Schrödinger forms described below, and the limit-point condition at infinity. A genuine change of boundary condition means either that one is Dirichlet and one Robin, or that both are Robin with different constants. We write

	a_* = ess sup {x∈(0,a): q₁(x)≠q₂(x)},

with a_*=0 if the potentials agree almost everywhere. Let m_j(z) denote the algebraic multiplicity of an eigenvalue z, and set m_j(z)=0 outside the spectrum. Define

	N_cap(r)=Σ_{|z|≤r} min(m₁(z),m₂(z)).

**Theorem 1.** Either q₁=q₂ almost everywhere and their boundary conditions agree, or

	limsup_{r→∞} N_cap(r)/sqrt(r) ≤ 2a_*/π.                   (1)

If a_*=0 and only the left boundary conditions differ then the spectra are disjoint. An auxiliary entire function F(k) specified in §3 is nonzero in the second case; if a_*>0, its total number of zeros in |k|≤R, counted with multiplicity, satisfies

	 n_F(R) = (4a_*/π) R + o(R).                             (2)

Every nonzero common eigenvalue z contributes two distinct zeros k=±sqrt(z) of F, each with at least the minimum algebraic multiplicity, and the zero eigenvalue contributes twice this order at k=0 (up to an additional harmless factor when F is rescaled).

**Theorem 2.** Suppose the tail v is real and confining as above. If the half-line operator is not of real coefficients and real separated left boundary condition, write a_im for the essential last point of its imaginary potential, with a_im=0 when the potential is real. Then

	 N_real(r) := Σ_{λ∈spec(H)∩R, |λ|≤r} m_H(λ)
	 limsup_{r→∞} N_real(r)/sqrt(r) ≤ 2a_im/π.                (3)

If the potential is real and the Robin boundary constant non-real, there are no real eigenvalues. In particular, for a real power-law confining background x^m, m>0, a bounded genuinely non-real potential change confined to a finite initial interval, with Dirichlet or fixed real Robin boundary condition, has an asymptotically vanishing fraction of real eigenvalues. Its total algebraic eigenvalue count satisfies

	N_H(r) ~ (1/π) (∫₀¹ sqrt(1−s^m) ds) r^{1/2+1/m}.      (4)

Thus it cannot have only finitely many non-real eigenvalues or an eventually real spectrum in the ordinary discrete spectral sense.

**Theorem 3.** For every a>0 there exists a half-line Dirichlet operator of the same class, with a genuinely non-real analytic core potential on (0,a), real quadratic tail, and

	 liminf_{r→∞} N_real(r)/sqrt(r) ≥ a/π.                   (5)

Together with (3) this proves that the order sqrt(r), not its upper constant, is optimal. The phenomenon does not require singular potentials or non-self-adjoint boundary conditions.

We prove these statements in order.

## 2. Realizations and local eigenvalue multiplicity

### 2.1. The sectorial realizations

Choose C so that v+C≥1 on (a,∞). On the full half-line use the form domain

	D = {u∈H¹(0,∞): ∫_a^∞ (v+C)|u|²<∞},

with u(0)=0 additionally in the Dirichlet case. The form is

	 h_j[u,w] = ∫₀^∞ u' overline{w'} + ∫₀^a q_j u overline w
	             + ∫_a^∞ v u overline w + h_j^{bd} u(0)overline{w(0)},

where the last term is omitted for Dirichlet and h_j^{bd} is the Robin coefficient h_j otherwise. The symbol for the form and coefficient are distinguished by the superscript bd here. Integration by parts gives u'(0)=h_j^{bd}u(0), with this sign: ∫u' overline{w'}=∫(−u'')overline w−u'(0)overline{w(0)}.

The one-dimensional bound sup|u|²≤2||u||₂||u'||₂ (or the standard corresponding finite-interval bound on the core) makes the complex integrable core potential and the Robin trace infinitesimally form bounded with respect to the positive reference form. Thus h_j is closed and sectorial after a sufficiently large real shift. Its operator is denoted H_j. The embedding of D in L² is compact: bounded sequences are compact on every finite interval by Rellich, and the weighted tail norm forces uniformly small L² mass on (R,∞). Consequently the operators have compact resolvent. Their forms are densely defined, with nonempty resolvent by sectoriality.

The distributional eigenvalue equation is the usual scalar ODE; its solutions on finite intervals are C¹ with locally absolutely continuous derivative, since q_j is locally L¹ and the solution, initially H¹_loc, is locally bounded. Conversely such solutions in the form domain satisfying the boundary conditions solve the operator equation. A solution on the real tail belonging to L² automatically satisfies the local H¹ condition and the weighted tail form bound: using cutoffs η_N supported on [a+ε,N+1] and equal to one on [a+2ε,N], the identity obtained by multiplying the ODE by η_N² overline u bounds

	(1/2)∫η_N² |u'|² + ∫η_N²(v+C)|u|²
	  ≤ C_z∫η_N² |u|²+2∫|η_N'|²|u|²,

uniformly in N. This follows by integration by parts, taking real parts, and absorbing the cross term with a half of the derivative energy. Local regularity handles [a,a+2ε]. Thus tail L² solutions of the homogeneous equation are in the tail form domain. The same estimate also shows uniqueness of the tail L² solution up to a scalar: if two are L² then their derivatives are L² on [a+ε,∞). There is a sequence x_n→∞ on which the sum of their four squared values and derivative values tends to zero. Their constant Wronskian is therefore zero. A pair of independent C¹ scalar solutions cannot have zero Wronskian.

### 2.2. Analytic tail solution through every spectral point

For any fixed z₀∈C, let B denote either the value at a or the derivative at a, chosen such that z₀ is in the resolvent of the real tail operator having homogeneous boundary B=0. This choice is always possible. The separate real Dirichlet and Neumann tail operators have compact resolvent and real spectra. They cannot share an eigenvalue because both associated L² tail solutions would be proportional by the argument above, then both traces vanish. Thus no z₀ lies in both spectra.

Choose a local solution of the tail equation at z₀ with B=1 near a, multiply by a smooth cutoff equal to one near a and vanishing well before infinity, and call the resulting function χ. Its formal image (−∂²+v−z)χ is in L², even for merely L¹_loc tail potential: on the cutoff transition the terms are smooth multipliers of the local solution and its continuous derivative, and the potential cancels by the homogeneous equation. Define

	w(x,z)=χ(x)−(H_tail,B−z)^{-1} (−∂²+v−z)χ(x).

For z in a neighborhood of z₀ this is the unique tail L² solution with B w=1. It is analytic as an L² function and in its traces at a; the resolvent maps into the fixed operator domain, continuous in graph norm, with locally bounded value and derivative traces. To see the last assertion directly, use the local H¹ bound from the sectorial graph norm and the ODE u''=(v-z)u−f, with ∫|v| finite on compact intervals and f∈L²; hence u''∈L¹ and one obtains continuous C¹ trace estimates by the fundamental theorem of calculus. Analyticity in local C¹ follows as well using these linear estimates on the fixed graph domain. The nonzero trace B w=1 also supplies existence for every nearby z.

For each j let φ_j(x,z) be the left regular solution on [0,a], with fixed initial data (0,1) in the Dirichlet case and (1,h_j) in the Robin case. The scalar Volterra ODE gives entire dependence on z for both φ_j and its derivative. Its trace vector never vanishes simultaneously.

Near any eigenvalue z₀ of H_j, choose w as above and set

	D_j(z)=W(φ_j,w)(a,z),       W(f,g)=f g'−f' g.            (6)

Eigenvalues are exactly the zeros of (6) locally, because the left and right solutions must match up to a scalar. We establish the multiplicity precisely.

### 2.3. Exact algebraic multiplicity of (6)

At a zero z₀ of D_j, φ_j and w have proportional nonzero trace vectors and B φ_j≠0 there. Thus the finite interval [0,a] operator with the original homogeneous left condition and homogeneous B=0 at a has z₀ in its resolvent. This also follows directly from its two-point ODE Green representation. The latter realization is compact sectorial by the same one-dimensional form estimate as in §2.1. On a sufficiently small open disk about z₀ the two separated resolvents on [0,a] and [a,∞) are therefore analytic.

Given f∈L² split it at a and solve the separated inhomogeneous equations to obtain u₀,left and u₀,right, both with B=0 at a. Add c times the normalized homogeneous solution φ_j/(Bφ_j) on the left and c w on the right. These corrections agree in the B trace. Let C denote the other trace (derivative if B is value, value if B is derivative), *in the same x coordinate* on both sides. The other matching condition reads

	 c [C φ_j/(Bφ_j)−Cw] = C u₀,right−C u₀,left.           (7)

The denominator in (7) equals ± D_j/(Bφ_j), since B w=1. The joined function with both traces matching is precisely the half-line resolvent solution whenever the denominator is nonzero. This follows either by checking the distributional equation and the form boundary term, or by the uniqueness of the glued ODE resolvent solution. All operator and functional terms apart from that scalar denominator are analytic in z as L² maps.

The analytic numerator functional is not the zero functional at z₀. Indeed choose a C¹ left function g equal near a to the local homogeneous solution at z₀ with B g=0, Cg=1, and cut it off before the left endpoint. It belongs to the finite interval domain, as (−∂²+q_j−z₀)g contains only the cutoff derivative terms in L². Take f to equal this image on the left and zero on the right. Then the left separated resolvent gives g, the right gives zero, and the trace difference in (7) equals −1. The normalized correction pair has nonzero L² norm at z₀. Hence (7) proves that the pole order of the resolvent is exactly the zero order of D_j; not merely an upper bound. The geometric eigenspace has dimension one by the uniqueness of the regular left and L² right lines. For an isolated eigenvalue of an operator with compact resolvent, its finite-dimensional Riesz space carries a single Jordan block if the geometric multiplicity is one; the pole order of the resolvent equals the size of that block. Thus

	 ord_{z₀} D_j = m_j(z₀).                               (8)

This argument covers possible coincidences with a Dirichlet tail eigenvalue, because B was chosen to avoid that separated tail spectrum.

### 2.4. Common eigenvalues

At any common eigenvalue choose the same analytic w and trace B for both operators. A two-dimensional determinant identity, valid near that point (also off eigenvalues), yields

	 W(φ₁,φ₂)(a,z) = ± [(Bφ₁)D₂(z)−(Bφ₂)D₁(z)],          (9)

where the harmless sign depends on the trace order and the Wronskian convention; one can use the usual value/derivative order to fix it. In particular the right-hand terms each vanish to at least min(m₁,m₂) at the common point, by (8). It follows that the entire function

	 G(z)= W(φ₁,φ₂)(a,z)                                  (10)

has at least the minimum common algebraic multiplicity there. Substitution z=k² into G produces two zeros of this multiplicity at the two square roots of each z≠0, and twice the order at k=0 if z=0. This establishes the required algebraic relation before using any growth estimate.

## 3. Elementary Fourier-measure representation of the Wronskian

Write p=q₂−q₁ on [0,a], and take W as in (6) throughout. Direct differentiation of the ODEs gives

	 W(φ₁,φ₂)(a,z)=W(φ₁,φ₂)(0,z)+∫₀^a p(x)φ₁(x,z)φ₂(x,z)dx.    (11)

The initial Wronskian is 0 for two Dirichlet conditions, h₂−h₁ for two Robin conditions, and ±1 for mixed conditions.

We describe the Fourier representation of the scalar Volterra solutions. The Fourier convention here is the transform of a compactly supported finite complex measure μ,

	 hat μ(k)=∫ e^{ikt} dμ(t).

For Robin solutions define f_j(x,k)=φ_j(x,k²); for Dirichlet solutions define f_j(x,k)=kφ_j(x,k²). Both are entire in k. Let S be the number of Dirichlet choices, so S∈{0,1,2}. Duhamel gives

	 f_j(x,k) = f_j^0(x,k)+∫₀^x [sin(k(x−s))/k] q_j(s) f_j(s,k) ds,    (12)

where f_j^0=cos kx + h_j sin kx/k in the Robin case and f_j^0=sin kx in the Dirichlet case. The quotients at k=0 are interpreted analytically.

The function sin(kb)/k is the Fourier transform of the measure with density (1/2)1_{[−b,b]}. The free f_j^0 corresponds to an atomic part μ_{j,x}^{at} plus a bounded density: in the Robin case the atoms are (δ_x+δ_{−x})/2 and the free density is (h_j/2)1_{[−x,x]}; in the Dirichlet case the atoms are (δ_x−δ_{−x})/(2i) and free density zero.

Equation (12) has a solution as a Volterra integral equation for finite measures:

	 μ_{j,x}=μ^0_{j,x}+∫₀^x m_{x−s}*μ_{j,s} q_j(s) ds,    (13)

where m_b has density (1/2)1_{[−b,b]}. This can equivalently be read as a weak integral of measures; convolution and the iterated simplex integrals below are ordinary bounded measurable kernels. The support is contained in [−x,x]. Indeed each free support is and the convolution in (13) adds intervals [−(x−s),x−s] and [−s,s]. Since ||m_b||_TV=b≤a, the nth Volterra iterate in total variation is bounded by

	 (1+|h_j|a) (a||q_j||_{L¹})^n/n!

with the obvious interpretation of h_j=0 for the free Dirichlet representation. Thus the series converges uniformly in total variation. Its Fourier transform solves (12), and uniqueness of the scalar Volterra equation identifies it with f_j.

All iterated terms in (13) except the free atomic part have bounded densities uniformly over x∈[0,a]. More precisely ||m_b*μ||_{L∞}≤(1/2)||μ||_TV. The full integral in (13) has density bounded by (1/2)||q_j||₁ sup_{s≤a}||μ_{j,s}||_TV. The free density is bounded by |h_j|/2. Therefore

	 μ_{j,x}=μ_{j,x}^{at}+K_j(x,t)dt,
	 supp K_j(x,·)⊂[−x,x],  sup_{x,t}|K_j(x,t)|<∞.          (14)

The densities can be taken jointly measurable by the iterated convolution formula.

The product f₁ f₂ is the transform of μ₁*μ₂. Convolving (14), all pieces except the product of the two free atomic parts have a bounded jointly measurable density H(x,t) supported on [−2x,2x], with bound M independent of x; use the total variation of either atomic component and the uniform L∞ and L¹ bounds of the densities. The atomic product is one of the following:

* Robin–Robin: cos²(kx)=(1+cos 2kx)/2, with atoms at 0, ±2x of weights 1/2, 1/4, 1/4.
* Dirichlet–Dirichlet: sin²(kx)=(1−cos 2kx)/2, with weights 1/2, −1/4, −1/4.
* mixed: sin(kx)cos(kx)=sin(2kx)/2, with weights 0, 1/(4i), −1/(4i) at 0, 2x, −2x, respectively.

In each case the coefficient A_+ at 2x has |A_+|=1/4 and coefficient A_- at −2x has the same absolute value. For x=0 the coincident atoms are interpreted by their sum; this single x has no effect on the Lebesgue integral.

Multiplying (11) by k^S gives

	 F(k):=k^S G(k²)=k^S W(φ₁,φ₂)(0,k²)+∫₀^a p(x)f₁(x,k)f₂(x,k)dx.     (15)

Thus F is the Fourier transform of a compactly supported distribution. The possible polynomial first term in (15) is a distribution supported at 0 (indeed at most linear because initial Wronskian is zero for S=2). The mass at 0 from the atomic products is a multiple of δ₀. Away from zero the distribution is an L¹ density, given exactly for t∈(0,2a) by

	 D(t)=(A_+/2) p(t/2)+∫_{t/2}^a p(x) H(x,t)dx,          (16)

and for t∈(−2a,0) by the same formula with A_- and |t|/2. The factor 1/2 in front of p is the Jacobian from t=±2x. Fubini is justified by the integrable p and uniform support and bound of H.

We now prove the inverse assertion directly.

**Lemma 4 (exact support and uniqueness).** If G is identically zero, then p=0 almost everywhere and the left boundary conditions agree. Moreover if p is not zero and a_*>0, the distribution in (15) has exact left and right support endpoints −2a_* and 2a_*.

**Proof.** Its distributional support is automatically contained in [−2a_*,2a_*], all polynomial terms being at zero. Suppose that its density vanishes almost everywhere in an interval (2b,2a), b∈[0,a). Equation (16) and |A_+/2|=1/8 give

	 |p(y)| ≤ 8M∫_y^a |p(x)|dx,  a.e. y∈(b,a).           (17)

Put P(y)=∫_y^a |p(x)|dx; this is absolutely continuous, P(a)=0, and −P'(y)≤8M P(y). Applying the elementary backward Gronwall inequality (or observing that e^{8My}P(y) is nondecreasing) yields P≡0 on [b,a]. The same conclusion holds if the negative density vanishes on (−2a,−2b), using |A_-|=1/4.

Now if either support endpoint was strictly inside its claimed value, choose b<a_* beyond the corresponding half-endpoint. The corresponding density would vanish past 2b, contradicting the definition of a_* by (17). Thus the exact two endpoints hold.

If G≡0, then F≡0 and Fourier injectivity for compactly supported distributions implies that the distribution in (15) vanishes. Taking b=0 yields p=0. In (11) G then equals the fixed initial Wronskian, so its vanishing is precisely agreement of the two normalized boundary lines. This is immediate in all three cases: Dirichlet–Dirichlet have the same line, Robin–Robin equal iff h₁=h₂, and mixed have nonzero Wronskian. Conversely identical data clearly yield G≡0. ∎

The lemma is a finite-interval inverse Weyl uniqueness statement in a useful explicit form; it avoids any assumption of self-adjointness in the core, even for complex Robin coefficients. The proof is elementary and does not require abstract completeness theorems for products of solutions.

## 4. Exact Cartwright count and common-spectrum bound

If p≠0, the function F in (15) is nonzero, of exponential type at most 2a_* and of at most polynomial growth on the real axis: the finite-measure part is bounded on R and the polynomial part has degree at most one. In particular F belongs to the Cartwright class, because

	 ∫_R log⁺|F(t)|/(1+t²) dt <∞.

As a Fourier transform of a compactly supported distribution with exact support endpoints ±2a_*, its two vertical exponential indicators are both 2a_*. This is the usual one-dimensional Paley–Wiener support/indicator correspondence for compact distributions, in the Fourier convention e^{ikt}. In detail the bound

	 |F(k)|≤ C(1+|k|)^N exp(2a_*|Im k|)

comes directly from (15). The exact vertical indicators are the right/left support endpoints with the appropriate sign, by the standard one-dimensional Fourier–Laplace support theorem; this can also be obtained by the Phragmén–Lindelöf theorem in the quadrants followed by Fourier inversion of a contour shift. To spell out the implication used here, if e.g. the indicator in the upper imaginary direction were <2a_*, choose a number σ strictly between them and multiply F by (z+i)^{-N-2} in the upper half-plane. The polynomial bound along the real axis and exponential rate along the imaginary axis, after multiplication by e^{iσz}, give bounds on the positive and negative quadrant boundaries. The function is of finite exponential type, so Phragmén–Lindelöf for a quadrant (opening π/2 and order one strictly below order two) bounds it throughout the upper half-plane. Thus the original F is bounded there by C(1+|z|)^{N+2}exp(σ Im z). Fourier inversion against a test function supported strictly to the left of −σ, with contour shifted upward, shows that the distribution vanishes there, contradicting the negative support endpoint −2a_*. The same argument in the lower half-plane, dividing by a suitable (z−i) polynomial factor, handles the right endpoint. The test-function transform in this contour argument decays by arbitrarily many powers along horizontal lines and exponentially with the chosen direction, since its support is separated from the claimed endpoint; hence the contour shift and limit are justified.

The classical Cartwright–Levinson zero theorem [4] now gives (2): the total radial zero count of a Cartwright function is asymptotic to the sum of its two vertical indicators divided by π, times the radius. Multiplicities are included. Here their sum is 4a_*. Multiplication by k^S in (15) changes only the multiplicity at zero, which cannot affect the asymptotic.

By §2.4 every common eigenvalue contributes at least double its minimum multiplicity to n_F(sqrt(r)). This includes z=0 because composition with k² multiplies the zero order by exactly two, and the extra k^S factor cannot reduce that order. Thus

	 2 N_cap(r) ≤ n_F(sqrt(r)),

and (1) follows. The count is for disks; no eigenvalue-angle assumption is needed. The exact type and zero asymptotic of F concern the whole auxiliary function, not just its zeros that happen to come from both half-line operators. The theorem does not assert that every auxiliary zero is an eigenvalue of either half-line problem.

If p=0 and the boundary data differ, G is the nonzero fixed initial Wronskian, so by (9) there are no common eigenvalues. This proves all cases of Theorem 1.

## 5. Real spectrum, nonreal boundary, and density-zero consequence

Let H₁=H and H₂=overline H, meaning conjugation by the usual antiunitary complex conjugation. Under this conjugation the potential and Robin coefficient are complex conjugated, and the real tail is unchanged. The spectrum of H₂ is the complex conjugate of the spectrum of H; conjugation also preserves every algebraic multiplicity, by antiunitary correspondence of the Riesz spaces and generalized chains.

Consequently a real eigenvalue of H is a common eigenvalue with exactly the same positive algebraic multiplicity in the two operators. Their coefficient difference is overline q−q, supported exactly where the imaginary part of q is nonzero, and any differing Robin coefficients are conjugates. Apply Theorem 1 with a_*=a_im. If q is real and the Robin coefficient is not, only the boundary conditions differ and no real eigenvalues occur. If the entire data are conjugation-invariant, H is self-adjoint and the sparsity assertion is not made. This establishes (3).

For the fractional-density consequence, take H₀=−∂²+x^m on the half-line with the same real separated condition as H (m>0), and write H=H₀+V with bounded complex multiplication V supported in [0,a]. The standard one-dimensional Weyl law for the real power-law reference is

	 N_{H₀}(r) ~ C_m r^α,
	 α=1/2+1/m,  C_m=(1/π)∫₀¹ sqrt(1−s^m) ds.              (18)

For completeness (18) follows by Dirichlet–Neumann bracketing after setting x=r^{1/m}s. The transformed semiclassical parameter is h=r^{−(1/2+1/m)}, and the threshold is 1 for −h²∂²+s^m. Partition a fixed bounded interval containing [0,1] into finitely many subintervals, compare with the constant infimum and supremum of s^m on each, and use the elementary free interval counts of order h⁻¹ ℓsqrt((1−s^m)_+)/π up to O(1) per interval. The rest of the positive half-line has potential ≥1+δ and contributes no eigenvalues in Neumann bracketing. Send h→0 first and then partition mesh→0. The reference Robin boundary, if non-Dirichlet, changes the count by at most one compared to Dirichlet, by the codimension-one form domain restriction and minmax principle. It does not change the leading term.

We justify that this real Weyl count transfers to the genuinely non-self-adjoint bounded perturbation including algebraic multiplicity. Shift H₀ and H by the same fixed real constant so that the reference is nonnegative. Such translations do not affect the following leading power. Let t>0. The positive heat semigroup of H₀ is trace class by (18), with

	 Z₀(t)=Tr(e^{−tH₀}) ~ C_m Γ(α+1)t^{−α},               (19)

which follows by integrating the counting function (18) by parts. The bounded perturbation Dyson expansion for e^{−tH} is norm convergent. Its nth term is the simplex integral of

	 e^{−t₀H₀}V e^{−t₁H₀} ... V e^{−t_nH₀},  Σ t_i=t.

Schatten Hölder with exponents t/t_i for the heat factors (and p=∞ if t_i=0) shows that this integrand has trace norm at most ||V||^n Z₀(t). Hence the expansion converges also in trace norm and

	 |Tr e^{−tH}−Z₀(t)| ≤ (e^{t||V||}−1)Z₀(t).            (20)

By the Lidskii trace theorem and the analytic semigroup spectral mapping theorem for a sectorial operator with compact resolvent, the trace of the heat semigroup equals Σ_j e^{−tλ_j}, counted with algebraic multiplicities. More explicitly, all nonzero eigenvalues of this compact semigroup are the exponentials of generator eigenvalues, with the corresponding algebraic multiplicities summed if exponentials coincide; the sectorial angle and bounded imaginary parts ensure no infinite coincidences at any fixed t. These standard analytic-semigroup facts may also be obtained by applying the Riesz functional calculus to the generator at isolated spectral points. Every eigenvalue obeys |Im λ_j|≤||Im V||∞, and Re λ_j bounded below by the form lower bound. Therefore for sufficiently small t the real part of e^{−tλ_j} is e^{−t Re λ_j} cos(t Im λ_j), between (1−O(t²))e^{−t Re λ_j} and e^{−t Re λ_j}, uniformly in j. The trace series is absolutely convergent (Lidskii and trace-class eigenvalue summability). In particular (20) gives

	 Σ_j e^{−t Re λ_j} ~ C_m Γ(α+1)t^{−α}.                (21)

The ordinary Karamata Tauberian theorem for Laplace transforms of nonnegative locally finite measures now gives N_{Re}(r)~C_m r^α for the measure putting the algebraic multiplicity at each real part of the eigenvalues. To fix harmless negative real parts, translate the variable by a lower bound before applying it. Since the imaginary parts are uniformly bounded and the real parts bounded below, the disk count has the same asymptotic; for example for large r, eigenvalues with Re λ≤sqrt(r²−||Im V||∞²) are in the disk, while all disk eigenvalues have Re λ≤r. This proves (4).

Comparison of α=1/2+1/m>1/2 with (3) proves the density-zero claim. No claim is made that the total count formula (4) applies to arbitrary complex Robin perturbations; the theorem's count (3) is valid for them independently. Likewise no claim of bounded complex modifications outside compact support is made.

## 6. Sharpness of the sqrt(r) order by exact matching

We give the construction in Theorem 3, with all formulas exact.

Fix a>0 and ω=π²/(4a²)>0. On the real tail x≥a take

	 v(x)=ω²(x−a)².

Its Dirichlet eigenvalues at a are ω(4n+3), n=0,1,2,…, by restricting the odd harmonic oscillator eigenfunctions and scaling. On the core take the constant baseline q₀=3ω, whose Dirichlet eigenvalues are

	 λ_j = (π j/a)²+3ω = ω(4j²+3), j=1,2,….              (22)

These are included exactly in the tail Dirichlet spectrum, using n=j².

We now make the core genuinely non-real while preserving the full core Dirichlet spectrum exactly. Let ψ be a real normalized first core Dirichlet eigenfunction (a positive multiple of sin(πx/a)), at eigenvalue λ₁. For any sufficiently small nonzero real ε (indeed any finite ε works for nonvanishing F₀), define

	 c=iε,    F₀(x)=1+c∫₀^x ψ(t)²dt,
	 Q(x)=q₀−2(log F₀(x))''.                               (23)

Since ∫ψ² lies in [0,1], F₀ has real part 1 throughout, so it has no zeros, and log F₀ can be taken as the continuous principal branch on the image. Derivatives in (23) are ordinary smooth functions. Q is analytic on [0,a]; it is bounded and genuinely non-real. Indeed ψ(x)=A x+O(x³) near zero with real A>0, so F₀=1+iε A²x³/3+O(x⁵), and

	 Q(x)=3ω−4iε A² x+O(x³)+O(x⁴),

whose imaginary part is nonzero for sufficiently small x>0. This calculation also shows the imaginary part is not identically zero. As a real-analytic function on (0,a), that imaginary part cannot vanish on a nonempty interval unless identically zero; thus its last support point is a, although this equality is not needed for the lower bound.

We recall and verify the elementary norming (double-commutation) transformation. For a regular solution u(x,z) of

	 −u''+q₀u=z u,   u(0)=0, u'(0)=1,

define

	 I(x,z)=∫₀^x ψ(t)u(t,z)dt,
	 b(x)=cψ(x)/F₀(x),
	 ~u(x,z)=u(x,z)−b(x) I(x,z).                        (24)

We claim ~u solves −~u''+Q~u=z~u with the same initial data, for all z∈C. Set ℓ=F₀'/F₀=bψ. Then Q=q₀−2ℓ'. Direct differentiation using the equation for ψ gives

	 −b''+Q b = λ₁ b.                                    (25)

One convenient verification is to write h=1/F₀, h'/h=−ℓ, h''/h=−ℓ'+ℓ², and b=cψh. Then (−∂²+q₀−2ℓ'−λ₁)(ψh)
	 = h[2ℓψ'−(ℓ'+ℓ²)ψ].
But ℓ'= (c/F₀)(2ψψ')−ℓ², so the bracket is zero. This proves (25) without division by ψ.

The Wronskian ψu'−ψ'u has derivative (λ₁−z)ψu and vanishes at zero, hence equals (λ₁−z) I. Compute the equation of ~u using (24):

	 (−∂²+Q−z)~u
	 = −2ℓ'u−(λ₁−z)b I+2b'I'+b I''.

Using I'=ψu, I''=ψ'u+ψu' and (λ₁−z)I=ψu'−ψ'u, this is

	 −2ℓ'u+2b'ψu+2bψ'u
	 = 2[(bψ)'−ℓ']u=0.

Thus the differential equation holds identically in z, including z=λ₁. Since ψ(0)=0, I(0,z)=I'(0,z)=0, the initial data are unchanged. Because ψ(a)=0, also b(a)=0, and

	 ~u(a,z)=u(a,z)                                     (26)

for every z. The core Dirichlet characteristic entire functions are therefore identical, so exactly the eigenvalues (22), with their original algebraic multiplicities, are preserved. No appeal to a generic complex inverse spectral existence theorem is needed.

Concatenate Q on [0,a] and v on [a,∞), with Dirichlet at zero. At λ_j both finite core and real tail have a Dirichlet solution vanishing at a. Their derivatives at a are nonzero because a nontrivial solution cannot have both traces zero. Scale either solution by a scalar to make derivatives coincide. The function obtained by joining them is C¹ across a and in the full form domain; the ODE holds on the two sides, and the matching derivative makes it a distributional solution across a with no point mass. Hence it is a genuine half-line eigenfunction at λ_j. All λ_j in (22) are distinct real eigenvalues.

It follows immediately that

	 N_real(r)≥ #{j≥1: ω(4j²+3)≤r}
	 = (a/π) sqrt(r)+O(1).

This proves (5). The potential can also be expressed as a bounded complex compact initial change of the globally real background ω²(x−a)² with Dirichlet at zero. The usual quadratic Weyl count is linear in r, by the same bracketing or midpoint shift of the oscillator. The density-zero upper theorem thus also shows that this example has infinitely many non-real eigenvalues, even though its infinitely many real eigenvalues attain the optimal square-root order.

There is a bounded discontinuity at the interface in general; the example is analytic on the core and tail separately and is perfectly within the L¹ hypotheses. No globally analytic or globally C∞ compact modification is claimed. The bound in Theorem 1 of 2a/π is an exact upper density from the auxiliary Cartwright function, while the explicit construction gives a lower coefficient a/π. We deliberately do not claim equality of these constants for actual eigenvalues.

## 7. Discussion and distinction from prior work

The method is the classical partial-inverse Wronskian idea sharpened into a quantitative density bound, not a new claim about the classical finite-interval Hochstadt–Lieberman theorem. The important distinctions are complex integrable potentials, arbitrary independent separated boundary lines (complex Robin included), a common confining half-line tail, and algebraic rather than merely simple eigenvalues. The exact support lemma keeps the bound in terms of the true last differing point, even if a larger known common-tail cutoff was supplied. The spectral consequence for reality is a direct application to a conjugate pair. It is not a restriction on whole-line PT-symmetric compact perturbations, since there the real tail on the other side supplies an energy-dependent matching line rather than a fixed left boundary. The general existence question Shin asks is not claimed to be unsolved or settled for the first time.

The norming transformation in §6 is classical in form, and is not claimed as new isospectral machinery [5]. What the construction supplies here is a literal compact-core example attaining the new square-root order by an exact arithmetic matching of its preserved finite-interval eigenvalues with those of a confining real tail. The comparison of (3) and (5) is a matching-exponent result only. No claim about the optimal constant in the real-eigenvalue count, the eigenvalue density on the whole line, or superexponentially decaying noncompact perturbations is required.

## References

[1] K. Shin, *Non-polynomial complex potentials*, 2015 AIM open problem 2015-24, direct original one-page statement:
https://nsa.fjfi.cvut.cz/problems/04_AIM_2015/2015-24/2015-24_AIM_Shin.pdf .
The workshop version is §14.1:
https://aimath.org/pastworkshops/nonselfadjointproblems.pdf .

[2] H. Hochstadt and B. Lieberman, *An inverse Sturm–Liouville problem with mixed given data*, SIAM Journal on Applied Mathematics 34 (1978), 676–680, classical half-inverse theorem for real finite-interval problems.

[3] F. Gesztesy and B. Simon, *Inverse spectral analysis with partial information on the potential, II. The case of discrete spectrum*, Transactions of the American Mathematical Society 352 (2000), 2765–2787. We use its classical partial-inverse context; Section 2 and Theorem 1.4/Section 5 concern real coefficients and finite intervals or the full line. Actual text read (1997 preprint): https://paperzz.com/doc/7081209/inverse-spectral-analysis-with-partial-information .

[4] Classical Cartwright–Levinson theorem, e.g. B. Ya. Levin, *Lectures on Entire Functions*, AMS 1996, Lecture 17; also P. Kusis, *A derivation of the Cartwright–Levinson theorem from the theorem of Kolmogorov*, Zap. Nauchn. Sem. LOMI 135 (1984), 76–86, https://www.mathnet.ru/eng/znsl4758 .

[5] Classical Gel'fand–Levitan / norming-constant modifications of one-dimensional Schrödinger operators; the exact transformation needed here was derived in §6, not imported. For the broader inverse spectral real harmonic half-line literature see D. Chelkak and E. Korotyaev, *The inverse problem for perturbed harmonic oscillator on the half-line* arXiv:math-ph/0508056, https://arxiv.org/abs/math-ph/0508056 .

## Verification and scoped priority receipt (2 January 2027 UTC)

Independent cold proof reconstructions by the discovery, prior, and director lanes passed the complete mathematical argument (37,607-byte manuscript): sectorial domain and tail uniqueness, analytic Dirichlet/Neumann trace gluing and exact eigenvalue algebraic pole order, Fourier-measure Volterra representation and support-endpoint noncancellation, Cartwright count, Dyson trace/Schatten estimate and Tauberian transfer, and the exact complex norming transformation and arithmetic core–tail matching. No optimal coefficient for actual real eigenvalues is asserted. The prior lane screened fresh WRS 14,045 and AIRR 5,322 whole-record aliases for complex confining potentials/common eigenvalues/real-spectrum rigidity/Cartwright, finding no exact matching work. Direct current targeted searches recovered classical finite-interval Hochstadt–Lieberman and Gesztesy–Simon partial inverse results and adjacent nonconfining scattering theory, but no exact half-line complex common algebraic spectral count or real-sparsity theorem. The director's fresh canonical repository alias screen for Shin potential/eigenvalues/AIM24 and complex-Weyl reality found no matching folder. All known method antecedents are explicitly credited. This is scoped priority review and independent internal mathematical checking, not a first answer to Shin's broad existence question or a claim of external peer review.
