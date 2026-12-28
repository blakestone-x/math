# Two-state environmental growth optimum for every weighted directed cycle and every migration graph containing one induced

Internally audited theorem, 28 December 2026 (two independent mathematical checks; no external review). This is a partial answer to Evidence Press §10 next project 1, not a priority claim on the original Benaïm–Lobry–Sari–Strickler conjecture or a characterization of all irreversible generators. All source frequency limits are credited to Monmarché–Schreiber–Strickler.

## 1. Statement and source

Fix any finite-dimensional irreducible real Metzler matrix Q with zero row sums (the row-function generator convention). Suppose its positive off-diagonal support contains an induced directed simple cycle of length k≥3, with arbitrary positive edge rates. Induced means that for the chosen k vertices the only positive off-diagonal entries within the vertex set are the successive cycle edges; edges to/from all other vertices are allowed. Then there exist two real diagonal potentials D_1,D_2 on all vertices such that

1. the spectral abscissae of A_i=Q+D_i are both exactly zero;
2. s((A_1+A_2)/2)<0;
3. both (a) equal-residence deterministic alternation with period 1/ω and (b) the quenched exponent of symmetric two-state Markov switching with transition rate ω have attained global maxima at finite positive ω, strictly above both limiting endpoints ω→0 and ω→∞.

Moreover the two potentials can have arbitrarily small nonzero contrast about one fixed (not necessarily zero) common baseline D_1, which may depend on Q. For every sufficiently small real ε≠0 the construction gives ||D_2(ε)−D_1||∞=O(|ε|), and its slow-frequency gain coefficient is strictly positive of order ε². In particular, a common further scalar shift makes the two endpoint exponents strictly negative while both models have positive growth at some finite frequency. No claim is made for fixed prescribed contrasts, small forcing around zero for every Q, or all irreversible migration matrices.

Primary source Monmarché–Schreiber–Strickler, *Impacts of Tempo and Mode of Environmental Fluctuations on Population Growth: Slow- and Fast-Limit Approximations of Lyapunov Exponents for Periodic and Random Environments*, arXiv:2408.11179v1, final Bull Math Biol 87:81 (2025), DOI10.1007/s11538-025-01443-z. Their Theorem 1 (direct HTML https://arxiv.org/html/2408.11179v1 lines 141–179, Eqs8–11) proves the slow overlap expansions and fast limit used below. Their §4.2 Proposition3 and §5 lines391–442 already give nonmonotonicity for equal-weight directed cycles with N=k environmental states; credit that original source, not new. Their line442 asks characterization of asymmetric migration producing interior optimum. Benaïm et al. 2024 JMB88:19, arXiv2311.04706v2 §3.7 Conjecture1, was already negatively answered by MSS, and completely classified in Evidence Press November 3 2026 manuscript, DOI10.5281/zenodo.23911074, https://evidencepress.org/releases/reversibility-frequency-reduction/ . Its Theorems A–C settle arbitrary smooth periodic and multi-state Markov universal iff detailed balance; Theorem D is a quadratic criterion for time-symmetric two-state weak forcing. Its §10 project1 asks which irreversible generators admit finite-amplitude two-state time-symmetric witnesses. He WRS-P004355-v1 December 8, https://worldresearchstate.com/research/papers/WRS-P004355/v/1/ , Theorem2 already constructs arbitrarily weak two-state witnesses on the equal-rate directed four-cycle. We do not claim that case new; this result gives every weighted directed cycle of length≥3 and induced-cycle containing irreducible supergraph.

All use the same mathematical Metzler model and diagonal potentials. If the migration convention instead uses column-sum-zero Q, transpose all matrices in this proof and relabel the cycle direction. The overlap product, spectral abscissae, slow and fast formulas remain unchanged.

## 2. Perron overlap construction for all weighted directed cycles

First restrict to the cycle alone. Write q_i>0 for rate from coordinate i to i+1 (indices mod k), so A(h)_{i,i+1}=q_i and set

  A(h)_{ii}=−q_i h_{i+1}/h_i,    h_i>0.

Then A(h)h=0 and A(h) irreducible Metzler, so 0 is its simple Perron root. It differs from the fixed migration generator only by diagonal potentials. A positive left eigenvector is ℓ_i=1/(q_i h_{i+1}): indeed (ℓ^T A(h))_i = ℓ_{i−1}q_{i−1} − ℓ_i q_i h_{i+1}/h_i = 1/h_i−1/h_i=0. Put a_i=h_i/(q_i h_{i+1}), so ℓ_i h_i=a_i. Conversely any a_i>0 with ∏ a_i=∏ q_i^-1 arises by selecting h_1>0 and recursively h_{i+1}=h_i/(q_i a_i), which closes by the product identity.

Set a_1=a_2=L, a_i=(∏q_j^-1/L²)^{1/(k−2)} for i≥3. For L→∞ the normalized weights p_i=a_i/Σa tend to (1/2,1/2,0,…). Fix y=(2,1,0,…,0), and let g_i=h_i e^{ε y_i}, so g_i/h_i=e^{εy_i}=x_i. The cross-overlap product between the two normalized rank-one Perron projections is invariant under any rescaling of h,g or their left eigenvectors, and equals

 R(ε) = [ (Σ a_i x_i)(Σ a_i/x_{i+1}) ] /
         [ (Σ a_i)(Σ a_i x_i/x_{i+1}) ]
       = E_p e^{ε y_i} · E_p e^{−ε y_{i+1}} / E_p e^{ε(y_i−y_{i+1})} .

This follows directly from ℓ(h)_i=1/(q_i h_{i+1}) and ℓ(g)_i=1/(q_i g_{i+1}). Expanding logarithms of finite moment-generating functions,

 log R(ε)=ε² Cov_p(y_i,y_{i+1}) + O(ε³).

Linear terms cancel; the coefficient is 1/2[Var(y_i)+Var(y_{i+1})−Var(y_i−y_{i+1})]=Cov. In the L→∞ limit the two equally weighted pairs are (2,1) and (1,0), so covariance=1/4>0. Choose finite sufficiently large L once. Then R(ε)>1 for every sufficiently small nonzero ε, with cross product log positive of exact order ε². The two diagonal potentials differ by O(ε), about fixed A(h). Their right eigenvectors are not proportional because y not constant. No small-q or rate symmetry assumptions.

The fast averaged cycle has negative spectral abscissa. More generally, any irreducible Metzler A,B with identical offdiagonal support and identical offdiagonal entries, s(A)=s(B)=0, positive right zero eigenvectors h,g not proportional, satisfies s((A+B)/2)<0. Let w_i=√(h_i g_i). Since A h=B g=0,

 ((A+B)w/2)_i/w_i
 = Σ_{j≠i} q_ij [ √((h_j/h_i)(g_j/g_i)) − ((h_j/h_i)+(g_j/g_i))/2 ] ≤0.

Strict for at least one row: if the ratio g_i/h_i were equal across every positive directed arc, strong connectivity would make all equal. Multiply by positive left Perron vector of (A+B)/2 to conclude strictly negative spectral abscissa. This proves the strict fast endpoint without importing a generalized strictly convex spectral theorem.

## 3. Robust transfer to every induced-cycle containing graph

Take the fixed cycle block C and its complement J. For fixed ε and η>0 form the full two-state matrices

 B(ε,η)= [ A(g(ε))    E  ;  F    G−η^-1 I ],

where E,F are the original offdiagonal blocks of Q and G is its fixed principal J-block, including its diagonal. A(g(ε)) replaces only the cycle diagonal, and because the cycle is induced no extra within-block positive arcs must be removed. ε=0 gives A(h). The whole B differs from Q by diagonal terms only and is irreducible Metzler for η>0.

We prove analytic persistence of simple Perron root and normalized overlap derivative near (ε,η)=(0,0), including the singular limit. Fix a small complex spectral circle |z|=r around zero separating the simple zero of A(h) from all other eigenvalues. For ε complex small the cycle eigenvalues near zero remain just one simple (in fact A(g(ε))g(ε)=0 identically). The complement resolvent (zI−G+η^-1 I)^-1 = η(I+η(zI−G))^-1 is holomorphic in η near zero and z on or inside the circle. Schur complement gives upper-left block of resolvent as

 [zI−A(g(ε))−E η(I+η(zI−G))^-1 F]^-1.

This exists on circle uniformly for (ε,η) small by continuity and invertibility at η=0. Other resolvent blocks follow by block inverse formulas and are holomorphic too, tending to zero outside cycle in the η→0 limit. Thus the Riesz projector P(ε,η)=(2πi)^-1∮(zI−B(ε,η))^-1dz extends holomorphically across η=0; there it equals diag(P_cycle(ε),0). Its rank is one by continuity/trace integer for η>0 small.

This branch is the full Perron root for real η>0 small. To check: for z in any fixed bounded disk the determinant Schur factor converges to det(zI−A(g)), giving the cycle eigenvalues near the cycle roots counted with algebraic multiplicity by Rouché. Any divergent root must belong to the leftward block: Gershgorin disks of rows in J have centers −η^-1+O(1) and bounded radii, while cycle rows stay bounded; for small positive η these sets are disjoint, and the separated disks contain their respective numbers of roots. Since the cycle zero has strict real-part gap, the unique branch near zero is rightmost. Denote it λ(ε,η), simple real, analytic via tr(BP) or root implicit equation. Subtract λ(ε,η)I from each state to set its Perron root to zero; this preserves the spectral projectors and all offdiagonal migration entries.

Define full cross-overlap R_full(ε,η)=tr(P(0,η)P(ε,η)), which is real positive for real η>0 and ε small, and analytic near (0,0). At η=0 it is exactly R from §2. For every η≥0, R_full(0,η)=tr(P(0,η)^2)=1. Its first ε derivative vanishes: differentiating P²=P gives P'P+PP'=P', so 2tr(PP')=tr(P')=0 because rank one is constant. Hence log R_full(ε,η) has zero constant and linear ε terms and analytic second-order coefficient tending to Cov_p>0. Choose a single sufficiently small fixed η>0, then for every small ε≠0 the normalized pair has log R_full>0 of order ε², as claimed. The normalized diagonal contrasts are O(|ε|) by analyticity at fixed η. Their positive right eigenvectors cannot be proportional: if same right line, the cross trace would equal one, contradiction. By §2's geometric mean AM–GM the fast average spectral root is strictly negative for each ε≠0.

If J is empty, §2 suffices without η. This transfer is exact at finite η, not a claim for infinitely hard outside barriers.

## 4. Growth at finite switching speeds

For two normalized matrices A_1,A_2 just constructed, write R=tr(P_1P_2)>1. Theorem1 of Monmarché–Schreiber–Strickler, Eq8 with each residence fraction 1/2 and frequency ω=1/period, gives

 Λ_periodic(ω)=ω log R +o(ω),     Λ_periodic(∞)=s((A_1+A_2)/2)<0

where the second equality means a limit, supplied by Eq9. For symmetric Markov switching with baseline transition rates 1 in both directions, invariant mass 1/2 each, Theorem1 Eq10 gives

 Λ_quenched(ω)=(ω/2) log R +o(ω),  Λ_quenched(∞)=s((A_1+A_2)/2)<0

by Eq11. Both limits at ω=0 equal zero and both are strictly positive at some sufficiently small finite ω.

For periodic switching, continuity of ω log spectral radius of product of positive matrix exponentials on (0,∞) gives attained global maximum above endpoints. For quenched Markov case an upper-semicontinuity argument is sufficient and avoids needing unproved differentiability. Couple consecutive pairs of residence lengths via independent Exp(1) variables E1,E2: each two-state cycle physical duration (E1+E2)/ω, product M_ω=exp(A_2 E2/ω)exp(A_1 E1/ω). These products iid across cycles. Standard subadditive/Furstenberg–Kesten theorem gives per-cycle top exponent κ(ω)=inf_{N≥1} N^-1 E log||M_{ω,N}…M_{ω,1}||, finite. Expected physical cycle length 2/ω, so physical quenched exponent Λ_quenched=(ω/2)κ(ω): law of large numbers for durations, with residual incomplete pair negligible by exponential-tail Borel–Cantelli and norm/inverse norm exponential bounds. Positivity ensures the top norm exponent agrees with growth from any strictly positive start, as in MSS Lemma2; equivalence for all nonzero nonnegative starts after the first positive-time irreducible propagator.

For ω in any compact positive interval each finite N expectation is continuous by dominated convergence using

 |log||product|| | ≤ C Σ_{j≤N}(E1_j+E2_j)/min ω

from both norm and inverse norm bounds; use subordinate Euclidean norm and invertible exponentials. Therefore κ is upper semicontinuous as infimum of continuous functions, and so is Λ on positive compact intervals (finite bounded locally by the same norm estimate). Since limits at both endpoints are below a strictly positive attained value, choose finite compact interval containing that value and exceeding all outside; upper semicontinuity supplies a global maximizer at an interior positive frequency. No assumption of uniqueness, strict unimodality or positive derivative throughout an interval. Finally a common scalar subtraction smaller than min of the two positive interior values makes both endpoint limits negative while preserving a positive intermediate value for both.

## 5. Prior and scope

Current December 28 conventional targeted searches for two-state directed cycle migration, weighted cycle overlap, finite-amplitude switching optimality, original authors' source and homepage yield source MSS, Evidence Press November 2026 full periodic classification and its explicit project1, and He four-cycle. Direct WRS current 13,646 records queries two-state migration, directed cycle migration, switching optima, cycle growth switching find WRS-P004355-v1 (full equal-rate four-cycle two-state construction, and annealed reversible migration result; credited), P000686-v1 (time-dependent common detailed balance), P000212-v1 (seasonal migration) and P000130-v1 (diffusion classification); no same all weighted induced unidirectional simple-cycle result. Evidence Press itself credits MSS N-state directed cycles and explicitly leaves finite-amplitude two-state classification open. Their own quantitative rotating forcing is not time-symmetric two-state. This is a narrow but structurally broad sufficient support class, not the whole project1. Unrefereed; negative priority searches are provisional. No claim of external review or formal theorem verification. Other irreversible motifs, including completely bidirected nonreversible supports, are not addressed.

Direct Diderot 326 submissions: migration, dispersal, frequency reduction, switching optima, Monmarché and 2408.11179 all zero matching papers. Current blakestone-x/math exact 2408.11179 and reversibility-frequency-reduction no hits, two-state migration only irrelevant heterogeneous coupon collector. No internal duplication detected.