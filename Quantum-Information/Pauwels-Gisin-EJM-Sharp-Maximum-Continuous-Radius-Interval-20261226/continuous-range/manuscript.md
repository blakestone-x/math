# Complete continuous attainable common tetrahedral radius interval in the multiqubit Pauli-orbit ansatz

Research supplement, 26 December 2026, independently internally audited; priority assessment provisional. The majority-support odd radius and balanced-tie even radius companion manuscripts establish the sharp maximum R_n for every n≥4 (n2 prior). This supplement constructs a continuous measurement path traversing every radius from zero through R_n for every n≥4. It also gives an exact expression for the source's previously numerical second four-qubit line. No claim that these maximal-radius paths are connected to the original small-EJM deformation, no physical implementation result, no n3 exact extremum.

Use the same fixed Pauwels–Gisin phase ansatz, Pauli orbit, N=2^n and complement-pair condition as in the companions. In particular a physical pure state ψ with p_y+p_bar y=2/N and Re(ψ_y conj ψ_bar y)=0 is exactly in the ansatz (its inverse under the CNOT-Hadamard unitary has all moduli 1/sqrt N). This inverse is continuous, and its unit phases give an actual continuous fiducial path and hence orthonormal Pauli-orbit measurement path. Real phase angles can also be chosen continuously along the parameter interval because each component is a continuous path on the unit circle.

## 1. Continuous polygon resultant lemma

Let L_1,...,L_d>0 and denote their attainable resultant modulus interval by [l,u], where u=Σ L_j, l=max(0,2max L_j−u). The elementary polygon lemma in the odd companion proves this interval formula. If R(t) is a continuous positive real function with values in [l,u] on a compact parameter interval, and η(t) a continuous complex unit direction, then the phasors can be chosen continuously so Σ L_j v_j(t)=R(t)η(t), |v_j|=1.

Proof by induction: one length immediate. For d>1 let b=L_d and [l0,u0] be the previous lengths' resultant interval. For any R in [l,u], the triangle inequalities guarantee nonempty intersection [l0,u0]∩[|R−b|,R+b]. Choose the previous length continuously as

    x(t)=max(l0, |R(t)−b|, δ),

where δ=min(u0, min_t R(t)+b)/2>0. This lies in the intersection because δ≤u0 and δ<R+b, and is strictly positive. Set

    c(t)=(R²+x²−b²)/(2Rx)∈[−1,1],
    W(t)=x η(t)(c(t)+i sqrt(1−c(t)²)).

Then W is a continuous nonzero previous resultant of modulus x, and the last vector Rη−W has modulus b>0 by direct squaring. Apply induction to W, since its modulus is positive and continuous on the compact interval and lies in [l0,u0]. This constructs actual unit phasors without division by zero or discontinuous angle selection. A zero additional last length, if present, can simply be omitted. All phase products below use these continuous unit phasors; if desired their argument lifts on an interval yield continuous angles.

## 2. Odd n=2h+1≥5: continuous full range

Write a=binom(2h,h)/2^(2h) and choose parameter t∈[0,1]. For all low-majority strings y with w=|y|≤h, assign

    ψ_y = sqrt((1+t)/N) e^{iφ_w},
    ψ_bar y = i σ_w sqrt((1−t)/N) e^{iφ_w},
    σ_w=(-1)^(h−w).

These give all amplitudes, since n is odd. The pair condition holds identically for any choice of phases. Computational probabilities are symmetric by layer, and each pair's signed probability difference is 2t/N. The same sign-sum calculation as in the maximum theorem gives all ⟨Z_j⟩=ta. All sites have identical X+iY as well.

For lower-layer edges w→w+1, 0≤w<h, count binom(2h,w) edges for each fixed site j. Their upper complementary edges have reversed phase difference and factor σ_wσ_{w+1}=−1. Combining the two contributions using ⟨X⟩+i⟨Y⟩=2 conj(α)β gives

    L_w [t cosδ_w + i sinδ_w],
    L_w = (4/N) binom(2h,w),  δ_w=φ_{w+1}−φ_w.

The middle edges from weight h to h+1 have count binom(2h,h), same layer phase at both ends, sign σ_h=+1, and contribute +i a sqrt(1−t²). Hence the target X=Y=ta results if

    Σ_{w=0}^{h−1} L_w e^{iδ_w}
       = a [1+i(t−sqrt(1−t²))].                                  (1)

Its modulus lies in [a,sqrt2 a] and is continuously positive. The lower lengths have sum 1−a and largest 2a h/(h+1), as in the odd maximum companion. The upper polygon condition sqrt2 a≤1−a was proved there for h≥2. The lower polygon endpoint is max(0,4ah/(h+1)−(1−a)); it is ≤a because 4ah/(h+1)≤1. Indeed equality holds h2 and the sequence a_h h/(h+1) decreases: using a_{h+1}/a_h=(2h+1)/(2h+2), its ratio is (2h+1)(h+1)/(2h(h+2))≤1 for h≥1. Thus all moduli in [a,sqrt2 a] are attainable. By §1 choose continuous unit differences e^{iδ_w(t)} solving (1), define phase factors e^{iφ_0}=1, e^{iφ_{w+1}}=e^{iφ_w} e^{iδ_w}. This gives continuous physical ψ, with X=Y=Z=ta (also at t0, since (1) yields imaginary contribution cancelling the middle term). At t=1 it attains the sharp maximum; at t=0 it is one-uniform. All local tetrahedra maintain fixed signed orientation for t>0.

Thus every odd n≥5 has a continuous path sweeping the entire optimal radius interval [0,sqrt3 a]. This is a separate family from the original EJM-indicator global cosine path, and no connection between them is asserted.

## 3. Even n=2h≥8: continuous full range

Set a=binom(2h,h)/N. Use the fixed balanced tie phases q_y from the even maximum companion, with |q|=1 and complementary quadrature, T=Σ_{|y|=h,y_j=1}q_y independent of j, and |T|≤C/(2sqrt2) (C=binom(2h,h)). Also Σ_{|y|=h,y_j=0}q_y=T by the pair-sum calculation there. Assign lower and upper non-tie amplitudes, for 0≤w<h,

    ψ_y=sqrt((1+t)/N) e^{iφ_w},  |y|=w;
    ψ_bar y=i σ_w sqrt((1−t)/N) e^{iφ_w},
    σ_w=(-1)^(h−1−w).

Keep the middle amplitudes fixed ψ_y=q_y/sqrt N for |y|=h. The pair criterion again holds, computational probabilities are permutation-symmetric, and all Z_j=ta (middle tie contributes no total signed sum). The middle phases need not themselves be permutation-symmetric; their balanced T ensures identical XY expectations.

For lower edges w→w+1 and upper complementary edges, 0≤w≤h−2, the same computation gives L_w[t cosδ_w+i sinδ_w], now L_w=(4/N)binom(2h−1,w). The two boundary layers low h−1→middle h and middle h→high h+1 contribute

    B [c e^{iα} + i d e^{−iα}],
    c=sqrt(1+t), d=sqrt(1−t),
    B=(2/N)|T|≤a/sqrt2,  α=arg T−φ_{h−1}.

Indeed the former sum uses T over middle strings with bit j=1, and the latter uses conj T (middle bit j=0) multiplied by high phase iσ_{h−1} with σ_{h−1}=+1. Choose α=3π/4 (if B=0 the phase is arbitrary). Then its real part is −B(c−d)/sqrt2=−t q, imaginary part is +t q, where

    q(t)=sqrt2 B/(c+d),    0≤q≤B≤a/sqrt2,

using c²−d²=2t. Thus X=Y=ta results if

    Σ_{w=0}^{h−2} L_w e^{iδ_w}= a+q+i t(a−q).                     (2)

Its modulus lies in [a,sqrt3 a], because it is at least the real part≥a and its squared modulus≤(a+q)²+(a−q)²=2a²+2q²≤3a². The lower lengths sum S=1−2a and max L=2a(h−1)/(h+1). Their polygon minimum is ≤a for h≥4: it suffices a(1+4(h−1)/(h+1))≤1. At h4,5,6 these were verified explicitly in the even maximum proof (respectively 119/128,231/256,891/1024), at h7 bracket=4 and a7=429/2048 gives <1, and for h≥8 a≤a8=6435/32768<1/5 so bracket<5 suffices. The upper condition sqrt3 a≤1−2a holds at h≥5, since a≤63/256 and 2+sqrt3<4 gives (2+sqrt3)a<252/256<1.

For h=4,n8, the explicit finite tie certificate from the even maximum companion has Σ_reps g=0 exactly: counts in the integer basis (1,ω) sum (0,0). Therefore T=0, B=q=0. Target modulus in (2) then ≤sqrt2 a, which is ≤1−2a as checked in the even maximum proof for h4. Hence in all h≥4 the polygon condition holds. Choose continuous phasors via §1. Fix e^{iφ_{h−1}} to the constant exp(i arg T−3πi/4) when T≠0 (equivalently the unit factor (T/|T|)e^{−3πi/4}); otherwise fix it to1. Define all lower unit phases backward by their continuous differences. This yields continuous ψ and exact X=Y=Z=ta for every t∈[0,1], including one-uniform t0.

## 4. Six qubits n=6: continuous full range

Use the same even construction with h3,a=5/16 and the explicit balanced representative orientation in the even companion, whose g_y=1 after choosing signs by representative flips. For this choice T=C/(2sqrt2)>0 and B=a/sqrt2. Lower lengths L_0=1/16,L_1=5/16 hence their polygon interval [1/4,3/8] contains a strictly inside.

For t>0 define α_0(t) by cosα_0=sqrt((1+t)/2)=c/sqrt2, sinα_0=−sqrt((1−t)/2)=−d/sqrt2; choose α_0∈[−π/4,0], continuously. Let α=α_0−β. A direct expansion of the boundary term in §3 gives

    Re(boundary)= a[t cosβ−sqrt(1−t²) sinβ],
    Im(boundary)= −a sinβ.

Thus to obtain X=Y=ta we desire lower phasor sum

    a [1−cosβ +(sqrt(1−t²)/t) sinβ + i(t+sinβ)].                 (3)

For each t∈(0,1], choose the unique β(t)∈[0,π/2] for which the bracket has modulus1. Such β exists: at β0 the modulus is t≤1, at β=π/2 it is >1, and both nonnegative real and imaginary coordinates increase with β, strictly on the open interval. Therefore root unique, with β(1)=0, and continuous on (0,1] by strict monotonicity/compactness (any subsequential limit satisfies same equation). As t→0, bounded real coordinate gives sinβ≤t/sqrt(1−t²), hence β→0; imaginary part t+sinβ→0, real part nonnegative and modulus1 so tends to1. Extend β(0)=0 and the bracket in (3) at t0 by the real value1. The target lower resultant is continuous of constant modulus a; polygon lemma gives continuous lower phases. Set φ_{h−1}=arg T−α using continuous α=α0−β and choose other layer phase backward. At t0, α0=−π/4, β=0, boundary zero, and lower target real a makes the actual scaled t-real plus imaginary contribution zero. Thus continuity and X=Y=Z=ta hold on the closed interval. This settles n6 too.

## 5. Four qubits: exact analysis of source's second line

The source already states its Appendix D second four-qubit line (arXiv2607.16020v2 Eq(29)–(31), journal D-form numbering), regular to numerical precision. We prove it exactly and give its radius law. Source phase-value tables, on big-endian bit strings 0000,0001,...,1111, are

    f159=(0,0,0,3, 0,0,1,0, 0,0,0,2, 0,1,3,3),
    3 g159=(0,2,−2,7, 0,2,3,0, −2,4,0,8, 6,9,11,9).

The line is fτ=(1−τ)g159+τ f159, 0≤τ≤1. We use these exact source tables (not replacing negative entries modulo four before interpolation). Let ζ=exp(iπ/6), so ζ^4−ζ²+1=0. For each local Pauli conjugation (a,b,k) in the global cosine companion's table, the signed expectation numerator over N=16 is the sum

    Σ_z ζ^{3k+6(b·(z⊕a))+3(g159(z⊕a)−g159(z))}
          exp(iπτ/6 * [3(f159−g159)(z⊕a)−3(f159−g159)(z)]).        (4)

The integer exponent in the ζ coefficient is exact because g159 values are thirds. Collect terms of equal integer frequency in τ. All 12 local rows yield the same coefficient list up to sign, with the positive list

    frequency −6: −1
    frequency −2: 2ζ²
    frequency +2: 2−2ζ²
    frequency +6: −1.

Signs in row order X1,Z1,Y1,...,X4,Z4,Y4 are

    (+,−,−, +,+,+, +,+,−, +,+,+).

For independent reproduction the following pseudocode computes the exact coefficient vectors in basis 1,ζ,ζ²,ζ³, reducing exponents by ζ^4=ζ²−1; all arithmetic integer.

    f=[0,0,0,3,0,0,1,0,0,0,0,2,0,1,3,3]
    g3=[0,2,-2,7,0,2,3,0,-2,4,0,8,6,9,11,9]
    rev=lambda z: int(f"{z:04b}"[::-1],2)
    f3=[3*f[rev(z)] for z in range(16)]
    g=[g3[rev(z)] for z in range(16)]
    powz=[(1,0,0,0)]
    for i in range(1,12):
        a,b,c,d=powz[-1]
        powz.append((-d,a,b+d,c))
    n=4
    e=lambda j:1<<(j-1)
    want={-6:[-1,0,0,0],-2:[0,0,2,0],2:[2,0,-2,0],6:[-1,0,0,0]}
    signs=[1,-1,-1,1,1,1,1,1,-1,1,1,1]
    krow=0
    for j in range(1,5):
        v=1 if j==1 else e(3) if j==4 else e(j-1)^e(j)
        w=7^((1<<(j-1))-1)
        rows=[(v,e(4) if j==4 else 0,0),(e(4),w,0),
              (v^e(4),e(4) if j==4 else w,-1 if j==4 else 1)]
        for a,b,k in rows:
            coeff={}
            for z in range(16):
                y=z^a
                p=(3*k+6*(b&y).bit_count()+g[y]-g[z])%12
                l=(f3[y]-g[y])-(f3[z]-g[z])
                c=coeff.setdefault(l,[0,0,0,0])
                for i in range(4): c[i]+=powz[p][i]
            coeff={l:c for l,c in coeff.items() if any(c)}
            assert coeff=={l:[signs[krow]*v for v in c] for l,c in want.items()}
            krow+=1

This exactly reproduces the independently computed integer polynomial table. As 2−2ζ²=2ζ^(−2), the common positive signed component is

    a(τ)=[4 cos(π(1−τ)/3)−2 cos(πτ)]/16.

It has a(0)=0, a(1)=3/8, and derivative strictly positive on 0<τ<1 since both sin(π(1−τ)/3) and sin(πτ) are positive with positive coefficients. Hence it stays positive in between and sweeps the complete common radius interval [0,3sqrt3/8], ending at the sharp n4 maximum established by the complement-pair upper bound. This is the prior numerical line, fully credited, with an exact analytic verification and radius law; we do not assert a connection between it and the source's different original four-qubit line.

## 6. Scope and conclusion

Combining §§2–5 gives a continuous family from one-uniform to global largest common regular tetrahedral radius for every n≥4 in the full fixed phase ansatz, and thus its set of attainable radii is exactly [0,R_n], where R_n=sqrt(3) binom(2 floor(n/2),floor(n/2))/2^(2 floor(n/2)). The n2 full range is prior known EJM family. The exact n3 maximum remains open here. These families do not imply every regular phase state lies in one component, and specifically do not prove a connection between the original small-radius EJM family and the maximal-radius path.

Source: Pauwels–Gisin Phys. Rev. A114 L050402, DOI10.1103/z4gv-ppkv, arXiv:2607.16020v2, Theorems1–2, §V–VI, Appendix D. Related local/global odd-cosine and odd/even radius companions in same research program. Classical polygon construction fully proved above. Conventional exact title/author/source searches were performed for radius theorem; no novelty guarantee for this continuous extension, no external review, Lean verification, physical implementation or tested device. Keep this as a strengthening of the same extremal radius result, not another separately counted major problem.
