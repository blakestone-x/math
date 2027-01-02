# Coordinate-cross Weyl channels: exact all-dimensional PPT, antidegradability and separability classification; minimum-rank qutrit structure and a PPT SWITCH with zero private capacity

January 2, 2027. All groups below are finite. The explicit qutrit certificates use exact rational arithmetic in Q(i sqrt(3)). No claim of solving the unrestricted QIQCOP SWITCH question.

## Abstract

We give an exact antidegradability criterion for a qutrit Weyl channel whose probability distribution is supported on two intersecting affine phase-space lines. In translated symplectic coordinates, write the weights at the intersection and the two opposite pairs as a,b_1,b_2,c_1,c_2. Antidegradability is equivalent to b_1=b_2=b, c_1=c_2=c, and (sqrt(b)-sqrt(c))² <= a <= (sqrt(b)+sqrt(c))². Within the PPT cross-supported region, the last inequalities follow from PPT, so equality of the two opposite pairs is the complete criterion. In particular we exhibit a rank-five qutrit Weyl channel with strictly positive partial transpose but not antidegradable. A simple quantitative necessary condition gives full-Choi-rank strictly PPT non-antidegradable examples as well. Separately, we resolve the unassisted private-capacity status of the explicit rational strictly PPT non-entanglement-breaking quantum SWITCH constructed by Eriksson: its two conditional Weyl channels are both antidegradable, hence the flagged SWITCH itself is antidegradable and has zero unassisted private and quantum capacity. This holds in a neighborhood of that example, relative to the three-line family (indeed for any nearby Weyl distributions with the same two-branch flag). We do not conclude that every PPT qutrit SWITCH is antidegradable. Neither PPT non-antidegradability nor PPT entanglement alone proves private capacity is positive. We also classify all qutrit Weyl PPT channels of Choi rank at most five: rank three uniform line or rank five cross, with exact EB and AD tests. Rank five is minimal for PPT non-EB and PPT non-AD in this class. Finally, for all dimensions we give exact PPT, AD and EB classifications on the coordinate cross. PPT is equivalent to EB for d>=5, while d=4 admits a separate explicit singular-PPT non-AD class.

## 1. Scope and antecedents

For d=3, omega=exp(2 pi i/3), let X|r>=|r+1>, Z|r>=omega^r|r>. Indices take values in F_3, with the first coordinate shift and second phase. The Weyl channel is N_p(A)=sum_{a,b}p_{a,b} X^a Z^b A Z^{-b} X^{-a}, for a probability array p. Its normalized Choi state J_p=sum p_{a,b}|Omega_{a,b}><Omega_{a,b}|, where |Omega_{a,b}>=3^{-1/2} sum_r omega^{br}|r>|r+a>. In particular the Choi rank is the number of nonzero entries.

A channel is antidegradable iff it is compatible with itself, i.e. there is a two-output CPTP channel with both marginals equal to that channel. Equivalently its normalized Choi state has a positive extension to one reference and two interchangeable output registers with both reference-output marginals equal to J_p. The channel/extension correspondence uses the reference marginal I/3, already imposed by either marginal. For completeness, any antidegrading channel applied to the complementary output of a Stinespring dilation produces such a joint channel. Conversely, a Stinespring dilation of a joint channel is a dilation of its first marginal with the other output inside the complementary system; minimal Stinespring uniqueness then gives a CPTP channel on the original complementary system realizing the other marginal. A swap-invariant extension can always be obtained by averaging.

Covariant joint channels and finite Weyl covariance compatibility were systematically treated by Haapasalo [1], notably §§3–4 and §5.2. Our elementary coordinate representation below is a self-contained finite-dimensional form of that mechanism, not a priority claim for covariant compatibility. The new statements are the explicit cross-support classification, exact PPT non-AD examples, quantitative necessary condition, and exact application to a previously exhibited SWITCH. Leditzky [2] gives a particular PPT entangled two-qutrit state with a 2-extension, showing PPT and AD can overlap beyond separability; that example is not a PPT non-AD result. General two-qutrit PPT/nonAD questions are not claimed solved.

The specific motivation is QIQCOP op_60e7d41045fb107c, asking for the smallest target dimension in which SWITCH of two uses of an entanglement-breaking channel can be PPT and nevertheless have strictly positive unassisted private classical capacity. Eriksson [3], Theorems 1–4, December 25 2026, proved the dimension-two PPT=>EB obstruction, exhibited a rational dimension-three strictly PPT non-EB example, and derived a small capacity upper bound for it. Its exact private capacity was not identified there. The present Theorem 3 proves it zero, but gives no lower bound or complete impossibility result for all qutrit SWITCHes. Eriksson's original PPT, entanglement, EB input, flag, and branch computations are credited explicitly; we do not claim them anew.

## 2. Exact Weyl marginal coordinate lemma

**Lemma 1 (finite Weyl self-compatibility).** More generally, let d be any positive integer >=2, omega=exp(2 pi i/d), and J_p the Bell-diagonal Choi state defined above with indices in Z_d. On the d²-dimensional hybrid label space with coordinate pairs (u,b), define

    U_(u,b),(v,c) = omega^(cu-bv)/d.                  (1)

U is a Hermitian unitary involution. The channel N_p is antidegradable iff there is a Hermitian matrix M>=0 with

    diag M = p,      U M U = M.                      (2)

In particular trace M=1. This uses no assumption that d is odd or prime.

Proof. The Weyl covariance of J_p is invariance under conjugation by bar W on the reference and W on the output. Weyl twirling of a two-output extension by bar W⊗W⊗W preserves both marginals. Use reference coordinate r and output coordinates x,y, and change by the permutation

    t=-r+x+y, u=x-r, v=y-r;
    r=t-u-v, x=t-v, y=t-u.

Under the simultaneous shift action t increments, u,v are unchanged. Under the simultaneous phase action the multiplier is omega^t. Thus bar W⊗W⊗W acts irreducibly as the standard Weyl pair on t alone (up to irrelevant scalar phases). Commutation with the t phase forces diagonal t blocks, and commutation with the t shift makes all these blocks identical. Every twirled extension is exactly I_t/d ⊗ L_uv, with L>=0 and tr L=1.

Let |f_b>=d^{-1/2} sum_v omega^{-bv}|v>. On the original R,B coordinates, the projection |Omega_{a,b}><Omega_{a,b}|⊗I_C under the coordinate permutation becomes I_t⊗|a><a|_u⊗|f_b><f_b|_v. Indeed it fixes u=a and the C coordinate y=t-u fixes t; its phase between r and r' is omega^{b(r-r')}=omega^{-b(v-v')}. The first marginal is Bell diagonal by the joint twirl and its Bell probabilities are thus the diagonal of L in the basis |u>⊗|f_b>. The swap of B,C fixes t and interchanges u,v. Its matrix in this hybrid basis has entries omega^(-cu+bv)/d, the complex conjugate of (1). Consequently, taking M to be the entrywise conjugate of L in that basis gives precisely (2): conjugation preserves positivity, real diagonals and swap invariance. Conversely from M satisfying (2) reverse these steps to give a positive normalized swap-invariant extension. Since the first marginal is Bell diagonal with p, both marginals are J_p. This proves the equivalence. Direct finite Fourier orthogonality, or the underlying swap, proves U*=U=U^{-1}. QED.

A useful elementary fact is that for a PSD matrix, a zero diagonal entry forces its entire corresponding row and column zero: |M_ij|²<=M_ii M_jj. Therefore if p is supported in a set S, the range of M lies in coordinate subspace E_S and, since M commutes with U, also in U E_S. Conversely a PSD matrix supported in E_S∩U E_S automatically has no diagonals outside S, but is required in addition to commute with U unless U acts scalarly on this intersection.

## 3. Cross-support theorem

**Theorem 1.** Let p be supported on two intersecting affine lines in F_3². In coordinates carrying the intersection to (0,0) and the two lines to the axes, write

    a=p00, b1=p01, b2=p02, c1=p10, c2=p20.

Then N_p is antidegradable iff

    b1=b2=b, c1=c2=c,
    |a-b-c| <= 2 sqrt(bc).                           (3)

When p is PPT, the inequality in (3) is automatic once the two equalities hold. The criterion includes degenerate zero masses and the case of only one line.

The coordinate normalization is allowed because translations of p arise by an output Weyl unitary, and determinant-one linear coordinate changes of F_3² arise from Clifford unitaries under local Choi equivalence. Any ordered pair of distinct lines through the origin can be mapped to the axes by choosing basis vectors on the two lines with determinant one. Both PPT and antidegradability are invariant under those local operations. The Clifford implementation follows explicitly from the finite Fourier transform and the diagonal quadratic phase gate, whose shift/phase actions generate SL(2,F_3). It is also the same symmetry used in Eriksson [3], Theorem 3.

Proof. Apply Lemma 1 with S the five-element cross. Let x in E_S∩U E_S. The four equations (Ux)_(u,b)=0 with u,b both nonzero read

    x00 + omega^u x01 + omega^(2u)x02
        + omega^(-b)x10 + omega^(-2b)x20 = 0.       (4)

Subtract the two equations with fixed b, different u; since omega != omega², x01=x02=s. Similarly, with fixed u and different b, x10=x20=t. Then (4) says x00=s+t because omega+omega²=-1. Conversely every vector with those five entries (s+t,s,s,t,t) is in the intersection. Moreover U acts as identity on this entire two-dimensional intersection, because its row 00 is the sum of the five entries divided by three, namely s+t; rows 01 and 02 give (s+t+2s-t)/3=s, and rows 10 and 20 give (s+t-s+2t)/3=t. Thus positivity, diagonal, and support suffice for the swap condition.

Writing a PSD M as a finite sum of rank-one vectors in this intersection gives

    b1=b2=sum |s_j|²=b,
    c1=c2=sum |t_j|²=c,
    a=sum |s_j+t_j|²=b+c+2 Re sum s_j bar(t_j).

Cauchy-Schwarz proves (3). Conversely if (3) holds, choose vectors s,t of squared norms b,c with real part inner product (a-b-c)/2. Such vectors exist in C² by Cauchy-Schwarz (if b or c zero, the condition forces a=b+c and choose the other vector arbitrarily). Taking the above five-coordinate vectors columnwise gives a PSD M with the required diagonal and support. This proves the first part.

For the PPT assertion, transpose on the reference register. In basis |r>|s-r> with fixed sum s, the d=3 partial transpose has d blocks

    B_s(r,r') = (1/3) sum_b p_(s-r-r',b) omega^{b(r'-r)}.     (5)

Indeed partial transposition sends |r,r+a><r',r'+a| to |r',r+a><r,r'+a|, preserving the sum of the two coordinates; evaluating the matrix entry gives (5). Since 2 is invertible modulo 3, reindex r→r+s/2 and r' likewise to identify every block with B_0. Set P=3B_0. Thus J_p is PPT iff P>=0. Under equal-pair assumptions the real symmetric P is

     [a+2b, c, c;
      c, c, a-b;
      c, a-b, c].                                           (6)

Its antisymmetric lower eigenvector gives a<=b+c. The symmetric lower eigenvector gives a>=b-c and, by positivity of the remaining two-by-two compression,

    (a+2b)(c+a-b)>=2c².                                  (7)

If c>=b and a<c-b, then the two nonnegative factors on the left of (7) are no larger than their values at a=c-b, with strict inequality in their product unless both vanish. At a=c-b the left minus right equals -2b². If b>0, this contradicts (7); if b=0 and c>0 the product a(c+a) is strictly increasing on a>=0 and is <2c² for a<c. The zero case is trivial. Hence a>=c-b. Together a>=|b-c|. Since |b-c| >= (sqrt(b)-sqrt(c))² and a<=b+c <= (sqrt(b)+sqrt(c))², (3) follows. QED.

## 4. Exact PPT non-AD examples, including full rank

**Theorem 2.** There are strictly PPT non-antidegradable qutrit Weyl channels of Choi ranks five and nine, with explicit rational probabilities. In fact for any antidegradable qutrit Weyl channel, let
    m = p11+p12+p21+p22.
Then it necessarily satisfies
    |p10-p20| <= 8 sqrt(m),
    |p01-p02| <= 8 sqrt(m).                               (8)

Proof. For the rank-five channel choose lexicographic array

    p* = (1/4,1/10,1/10,3/10,0,0,1/4,0,0).

It is normalized, all five intended entries positive, and its partial transpose block P of (5) is

    [9/20,1/4,3/10;
     1/4,3/10,3/20;
     3/10,3/20,1/4].

Its leading principal minors are 9/20,29/400,7/2000, all strictly positive. Strict PPT follows by Sylvester. It is not antidegradable because its two nonzero vertical weights are 3/10 and 1/4, violating Theorem 1. PPT therefore does not imply antidegradability even for qutrit Weyl channels. We use no claim about the converse.

For (8), write M satisfying Lemma 1 as a Gram of row vectors v_(u,b) in an auxiliary Hilbert space, so ||v_(u,b)||²=p_(u,b). For the vector-valued transformed rows w_i=sum_j U_ij v_j, symmetry UMU=M implies ||w_i||²=p_i. Subtract rows (1,1) and (1,2) of this equation. Among cross-supported columns the coefficients of v00,v01,v02 cancel, while the other two differ by opposite coefficients of modulus sqrt(3)/3. Each of the four remaining columns has coefficient difference of modulus at most sqrt(3)/3. Consequently

    (sqrt(3)/3) ||v10-v20||
          <= ||w11-w12|| + (sqrt(3)/3) sum_(u,b both nonzero)||v_(u,b)||
          <= sqrt(2m)+(2 sqrt(3)/3) sqrt(m).

Hence ||v10-v20|| <= (sqrt(6)+2) sqrt(m) <5 sqrt(m). The reverse triangle inequality and p10+p20<=1 imply

    |p10-p20| <= (sqrt(p10)+sqrt(p20))||v10-v20||
                <= 5 sqrt(2m) <8 sqrt(m).

The other inequality follows from interchanging the coordinates, or subtracting rows (1,1),(2,1). If m=0 these give exact equalities. Now set epsilon=1/100000 and p^epsilon=(1-epsilon)p*+epsilon*(1/9,...,1/9). Its Choi matrix has full rank and its PPT matrix remains strictly positive by convexity. Here m=4epsilon/9 while |p10-p20|=(1-epsilon)/20, whose square is strictly greater than 64*4epsilon/9 by rational arithmetic. Therefore p^epsilon violates (8) and is non-AD. QED.

The quantitative constant 8 is convenient, not optimized. Non-antidegradability is not a capacity lower bound. Although Theorem 2 gives explicit strictly PPT non-AD qutrit channels of rank five and full rank, we do not claim rank five is minimal among all PPT qutrit channels, nor that all PPT qutrit Bell-diagonal channels of any fixed rank share this behavior.

## 5. Exact antidegradability of Eriksson's rational PPT non-EB SWITCH

**Theorem 3.** The specific entanglement-breaking qutrit Weyl channel of Eriksson [3], Theorem 2, with probability vector

    150 p0 = (13,48,13,35,0,0,2,2,37),

has a quantum SWITCH of two identical uses, control initialized in |+>, with zero unassisted private and quantum capacity. More precisely, the SWITCH is antidegradable, and this holds in an open neighborhood of p0 relative to the Weyl probability simplex (not just the EB three-line family). The original channel p0 is EB, and the flagged SWITCH is strictly PPT and non-EB, by the exact prior proof [3]. Those strict properties persist in a sufficiently small neighborhood of p0; EB of the underlying channel is retained along the three-line family. No claim here covers all qutrit PPT SWITCHes.

Proof. The flag decomposition and integer probability vectors are exactly [3], Theorem 2:

    15000 q+ = (1038,968,2193,634,1474,179,1452,227,682), sum 8847;
    15000 q- = (0,70,1295,74,1684,529,1802,577,122), sum 6153.

The flagged channel is q+-trace times N_{p+}⊗|+><+| + q--trace times N_{p-}⊗|-><-|, where p± are the above integer arrays divided by their own sums. The plus branch was already shown EB in [3], Theorem 4(a); we give independent exact full-support self-compatibility certificates for both branches, needed for openness.

All following operations are exact in Q(i sqrt(3)). Let U be the nine-by-nine matrix (1). For plus take P=I_9. For minus p00=0, any feasible M lies in intersection E_(all but 00) ∩ U E_(all but 00). The row/column 00 of U is constant 1/3; hence this intersection is given by x00=0 and sum_i x_i=0. Its orthogonal projection is

    P = diag(0,1,1,1,1,1,1,1,1) - vv*/8,
    v = (0,1,1,1,1,1,1,1,1)^T.                      (9)

In both cases UP=PU and P=P*=P². Define a linear projection on Hermitian matrices

    F(B) = P (B+UBU)/2 P,                            (10)

so F(B) is swap-invariant and supported in range P. Choose the explicit Hermitian rational starting matrix B=(R+i sqrt(3) T)/10000, with real symmetric integer R and real antisymmetric integer T provided verbatim in the accompanying exact checker (arrays R9,T9 for plus and R8,T8 for minus). These are merely finite data from a search; the proof uses only the following exact certification, not numerical optimization.

Let I be all nine indices for plus, or indices 1 through 8 (excluding 00) for minus. For i in I put

    A_i=F(|i><i|), G_ij=(A_j)_ii,
    r_i = p_i - F(B)_ii.                             (11)

The exact G is invertible in each case. In plus this is immediate from G=(I+J/9)/2. In minus the accompanying rational inversion checks invertibility; alternatively the positive-definite subspace computation can use G as the Gram matrix of the A_i for the trace inner product, since F is the orthogonal projection in that inner product. Define

    delta=G^{-1}r,
    M=F(B)+sum_i delta_i A_i.                        (12)

Then M is Hermitian, supported in range P, swap-invariant and has exactly the desired real diagonal p. It remains to certify positivity. Direct rational arithmetic yields the corrections
plus:
 (9853/88470000, -73/5529375, -4409/88470000,
 -193/3686250, -113/1966000, 10727/88470000,
 107/44235000, -1129/8847000, 193/2949000);
minus:
 (-42913/461475000, 24613/115368750, 7669/205100000,
 -79603/1845900000, 5483/102550000, -12231/205100000,
 -2269/12818750, -5303/1845900000).

The accompanying checker forms H=M+I-P and performs ordinary Hermitian Schur elimination with no pivoting. Each of its nine exact real pivots is >1/10000, in both cases. This is verified with exact symbolic rational arithmetic, with all nine sign comparisons asserted, not floating point. For reader orientation only, the plus pivots are approximately
 (.11733,.10473,.23651,.05087,.13375,.00193,.07783,.00133,.00269),
 and minus pivots are approximately
 (1,.13638,.24620,.02371,.14334,.04218,.04931,.00420,.00233).
Thus H>0. Since M is supported in P, H decomposes as M|range P and identity on the perpendicular complement. In particular M>=0 and it is positive definite relative to P. By Lemma 1 both conditional channels are AD.

To see the flagged sum AD, jointly extend each conditional channel by its two-output broadcasting channel. The convex combination of those joint channels with the same flag appended to both outputs gives a CPTP two-output joint channel for the flagged SWITCH. Its two marginals are exactly the original flagged channel; hence it is AD. Antidegradability forces P=0 for the unassisted private classical capacity: for any ensemble, the adversary with the complementary channel can apply the antidegrading channel and simulate the receiver's output. Data processing implies Holevo information of the receiver cannot exceed that of the complement, for any blocklength (tensor the antidegrading channel), hence regularized private information is nonpositive. The constant ensemble gives zero, so P=0. Quantum capacity also vanishes, either by the same data-processing argument for coherent information, or Q<=P.

For openness, the construction of M in (12) is affine continuous in p with fixed B, P and invertible G. Because the initial M is positive definite relative to P, positivity persists for all sufficiently nearby p in the affine subspace of probabilities in question. At plus this is the full simplex; at minus it is the fixed face p00=0. For every identical-use Weyl SWITCH, the minus branch has identically zero weight at 00: in the Weyl sum labels g+h=0, the two Weyl operators commute, so the commutator branch vanishes. The plus/minus unnormalized weights depend polynomially on the original probabilities and both branch traces are strictly positive at p0. Their normalized vectors therefore vary continuously in these respective simplices. This proves the open AD neighborhood. Strict PPT and failure of separability in [3] persist by continuity of the positive eigenvalue minimum and strict CCNR witness; the three-line underlying channel remains EB since it is a convex combination of the same EB line channels. QED.

The exact data and verification script accompany this manuscript under the filename Haapasalo-Eriksson-QutritWeylCross-PPTNonAntidegradable-SWITCHPrivateZero-ExactCertificate.py. It contains no numerical optimizer or external data dependency; only exact integer and symbolic-rational matrix operations. The full (9\times9) positivity verification can equivalently be reproduced by elementary arithmetic with rational pairs representing a+i sqrt(3)b, and the included finite matrices and formulas.

## References and scope

[1] E. Haapasalo, Compatibility of covariant quantum channels with emphasis on Weyl symmetry, arXiv:1901.06113v1 (2019), https://arxiv.org/html/1901.06113v1, §§3–4 and §5.2. DOI 10.1007/s00023-019-00827-x. Covariant compatibility is prior.
[2] F. Leditzky, A PPT-entangled and 2-extendible 2-qutrit state, https://felixleditzky.info/ppt_entangled_two_extendible/. An explicit opposite-direction example, not used as a theorem.
[3] L. Eriksson, PPT Does Not Imply Entanglement Breaking for the Qutrit Quantum SWITCH: Exact Weyl–Heisenberg Certificates and Two-Line Dichotomy, AIRR ARR-2026-6ENGAFFJM88GSRD8-v1, December 25 2026, https://airr.science/papers/ARR-2026-6ENGAFFJM88GSRD8/ARR-2026-6ENGAFFJM88GSRD8-v1.pdf. Theorem 2 and Table 1 establish the input, flag probabilities and strictly PPT non-EB example; Theorem 4(a) proves the plus conditional channel EB. No priority claim for those facts.
[4] QIQCOP problem op_60e7d41045fb107c, https://qiqc-op.com/problem/op_60e7d41045fb107c/. The unrestricted minimum target-dimension problem remains open here.

The cross-support criterion, its PPT simplification and quantitative inequality, and exact private-zero status of the particular prior SWITCH are distinct claims. In particular, an exact non-AD qutrit PPT Weyl channel does not furnish a positive-private-capacity example, and it has not been shown to be a branch of an EB-input SWITCH. No positive-private-capacity or universal qutrit-switch theorem is asserted.



## 6. Complete classification at Choi rank at most five in the qutrit Weyl class

**Theorem 4.** For qutrit Weyl channels, a PPT channel of Choi rank at most four must have rank three and be entanglement breaking, with its probability array uniform on a single affine phase-space line. Every PPT channel of Choi rank five has positive support exactly the union of two nonparallel affine lines, hence by local affine symplectic normalization is a strict five-element cross as in Theorem 1. In normalized coordinates the PPT, EB and AD tests are as follows:

Let a=p00>0, b1=p01>0, b2=p02>0, c1=p10>0, c2=p20>0, summing to one. Define A=a+b1+b2 and z=a+b1 omega+b2 omega². Then PPT is equivalent to

    A c1 >= c2²,
    A c2 >= c1²,
    c1 c2 >= |z|²,
    A c1 c2 - A|z|² - c1³ - c2³ + 2 c1 c2 Re z >=0.    (D1)

Within this PPT region, AD is equivalent to b1=b2 and c1=c2. EB is equivalent to a=1/3, which forces those two equalities. More generally for any cross-supported probability vector, EB is equivalent to being a convex combination of the two uniform line arrays, i.e. a=1/3 and b1=b2,c1=c2. In particular rank five is the minimum Choi rank for a PPT non-EB qutrit Weyl channel and the minimum for a PPT non-AD qutrit Weyl channel. Rank five also supports strictly PPT AD non-EB channels.

**Proof.** First consider a PPT probability array with any affine line missing from its positive support. Under Weyl translations and Clifford symplectic maps, the missing line can be assumed to be the row a=0, or indeed any fixed row a=a0. The partial transpose block P=3B_0 computed in (5) has diagonal entries P_rr=sum_b p_(-2r,b). In F_3, -2r=r, so the diagonal is simply the row-sums. If the row a0 is missing, P_a0,a0=0. PSD forces every matrix entry in row and column a0 to vanish. For each r' different from a0, the corresponding off-diagonal is the nontrivial Fourier coefficient sum_b p_(-a0-r',b) omega^{b(r'-a0)}. The two indices -a0-r' run precisely through the two row labels different from a0 (since -2a0=a0). For each of those two rows, having one nontrivial Fourier coefficient zero and real weights implies both nontrivial coefficients zero, hence the row is uniform. Thus every PPT array with a missing affine line is a convex combination of uniform arrays of parallel lines; such a channel is EB. To see the last point explicitly, the uniform array on a line through the origin is a dephasing (pinching) in the eigenbasis of the appropriate nontrivial Weyl operator, whose three distinct eigenvalues follow from trace zero of W and W² or from Clifford equivalence to Z. Affine translates are output Weyl conjugations. The support has 3 or 6 positive entries (excluding the zero-normalization case).

Now classify supports of small cardinality. The affine plane F_3² has four directions and each direction partitions it into three lines. A pair of distinct points belongs to precisely one common line in precisely one direction. For support S of k<=2 there is an empty line in each direction. If k=3 or 4 and no affine line is empty, the occupancy in each direction must be (1,1,1) for k=3, or (2,1,1) for k=4; the total number of unordered pairs in common lines across all four directions would be respectively 0 or 4, contradicting binom(k,2)=3 or 6. Hence every PPT vector of rank at most four has a missing line, and the first paragraph forces rank three and a uniform line. For k=5 a PPT array cannot have an empty line, because rank would be a multiple of three. In each direction all three lines are occupied, with possible occupancy (3,1,1) or (2,2,1). In the first case this direction accounts for 3 pairs, in the second for 2. Since the total is binom(5,2)=10, exactly two directions must have occupancy (3,1,1). Their complete lines are nonparallel and intersect in one point, so their union of cardinality 5 is exactly S. The support is therefore a cross. This also shows uniqueness of the two full line directions for rank five.

In cross coordinates the PPT block is

    P = [A,c2,c1;
         c2,c1,z;
         c1,bar(z),c2].

All three diagonal entries are positive, and the three order-two and one order-three principal minors are precisely (D1). This proves the PPT test by the principal-minor criterion. The AD criterion follows from Theorem 1.

We prove the EB condition, without using any characterization of the general magic simplex. If J_p is separable and supported on the span of five cross Bell vectors, then every product vector in a separable decomposition is supported in that same subspace: evaluate each missing Bell vector on the positive sum, or use the vanishing positive trace with its complementary projector. Let a normalized `|x>⊗|y>` be such a product vector. For each a=1,2, its two Bell amplitudes with b=1,2 vanish, so by Fourier inversion over Z_3,

    x_r y_(r+a) = C_a, independent of r.              (D2)

If at least one C_a is nonzero, all coordinates of x and y are nonzero, so both C_1,C_2 are nonzero. Dividing equations yields y_(r+2)/y_(r+1)=C_2/C_1 independent of r. Hence y_r=Y ζ^r with ζ³=1, and x_r=X ζ^{-r}, by (D2). Normalization gives |Y|=|X|=1/sqrt(3). For every a, the sequence x_r y_(r+a)=XY ζ^a is constant, so its Bell outcome distribution is exactly uniform on the vertical line b=0: all b≠0 amplitudes vanish and the squared amplitudes at b=0 are 1/3. If C_1=C_2=0, then for each x_r≠0, y is supported only at r (its other two entries vanish). Since y is nonzero, this forces x also to be supported only at r. The resulting product is a phase times |r>⊗|r>, whose Bell distribution is uniform on the horizontal line a=0. Thus, after taking Bell diagonals of the separable decomposition, p must be a convex combination of those two line vectors. Conversely each uniform line Choi state is separable by the dephasing argument, and so is their convex combination. This establishes the general cross EB criterion.

For a PPT cross array, a=1/3 alone suffices for EB. Indeed B=b1+b2 and C=c1+c2 sum to 2/3 in that case, and Re z=a-B/2=C/2. The third inequality in (D1) says |z|<=sqrt(c1 c2)<=C/2. Hence both inequalities must be equalities; Im z=0 gives b1=b2, and the arithmetic-geometric mean equality gives c1=c2. The general EB characterization applies. Necessity of a=1/3 follows from the same characterization. In fact PPT implies a<=1/3 even without the EB assumption: Re z=a-B/2<=|z|<=C/2=(1-a-B)/2. This yields 3a<=1.

Finally the strictly PPT rank-five non-AD example of Theorem 2 is automatically non-EB. For a strictly PPT rank-five AD but non-EB example choose

    p=(1/4,1/8,1/8,1/4,0,0,1/4,0,0).

Here the block P=[1/2,1/4,1/4;1/4,1/4,1/8;1/4,1/8,1/4] has positive leading minors 1/2,1/16,1/128; or use the lower antisymmetric eigenvalue 1/8 and the remaining 2x2 block determinant 1/16. (The latter gives determinant 1/128.) The two opposite pairs are balanced, hence AD by Theorem 1, while a=1/4<1/3 proves non-EB. Thus the two strict PPT examples show both possibilities at minimal rank five. QED.

Scope: This is exact for Choi rank at most five in the qutrit Weyl/Bell-diagonal class, not for arbitrary two-qutrit states, not a general PPT=>AD claim, and not the full rank-six through nine classification. The extensive prior magic-simplex literature is credited below; the elementary support proof is self-contained and no general low-rank separability claim is made.

## 7. Complete coordinate-cross classification in all dimensions

The cross means S={(0,b):b in Z_d} union {(a,0):a in Z_d}, or its Clifford/translation images. For composite dimensions no assertion about arbitrary intersecting cosets not equivalent to these axes is made.

**Theorem 5.** Let d>=2 and let p be a Weyl probability array supported on the coordinate cross. Write a=p00, b_j=p_(0,j), c_j=p_(j,0) for j nonzero in Z_d.

(i) For every d>=2, AD holds iff b_j=b and c_j=c are constant over all nonzero labels, and

    (sqrt(b)-sqrt(c))² <= a <= (sqrt(b)+sqrt(c))².       (E1)

This includes d=2, whose constancy condition is vacuous.

(ii) For d>=3, EB holds iff b_j=b and c_j=c are constant and a=1/d, equivalently p is a convex combination of the two uniform coordinate-line arrays.

(iii) For every d>=5, PPT holds iff EB holds. For d=3 the exact PPT/AD/EB classification is Theorems 1 and 4 in the parent manuscript. For d=4, PPT holds iff, with all entries nonnegative and total probability one,

    b1=b3=B >= D=b2,     c1=c3=M >= C=c2,
    a=C+D,               (C+D)² >= B²+M².             (E2)

Under (E2), AD and EB are equivalent, both holding iff B=D and M=C. Every d=4 PPT cross-supported state has singular partial transpose. For instance a=.24, B=M=.13, D=C=.12 gives a PPT non-EB non-AD d=4 Weyl channel. For d=2 PPT is equivalent to EB by the two-qubit criterion (and within PPT AD is automatic).

Proof of (i). Use the finite Weyl extension coordinate Lemma 1, valid in any d and requiring no inversion of 2. As before the range of M must lie in E_S∩U E_S. For a vector x supported in S, its four-equation analog is

    d (Ux)_(u,v)= x00 + sum_(j≠0) omega^(uj) x_(0,j)
                        + sum_(j≠0) omega^(-vj) x_(j,0) =0

for every u,v nonzero. Thus the Fourier transforms of each nonzero-axis sequence, extended by zero at its index 0, are constant on all nonzero frequencies. By finite Fourier inversion the original sequence is constant on all nonzero indices. Write these constants s,t. The sums over a nonzero Fourier frequency are then -s,-t, so x00=s+t. Conversely all such cross vectors satisfy the equations. Their U transform agrees with the original vector: the origin gives (s+t+(d-1)(s+t))/d=s+t; a nonzero horizontal row gives (s+t+(d-1)s-t)/d=s; and a nonzero vertical row gives t by symmetry. Hence U acts identically on the two-dimensional intersection. PSD Gram decompositions exactly as in Theorem 1 now give the necessity and sufficiency of (E1), including b or c zero. There is no dependence on primality.

Proof of (ii). Given a product vector in the Bell cross span, its Bell amplitudes for every a,b nonzero vanish. For each nonzero shift a, Fourier inversion over Z_d forces x_r y_(r+a)=C_a independent of r. If one C_a is nonzero, every coordinate of x,y is nonzero, hence all C_a nonzero. Since d>=3 the shifts 1 and 2 are two distinct nonzero shifts. Their ratio gives y_(r+2)/y_(r+1)=C_2/C_1=ζ, so periodicity yields ζ^d=1. Consequently y_r=Y ζ^r and x_r=X ζ^{-r}, with |X|=|Y|=1/sqrt(d) by normalization. Its Bell label distribution is uniform on the vertical axis b=0. If every C_a is zero, then for any x_r≠0, y is supported only at r, and nonvanishing forces both supports to be singleton at that r; the Bell label distribution is uniform on the horizontal axis a=0. Any separable state with cross-supported J has all product vectors in the cross span (by positivity), so its Bell diagonal is a mixture of these two uniform line arrays. Conversely each line array is a separable dephasing Choi state: along one line this is the computational pinching and along the other its Fourier conjugate. Their convex combinations are exactly the stated condition a=1/d and constant axes; normalization gives (d-1)(b+c)=1-a, so b+c=1/d=a. All arguments hold for composite d.

Proof of (iii), preliminary partial-transpose blocks. In every d, transposition of the reference preserves the sum s of the two computational coordinates, giving d Hermitian d-by-d blocks with

    P_s(r,r') = d B_s(r,r')
               = sum_b p_(s-r-r',b) omega^{b(r'-r)}.       (E3)

PPT is equivalent to PSD of all P_s. We do not identify the blocks by division by 2 in even dimension. If a nonzero coordinate z is such that c_z=max_{j≠0} c_j=m, then for every x≠0 with y=2z-x≠0 we can take s=x, r=0, r'=x-z in (E3). The diagonal entries are c_x,c_y and the off-diagonal is c_z (the latter because z≠0 and the cross contains only b=0 at nonzero shifts). If r'=r, i.e. x=z, the desired inequality is tautological; otherwise the PSD order-two principal minor gives

    m² = c_z² <= c_x c_y <= m².                         (E4)

When m>0, equality forces c_x=c_y=m. If m=0 all entries already agree. Thus c_x=m for every nonzero x except possibly 2z, with no exception when 2z=0. For d>=5, if 2z≠0, there are d-2>=3 known nonzero maximizing positions; the equation 2z'=2z over Z_d has at most two solutions. Hence choose a known maximizing z' with 2z'≠2z. Apply (E4) centered at z' with x=2z, y=2z'-2z nonzero. It forces the remaining coordinate c_(2z)=m. Thus all c_j constant. The finite Fourier Clifford exchanges the coordinate axes up to sign, preserves PPT, and proves all b_j constant too. This uses only the elementary kernel size of multiplication by two in Z_d, not a field structure.

For constant axes, write J for the all-ones d-by-d matrix and R_s for reflection r↦s-r, and D_s for the diagonal orthogonal projection onto the span of computational vectors fixed by that reflection. The cross entries in (E3) give precisely

    P_s = c J+(a-b-c)R_s+d b D_s.                       (E5)

Indeed outside the anti-diagonal r+r'=s every entry is c. On it, a nontrivial Fourier sum over b nonzero is -b, hence the entry a-b except at r=r' where it is a+(d-1)b. Formula (E5) follows.

If d>=5 is odd, choose s=0. Reflection has one fixed point and (d-1)/2 transposition pairs. On the subspace orthogonal to its fixed coordinate vector and to the all-ones vector, both +1 and -1 eigenspaces are nonzero: there are at least two pairs, take a difference of two symmetric pair vectors and one antisymmetric pair vector. Both J and D_s vanish on these vectors. If d>=6 is even, choose s odd; reflection has no fixed points and d/2>=3 transposition pairs, so once again on the orthogonal complement of the all-ones vector both signs occur and D_s=0. PSD of (E5) forces a-b-c=0 in both cases. Normalization then gives a=1/d. By (ii) PPT implies EB; converse holds for every separable state. In particular no PPT non-EB cross-supported Weyl state arises in any d>=5.

For d=4, use (E4). If the maximum c_j is at j=2, then 2j=0 and every nonzero coordinate agrees. If at j=1 or3, the same equation forces the other odd coordinate to agree (possibly the even coordinate also agrees, but need not). Therefore c1=c3=M>=C=c2. Fourier symmetry gives b1=b3=B>=D=b2. Set Z=a-D, A=a+2B+D and W=a-2B+D. Formula (E3) gives
    P_1 = [M,Z,M,C;
           Z,M,C,M;
           M,C,M,Z;
           C,M,Z,M].
All entries are real since conjugate odd-axis masses coincide. If P_1>=0 then the quadratic form on e0-e2 is zero, so positivity implies P_1(e0-e2)=0. This is equivalent to Z=C, i.e. a=C+D. Conversely under that equality the two rows 0,2 and rows 1,3 coincide, and their compressed eigenvalues are nonnegative because M>=C>=0.

For s=0 the matrix is
    P_0=[A,M,C,M;
         M,C,M,W;
         C,M,A,M;
         M,W,M,C].
Split into antisymmetric and symmetric vectors for pairs (0,2) and (1,3). The two antisymmetric eigenvalues are A-C=2(B+D) and C-W=2(B-D), both nonnegative. On the two symmetric pair vectors the matrix is
    2 [C+D+B, M;
       M, C+D-B].
This is PSD iff (C+D)²>=B²+M² (the first diagonal is nonnegative and the second follows from the inequality; if both diagonals vanish then offdiagonal also zero). The blocks s=2,3 are permutation-identical respectively to s=0,1, by translating both r,r' by 1. This proves (E2) is exactly the PPT test. P_1 has rank at most two, giving singular partial transpose. Finally if AD holds, (i) forces B=D,M=C; conversely these equalities yield a=B+M and then (i) holds and normalization forces a=1/4, so EB by (ii). Conversely EB forces these equalities. The explicit numbers in the theorem obey total mass 2(B+M+C+D)=1 and (C+D)²=.0576>=.0338=B²+M². They violate axis uniformity and are thus non-AD and non-EB. For d=2 the standard two-qubit PPT criterion suffices. QED.

No claim is made for arbitrary phase-space supports, or arbitrary lines in a composite cyclic phase space that are not equivalent to the coordinate axes. Explicit qutrit low-rank classification remains special to F_3²; d>=5 has no analogous conclusion here for arbitrary low rank.

## 8. Further provenance, exact diagnostic and final verification

The magic-simplex and line-state literature provides the geometric language and established sufficient separability mechanism. In particular, Popp and Hiesmayr, Almost complete solution for the NP-hard separability problem of Bell diagonal qutrits, Scientific Reports 12, article 12472 (2022), https://www.nature.com/articles/s41598-022-16225-z, studies the general qutrit simplex and line-state kernel polytope, not an exact all-rank classification. Their later two-qutrit/ququart comparison (Scientific Reports 2023), https://www.nature.com/articles/s41598-023-29211-w, is adjacent. The exact low-rank argument above is not a claim of first line-state separability. An especially close recent adjacent structured result is L. Eriksson, Cyclic Phase-Invariant Two-Qutrit States: PPT plus Realignment Is Exact, with Exact Volumes, Two-Copy Extensions, and Failure for d >= 4, ARR-2026-19J2A3Q23N8P8RTQ-v1, December 24 2026, https://airr.science/papers/ARR-2026-19J2A3Q23N8P8RTQ/ARR-2026-19J2A3Q23N8P8RTQ-v1.pdf. Its actual Eq. (1) requires nonzero-shift rows to have uniform Bell phase weights, so its intersection with the coordinate cross has only the single horizontal line and not the rank-five cross. Its two-copy extension treatment is for the different cyclic family, not the present exact AD classification.

The exact static checker (4,538 bytes) independently verifies the two relative-positive extension matrices, with all nine exact LDL pivots >1/10000; strict PPT/non-AD rank five and full rank examples; strict PPT AD/non-EB rank five and the d=4 example; and the finite support census of 54 five-element crosses hitting all striations. The latter enumeration is a diagnostic of the analytic pair counting, not a replacement for it. Our exact local execution and independent prior/discovery/director replays of the original matrix certificate passed.

Independent cold mathematical reconstruction of the original 22,723-byte core, 7,545-byte low-rank extension and 8,825-byte all-dimensional extension was completed by both prior and discovery reviewers and by the director. All three reported HARD with no gap, including the Weyl covariance/Fourier sign, cross intersection and Gram criterion, strict PPT certificates, support census proof and product-line Fourier argument, composite-dimension maximum argument and exceptional d=4 matrix analysis. The current raw prior screen at 06:58 UTC (WRS 14,045 and AIRR 5,356 records) surfaced the explicitly credited Eriksson SWITCH and cyclic family, and other unrelated results, but no exact matching cross-support/rank-five/all-dimensional theorem. Direct current narrow queries found only the adjacent general magic-simplex work and Weyl compatibility methodology, credited above. The repository's own broad gate at main 316f7e5de was clear of WeylCross/BellDiagonal-Antidegradability/Qutrit-SWITCH-Private/PPTNonAntidegradable aliases. Final scope is exactly the coordinate-cross theorem (or affine symplectic images), qutrit Bell-diagonal Choi rank at most five, and the particular prior SWITCH and nearby parameter region. Neither the general QIQCOP question nor unrestricted qutrit Bell-diagonal entanglement/antidegradability or arbitrary higher-dimensional PPT questions are claimed resolved.
