# The arbitrary polynomial thinning theorem for translated convex lattice annuli

Affirmative answer to the explicit weakening question of Colzani–Gariboldi–Gigante, *Variance of lattice point counting in thin annuli*, J. Geom. Anal. 31 (2021) 8903–8924, DOI https://doi.org/10.1007/s12220-020-00479-y, arXiv:1807.06889v1, Introduction after Theorem 1 (published Theorem 1.1). Reiterated in S. Schlie, *On the randomized lattice-point count problem*, arXiv:2611.16769v1, §4.2 after Theorem 4.9. Same translation-only model and original regularity hypotheses. Independent internal mathematical audits passed; priority provisional and no external peer review.

## 1. Theorem and relation to source

Let d≥2 and K⊂R^d be a convex body containing the origin in its interior, with C∞ boundary and strictly positive Gaussian curvature everywhere. For r≥1, 0<t≤r define the homothetic annulus
  A(r,t)=(r+t/2)K \ (r−t/2)K.
Let U be uniform in [0,1)^d and N(r,t)=#(Z^d ∩ (A(r,t)+U)). Then
  E N(r,t)=m(r,t)=|A(r,t)|
exactly. The following is a strengthening of the source's main variance theorem.

**Theorem.** For every α>0 (not only α>(d−1)/(d+1)), there exist constants C<∞, 0<β<1 depending on K,d,α such that for every r≥1 and every 0<t≤r^{−α},
  |Var N(r,t)−m(r,t)| ≤ C m(r,t)t^β.
Equivalently, any positive polynomial bound on the annulus thinning rate suffices. This includes regimes with mean tending to infinity, a positive constant or zero; the bound is relative and uniform. The original question whether the polynomial condition can be weakened therefore has an affirmative answer without changing any other hypothesis. This does not say arbitrary t→0 is sufficient; counterexamples with very slow thinning were already known in Parnovski–Sidorova and we have further exact-ratio variants. It proves second-moment equivalence, not the Poisson distribution conjecture.

The proof retains all of the source's classical Fourier analysis and its diagonal/remainder estimates. The new ingredient in this argument is high-order one-dimensional exponential-sum cancellation along lattice lines in finitely many local integer directions selected from the homogeneous support width. Homogeneity makes a nonzero high-order derivative tensor automatic at every nonzero point, despite the phase being degree one (and therefore linear in the radial direction). This replaces the source's Fourier lattice-bound estimate for its oscillating cross term.

## 2. Exact Fourier decomposition and prior diagonal terms

Define the homogeneous support function H(x)=sup_{y∈K} y·x on R^d, and let W(x)=H(x)+H(−x), the support function of K+(−K). Write κ(u) for the Gaussian curvature at the unique point of ∂K with unit outward normal u, and a(x)=κ(x/|x|)^{−1/2} for x≠0. Strict curvature plus smoothness ensures H,W,a smooth off the origin. H,W homogeneous of degree one, a homogeneous of degree zero, and c|x|≤H(x)≤C|x| since 0 is interior.

Mean is exact by tiling with shifted fundamental cubes. Parseval in the torus shift gives variance Σ_{n∈Z^d\{0}}|\hat 1_A(n)|², with Fourier convention e^{−2πi n·x}. Use directly Colzani–Gariboldi–Gigante 2021 Lemmas 2.2–2.5 (arXiv v1 Lemmas 2–5). Their formula, in this positive-support notation, is
  Var N=X(r,t)+Y(r,t)+Z(r,t),
  X=2π^{−2}r^{d−1} Σ_{n≠0}|n|^{−d−1}a(n)² sin²(πtH(n)),
  Y=2π^{−2}r^{d−1} Re[e^{−πi(d−1)/2} S(r,t)],
  S(r,t)=Σ_{n≠0}|n|^{−d−1}a(n)a(−n) sin(πtH(n))sin(πtH(−n)) e^{2πirW(n)},
  |Z|≤C m(r,t) r^{−1}t log(2+1/t),
  X=d|K|r^{d−1}t+O(m(r,t)t log(2+1/t)).
The sign of Y is positive in these formulas because the source writes its second sine using the negative support point dotted with n, which is −H(−n); its explicit preceding minus thus cancels. Only absolute magnitude matters below.

Those estimates need merely r≥1 and 0<t≤r; the stricter polynomial source hypothesis enters solely in its later analysis of Y. They follow from the uniform stationary phase expansion for the indicator, its differentiated remainder, and the diagonal lattice Riemann sum; we credit the cited prior, not claim these parts as new. The mean satisfies m(r,t) comparable to r^{d−1}t for 0<t≤r, and
  m(r,t)=d|K|r^{d−1}t [1+O((t/r)²)]
by the binomial expansion. Thus it remains to prove
  |S(r,t)|≤C t^{1+β}
uniformly for 0<t≤r^{−α}, r≥1. We do this next; the target theorem follows by taking β≤1/2 so all displayed prior error terms are O(m t^β).

## 3. Homogeneous support width has a nonzero derivative of every order ≥2

We give the geometric fact ensuring the derivative test can be applied in a suitable lattice direction at every point (no exceptional zero-gradient directions need to be removed).

**Lemma 1.** For every integer k≥2 and x≠0, the symmetric k-linear tensor D^k W(x) is not zero. Consequently some primitive integer vector v∈Z^d satisfies D_v^k W(x)≠0.

Proof. For a C∞ strictly convex body with positive Gaussian curvature, the gradient of its homogeneous support function maps a unit vector u to the boundary point of outward normal u, and the differential restricted to u^⊥ is the inverse shape operator, positive definite there. More explicitly, for differentiable H the unique maximizing point realizes ∇H(u); the derivative of the normal map at this point is the positive-definite shape operator from tangent space (identified with u^⊥) to u^⊥, and its inverse is the differential of the inverse Gauss map. Thus D²H(u)[z,z]>0 if z∈u^⊥\{0}. The same holds for H(−·) by the chain rule (two minus signs), and therefore for W, and at nonunit x by homogeneity. Since d≥2 choose a nonzero z⊥x. From degree-one homogeneity,
  D²W(sx)[z,z]=s^{−1}D²W(x)[z,z], s>0.
Differentiate k−2 times in the scalar s at 1:
  D^k W(x)[x,…,x,z,z]= (−1)^{k−2}(k−2)! D²W(x)[z,z] ≠0.
Here x occurs k−2 times. The symmetric multilinear tensor is therefore nonzero. Its pure evaluation polynomial v↦D^kW(x)[v,…,v] cannot vanish identically by polarization. A direction with nonzero evaluation has an open neighborhood with the same property, so choose a rational vector there and rescale to a primitive integer vector (nonzero). This proves the lemma.

## 4. One-dimensional exponential sum bound and finite local slicing

Fix α>0. Choose an integer k≥3 with k−1>2/α, and set q=k−1−2/α>0. All constants below may depend on α via k. On the compact annular set {1/2≤|y|≤2}, Lemma 1 and continuity give a finite open-ball cover such that for each ball B_i, whose closure stays away from 0, some fixed primitive integer direction v_i and constants c_i,C_i>0 have
  c_i≤|D_{v_i}^k W(y)|≤C_i
throughout its closure (shrinking the initial neighborhood, then finite subcover). Choose smooth compactly supported cutoff functions subordinate to these balls whose sum is one on the compact annulus; these are obtained by a standard finite smooth partition of unity. Bounds on all fixed support derivatives and amplitude derivatives are uniform on these finitely many balls. Since the derivative lower bound on each closed ball is positive, for all real η of sufficiently small magnitude the same property holds (with e.g. c_i/2, 2C_i) for
  W_η(y)=W(y)+η(s_+H(y)+s_-H(−y)),  s_±∈{−1,1}.
In particular all these derivatives have fixed sign on their corresponding convex balls. These facts use no analyticity assumption.

We use D.R. Heath-Brown, *A new k-th derivative estimate for exponential sums via Vinogradov’s mean value*, arXiv:1601.04493v3, Theorem 1, Proc. Steklov Inst. Math. 296 (2017), 88–103, DOI10.1134/S0081543817010072. Its exact statement (in our notation): for k≥3, f∈C^k on an interval of length N, and derivative magnitude bounded between Λ and AΛ with constant sign,
  |Σ e^{2πif(n)}| ≪_{A,k,ε} N^{1+ε} [Λ^{1/(k(k−1))} + N^{−1/(k(k−1))} + N^{−2/(k(k−1))}Λ^{−2/(k²(k−1))}]
for every fixed ε>0. Negative sign is treated by conjugation. We will apply it to integer endpoints or partial intervals; trimming/adding at most two endpoints changes the sum by O(1).

Let M=1/t, and assume H_0≥M^{1/2} is a dyadic length scale (we denote this positive scale by L hereafter to avoid confusing it with the support function H). Since t≤r^{−α}, we have
  1≤r≤M^{1/α}≤L^{2/α}.
Inside the dilation L B_i, consider a line in a coset of Z v_i in Z^d, i.e. points n=n_0+jv_i, j∈Z. The phase f(j)=r W_η(n_0+jv_i) has kth derivative
  f^{(k)}(j)=r L^{1−k} D_{v_i}^k W_η((n_0+jv_i)/L)
by homogeneity. For any interval contained in the dilated ball, magnitude is comparable (fixed c_i,C_i) to
  Λ_L=r L^{1−k},  L^{1−k}≤Λ_L≤L^{−q}.
The interval length is at most C L since the ball is fixed and v_i fixed nonzero. We claim all sums over such intervals, including all their subintervals, have bound O(L^{1−γ}) for some γ>0 independent of r,t,L,η and the coset (for allowed sufficiently small η).

Indeed for intervals with N≥1, after inserting the derivative bounds into Heath-Brown's formula, each factor N with positive exponent may be bounded by C L. All the total N exponents in the three terms are positive for k≥3. The three terms are then respectively
  O(L^{1+ε−q/(k(k−1))}),
  O(L^{1+ε−1/(k(k−1))}),
  O(L^{1+ε−2/(k(k−1))+2(k−1)/(k²(k−1))})
      =O(L^{1+ε−2/(k²(k−1))}).
Choose ε less than half the minimum of q/(k(k−1)), 1/(k(k−1)), 2/(k²(k−1)). The result follows with γ equal to half that positive minimum, or a smaller fixed positive number. For intervals of length below 1 or endpoint trimming, bound O(1) directly. This also handles small L≥1 by increasing constants. Note the modern kth derivative estimate is used with its third term, not a weaker classical kth derivative formula which need not be nontrivial when Λ_L is as small as L^{1−k}.

If a smooth amplitude B(y) supported in B_i has sup norm and directional first derivative bounded by C D for some D≥0, then its restriction along the same lattice line n_0+jv_i, scaled by L, has sup norm O(D) and total variation O(D): derivative with respect to j bounded by C D/L and j interval length O(L). Abel partial summation using our uniform subinterval bound gives a weighted sum O(D L^{1−γ}). The number of different lattice lines meeting L B_i is O(L^{d−1}). To see this, extend the fixed primitive integer vector v_i to a unimodular integer basis of Z^d (elementary Bézout/Smith normal form). The other d−1 integer coordinates label the line cosets and range over O(L) values each on a bounded dilation of B_i. Thus the total summed over lines is O(D L^{d−γ}). This is uniform for finite cutoffs and all allowed signs/η.

## 5. Dyadic cancellation of the cross term

Choose a smooth dyadic decomposition of unity ψ(n/L) for L=2^j, j≥0, on all lattice vectors n≠0. Its pieces are supported where 1/2≤|n|/L≤2; one may construct ψ(y)=χ(|y|)−χ(2|y|), with smooth χ=1 on [0,1], zero on [2,∞) and sum telescoping for |n|≥1. All derivatives bounded in scaled variables. Write S=Σ_L S_L with each dyadic summand. All original series converge absolutely since sin and a bounded and Σ_{n≠0}|n|^{-d−1}<∞.

Let L<M^{1/2}. Absolute bounds |sin(πtH(±n))|≤C tL and a bounded give
  |S_L|≤C L^d L^{−d−1}(tL)^2=C t²L.
Summing over such dyadic L gives O(t²M^{1/2})=O(t^{3/2}).

For L≥M^{1/2} apply §4 on each finite partition piece in the scaled annulus, writing y=n/L. Extract factor L^{−d−1}. There are two cases.

(i) z=tL≤1. Treat the sine factors as amplitude. On compact y away from zero,
  B_z(y)=ψ(y)χ_i(y)|y|^{−d−1}a(y)a(−y) sin(π z H(y))sin(π z H(−y))
is C¹ bounded by C z², including along any fixed v_i, because sin(π z H)=O(z) and its gradient in y is O(z), uniformly. Apply §4 with D=z² and η=0, multiply back L^{−d−1}, sum the finite partition:
  |S_L|≤C z² L^{-1−γ}.

(ii) z=tL>1. Expand the product of sine factors into four exponentials with coefficients of modulus 1/4. In each, absorb sine phases into the main phase:
  e^{2πirW(n)} e^{πit(s_+H(n)+s_-H(−n))}
    =e^{2πirW_η(n)},   η=t/(2r),   s_±∈{−1,1}.
For sufficiently small t≤t_0(K,k), this η is uniformly small since r≥1. The remaining amplitude ψ(y)χ_i(y)|y|^{-d−1}a(y)a(−y) has fixed C¹ bound, independent of z. Apply §4 with D=1 to each sign term and partition, obtaining
  |S_L|≤C L^{-1−γ}.
This key phase absorption avoids uncontrolled amplitude derivatives at frequencies L≫1/t.

For t≤t_0, combine the two cases in the common form
  |S_L|≤C L^{-1−γ} min(1,(tL)²), L≥M^{1/2}.
Since L^{-γ}≤M^{−γ/2}=t^{γ/2}, and
  Σ_{dyadic L≥1} L^{-1}min(1,(tL)²)≤Ct
(split at L=1/t and sum two geometric series),
these high-frequency shells total O(t^{1+γ/2}). Including the low-frequency shells proves |S|≤C[t^{3/2}+t^{1+γ/2}]. Hence choose β=min(1/2,γ/2)>0. If t∈[t_0,1], use the absolute shell bounds |S|≤Ct, absorbing the factor t^{-β} into a constant t_0^{-β}. All r≥1 and t≤r^{−α} therefore satisfy the claimed uniform bound. We have not imposed an implicit lower bound on t.

## 6. Conclusion and limitations

The cross-term bound gives |Y|≤Cr^{d−1} t^{1+β}≤C′m(r,t)t^β. The prior diagonal and error bounds of §2 give the same relative scale because t log(2+1/t)=O(t^β) when 0<β≤1/2, and r≥1. The mean expansion differs from the diagonal leading term by O(m(t/r)²)=O(m t^β). This proves the full theorem, with uniform constants, for every α>0.

The source's rate condition α>(d−1)/(d+1) is therefore replaced by any positive exponent. In particular for fixed d and α arbitrarily small, t=r^{−α} can correspond to much larger windows in terms of mean than the previously proven range. No rotations, additional randomness, real-analytic boundary, central symmetry, arithmetic genericity, special lattice directions, or dimension restriction beyond d≥2 were added. We use only the source's smooth, everywhere positive curvature hypotheses and the standard modern kth derivative estimate. The same proof also works for an arbitrary fixed full-rank lattice (replace Z^d by the dual lattice and integer line directions by its lattice vectors; normalize mean by covolume), but the source theorem here is stated only for Z^d and we do not need that extension.

This does not prove arbitrary subpolynomial-width asymptotics; critical slow-width counterexamples for d≡3 mod4 already known by Parnovski–Sidorova, and the distinct companion provides exact nonunit ratios in every d for particular subpolynomial-width spherical examples. The variance result cannot by itself establish a Poisson limit, convergence of higher factorial moments, or even a CLT in growing-mean regimes.

## 7. Source and prior check

Colzani–Gariboldi–Gigante's 2021 Theorem1.1 and corresponding arXiv:1807.06889v1 Introduction explicitly ask whether the condition with exponent α>(d−1)/(d+1) can be weakened. Schlie arXiv:2611.16769v1 §4.2 immediately after Theorem4.9 repeats the same question in the translation-only model. Both primary texts inspected directly. The precise Fourier decomposition and diagonal estimates used above are from CGG arXiv v1 Lemmas4–5 and published Lemmas2.4–2.5, credited; only the new cross-term analysis is identified as the contribution of this proof. The modern derivative estimate is directly from Heath-Brown arXiv:1601.04493v3 Theorem1, credited, itself depending on the Vinogradov mean value theorem breakthroughs of Wooley and Bourgain–Demeter–Guth. The classical geometric support Hessian identity and homogeneity/polarization are standard; we claim the specific combination applying them to the thin-annulus cross term, not their discovery.

Parnovski–Sidorova, *Critical Dimensions for Counting Lattice Points in Euclidean Annuli* (2010), DOI10.1051/mmnp/20105401 §5 gives order bounds in spherical cases and exceptional slower-than-power regimes; it does not give the exact variance coefficient for arbitrary convex K and all positive polynomial thresholds. Other random radius or spherical surface annulus problems are distinct. Conventional searches 26 Dec 2026 on exact CGG title, improved alpha thresholds, derivative-test methods, and related variance results found these prior works but no direct matching theorem. Schlie's November 2026 survey still labels the threshold weakening open. Exact internal repository source check found no matching packet; priority remains provisional and specialist archives incomplete. No external approval, no formal Lean claim.