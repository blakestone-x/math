# Equality and quantitative axial-volume deficit in the symmetric Firey Rogers–Shephard inequality, in all dimensions

Internally reviewed structural companion, December 25, 2026. Two independent mathematical cold audits passed: `Fradelizi-Symmetric-Firey-Equality-Axial-Deficit-Director-Independent-Cold-Audit-20261225.md` and `Fradelizi-Symmetric-Firey-Axial-Equality-Deficit-Independent-Cold-Audit-Predual2-20261225.md`. **The sharp inequality itself (Conjecture 4 of Fradelizi–Manui–Meyer–Ndiaye) was already established by Kotrbatý–Mouamine [2, Proposition 5.3, September 14, 2026]. The planar equality conjecture (Conjecture 5) also has an exact public Lean proof [3].** We claim neither original conjecture resolution as new. Our elementary geometric proof yields the full equality characterization in arbitrary dimension, a quantitative comparison of the finite-p deficit with the classical p=∞ deficit, and an equivalent explicit axial width condition. These are the proposed distinct contributions. No Lean/human verification of this companion is asserted.

## 1. Statements and scope

Let n≥2, K⊂R^n be a convex body with center of symmetry a and 0∈K. Put C=K−a, so C=−C and a∈C. For p∈(1,∞) let q=p/(p−1), S=2^{1/p}, and define the Firey sum by h_{K⊕_pL}(u)=(h_K(u)^p+h_L(u)^p)^{1/p} for convex bodies containing0. Write

    R_p(K)=|K⊕_p(−K)|/|K|,
    κ_{n,p}=Σ_{i=0}^n binom(n,i) Γ(1+i/q)Γ(1+(n−i)/q)/Γ(1+n/q).

This is the exact constant of [1, Conjecture 4], established for every centrally symmetric (possibly not origin-symmetric) K by [2, Proposition 5.3]. For a≠0, let H=a^⊥ and Q=P_H C, and put

    θ(K)= 2 ||a|| |Q| / (n |C|).

Here |Q| is (n−1)-dimensional Euclidean volume. If a=0 define θ(K)=0. In every case 0≤θ(K)≤1.

**Theorem (axial-volume deficit and full equality).** For all such K and all finite p>1,

    R_p(K) ≤ 2^{n/p}+(κ_{n,p}−2^{n/p}) θ(K).            (1)

The coefficient κ_{n,p}−2^{n/p} is strictly positive for n≥2. Consequently equality R_p(K)=κ_{n,p} holds **if and only if** a≠0 and

    |C|= (2||a||/n) |P_{a^⊥} C|.                        (2)

This is independent of p. Equivalently, for all y∈Q, the length of the axial fiber C∩(y+R a) must be exactly

    w_phys(y)=2||a|| (1−γ_Q(y)),                          (3)

where γ_Q is the Minkowski gauge of the origin-symmetric convex body Q in H. Thus (1) is quantitative in the normalized integrated axial width defect (the difference between |C| and the right side of (2)), not a Hausdorff distance stability claim.

Moreover, for the classical p=∞ body K⊕_∞(−K)=conv(K∪−K), which equals C+[−a,a], one has R_∞(K)=1+n θ(K). The exact deficit comparison is therefore

    κ_{n,p}−R_p(K) ≥ (κ_{n,p}−2^{n/p})/n · (n+1−R_∞(K)). (4)

In particular the finite-p equality cases are precisely the sharp classical p=∞ equality cases, with no dependence on finite p>1. The p=∞ bound n+1 itself and its volume argument are classical.

For dimension two this characterization specializes to the known answer of Conjecture 5 [3]: equality exactly for parallelograms with one vertex at 0. In higher dimensions the class is not restricted to parallelotopes. For example any centrally symmetric base Q in a hyperplane H and a nonzero perpendicular vector a give centered double cone C=conv((±a)∪Q), and K=C+a attains full equality by (3). This includes nonpolytopal examples for n≥3. The cube with a vertex at 0 is another instance.

## 2. Coordinate and union representation

First suppose a≠0. Use axial coordinates z=t a+y with y∈H. Euclidean volume equals ||a|| times the coordinate product measure dt dy. For the remainder of the proof use coordinate volumes V(D)=|D|/||a|| for full-dimensional bodies D written in this axial coordinate system. All ratios of full-dimensional volumes are unchanged. The projection Q and its Lebesgue measure on H are unchanged.

The centered symmetric body C has 0 in its interior, so Q is compact convex origin-symmetric and has interior in H. Each vertical fiber of C over y∈Q is an interval [l(y),u(y)] in the numerical t coordinate, with finite endpoints attaining their extrema. Convexity gives l convex and u concave. Symmetry gives l(y)=−u(−y). In particular u(0)=h, l(0)=−h for some h≥1 (because a∈C means (1,0)∈C). Write w(y)=u(y)−l(y)≥0. Both u and l are continuous on the relative interior of Q by standard convex/concave function continuity; their behavior on ∂Q is handled by direct convexity below. 

Let

    A_q={(λ,μ): λ,μ≥0, λ^q+μ^q≤1},
    B_q={(s,t)=(λ+μ,λ−μ): (λ,μ)∈A_q}.

These are compact convex parameter sets. The Firey difference F=K⊕_p(−K) satisfies

    F=∪_{(s,t)∈B_q} (s C+t a).                           (5)

Indeed the displayed union is compact as the image of C×B_q under (x,s,t)↦s x+t a. It is convex: a convex combination of s_i x_i+t_i a uses s=Σω_i s_i, t=Σω_i t_i in B_q and, when s>0, x=Σ (ω_i s_i/s)x_i∈C. If s=0, all positively weighted s_i vanish and t=0, so the combination is 0. Its support function is the supremum of λ h_K(u)+μ h_{−K}(u) over A_q, which by Hölder duality is (h_K(u)^p+h_{−K}(u)^p)^{1/p}, since both support functions are nonnegative. Compact convex sets are determined by support functions, proving (5) exactly. This argument also handles a=0 as an identity, though we treat that case separately at the end.

The largest s in B_q is S=2^{1−1/q}=2^{1/p}; equality uses λ=μ=S/2. Every s∈[0,S] is feasible by taking λ=μ=s/2. Define

    T(s)=max{|t|:(s,t)∈B_q},  0≤s≤S,
    H(r)=max_{(s,t)∈B_q, s≥r}(s+t−S), 0≤r≤S.

Swapping λ,μ makes the t interval for fixed s symmetric, compact and convex, so its endpoints are ±T(s). Therefore H(r)=max_{s≥r}(s+T(s)−S). As a maximum over compact feasible parameter sets H is well-defined. It is nonincreasing and Borel measurable, bounded, and H(r)≥0 because (S,0) is feasible. Also s+t=2λ≤2, while (s,t)=(1,1) is feasible. Thus

    H(r)=2−S>0 for 0≤r≤1.                                (6)

No differentiability of H is used.

## 3. Sharp fiber bound and volume comparison

The projection of F in (5) is S Q: it is the union of sQ, all contained in S Q and with S attained. Fix y∈S Q and set r=γ_Q(y). Feasible positive s in its fiber satisfy s≥r, equivalently y/s∈Q. The upper endpoint of the F-fiber is the supremum over these s of s u(y/s)+T(s), and the lower endpoint is the infimum of s l(y/s)−T(s). This follows directly from (5), since at fixed s the extreme t values may be chosen independently of the point in C. At y=0 one also allows s=0 as value0; it cannot cause a problem for the upper or lower estimates below. At boundary y∈S∂Q, only s=S is possible, also included. 

For s>0 feasible, concavity applied to y/S=(s/S)(y/s)+(1−s/S)0 gives

    S u(y/S) ≥ s u(y/s)+(S−s)h
             ≥ s u(y/s)+(S−s).

Similarly convexity of l and l(0)=−h gives

    S l(y/S) ≤ s l(y/s)−(S−s)h
             ≤ s l(y/s)−(S−s).

It follows for the two extreme endpoints of the F-fiber that

    u_F(y) ≤ S u(y/S)+H(r),
    l_F(y) ≥ S l(y/S)−H(r).                               (7)

If y=0,s=0, the extra value0 is covered by the same inequalities (u(0)=h≥1, l(0)=−h, H(0)≥0). The volume bound is therefore

    V(F) ≤ S^n V(C)+2∫_{S Q} H(γ_Q(y)) dy
         = S^n V(C)+2 |Q| J,

where

    J=(n−1)∫_0^S H(r) r^{n−2} dr.                        (8)

For the last equality use the exact sublevel volumes |{y:γ_Q(y)≤r}|=r^{n−1}|Q|, 0≤r≤S. Thus the integral of any bounded nonnegative Borel function of γ_Q is integration against density (n−1)|Q| r^{n−2}. In particular J>0 by (6).

For y∈Q with 0<γ_Q(y)=r≤1, put y_*=y/r∈∂Q. By concavity of w=u−l,

    w(y) ≥ (1−r)w(0)+r w(y_*) ≥ 2h(1−r).

At y=0 the same is immediate. Integrating over Q and using the same radial-volume identity gives

    V(C)=∫_Q w(y)dy ≥ (2h/n)|Q| ≥ (2/n)|Q|.              (9)

This proves θ(K)=(2|Q|)/(n V(C))≤1. Notice that no spherical symmetry of Q has been assumed.

## 4. The universal coefficient is exactly the prior cube coefficient

The source constant can be identified without evaluating J. Consider C_*=[−1,1]^n and a_*=(1,...,1), so K_*=C_*+a_*=[0,2]^n. In the above axial coordinates along a_*, H_*=a_*^⊥, one has explicitly for y in its projection

    u_*(y)=1−max_i y_i,  l_*(y)=−1−min_i y_i,
    Q_*={y∈H_*: max_i y_i−min_i y_i≤2}.

The gauge is (max_i y_i−min_i y_i)/2. The endpoints are affine on every ray from0, h_*=1, and the width is exactly 2(1−γ_Q*(y)). Consequently all inequalities (7) are equalities: for each feasible s, the respective concavity and convexity formulas above are identities, so taking extrema gives exactly (7), including y=0 (s=0 value direct). Equation (9) is also equality. Thus

    |K_*⊕_p(−K_*)|/|K_*|=S^n+nJ.                        (10)

By the already known cube equality [1, Theorem 7], the left side equals κ_{n,p}. For completeness its numerical expression has a straightforward direct derivation. Scale K_* to [0,1]^n. In an orthant with i positive and n−i negative coordinate directions, (5) or its equivalent sum by λK+μ(−K) gives precisely the region of absolute coordinate magnitudes with (max positive)^q+(max negative)^q≤1, with maximum of an empty group zero. Its orthant volume for 0<i<n is

    i∫_0^1 t^(i−1) (1−t^q)^((n−i)/q) dt
      = Γ(1+i/q)Γ(1+(n−i)/q)/Γ(1+n/q).

The cases i=0,n have volume1 and the same gamma formula. Sum over binom(n,i) orthants (boundaries null). This is exactly κ_{n,p}. In particular (10) yields κ_{n,p}−S^n=nJ>0.

Substituting this into the volume bound (8) gives

    R_p(K) ≤ S^n+2 |Q| J/V(C)
           = S^n+(κ_{n,p}−S^n) θ(K),

which proves (1) by explicit elementary geometric inequalities.

If a=0 then K=C=−C and F=S C, so R_p(K)=S^n. By κ>S^n, equality is impossible. Formula (1) holds exactly with θ=0. 

## 5. Equality characterization

If R_p(K)=κ_{n,p} for finite p>1, strict positivity κ−S^n and (1) force θ(K)=1. Thus a≠0 and V(C)=2|Q|/n, i.e. (2). Conversely suppose (2), and use the axial coordinates. Then (9) forces h=1. The nonnegative function w(y)−2(1−γ_Q(y)) has integral zero. Since both terms are continuous on the relative interior of Q, the difference is zero at every interior point (otherwise positivity on an open ball yields a positive integral). At any boundary point y_*, if w(y_*)>0 then for each t∈(0,1), concavity gives w(t y_*)≥2(1−t)+t w(y_*)>2(1−t), contradiction to the interior equality. Thus w is zero on ∂Q, giving (3) on all of Q in physical units.

On any boundary ray y=r y_*, 0≤r≤1, the separate inequalities

    u(y) ≥ (1−r)u(0)+r u(y_*),
    l(y) ≤ (1−r)l(0)+r l(y_*)

must both be equalities, because their difference equals the already known width 2(1−r). Therefore u and l are affine on each ray from0. Since h=1, for all y∈S Q and positive s≥r=γ_Q(y) the inequalities preceding (7) are equalities. At y=0,s=0 the direct limiting expression also agrees; at r=S only s=S occurs. Taking the endpoint extrema in (5) gives actual equality in (7). Thus (8) holds as equality, and (9) is already equality, so (10) and (1) give R_p(K)=κ. This argument proves the equivalence for every finite p>1. It also proves directly the equivalence between (2) and (3), with no regularity imposed on the boundary of C.

For n=2, Q is an origin-symmetric nondegenerate interval in H. In the equality case its endpoints have singleton fibers. By central symmetry they are antipodal points ±b in the (t,y) coordinate plane. Since u,l are ray-affine and the axial fiber over0 is [−1,1], the whole C is precisely conv(±a,±b), a nondegenerate parallelogram (a,b linearly independent). Translating by a gives K with vertex at0. Conversely such parallelograms are linear images of [0,1]^2 and attain κ by the known/explicit cube case. This recovers the exact planar Conjecture 5 result already proved in [3], but the full arbitrary-dimensional characterization (2)–(3) has additional content.

Finally the p=∞ sum is conv(C+a,C−a)=C+[−a,a]: convex combinations of the two translates give this Minkowski sum and conversely. For a≠0 it adds the interval [−1,1] to every axial fiber, extending each numerical width by2 on the unchanged Q. Consequently R_∞=1+2|Q|/V(C)=1+nθ. For a=0 the statement also holds as R_∞=1. Since θ≤1, the sharp classical bound n+1 follows. Its equality criterion is exactly (2). Rewriting (1) via R_∞ proves (4). We use the p=∞ identity only to identify the new finite-p quantitative comparison; no priority claim for the classical endpoint. For n=1 both ratios are explicit interval formulas; equality for p>1 means the origin is an endpoint, not an additional novelty claim.

## 6. Priority and references

[1] M. Fradelizi, A. Manui, M. Meyer, C.S. Ndiaye, *L_p-Rogers--Shephard type inequalities for L_p-zonoids and symmetric bodies*, arXiv:2607.03582v1, July3 2026, https://arxiv.org/pdf/2607.03582v1 . Exact Conjecture4 p4 (gamma-binomial denominator, not numerator; visually checked source), Theorem7 established for zonoids and equality for parallelotopes with a vertex at0, Corollary29 planar case, Conjecture5 p39 planar equality characterization. No new claim for either original conjecture.

[2] J. Kotrbatý and M.A. Mouamine, *Godbersen's conjecture and the L_p-Rogers-Shephard inequality*, arXiv:2607.20387v2, September14 2026, https://arxiv.org/pdf/2607.20387v2 . Direct Proposition5.3 (25), PDF page12, explicitly confirms [1, Conjecture4] all n and notes cube sharpness, but does not state full equality characterization for the symmetric inequality. Their general nonsymmetric sharp inequality and simplex equality (Theorem1.2) is a distinct established theorem also not claimed here. This reference is mandatory prior to the inequality portion of our proof. 

[3] KitaKen1, public Lean repository *Lean proofs for the symmetric L_p Rogers--Shephard conjectures*, https://github.com/KitaKen1/lp-rogers-shephard-conjectures-lean . Exact immutable commit c646c668c0568b8533bf5534abcf02aab4d2df72, file https://github.com/KitaKen1/lp-rogers-shephard-conjectures-lean/blob/c646c668c0568b8533bf5534abcf02aab4d2df72/lean/LpRogersShephardFC.lean#L108-L128 contains the exact Conjecture5 answer with original Formal Conjectures definitions and independent import. README documents standard-only axioms for Conjectures4 and5; we did not independently compile it here. The formal equality method concerns parameter fibers of the Firey sum, not the axial fibers of the original centered body; in the direct equality source https://github.com/KitaKen1/lp-rogers-shephard-conjectures-lean/blob/c646c668c0568b8533bf5534abcf02aab4d2df72/lean4web/LpRogersShephardEquality.lean it includes dimension-free necessary parameter-fiber length equality and extreme-point condition, then a planar endpoint rigidity proof. We credit the exact planar equality theorem as prior. We found no statement there identifying finite-p equality in arbitrary dimension by the ordinary axial volume condition (2), or giving the quantitative deficit comparison (4).

[4] W. J. Firey, *p-means of convex bodies*, Math. Scand. 10 (1962),17–24, DOI10.7146/math.scand.a-10510. Classical support-function sum definition and Hölder duality credited. Also related authors' separate arXiv:2606.07887v1 June5 2026 concerns equality of the general (not sharper center-symmetric) planar and locally anti-blocking inequality, with simplex equality. It does not settle the sharper symmetric all-d equality considered here. Additional classical p=∞ symmetric Rogers–Shephard bound and its prior elementary volume formula are not novelty claims.

Prior gate: direct source latest versions checked; original source ID2607.03582 and terms zero in WRS, as was adjacent2606.07887; targeted direct WRS queries on symmetric Lp Rogers Shephard sharp translated body and Firey axial fiber returned zero. Crucial traditional/indexed search and currently indexed Trough formal record nevertheless revealed [2] and [3], proving respectively the exact inequality and planar equality. Indexed related formal results (Yoo, Palomar Nov30, known Corollary29) concern prior planar bound/equality examples. No historical first priority is claimed for those. The proposed distinct all-dimensional exact geometric equality classification and deficit bridge were not found in direct primary sources inspected. Supplementary direct WRS searches for exact 2607.20387 and symmetric Firey difference axial volume equality, Firey difference body projection equality radial fiber width, and Lp Rogers Shephard axial volume deficit all returned zero. The exact Palomar JSON record PALOMAR-2026-11-30-000011-v1 and immutable source https://github.com/yooeonwoo/lp-rogers-shephard-lean/tree/591cc79c5125cebd90fcc62ad1d9cba81f6bb23d were independently inspected and confirm only the planar known inequality and sufficient parallelogram equality, not necessity or higher-dimensional classification. Priority provisional. No human peer review, expert endorsement, or Lean formalization is claimed for this companion.

**End candidate.**
