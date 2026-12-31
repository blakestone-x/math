# Noise chaos for Gaussian largest differencing: a counterexample to the proposed LDM stability

## Source and scope

D. Gamarnik and E. C. Kızıldağ, Algorithmic Obstructions in the Random Number Partitioning Problem, arXiv:2103.01369v1 (2 March 2021), subsequently Annals of Applied Probability 33 (2023). The actual preprint §1 p. 5 describes iteratively replacing the two largest numbers by their absolute difference; Definition 3.1 p. 20 formalizes stability via a Hamming error f plus a constant L times squared Euclidean input perturbation. Theorem 3.2 p. 21 uses a correlation cutoff 1 minus an inverse polylogarithm, sublinear f of order n/polylog(n), and fixed L. Section 3.2 p. 23 reports simulations under Gaussian perturbations and conjectures stability for suitable parameters; §5 p. 30 explicitly leaves its analytical behavior open. The author's presentation https://www.eren-kizildag.com/files/OGPinNPP.pdf#page=27 also labels LDM stability a conjecture. The source model allows real inputs, while classical number differencing usually works on nonnegative magnitudes. To avoid any ambiguity about preprocessing, we prove separate statements for both natural interpretations. Our results concern the LDM output partition, not its objective value or the general OGP theorem.

## Theorem

For each n let X,Y have independent coordinate pairs, each pair jointly centered standard Gaussian with correlation rho_n in [0,1). Set tau_n=sqrt(1-rho_n^2). Assume n tau_n tends to infinity.

In standard magnitude LDM, first take absolute values, apply greedy largest differencing, and convert the resulting partition back to the original signed inputs by multiplying the i-th sign by sign(X_i), respectively sign(Y_i). Denote the resulting partitions A(X), A(Y) in {-1,1}^n, allowing arbitrary choices of overall sign. Then

  |<A(X),A(Y)>|/n -> 0 in probability and in L^2.

Consequently Hamming distance divided by n tends to 1/2, even when minimized over overall signs.

Alternatively, initialize greedy largest differencing literally with the signed numbers X_i, selecting the two currently largest real numbers and inserting their absolute difference, and track the corresponding signed sum. For this convention,

  P(|<A(X),A(Y)>|/n > 1/2+epsilon) -> 0 for every epsilon>0.

In particular even orientation-minimized Hamming distance is at least (1/4-o_P(1))n. Both conclusions hold for every sequence n tau_n -> infinity; no assumption that tau_n -> 0 is needed.

## 1. Deterministic properties of differencing

Each active item represents a signed linear combination of the original coordinates on a disjoint set of leaves. Initially the support of each item is one coordinate. In the magnitude algorithm, apply this convention to the nonnegative magnitudes, and multiply all final coefficients by the original signs. When items with numerical weights a >= b merge, form the difference of their represented expressions, yielding numerical value a-b; this is already nonnegative. Equivalently form the absolute difference and orient the new expression to its value. Once two singleton items have been merged, their coefficients in every future expression remain opposite, since all later operations can only multiply their entire subtree by a common sign. In the magnitude convention this opposition holds in coefficients relative to the magnitudes, before multiplication by original signs. In the literal signed convention it holds directly for original signed-coordinate coefficients.

Almost surely no tie occurs throughout the algorithm. All possible active expressions are signed sums on disjoint nonempty supports. Their equality, or a zero expression, restricts the input to one of finitely many proper linear hyperplanes (in the magnitude convention restrict first to each orthant). Thus all choices of selected items are unique almost surely. The merge tree and relative signs are equivariant under coordinate permutations. Any overall orientation rule therefore satisfies A(Px)=s(P,x)P A(x) almost everywhere, for some sign s. For standard magnitude LDM and any diagonal sign matrix D, A(Dx)=s(D,x)D A(x) also holds, because the magnitude list is unchanged. The overall signs need not themselves be consistent or permutation invariant. We exploit only products of two linear observables of the output, in which they cancel.

## 2. A large family of early adjacent singleton pairs

Fix constants 0<c<C<infinity. Let the ordered list of original weights exceeding c be a_1>...>a_N>c, where weights are |Y_i| for magnitude LDM and Y_i for literal signed LDM. We show with probability tending to one that every adjacent gap in this list is strictly less than c.

Put R_n=sqrt(2 log n)-c/4. For large n partition [c,R_n] into intervals whose equal lengths lie between c/16 and c/8. The number of intervals is O(sqrt(log n)). In either convention, the weight density at positive values in this range is bounded below by the standard normal density at R_n, so each interval has probability at least (c/16)(2 pi)^(-1/2) exp(-R_n^2/2). Multiplying by n gives a lower bound diverging exponentially in sqrt(log n). Independence and a union bound show that every interval contains an observation with probability tending to one. Moreover, by the Gaussian tail bound and union bound, every original weight is at most sqrt(2 log n)+c/4 with probability tending to one. Adjacent observations in the occupied interval region therefore have gap at most c/4; any adjacent pair reaching the region above R_n has gap at most 5c/8. Any two observations exclusively above R_n have gap at most c/2. These estimates prove the assertion, including the extreme top gap.

On this event, the first floor(N/2) operations pair (a_1,a_2), then (a_3,a_4), and so on. Indeed every inserted difference is smaller than c, and all remaining original weights above c exceed every inserted difference and every other original. As long as there are at least two such originals, the next two largest active items must be the next two entries in the original list. This induction controls the dynamically changing greedy list, not just its original ordering.

Discard early pairs not lying entirely in [c,C]. At most a constant number of observations in [c,C] are lost at the two boundaries or the unmatched last entry. The lengths of the remaining adjacent pair intervals are disjoint and sum to at most C-c. Set eta_n=(n tau_n)^(-1/2), which tends to zero. Discard any pair with gap greater than tau_n eta_n. Their number is at most (C-c)/(tau_n eta_n)=o(n). Denote the resulting index-pair collection by E(Y), setting it empty on the exceptional event that some adjacent gap is not smaller than c. It is measurable with respect to Y alone and consists of disjoint pairs. LLN and the deterministic losses prove

  2|E(Y)|/n -> P(c<|G|<=C)

for magnitude LDM, and to P(c<G<=C) for literal signed LDM, where G is standard normal. Every good pair has gap at most tau_n eta_n, and its two final relative coefficients oppose.

## 3. Conditional swap cancellation

First consider magnitude LDM, and condition on Y. Let D=diag(sign(Y_i)) and Z=DX. Conditional on Y, the coordinates of Z are independent normals with means rho_n |Y_i| and variance tau_n^2. Let a denote the magnitude partition of |Y|, so that A(Y)=Da up to overall sign. Sign-flip equivariance gives DA(X)=A(Z) up to overall sign. Therefore the absolute overlap is exactly |sum_i a_i A_i(Z)|. For each good pair e=(i,j), a_i=-a_j, and its contribution is F_e(Z)=a_i(A_i(Z)-A_j(Z)). For literal signed LDM simply take Z=X and a=A(Y); the conditional means are rho_n Y_i, and the same pair contributions hold.

Let pi_e swap the two coordinates of e. If e and f are distinct good pairs, the permutation equivariance in §1 implies

  F_e(pi_e Z) F_f(pi_e Z) = - F_e(Z) F_f(Z)

almost everywhere. The possibly input-dependent global orientation multiplier cancels in the product. This uses disjointness of the pairs.

Given Y, denote the law of Z by mu. The swapped measure (pi_e)_# mu differs only by an exchange of the two means. Its KL divergence from mu is rho_n^2 gap(e)^2/tau_n^2, by the equal-covariance Gaussian formula. Pinsker's inequality gives total variation at most rho_n gap(e)/(sqrt(2)tau_n) <= eta_n. The selection of pairs does not invalidate this comparison because their indices and means are fixed once Y is conditioned upon.

For H=F_e F_f, |H|<=4, and the antisymmetry above yields

  2|E_mu H| = |E_mu H-E_(pi_e)#mu H| <= 8 TV(mu,(pi_e)#mu).

Thus |E_mu F_eF_f|<=4 eta_n, while E_mu F_e^2<=4. Expanding the square gives uniformly, including when the pair set is empty,

  E[(sum_(e in E(Y)) F_e)^2 |Y]/n^2 <= 4/n+4 eta_n.

Consequently the paired contribution divided by n tends to zero in L^2 and in probability. All unpaired coordinates have total absolute contribution at most n-2|E(Y)|.

For each fixed c,C, therefore, the magnitude algorithm satisfies that |overlap|/n exceeds 1-P(c<|G|<=C)+epsilon with probability tending to zero, for every epsilon>0. Taking c down to zero and C up to infinity establishes convergence to zero in probability; boundedness gives convergence in L^2. For literal signed LDM the analogous bound uses P(c<G<=C), whose supremum is 1/2. This proves both claims. For any two sign vectors their orientation-minimized Hamming distance equals (n-|overlap|)/2.

## 4. Consequence for the proposed stability

Choose tau_n=n^(-1/2) and rho_n=sqrt(1-1/n). Then rho_n=1-O(1/n) lies in the source Theorem 3.2 inverse-polylogarithmic correlation window for large n. Also

  E||X-Y||_2^2=2n(1-rho_n)=O(1),

and hence ||X-Y||_2^2=O_P(1). For every deterministic f_n=o(n) and bounded L_n, the quantity f_n+L_n||X-Y||_2^2 is o_P(n). The theorem gives orientation-minimized Hamming distance at least n/4-o_P(n) for literal signed LDM and n/2-o_P(n) for magnitude LDM. Accordingly the stability inequality fails with probability tending to one, including at the source's sublinear f and fixed L scales. This conclusion is insensitive to global orientation choices and to arbitrary tie-breaking on null sets. It excludes stability with the parameters applicable to the source OGP argument, not vacuous choices such as f=n or a narrower correlation window that does not contain the chosen perturbations. The argument does not disprove any general OGP theorem or decide what happens in the unresolved ultra-small window n tau_n=O(1). The source's numerical observations of near-zero overlap at perturbations much smaller than those considered here are not claimed as proved.

## 5. Attribution and priority scope

Direct checked primary arXiv:2103.01369v1 §§1, 3 and 5, and author slide above; standard Pinsker inequality and Gaussian KL formula are antecedents. Own repository exact source ID and largest-differencing-specific keyword search had no matching result. Raw WRS and AIRR index semantic checks for source ID, Karmarkar-Karp, largest differencing, random number partitioning found no match. Targeted recent/historical primary searches for largest differencing noise sensitivity, stability, overlap and Gaussian perturbations returned the source conjecture, simulations, and unrelated number-partitioning results, not an exact analytic theorem. Novelty is scoped to the analytic instability proved here; no claim of first numerical evidence, first noise sensitivity theorem in general, or characterization at smaller perturbations.
