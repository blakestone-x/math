# The failure of the cycle-balance removal conjecture persists for every positive weak-competition pair

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `bbde36420828d48e74260f3900a2564848fb3056231b59f3d4d43c327548a800`. Formal lane second proof and combined geometry receipt independently check this transfer.


Internally mathematically audited, 26 December 2026; priority provisional. Companion to Chen–Shi–Shuai–Wu strict rational three-patch counterexample exact 8804B SHAefb3b12840f484cec83fd0b6e18b917c678fbc3e9cee7a5e0088074370f0c29d. Same source Nonlinearity35 (2022)817–842 DOI10.1088/1361-6544/ac3c2e arXiv2101.02265v2 https://arxiv.org/pdf/2101.02265 final discussion p32 conjecture Theorem3.2 without A3. This substantially strengthens the counterexample to **every prescribed b,c>0 with 0<bc≤1**, arbitrarily weak interspecific competition. Three patches suffice; all off-diagonal migration rates may be strictly positive. We prove instability of a positive coexistence equilibrium, not a full classification of stable coexistence or all possible long-time trajectories. No new named-problem count or priority claim.

## 1. Statement and exact parameters

Fix any b,c>0, bc≤1. Choose K≥4 with K>(3−2bc)/sqrt(bc). For 0<δ<1 put
 t=K³/(2δ), s1=δ/(4tK), s3=δ/K.
Let H>0 be a parameter to be sent to infinity at fixed δ. Define cyclic connection matrix L by migration rates s1 from 1 to 2, H from 2 to 3, s3 from 3 to 1, all other off-diagonal rates zero, and each diagonal minus its outgoing rate. Take dispersal coefficients μu=1, μv=t and desired equilibrium
 U=(1,K²/(2H),K), V=(K,δ/(tH),1).
Every coordinate and rate prescribed is positive, L is irreducible with zero column sums, and is not cycle balanced. As in main proof, choose
 p_i=U_i+cV_i−μu(LU)_i/U_i,
 q_i=bU_i+V_i−μv(LV)_i/V_i.
These make (U,V) an exact equilibrium in the source ODE (1.3).

To verify source p,q>0 at **every** H and small δ, write incoming ratio rates a_i=μu l_(i−1) U_(i−1)/U_i and z_i=μv l_(i−1) V_(i−1)/V_i, cyclic l=(s1,H,s3). Direct substitution gives
 (a1,a2,a3)=(δ, 2s1H/K², K/2),
 (z1,z2,z3)=(K/2,tH/4,δ).
Thus p_i=U_i+cV_i−a_i+μu l_i and q_i=bU_i+V_i−z_i+μv l_i.
For i=1, U1−a1=1−δ>0, V1−z1=K/2>0; remaining terms positive. For i=2, a2=2s1H/K²<H since s1=δ/(4tK) and K≥4,δ<1, t>1; z2=tH/4<tH. For i=3, U3−a3=K/2>0, V3−z3=1−δ>0. Therefore all resources are strictly positive. In particular no illegitimate negative growth or singular limiting parameter enters the actual finite model.

## 2. A two-dimensional transfer product

At the equilibrium let J be source Jacobian and M its similar matrix obtained by ratio coordinates (divide the first species perturbations by U and second species perturbations by −V). After ordering coordinates patch-by-patch, the diagonal block of −M in patch i is
 B_i = [[U_i+a_i, −cV_i], [−bU_i,V_i+z_i]],
 and block from previous patch i−1 into i is −E_i with E_i=diag(a_i,z_i). No other blocks.
Every B_i invertible with positive determinant:
 det B_i=(1−bc)U_i V_i+a_i V_i+z_i U_i+a_i z_i>0.
Let R_i=B_i^-1 E_i. Multiplying rows of blocks by B_i^-1 shows
 det(−M)=(∏_i det B_i) det(I−R_3 R_2 R_1).                 (1)
To see the order and sign directly, write the normalized matrix in patch order:
 [[I,0,−R1], [−R2,I,0], [0,−R3,I]].
Eliminate the second block's first-column entry by adding R2 times row block1, then eliminate third block's second-column entry by adding R3 times the updated row block2. Result is block upper triangular with last diagonal block I−R3R2R1 and first two identity; these row additions preserve determinant.

Thus it suffices to show det(I−R3R2R1)<0. This sign alone gives a positive real eigenvalue of J via the monic characteristic polynomial as in main proof. No diagonalization of the full nonsymmetric dynamical system is needed.

## 3. Two successive finite-parameter limits give a strictly negative determinant

At each fixed δ>0 all quantities in R1 and R3 are independent of H. At patch2, a2,z2 are fixed positive multiples of H and U2,V2 fixed positive multiples of H^-1. Hence E2^-1 B2=I+O(H^-2) entrywise, giving
 R2=(E2^-1 B2)^-1→I     (H→∞ at fixed δ).
Next δ↓0, R1 and R3 approach the following finite matrices. The patch1 block and diagonal before taking limit are
 B1=[[1+δ,−cK], [−b,3K/2]], E1=diag(δ,K/2).
The patch3 block and diagonal are
 B3=[[3K/2,−c], [−bK,1+δ]], E3=diag(K/2,δ).
Their determinants at δ=0 both equal K(3/2−bc)>0, since bc≤1. Direct inversion therefore yields
 R1→[[0,cK/(3−2bc)], [0,1/(3−2bc)]],
 R3→[[1/(3−2bc),0], [bK/(3−2bc),0]].
Their product is
 R3R1→(1/(3−2bc)^2) [[0,cK],[0,bcK²]].
Consequently
 lim_(δ↓0) lim_(H→∞) det(I−R3 R2 R1)
 =1−bcK²/(3−2bc)^2<0
by the defining strict inequality for K. Choose δ sufficiently small yet strictly positive so the H-limit still negative; then choose H sufficiently large yet finite so the actual determinant remains negative. This is an existence argument with strict limiting separation, valid separately for every fixed b,c. Rational b,c permit rational K,δ,H by continuity/density if desired; the base paper supplies one explicit exact rational example and checker.

Equation (1) then gives det(−M)<0, hence the monic real polynomial det(λI−M) has a positive real root. The equilibrium is linearly unstable, so Theorem3.1's unconditional stability extension fails and (for bc<1) the entire Theorem3.2 classification fails for the reasons in the main proof. At bc=1 the only extra alternative in Theorem3.2 is the segment of equilibria joining proportional single-species equilibria. If that segment condition held, its positive interior equilibrium would have a zero eigenvalue from the tangent to the segment, and every positive equilibrium would lie on this segment according to source Theorem3.2(iv). However det(−M)<0 implies J invertible, thus our equilibrium is isolated by implicit function theorem and does not belong to such a segment. Therefore no case of the proposed extended Theorem3.2 applies even at bc=1.

All source assumptions except A3 hold; when n=2 irreducibility implies cycle balance, so three is minimal for this universal failure. By strict sign and continuity, at the chosen finite δ,H, introduce all missing reverse migration arcs as sufficiently small positive rates (and adjust each diagonal to preserve columns), recomputing p,q by the same equilibrium formulas; positivity and instability persist, with b,c fixed. This yields full positive complete digraph as well. Theorem shows no positive universal smallness threshold for bc can restore the conjecture on arbitrary irreducible directed migration networks, because a counterexample exists for every bc∈(0,1]. It does not characterize which directed networks admit stable vs unstable coexistence for a particular migration geometry, or claim that no stable coexistence exists for these parameter sets.

## 4. Prior and scope

The cycle-balanced theorem itself remains valid and is credited, as is classical ODE linearization and block Gaussian elimination. Prior original and current source checks documented in main paper; exact live repository recheck source ID2101.02265 still zero. No equivalent all-b,c construction located in preliminary conventional searches. The extension is mathematical, not evidence of behavior in a measured ecosystem, nor an accepted erratum.
