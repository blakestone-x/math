# Even-qubit extension: sharp maximum tetrahedral radius for all n≥4 (with n=2 prior equality)

Research supplement, 26 December 2026. The odd n≥5 theorem is in the companion majority-support manuscript; this supplement proves the corresponding even n≥6 statement, and verifies the source's prior n=4 extremizer attains the new universal upper bound. Independent internal mathematical audit passed, priority provisional. The exact n=3 maximum is not claimed. No hardware or finite-Clifford-level claim.

## 1. Common bound

Keep the fixed Pauwels–Gisin real-phase Pauli-orbit ansatz, notation N=2^n and U=S H_n from the majority-support companion. The exact complement-pair criterion proved there is necessary and sufficient for a physical ψ:

    |ψ_y|²+|ψ_bar y|²=2/N,  Re(ψ_y conj(ψ_bar y))=0.

For common regular radius r=sqrt(3)a, sign-align the Z means in the upper-bound calculation to obtain n a≤E|S_n| for independent uniform ±1 summands. For even n=2h, binomial telescoping through w=h−1 gives E|S_n|=(2/2^n)n binom(n−1,h−1)=n binom(n,h)/2^n. Thus

    a≤a_h:=binom(2h,h)/2^(2h).

This supplements the odd formula (n=2h+1 same a_h). We construct equality for every h≥3, and credit existing small cases.

## 2. Majority layers and balanced tie phases

Write n=2h, N=2^n, C=binom(n,h), a=C/N. Choose physical amplitudes

    ψ_y = sqrt(2/N) e^{iφ_w}, w=|y|<h;
    ψ_y = N^(−1/2) q_y,       |y|=h;
    ψ_y = 0,                 |y|>h,

with |q_y|=1 and q_bar y=±i q_y for every middle-layer complement pair (equivalently Re(q_y conj(q_bar y))=0). The complementary-pair criterion holds, so ψ is a valid ansatz fiducial for all φ_w and such q. The computational probabilities are permutation-symmetric and saturate the pair upper bound with all-positive Z signs: all strict-majority mass is on the low weight side, tie weight has Q=0. Consequently ⟨Z_j⟩=a for every j.

For each j let T_j=Σ_{|y|=h,y_j=1}q_y. Suppose the tie phases are balanced, meaning T_j=T is the same complex number for all j. Then direct bit-flip coherence as in odd companion yields

    ⟨X_j⟩+i⟨Y_j⟩
     = Σ_{w=0}^{h−2} L_w e^{i(φ_{w+1}−φ_w)}
        +(2sqrt(2)/N) T e^(−iφ_{h−1}),
    L_w=(4/N) binom(2h−1,w).                                    (1)

The phase differences of lower layers and the last layer phase φ_{h−1} are h independent free real choices (solve backward). Thus (1) is a resultant of h independently orientable vectors with fixed lengths L_w and L_*=(2sqrt(2)/N)|T|, the last allowed to be zero. Want modulus sqrt(2)a and argument π/4.

We now construct balanced tie phases with the additional bound L_*≤a. Let ℛ be one representative from each complement pair of h-subsets of [2h], choose a unit complex number g_y for every representative, and define

    q_y=e^{iπ/4}g_y,  q_bar y=e^{−iπ/4}g_y  (y∈ℛ).

The complementary quadrature holds. Let v_y=(2y_j−1)_{j=1}^n, a real balanced ±1 vector. A direct pair sum gives

    T_j= (1/sqrt(2))Σ_{y∈ℛ}g_y
          +(i/sqrt(2))Σ_{y∈ℛ}g_y v_y(j).

Thus the single vector identity

    Σ_{y∈ℛ}g_y v_y=0                                        (2)

suffices, and then |T|≤|ℛ|/sqrt2=C/(2sqrt2) proves L_*≤a. The task reduces to a finite phase-balancing problem on the middle layer, which we solve below for every h≥3.

## 3. Generic even n≥14 (h≥7): explicit block-balancing construction

Split the n coordinates into blocks of odd lengths 2r+1 and 2s+1, with s=r or s=r+1 and r≥3 (choose near-equal odd sizes). Thus h=r+s+1. For every tie complement pair choose as representative the unique y whose Hamming count in the first block exceeds half the block size, i.e. k=r+1+j, 0≤j≤r. Its second-block count is h−k=s−j. Set g_y=g_j, a unit phase depending only on j.

The number of representatives of type j is B_j=binom(2r+1,r+1+j)binom(2s+1,s−j)=binom(2r+1,r+1+j)binom(2s+1,s+1+j). By permutation symmetry within each block, the sum of v_y over this type is constant on each block. Its first-block total over coordinates is (2k−(2r+1))B_j=(2j+1)B_j, and the second-block total is its negative (each v_y has total zero). Hence (2) is equivalent to the scalar complex equation

    Σ_{j=0}^r W_j g_j=0,
    W_j=(2j+1) binom(2r+1,r+1+j) binom(2s+1,s+1+j).              (3)

By the polygon interval lemma of the odd companion, such phases exist exactly when the largest W_j is at most the sum of the others. We prove a stronger local condition: a modal term is at most the sum of its two neighbors.

Compute the successive ratios

    R_j = W_{j+1}/W_j
        = (2j+3)/(2j+1) * (r−j)/(r+j+2) * (s−j)/(s+j+2),
        0≤j≤r−1.

Each factor decreases strictly as j increases, so ratios strictly decrease. R_0≥3(3/5)^2=27/25>1, and R_{r−2}<1: since r≥3, s∈{r,r+1},

    R_{r−2}≤ ((2r−1)/(2r−3))*(1/r)*(3/(2r+1))
              ≤ (5/3)*(1/3)*(3/7)<1.

A modal index j therefore has 1≤j≤r−2. If j≥2, then

    R_j/R_{j−1}
      = ((2j+3)(2j−1)/(2j+1)^2)
        * ((r−j)(r+j+1)/((r−j+1)(r+j+2)))
        * ((s−j)(s+j+1)/((s−j+1)(s+j+2)))
      ≥ (21/25)(7/12)^2 = 1029/3600 >1/4.

The first fraction is 1−4/(2j+1)^2≥21/25. In the other fractions r−j,s−j≥2 give at least2/3 and r+j+1,s+j+1≥7 give at least7/8. By AM–GM,

    (W_{j−1}+W_{j+1})/W_j = 1/R_{j−1}+R_j
                            ≥2sqrt(R_j/R_{j−1})>1.

If j=1, the same neighbor ratio is 1/R_0+R_1. It is ≥1 for r≥3 and s=r or r+1 by multiplying through the positive common denominator 3rs(r+3)(s+3). When s=r, the numerator of the difference from one is

    3(r^4−6r^3+5r²+20r+12),

which is positive at r=3,4,5 and for r≥6 by grouping r³(r−6)≥0 and remaining positive terms. When s=r+1 the numerator is

    3(r^4−4r^3−3r²+22r+24),

positive at r=3,4 and for r≥5 by r³(r−4)−3r²≥r²(r−3)>0. Thus (3) admits unit phases for all these block sizes. Any polygon closure construction (the interval lemma in the odd companion) gives explicit phases by recursive cosine rule, no numerical solve.

For h=6,n12 the same block construction with r=2,s=3 gives (W_0,W_1,W_2)=(350,315,35), and g=(1,−1,−1) satisfies (3) exactly.

## 4. Small even tie certificates n=6,8,10

For n6 and n10, all phases g may be chosen equal to1 after orienting each complement pair into a balanced set of representatives. Equivalently use the canonical representative y with integer encoding y<bar y, then assign signs g=+1 on the listed masks and g=−1 on all remaining canonical reps. Exact condition is Σ g_y (2y_j−1)=0 for every j. Switching the negative representatives to their complements converts to g=1 for every chosen representative and preserves the zero vector condition. Consequently in these two cases L_*=a exactly.

Little-endian encoding y=Σ_j 2^(j−1)y_j:

 n6 plus signs: 7,13,22,25,26

 n10 plus signs: 31,59,61,62,79,91,93,103,107,117,122,143,151,158,167,171,174,182,188,205,206,213,230,236,241,242,244,248,279,285,286,307,309,310,313,327,331,333,341,345,355,364,369,372,376,397,398,403,410,422,425,426,434,440,451,453,457,458,466,468,481,482,488.

For n8 use the 35 canonical complement reps with phases in the sixth roots generated by ω=e^(2πi/3). Index the six phases [1,−1,ω,−ω,ω²,−ω²] by 0,1,...,5 respectively. The exact mask:index table is

  15:5,23:0,27:0,29:5,30:4,39:3,43:0,45:0,46:1,51:1,53:3,54:1,
  57:1,58:2,60:1,71:1,75:4,77:1,78:2,83:1,85:5,86:0,89:3,90:3,
  92:1,99:4,101:1,102:0,105:5,106:5,108:3,113:2,114:5,116:0,120:3.

The following checker reproduces all exact zero-vector identities; phase indices are written in the integer basis (1,ω), so ω²=−1−ω. No floating arithmetic or heuristic search is needed to verify the certificate.

    plus={
       6:{7,13,22,25,26},
       10:{31,59,61,62,79,91,93,103,107,117,122,143,151,158,167,171,174,182,188,205,206,213,
           230,236,241,242,244,248,279,285,286,307,309,310,313,327,331,333,341,345,355,364,
           369,372,376,397,398,403,410,422,425,426,434,440,451,453,457,458,466,468,481,482,488}}
    code8={15:5,23:0,27:0,29:5,30:4,39:3,43:0,45:0,46:1,51:1,53:3,54:1,
           57:1,58:2,60:1,71:1,75:4,77:1,78:2,83:1,85:5,86:0,89:3,90:3,
           92:1,99:4,101:1,102:0,105:5,106:5,108:3,113:2,114:5,116:0,120:3}
    phase=[(1,0),(-1,0),(0,1),(0,-1),(-1,-1),(1,1)]
    for n in (6,8,10):
        M=(1<<n)-1
        rep=[y for y in range(M+1) if y.bit_count()==n//2 and y<(y^M)]
        if n==8: assert set(rep)==set(code8)
        else: assert plus[n]<=set(rep)
        g=[phase[code8[y]] if n==8 else (1,0) if y in plus[n] else(-1,0) for y in rep]
        out=[tuple(sum(g[i][k]*(2*((y>>j)&1)-1) for i,y in enumerate(rep))
                   for k in (0,1)) for j in range(n)]
        assert out==[(0,0)]*n
        print(n,len(rep),out)

This certifies all required tie identities exactly. For n8 L_* can be computed but is not needed, since the polygon inequalities below hold for every L_*∈[0,a].

## 5. Final resultant inequalities

By odd-binomial symmetry,

    Σ_{w=0}^{h−2} L_w=1−2a,
    max_{w=0}^{h−2} L_w=2a(h−1)/(h+1).

For h≥4 the largest lower-layer length is ≥a≥L_*, so the complete polygon interval from (1) has max≥1−2a and min≤max(0, a(2+4(h−1)/(h+1))−1), ignoring L_* only widens this upper estimate of the minimum. We require sqrt2 a. The upper condition sqrt2 a≤1−2a follows a≤a_4=35/128, since 35(2+sqrt2)<128 (35sqrt2<50, giving 120<128). For the lower condition it suffices

    a (2+4(h−1)/(h+1)−sqrt2)≤1.

For h=4,5,6 respectively, use a≤a4=35/128, a5=63/256, a6=231/1024 exactly. Even replacing sqrt2 by1 gives bounds a(1+4(h−1)/(h+1)) equal to (35/128)(17/5)=119/128<1, (63/256)(11/3)=231/256<1, and (231/1024)(27/7)=891/1024<1. For h≥7 use a≤a7=429/2048; bracket≤6−sqrt2<23/5 (sqrt2>7/5), product≤9867/10240<1. All inequalities hold.

For h3, a=5/16 and our n6 tie certificate gives L_*=a. Lower lengths L0=1/16 and L1=5/16, total plus tie=11/16, maximum5/16, so polygon interval is [0,11/16]. The target sqrt2·5/16 is in that interval. Thus every even n≥6 admits phase choices with all X+iY=a(1+i). This proves sharp equality r=sqrt3 a for every even n≥6.

## 6. Prior explicit n=4 and n=2 attainment

Source Pauwels–Gisin arXiv:2607.16020v2 Appendix D Eq(D1) gives prior polynomial

    f159=z2 z3+3 z3 z4+2 z1 z2 z3+z1 z2 z4+3 z1 z3 z4+z1 z2 z3 z4 mod4

with reported radius 3sqrt3/8. Exact Gaussian-integer physical U action with u_z=i^f verifies signed (X,Y,Z) numerators per 2N (N16) as (12,−12,−12), (12,12,12), (12,−12,12), (12,12,12), hence absolute a=3/8. This saturates the general upper bound, so the prior class159 is a genuine global maximum in the full real-phase ansatz; we credit the prior explicit candidate and only add universal upper proof/exact arithmetic check. The n2 prior EJM radius sqrt3/2 similarly saturates a=1/2.

Combining with the odd companion gives the sharp maximum for every n≥4 and n=2:

    R_n=sqrt(3) binom(2 floor(n/2),floor(n/2))/2^(2 floor(n/2))
       ~ sqrt(6/(πn)).

For n=3 the upper sqrt3/2 is not attained: at equality the odd majority support forces per-site |X+iY|=1/2 (the only two-endpoint slice is weights0→1), while equal-component regularity with a=1/2 needs |X+iY|=sqrt2/2. Compactness of phase torus would imply smaller actual max (there is at least original EJM), but no exact value is asserted here. This exact even result is an extension of the odd extremum, not a second independent solved conjecture. Independent priority remains provisional, no arbitrary orbit ansatz/general quantum bases/finite implementation level claim.
