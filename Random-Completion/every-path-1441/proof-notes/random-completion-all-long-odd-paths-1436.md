# Conjecture 6.1: exact random completion for all sufficiently long odd paths
Dec22. New infinite family beyond dominating graphs. Let P have odd m≥25 edges (m+1 vertices), p∈(0,1) arbitrary. Then Zhao–Wang–Zhou's Conjecture 6.1 holds exactly: γ_P(p)=Λ_m(p), and extremal graphons precisely degree-ρ_m(p) regular. Even paths already covered in primary; P4 exact separately 1407. No assertion for remaining shorter odd paths or general trees. Independent audit requested.

## Proof
Use primary definitions q=1−p, h_m(x)=(p+qx)^m−x^m, uniquely maximized on [0,1] at ρ_m(p)=p q^(1/(m−1))/(1−q^(m/(m−1))) with value Λ_m. For q≤1/(100m²), the audited all-tree theorem 1409 applies, so suppose q≥1/(100m²).

Let A be integral operator of symmetric graphon W∈[0,1], and J projection onto constant unit function 1. A is bounded compact self-adjoint, spectrum lies in [−1/2,1]. Upper bound |λ|≤1 follows by Hilbert–Schmidt norm ≤1. Lower bound: for real f split into positive/negative parts f_+,f_- with disjoint supports of measures a,b, a+b≤1. Nonnegative W implies
 <f,Af>≥−2∫∫W(x,y)f_+(x)f_-(y) dxdy
 ≥−2||f_+||_1||f_-||_1
 ≥−2√(ab)||f_+||_2||f_-||_2 ≥−(1/2)||f||_2²
using 2√ab≤a+b≤1 and 2 product≤sum of squares. For complex f use real/imag parts. Thus spectral law X of A at vector 1 is a probability supported in [−1/2,1], and T_j=<1,A^j1>=E X^j≥0 for j≥0 since W nonnegative (T_0=1). Write Y=|X|.

The filled path density is <1,(pJ+qA)^m1>. In a word with j<m occurrences of A and m−j≥1 of J, the J factors split the As into runs of lengths k_i≥0 summing to j. Since J=|1><1|, word expectation equals product_i T_{k_i}; it is nonnegative and bounded by E Y^j by Hölder (for k_i>0, E Y^{k_i}≤(E Y^j)^{k_i/j}; j=0 trivial). The unique all-A word stays exact. Hence
 Ψ_P(W) ≤ Σ_{j=0}^{m−1} binom(m,j) p^(m−j) q^j E Y^j −(1−q^m) E X^m
 = E[h_m(Y)+2(1−q^m)Y^m 1_{X<0}],
where m odd is essential. For X≥0 the integrand is ≤Λ_m by the scalar maximum. We show strict inequality for every X<0 (Y≤1/2).

Put z*=3/5. For 0<z≤z*, p+qz=z[1+p(1/z−1)]≥z(1+2p/3). We claim
 q(1+2p/3)^{m−1}≥1+p,  for all m≥24 and q∈[1/(100m²),1].
Indeed taking p=1−q, the logarithm of F(q)=q[(5−2q)/3]^{m−1}/(2−q) is concave on (0,1]: its second derivative −1/q²−4(m−1)/(5−2q)²+1/(2−q)²<0 because q≤2−q. Thus its minimum on the interval occurs at an endpoint, q=1 gives F=1; at q=1/D with D=100m², F=((5D−2)/(3D))^{m−1}/(2D−1). At m=24 this exceeds1 by exact integer identity/inequality (5·57600−2)^23 > (2·57600−1)(3·57600)^23 (integer comparison replay below). It increases with integer m≥24: base a_m=(5−2/(100m²))/3 is increasing and ≥a_24>3/2, while (2D_{m+1}−1)/(2D_m−1)<3/2 since 200(m+1)^2−1 < (3/2)(200m²−1) for m≥24, elementary quadratic. This proves claim. Therefore
 h'_m(z)=m[q(p+qz)^{m−1}−z^{m−1}]≥m p z^{m−1}  on [0,z*].
Integrating from y≤1/2 to z*, gives h_m(z*)−h_m(y)≥p[(3/5)^m−y^m]>2mp y^m, because (6/5)^m>2m+1 for all m≥24: at m=24 use exact integer 6^24>49·5^24, and ratio (6/5)^m/(2m+1) strictly increases once m≥5. Since 1−q^m≤mp (Bernoulli), we get
 h_m(y)+2(1−q^m)y^m<h_m(z*)≤Λ_m
for every y≤1/2. Thus all negative spectral contributions strictly below Λ_m, all positive at most Λ_m. Equality implies X≥0 almost surely and unique scalar max forces X=ρ almost surely. Spectral variance then ||A1−ρ1||_2²=E(X−ρ)²=0, hence degree constant. Conversely regular graphon yields t(P,W)=ρ^m,t(P,W_p)=(p+qρ)^m by leaf integration. The primary graphon limit lemma gives γ_P; asymptotic regularity characterization follows by graphon compactness/counting and direct leaf integrations as in 1409. This proves theorem m odd≥25, q arbitrary.

## Exact tiny certificate
Standard integer arithmetic:
D=57600, assert (5*D−2)^23 > (2*D−1)*(3*D)^23;
assert 6^24 > 49*5^24.
Both checked with JS BigInt. No floating-point steps in proof.

Primary Zhao–Wang–Zhou arXiv:2612.25514v1 §6 Conj6.1 and Theorem1.3 even paths. Uses audited 1409 high-completion theorem and classic spectral/Hölder techniques. Prior searches by paper title/conjecture/odd paths yielded no corresponding long-path theorem. Infinite family not full tree conjecture or small path cutoff optimum. Novelty provisional and independent audit requested.
