# Beyond CHSH: exact Bell locality of the massive scalar vacuum for every fixed finite measurement menu at sufficiently large separation

2 January 2027.

## Abstract

We give a classical constructive criterion for full Bell locality of a finite nonsignalling behavior. Suppose joint probabilities are bounded above by a sufficiently high fractional power of the product of their marginals and below by a sufficiently low fractional power in the reverse direction, uniformly in the entries, and suppose the absolute difference from the product behavior is sufficiently small. For each fixed total number of individual outcomes in the two menus, these conditions imply an exact local hidden-variable representation; in particular, the threshold is independent of Hilbert-space dimension and of the particular measurements. The proof handles arbitrarily rare outcomes, including zero-probability outcomes, without division by a universal positive lower bound on their probabilities. We partition outcomes into groups by the logarithms of their marginal probabilities and remove the rarest groups successively, using explicit positive local subdistributions that match every cell involving a removed outcome. An elementary linear correction of an independent assignment distribution completes the construction.

Applying this criterion to the two-sided local-event estimates of Turturean [T26], we obtain a strengthened form of the finite-distance negative answer to the Werner–Wolf long-range vacuum Bell question. For the real massive free scalar field in 3+1 dimensions, for each fixed finite bound on the number of settings and outcomes, there exists a separation-to-radius threshold independent of the positive mass such that the vacuum behavior of arbitrary local POVMs within that bound is exactly Bell-local. The assertion concerns all Bell inequalities in each fixed finite scenario, not only CHSH. The threshold depends on menu size; we do not assert a single finite separation cutting off all arbitrarily large finite menus at once, do not assert separability or a local hidden state model, and do not assert absence of hidden nonlocality under filtering. The quantum-field estimates and the earlier CHSH theorem are imported from [T26], not re-proved or claimed as new.

## 1. Definitions and main comparison theorem

Let X and Y be two nonempty finite sets of measurement settings, and let A_x and B_y be finite nonempty outcome sets. A behavior is a collection of nonnegative real numbers

    p(a,b|x,y),   x∈X, y∈Y, a∈A_x, b∈B_y,

with sum over a,b equal to one for each x,y. It is nonsignalling if

    p(a|x)=Σ_b p(a,b|x,y),   q(b|y)=Σ_a p(a,b|x,y)

are independent of the other setting. Distinct occurrences of the same outcome symbol in different settings are regarded as distinct labels. Set

    N=Σ_x |A_x| + Σ_y |B_y|.

A local assignment is a function choosing one outcome a_x∈A_x for every x and one outcome b_y∈B_y for every y. A behavior is Bell-local if there is an ordinary probability distribution over these finitely many assignments whose (x,y) marginal is the given p(a,b|x,y). This definition is equivalent to satisfying every Bell inequality of the scenario, because the local set is the finite convex hull of deterministic assignments.

We will also use subnormalized behaviors: nonnegative arrays with constant total mass M≥0 in every context and nonsignalling marginals with sum M. A nonnegative measure over assignments induces such an array. Sums, differences whenever nonnegative, and positive scalar multiples preserve the linear nonsignalling identities.

Theorem 1 (finite-menu event-comparison criterion). Fix an integer N≥2, numbers 0<a<1 and K≥1, and 0<k≤1. There exist b∈(1/2,1) and ε>0 depending only on N,a,K,k with the following property. Every nonsignalling behavior of total outcome count at most N which, for all contexts and outcome labels, satisfies

    p(a|x)q(b'|y) > 0  ⇒
      k[p(a|x)q(b'|y)]^(1/a) ≤ p(a,b'|x,y)
                        ≤ K[p(a|x)q(b'|y)]^b,                     (1)

and

    |p(a,b'|x,y)-p(a|x)q(b'|y)| ≤ ε,                            (2)

is Bell-local. The variable b' is a Bob outcome label and is unrelated to the exponent b. One may replace the stated b by any larger exponent strictly below one. In particular, the criterion imposes no lower bound on positive marginal probabilities.

The proof gives explicit (very conservative) constants. Choose L>max{4,4/a}, R=L^N, and

    b > R/(1+R),   θ=b-(1-b)R>0.

Choose T>log N so large that all the following strict inequalities hold:

    2K exp(-θT) < 1/(8N²),                                      (3)
    (N/k) exp[-T(1-2/(aL))] < 1/4,                              (4)
    N exp(-T) < 1/4,                                            (5)
    24N exp[-T(1-2/L)] < 1/(4N²).                               (6)

Finally choose

    0<ε≤exp(-2RT)/(16N²).                                        (7)

Increasing b only makes the upper condition stronger and increases θ. These choices prove the theorem; no attempt is made to optimize them.

## 2. Grouping the marginal logarithms

Delete any outcome with zero marginal probability at its setting. All joint cells involving such an outcome are zero by nonnegativity and the marginal identities, so a local model for the reduced menus extends to the original ones by assigning zero weight to the deleted labels. Every reduced menu is nonempty. Continue to use N as an upper bound on the total remaining labels. For each outcome label i, let p_i denote its original strictly positive marginal on its own side, and put t_i=-log p_i≥0.

Every setting has some outcome of probability at least 1/N, hence at least one label with t_i<T. Sort all the t_i in increasing order, breaking equalities arbitrarily. Place all t_i≤T in a distinguished initial group, called the base. From left to right, place the next t_i in the current group if it is at most L times the maximum of that group, and otherwise start a new group. Equalities at zero cause no issue: they are in the base from the beginning. Write the resulting groups G_0,G_1,...,G_J in increasing t order.

The following facts are immediate by a finite induction, and include the edge cases of a singleton group or J=0.

* Every setting has at least one label in G_0.
* Every base label satisfies t_i≤RT: starting with maximum at most T, each further label appended to the base increases its maximum by at most a factor L, and there are at most N labels.
* Every nonbase label satisfies t_i>T. For all i,j in a single nonbase group, max(t_i,t_j)≤R min(t_i,t_j).
* At every boundary between consecutive groups, the minimum logarithm of the later group is strictly larger than L times the maximum logarithm of the earlier group. Consequently, if H is a union of initial groups and U is the remaining nonempty union of later groups, then with h=min_{i∈H}p_i, all i∈U satisfy both p_i≤exp(-T) and p_i≤h^L.

The important feature is the multiplicative gap in the logarithms and the bounded spread within each group. Arbitrary gaps in the probabilities themselves are allowed. No rational powers or discrete restrictions on probabilities occur.

For later estimates, whenever U is a union of removed later groups and H is the nonempty union of retained initial groups, a subdistribution of total mass at most Σ_{i∈U}p_i has mass M at most

    N min(exp(-T),h^L).                                          (8)

The inequality min(A,B)≤A^(1-r)B^r for 0≤r≤1 gives, first with r=2/(aL) and then with r=2/L,

    M ≤ N exp[-T(1-2/(aL))] h^(2/a),                            (9)
    M ≤ N exp[-T(1-2/L)] h².                                    (10)

These two estimates will control exact nonnegativity at each stage and the relative accuracy of the base. They are uniform even when h tends to zero.

## 3. The single-group removal lemma

We isolate the finite combinatorial step. Let P be a nonnegative subnormalized nonsignalling behavior of total mass m, and let certain outcome labels at each setting be marked rare, all others higher. Every setting must retain at least one higher label. Write P_i for the marginal of label i, and P_{ij} for the joint cell when i,j belong to opposite sides (their settings are understood). Assume all rare P_i>0 and

    Σ_{j rare on opposite side} P_{ij} ≤ η P_i
                  for every rare label i,                       (11)

where 0≤η≤1/(4N). The sum (11) runs over every opposite-side rare label, including labels at different settings. (Those cells are not a partition; the hypothesis deliberately controls the whole sum.)

Then there exists a nonnegative finite measure W on local assignments with the following properties.

(i) Every cell involving a rare label is matched exactly by W, with its original value P_{ij}; in particular every rare marginal is matched exactly.

(ii) Every assignment in the support of W has at most one rare label on Alice's side and at most one on Bob's side, and has at least one rare label in total.

(iii) The mass of W is at most Σ_{i rare}P_i.

No claim about its higher-higher cells is needed in this lemma. They will be bounded by its total mass in Section 4.

Proof. First consider an Alice rare label i at setting x. For each Bob setting y, the sum of its cells against Bob's higher labels is

    Σ_{j higher at y}P_{ij}
      = P_i - Σ_{j rare at y}P_{ij}
      ≥ (1-η)P_i.

There are at most N higher labels. Choose one, denoted d_i(y), for which

    P_{i,d_i(y)} ≥ (1-η)P_i/N ≥ P_i/(2N).                        (12)

The choice is defined for every y, including a setting with no rare labels. Similarly for every Bob rare label j and each Alice setting x choose a higher label e_j(x) with P_{e_j(x),j}≥P_j/(2N).

Phase A (assign every rare-rare pair). For each Alice rare i at x and Bob rare j at y, put mass P_{ij} on an assignment whose outcomes at x,y are i,j; at every other Alice setting x' take e_j(x'), and at every other Bob setting y' take d_i(y'). This is a legitimate deterministic assignment containing exactly the two advertised rare labels. Nothing depends on an actual external choice of settings: one full assignment is selected once.

The total mass of Phase A assignments containing i is Σ_{j rare}P_{ij}≤ηP_i. Thus for any one higher label j' on the opposite side that appears jointly with i in these assignments, the total allocated mass to that cell is at most ηP_i. Such a cell has j'=d_i(y') by construction whenever its setting is not the setting of the paired rare j; if it is the same setting then the cell is rare-rare, not higher. Hence (12) and η≤1/(4N) ensure no rare-higher cell has been overfilled. The identical argument uses e_j for higher-rare cells. Every rare-rare cell has been filled exactly once by the assignment constructed for that pair, because all Phase A assignments have exactly one rare label on each side.

Phase B (complete each rare singleton). For each Alice rare i at x, let

    ℓ_i=P_i-Σ_{j rare}P_{ij} ≥ (1-η)P_i > 0

be the remaining marginal. For each Bob setting y define nonnegative remaining higher-cell values by subtracting from P_{ij'} the Phase A assignment mass in the cell with i and higher j' at that setting. Their sum is exactly ℓ_i for every y. Indeed, the Phase A mass containing i is the same in every context, and the rare-rare cells at that setting have already been removed exactly. Therefore these remaining higher-cell values, divided by ℓ_i, are probability distributions over Bob's higher labels at each setting. Put a subdistribution of mass ℓ_i on full assignments with i at x, any fixed higher labels at every other Alice setting, and independent Bob higher choices with those prescribed probabilities at each setting. This simultaneously fills every remaining cell involving i. It never contains any other rare label. Do the same for each Bob rare label j with the sides interchanged. The two kinds of singleton assignments never share a rare label on the opposite side, and assignments introduced for another label on the same side never contain i. Thus we fill exactly the remaining desired rare cells, neither subtracting nor overwriting any rare cell previously filled.

The total mass of Phase A and Phase B is

    Σ_{i rare}P_i - Σ_{i rare Alice,j rare Bob}P_{ij}
      ≤ Σ_{i rare}P_i.

All weights are nonnegative, and every used assignment has a rare label. This proves (i)–(iii). Each of the product distributions in Phase B is an ordinary distribution on finitely many assignments and can be expanded into individual deterministic assignments if desired. ∎

## 4. Exact rare-group peeling

We now apply the lemma repeatedly to the groups of Section 2, starting with G_J and ending with G_1. All bounds below use the original marginal probabilities to define groups and compare masses. There is no reclassification after subtraction.

At a stage with retained groups G_0,...,G_j, the current residual P is the original behavior minus the sum of the previously constructed local subdistributions. The induction invariant is:

(i) P is a nonnegative subnormalized nonsignalling behavior with positive total mass; its cells involving labels in removed groups are zero.

(ii) Every retained marginal P_i is at least 3p_i/4, and every cell between retained opposite-side labels is at least 3/4 of its original value.

(iii) The total removed mass is at most the sum of the original marginal probabilities of all removed labels.

At the first stage this holds with removed mass zero. Suppose j≥1. Mark exactly the retained labels in G_j as rare. Every setting has a higher label in G_0. For any rare i,j' on opposite sides, set t=max(t_i,t_j'), u=min(t_i,t_j'). Then t≤Ru and u>T. The original event upper bound gives

    p_{ij'} / min(p_i,p_j')
      ≤ K exp[(1-b)t-bu]
      ≤ K exp(-θT).                                              (13)

Subtraction is nonnegative, so P_{ij'}≤p_{ij'}. The retained-marginal lower bound gives P_i≥3p_i/4≥p_i/2. It follows for either rare label that

    P_{ij'} ≤ 2K exp(-θT) P_i < P_i/(8N²).

Summing over at most N opposite-side rare labels proves (11) with η=1/(8N)≤1/(4N). Apply the removal lemma and subtract its measure W from the residual cells. By property (i) every cell involving a new rare label is now exactly zero. Property (iii) shows that the new total removed mass is still at most the sum of original probabilities over all removed labels, because at each stage P_i≤p_i. Previously removed cells are untouched: the assignments in W use only current retained labels.

We must verify nonnegativity of every cell not involving a removed label; one cannot assume this from the removal lemma alone. Let H=G_0∪...∪G_{j-1}, h=min_{i∈H}p_i. The **entire** sum of removed local measures, old and new, has total mass M satisfying (8)–(10) for this H. In particular, by (4) and (9),

    M < (k/4)h^(2/a).

Every original cell with both labels in H is at least k h^(2/a) by (1). Every original retained marginal is at least h, which is also at least k h^(2/a) because 0<h≤1, k≤1 and 2/a>1. The sum of removed measures can contribute at most its total mass to any one cell or marginal. Therefore every such residual cell and marginal is at least three quarters of its original value, simultaneously. This is an exact assertion, not an approximation. Its total mass is 1-M>3/4 by (5) and (8). The nonsignalling identities persist because they are linear and each subtracted measure is a local subdistribution with those identities.

This proves the invariant for the next stage and completes the induction. We end with a residual P^0 supported on base labels only and a nonnegative sum of full local measures of total mass M. The residual has total mass 1-M; all its positive-marginal labels in each setting lie in the base. If no group was removed, M=0 and P^0 is the original behavior.

## 5. Completion on the base

Put h=min_{i∈G_0}p_i≥exp(-RT). If any group was removed, then by (10),

    M/h² ≤ N exp[-T(1-2/L)].                                      (14)

The formula also holds when M=0. By (5) M<1/4. Normalize the residual P^0 by dividing by 1-M and call the resulting nonsignalling behavior Q. For a base cell or marginal event with original probability v in [0,1], the normalized residual probability has the form (v-r)/(1-M) for 0≤r≤M. Thus

    |(v-r)/(1-M)-v|≤M/(1-M)≤2M.                                  (15)

The same argument applies to each side's marginal, and by the induction invariant each Q marginal is at least p_i/2≥h/2. Write Q_{ij} and Q_i,Q_j for its cell and marginal probabilities. By (2) and (15),

    |Q_{ij}-Q_i Q_j|≤ ε+6M.

Since Q_iQ_j≥h²/4, (6), (7) and (14) give

    |Q_{ij}/(Q_i Q_j)-1|
        ≤ 4ε exp(2RT) + 24 M/h²
        < 1/(2N²).                                               (16)

Here if M=0 the same weak inequality follows directly. No uniform lower bound on the original rare labels was needed; only the base was selected to have such a bound.

Let π be the independent probability distribution over full base assignments with all individual setting marginals Q_i. On a base assignment λ=(a_x:x∈X,b_y:y∈Y), define

    w(λ)=π(λ) [
          1 + Σ_{x∈X,y∈Y}
             ( Q(a_x,b_y|x,y)/(Q(a_x|x)Q(b_y|y)) - 1 )
        ].                                                       (17)

There are |X||Y|≤N² summands, so (16) makes the bracket at least 1/2. The weights are nonnegative. Their total is one: every correction summand has mean zero under π by normalization of the corresponding joint table.

For a fixed context (x_0,y_0) and cell a,b, sum (17) over all assignments with a_{x_0}=a,b_{y_0}=b. The independent term contributes Q(a|x_0)Q(b|y_0). The correction for (x_0,y_0) adds exactly Q(a,b|x_0,y_0)-Q(a|x_0)Q(b|y_0). For any other correction, at least one of its two labels is summed against its marginal distribution: if only x is different, sum over a_x and use nonsignalling to obtain zero; if only y is different, sum over b_y; and if both are different the same argument applies or use normalization. Thus every other correction vanishes, and the desired joint cell is obtained exactly.

Hence Q is Bell-local. Multiply the weights (17) by 1-M and add the nonnegative subdistributions constructed by peeling. The resulting weights have sum 1 and reproduce the original cells in all contexts, including the deleted zero-probability labels. This is the local hidden-variable representation promised by Theorem 1. ∎

## 6. Application to the massive free scalar vacuum

We explicitly state the external mathematical input and do not claim to reproduce its field-theoretic proof.

Let D_R={(t,x)∈R^(1+3): |t|+|x|<R} and D_R+(0,L e_1) be the two equal-time double cones of radius R at spatial centre separation L>2R. For the real free scalar field of mass m>0, write A and B for their commuting local von Neumann algebras and ω for the vacuum state. Put s=L/R and μ=mR. From [T26, Lemmas 3–6, Theorems 3–5, and equations (44)–(50)] one obtains the following exact input.

For each fixed integer r_+≥2 (with b=1−1/r_+), there is a finite s_0(b), independent of μ>0, and functions K_+(s), K_-(s), q(s) independent of μ, with K_+(s)→1, K_-(s)→1 and q(s)→0 as s→∞, such that, for every pair of local effects 0≤E≤I in A and 0≤P≤I in B,

    ω(EP)^{r_+}
         ≤ K_+(s) [ω(E)ω(P)]^{r_+-1},                           (18)
    [ω(E)ω(P)]^{r_-}
         ≤ K_-(s) ω(EP)^{r_--1},                                 (19)
    |ω(EP)-ω(E)ω(P)| ≤ q(s),                                     (20)

where r_-=1/(1−a_0), a_0=2^-18. All constants are uniform over the local effects, not merely over fixed finite canonical systems. To see the parameter freedom precisely, [T26, Theorem 4] holds for **each** 1/2≤b<1, whereas [T26, Theorem 5] fixes a_0. Combining the weighted covariance bounds of those theorems with [T26, Theorem 3] and its finite-mode compression formulas gives equations (44)–(47) with arbitrary fixed integer r_+≥2 and the indicated r_-. In particular the forward bound uses ε_+(s)=(r_+−1)F_b s^-2 and the reverse bound uses ε_-(s)=2^(2a_0−1)J_0 s^-γ, γ=2(1−2^-17). With s sufficiently large depending on b, the resulting constants in (18),(19) can be taken exp(8r_+ ε_+(s)) and exp(2r_- ε_-(s)/a_0) respectively, both tending to one. [T26, Lemma 4] gives trace-distance control from the forward comparison and thus a vanishing q(s). The transfer from finite canonical systems to all bounded local effects uses the denominator-free continuous inequalities (18),(19) and [T26, Lemma 3], which is stated for effects and not restricted to projections. The scaling and uniformity in mass are exactly those of [T26, §II]. These are imported statements about the free-field vacuum; we do not require or use the CHSH-specific argument [T26, Theorem 2/Appendix A].

Taking roots and rearranging, (18),(19) imply

    K_-(s)^(-1/(r_--1)) [ω(E)ω(P)]^(1/a_0)
           ≤ ω(EP)
           ≤ K_+(s)^(1/r_+) [ω(E)ω(P)]^b.                        (21)

For all sufficiently large s the two scalar prefactors can be bounded below by 1/2 and above by 2 respectively. The fixed reverse exponent a_0 is small; this is why the forward exponent in our finite comparison theorem may need to be extremely close to one. The forward parameter is allowed to depend on N, which will cause no problem for a fixed finite menu.

Corollary 2 (all fixed finite Bell scenarios at large separation). For every integer N≥2 there is a finite constant C_N>2 such that, for all m>0,R>0 and L≥C_N R, and every pair of finite collections of local POVMs

    {E_{a|x}:a∈A_x}⊂A,   {P_{b|y}:b∈B_y}⊂B,

with total outcome count Σ_x |A_x|+Σ_y |B_y|≤N, the behavior

    p(a,b|x,y)=ω(E_{a|x}P_{b|y})                                  (22)

is Bell-local. The threshold depends only on N, not on mass, radius or the particular operators. It applies to arbitrary effects, not only dichotomic observables or projective POVMs.

Proof. Operators from the two spacelike-separated algebras commute, so their products are positive effects, and (22) is nonnegative. The resolution of identity in each POVM gives the normalization and exact nonsignalling marginal identities p(a|x)=ω(E_{a|x}), q(b|y)=ω(P_{b|y}). Fix N and use Theorem 1 with a=a_0,K=2,k=1/2. Choose a fixed integer r_+ so large that b=1−1/r_+ meets the requirement there and take ε from (7). By (18)–(21) uniformly in masses and measurements, a finite C_N can be chosen so that (1),(2) hold for all s≥C_N. Theorem 1 gives a local representation. ∎

For two fixed arbitrary bounded regions in Minkowski space, and translation of one of them along a fixed spacelike vector by distance L, the same conclusion holds once L exceeds a threshold depending on the regions, direction and N. Indeed a fixed Lorentz transformation changes the unit spacelike translation vector into the spatial vector (0,e_1). Both untranslated bounded regions in those transformed coordinates fit inside a common sufficiently large double cone of radius R (up to a common spacetime translation). Isotony then embeds their local measurements in the two congruent cones of the corollary. Vacuum invariance under the fixed Poincaré transformation and the corollary give the assertion; no extra regularity on the original bounded regions is needed beyond that used to define their algebras.

## 7. Scope and consequences

(i) The result gives a simultaneous uniform cutoff for all finite Bell inequalities within any prescribed scenario-size bound. Equivalently, for each fixed pair of finite settings/outcome cardinalities, all of their vacuum measurement behaviors are inside the corresponding local polytope at sufficiently large distance. The decomposition is exact for every individual behavior and uses only classical nonnegative assignment weights. It need not choose a single distribution simultaneously for infinitely many possible menus.

(ii) This strengthens [T26]'s CHSH conclusion, but does not supersede its difficult analytic estimates. [T26] is the essential field-theoretic input and already resolves the original bounded-region CHSH question. Our contribution is the new finite-probability comparison theorem and its all-fixed-finite-menu application. The earlier entanglement and distillability conclusions remain compatible with our result. Local filtering can condition on an arbitrarily rare event, in which case the event may no longer obey the hypotheses of Theorem 1 after normalization. Nor is a local hidden variable decomposition a separable state decomposition or a local hidden state model.

(iii) Since C_N is allowed to grow rapidly with N (our conservative choices exhibit such growth), we make no claim about all finite menus at one fixed distance, or about scenarios with growing N as distance increases beyond the bounds actually obtained. In particular, no statement about arbitrary bounded observables in multiple-copy tests across independent fields is claimed. The result as presented applies only to the setting 3+1 dimensions and positive mass of the imported theorem.

(iv) Theorem 1 applies independently of quantum theory whenever a nonsignalling distribution obeys the event bounds. It provides a finite positive construction instead of verifying a list of Bell facets or a numerical linear program. The two-sided powers and the possibility of choosing b sufficiently close to one are explicit conditions. We do not claim that an arbitrary fixed upper exponent b>1/2, or absolute closeness to product alone, would suffice uniformly over all menu sizes.

## References

[T26] David Turturean, *The vacuum Bell correlation of the massive free scalar field attains the classical bound for bounded regions beyond a finite separation*, October 2026, Physical Superintelligence working manuscript and letter, actual immutable primary PDF:
https://raw.githubusercontent.com/physical-superintelligence/oqp-batch-2026/7049357c42a8fe85262da08fdc10d57b4d9e67a0/oqp12-vacuum-bell-correlations/paper/oqp12-vacuum-bell-correlations.pdf
In particular §II, Lemma 3, Theorems 3–5, equations (44)–(50) and the CHSH-specific Theorem 2. The cited paper has separately released a Lean development; our new finite-menu theorem is not claimed to have been formally verified in Lean. No external peer-review status is claimed.

[WW01] R. F. Werner and M. M. Wolf, *Bell inequalities and entanglement*, Quantum Information and Computation 1 (2001), pp. 1–25; open-problem catalogue record:
https://oqp.iqoqi.oeaw.ac.at/bell-inequalities-for-long-range-vacuum-correlations

[VW05] R. Verch and R. F. Werner, *Distillability and positivity of partial transposes in general quantum field systems*, Reviews in Mathematical Physics 17 (2005), 545–576, arXiv:quant-ph/0403089. Distillability involves conditioning and is not the unfiltered Bell locality considered above.

## Verification status

The director and two independent research lanes cold-reconstructed the proof, including the exact cumulative removed-mass bound, both rare-pair and singleton allocation phases, and every base correction term. No mathematical gap was found. The imported analytic source and parameter flexibility were directly checked against the primary letter; the named larger-menu open problem was independently checked against the full manuscript. The current direct topic search and fresh 11:58 UTC WRS (14,045 entries) and AIRR (5,380 entries) title/abstract checks located no matching finite-menu criterion or large-separation all-fixed-menu theorem. These are scoped internal verification and priority checks, not external peer review or Lean certification.

### Source supplement: the named open follow-on in Turturean's full manuscript

In addition to the shorter primary letter [T26], the actual full manuscript at the same immutable commit is available at:
https://raw.githubusercontent.com/physical-superintelligence/oqp-batch-2026/7049357c42a8fe85262da08fdc10d57b4d9e67a0/oqp12-vacuum-bell-correlations/paper/full-manuscript/oqp12-vacuum-bell-correlations-full-manuscript.pdf
Its printed p. 53, §9, open problem (2), specifically asks for event-comparison criteria beyond the CHSH two-binary-settings case, including larger numbers of settings or outcomes. Theorem 1 and Corollary 2 above resolve that precise follow-on for every prescribed finite menu size, with a separation threshold depending on that size. The full source also separately leaves filtered outputs, growing regions and other fields/dimensions open; no all-menu-at-one-distance assertion or solution of those other parts is made here. The exact primary source scope was independently checked against the full PDF, not inferred from a catalogue title.

An optional exact standard-library Python diagnostic accompanies the manuscript. It replays both rare-level removals and the normalized-base construction on 16 rational nonsignalling tables with two settings per side and four outcomes per setting, rarity levels 10^-4 and 10^-40, and deliberately strongly nonproduct rare/higher conditional probabilities. All 64 cells per table are reproduced exactly and every local weight is nonnegative. This exercises the algebra and is not a proof of the uniform comparison constants.
