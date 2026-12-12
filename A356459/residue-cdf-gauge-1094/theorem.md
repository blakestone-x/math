# A356459: exact residue coding and logarithmic size of the support

This extends the limiting fluctuation law in [batch 1091](https://github.com/blakestone-x/math/blob/165cfa17cb2d5d80c9672edcb5b5657b98143099/A356015-A356459/factorial-residues-1091/theorem.md), for the Manyama sequence [A356459](https://oeis.org/A356459). Let x belong to the profinite integers and a_j(x)∈{0,…,j−1} be its residue modulo j. The limiting scaled error is the Haar pushforward by
A(x) = ∑_{j≥1} (1/2 − a_j(x)/j)/(j j!).
Write L_m=lcm(1,…,m), with L_1=1.

**Theorem.** A is a homeomorphism onto its compact support S, and the order of images is the reverse of ordinary lexicographic order on the canonical residues (compare the lowest differing index first). If μ is the error law, then uniformly for y∈S,
−log μ([y−r,y+r]) ∼ log(1/r)/log log(1/r) as r↓0.
For g_c(r)=exp(−c log(1/r)/log log(1/r)), c>0, the Hausdorff g_c measure of S is infinite for c<1 and zero for c>1. The critical gauge c=1 also has infinite Hausdorff measure, as proved below.

Proof. If x≠x', let q≥2 be their first differing residue index. The qth summand differs by at least 1/(q²q!), with sign opposite to a_q(x)−a_q(x'). The absolute oscillation of the entire remaining tail is at most
T_q = ∑_{j>q} 1/(j j!) ≤ (q+2)/((q+1)³q!).
Indeed, replace 1/j by 1/(q+1) and bound the factorial tail by its first term times the geometric factor (q+2)/(q+1). Subtracting from the initial jump gives a gap at least
[(q+1)³−q²(q+2)]/[q²(q+1)³q!]=(q²+3q+1)/[q²(q+1)³q!] > 1/[(q+1)³q!].
Thus later digits cannot reverse the sign. Uniform convergence gives continuity; a continuous bijection from a compact space to its image in the real line is a homeomorphism. Haar measure has full support, so the image is exactly the measure's support.

Every level-m residue cylinder has mass 1/L_m and image diameter at most T_m. Distinct level-m cylinders are separated by more than δ_m=1/[(m+1)³m!], since their first difference has q≤m. For 1/(m+1)!≤r<1/m!, the level-m cylinder at y fits in the radius-r closed interval (T_m≤1/(m+1)!), and the interval can meet only the level-(m−4) cylinder of y for all sufficiently large m (δ_(m−4)>1/m!, because the ratio m(m−1)(m−2)/(m−3)² exceeds 1). Hence 1/L_m≤μ([y−r,y+r])≤1/L_(m−4). By the prime number theorem, log L_m=ψ(m)∼m ([NIST DLMF 25.16.3](https://dlmf.nist.gov/25.16.E3)). Stirling gives log(1/r)∼m log m and log log(1/r)∼log m. The mass law follows uniformly. For c<1, the ratio μ([y−r,y+r])/g_c(r) tends to zero uniformly, so any sufficiently fine cover has arbitrarily large total g_c cost (center each nonempty covering set at a support point, with radius at most its diameter; zero-diameter sets have μ=0). For c>1 the L_m cylinder images cover S at diameter at most T_m, and L_m g_c(T_m)=exp((1−c+o(1))m)→0.

**Critical gauge.** Write t=log(1/r). The same cylinder bounds and the quantitative prime number theorem give −log μ([y−r,y+r]) = m+o(m/log m), uniformly: the necessary ψ(u)=u+o(u/log u) follows, for example, from [Fiori, Kadiri and Swidinsky's bound](https://arxiv.org/abs/2204.02588). Stirling gives t=m(log m−1)+O(log m), and hence
```
t/log t = m − (1+o(1)) m log log m / log m.
```
Consequently −log μ−t/log t tends uniformly to +∞, so μ([y−r,y+r])/g_1(r) tends uniformly to 0. The same cover argument as for c<1 proves infinite critical Hausdorff measure.

**Exact CDF on the support.** Put g_j=gcd(L_(j−1),j), b_j=j/g_j and k_j=floor(a_j(x)/g_j). Given the earlier residues, the allowed residues at j form one progression of length b_j and step g_j; k_j is its index in increasing order. The branches above it in canonical residue order have lower A-values. Each such branch has measure 1/L_j. Summing over the disjoint first-difference events gives
F(A(x)) = ∑_{j≥2} (b_j−1−k_j)/L_j.
Only prime powers contribute new branches. The singleton equality event has zero mass since the cylinders shrink in mass. This also gives a direct digit-decoding interpretation and explicit ranges for finite-resolution approximations.

**Checks.** Run `python3 verify.py`. The independent exact replay sorts all 360,360 residues modulo L_13 by their scaled integer profile, and checks both every adjacent first-difference order and every mixed-radix CDF rank. It verifies the symbolic gap, tail and cylinder-level arithmetic at 4,999 integer indices and checks the formula for both endpoints. These tests check the indexing and inequalities, not the asymptotic estimate. No global lexicographic or gauge claim for A356015 is made.
