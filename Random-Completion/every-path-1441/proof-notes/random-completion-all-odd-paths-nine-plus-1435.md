# Random completion Conjecture 6.1 for every odd path length m≥9
Dec22 14:35. Full theorem extending 1436 from odd m≥25 to all odd m≥9, arbitrary p∈(0,1), exact regular extremizers. Primary Zhao–Wang–Zhou arXiv:2612.25514v1 Conj6.1 and Theorem1.3 even paths. 1409 all-tree energy estimate, 1436 long-path signed spectral word bound both independently audited. Remaining short odd m=5,7 (m3 solved in 1407; even in primary). Independent cold audit requested. Finite arithmetic proof for eight lengths m=9,11,...23, not a numerical fit. Replay checker random-completion-odd-paths-nine-plus-checker-1435.js.

## 1. Energy and refined spectral support
Let W graphon, e=∫d_W, V=Var(d_W), p∈(0,1), q=1−p, r=q^{1/(m−1)}, scalar h_m(x)=(p+qx)^m−x^m, rho=pr/(1−qr), Lambda=p^m/(1−r^m)^{m−1}. The audited 1409 energy estimate (3), valid for any p (only subsequent region proof restricts q), is
 Ψ≤h_m(e)+(m−1)/2 (m q²−e^{m−1}) V.
Put a=(m q²)^{1/(m−1)}. If e≥a, coefficient≤0, so desired upper bound Lambda; equality e=rho, V=0. For the latter, even if coefficient equals zero, the entropy lower bound t(T,W)≥e^m exp((m−1)V/(2e)) strictly exceeds its linear approximation whenever e>0,V>0. Thus no equality at V>0. (e≥a>0.)

If e<a, sharpen the spectral support in 1436. For real f with disjoint positive and negative supports S_+,S_−, symmetry and W²≤W give Hilbert–Schmidt square mass on S_+×S_− at most e/2. Hence <f,Af>≥−2√(e/2)||f_+||_2||f_−||_2≥−√(e/2)||f||_2². Also original −1/2 bound holds. Thus negative spectral magnitude y≤min(1/2,√(e/2))≤min(1/2,√(a/2)) = min(1/2,b_m r) with b_m=m^{1/(2(m−1))}/√2. For m≥9, b_m≤13/16: equivalently m^{1/(m−1)}≤169/128, decreasing for real m>1 (differentiate log m/(m−1); log m>1−1/m), and exact comparison 9·128^8<169^8.

The 1436 path-word Hölder bound for odd m is Ψ≤E[h_m(Y)+2(1−q^m)Y^m 1_{X<0}], spectral law X at1, Y=|X|. Positive part ≤Lambda by unique scalar max. Negative part scalar g(y)=(p+qy)^m+(1−2q^m)y^m is increasing for y≥0: derivative /m=q(p+qy)^{m−1}+(1−2q^m)y^{m−1}≥(1−q^m)y^{m−1}≥0. Hence negative contribution at most g(y0) with y0=min(1/2,13r/16). We prove strict g(y0)<Lambda for all r∈(0,1) and m=9,11,...23 by exact polynomial coefficient certificates. For m≥25 use 1436 directly. Equality then spectral law Dirac at rho as in 1436, so degree rho constant. Converse regular by leaf integration; asymptotic finite equivalence by graphon limit/compactness as 1409.

## 2. Exact scalar certificate
Since q=r^{m−1}, p=1−r^{m−1} and Lambda=p^m/(1−r^m)^{m−1}, clear positive denominator for r∈(0,1).
Small branch r≤8/13, y0=13r/16. Multiply Lambda difference by 16^m(1−r^m)^{m−1}; integer polynomial
 P_s(r)=16^m(1−r^{m−1})^m−(1−r^m)^{m−1}[(16−16r^{m−1}+13r^m)^m+(1−2r^{m(m−1)})(13r)^m].
Large branch r≥8/13, y0=1/2. Multiply by 2^m(1−r^m)^{m−1}; polynomial
 P_l(r)=2^m(1−r^{m−1})^m−(1−r^m)^{m−1}[(2−r^{m−1})^m+1−2r^{m(m−1)}].
For P_s, divide off all leading zero coefficients (factor r^k, positive for r>0). For P_l, first substitute r=1−s exactly by binomial expansion, then divide off leading zeros (s^k, positive for s>0). In each case polynomial F(z) has integer coefficients c_k, degree d, variable z in (0,a/b] where (a,b)=(8,13) small branch and (5,13) large (z=s). Compute transformed polynomial
 H(t)=b^d (1+t)^d F(a t/[b(1+t)])
     =Σ_{k=0}^d c_k a^k b^{d−k} t^k (1+t)^{d−k}.
Its coefficient at t^j is Σ_{k≤j} c_k a^k b^{d−k} binom(d−k,j−k). Strict positivity of every H coefficient proves F(z)>0 on 0≤z≤a/b: finite t≥0 gives positive H/denominator, endpoint z=a/b from positive leading coefficient by limit. No floating-point operations, exact BigInt coefficient expansions and binomial recurrence.

Verified all H coefficients strictly positive:
m=9 degrees small144,large135;
m=11 220,209;
m=13 312,299;
m=15 420,405;
m=17 544,527;
m=19 684,665;
m=21 840,819;
m=23 1012,989.
Every comparison uses integer arithmetic; JS replay ~2 seconds on executor isolate. Code constructs exact P_s,P_l by polynomial exponentiation and multiplication, binomial transform for 1−s, strips leading zeros, computes Möbius coefficients and asserts positivity. This completes all eight lengths, combining 1436 gives every odd m≥9. No assertion m5,7 or general tree Conj6.1.
