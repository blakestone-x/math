# Complete Positive Graph Conjecture classification of crown graphs
Dec22 2026. **Theorem:** for every positive integer k, the crown C_k=K_{k,k} minus a perfect matching is positive iff k≤3. In particular every odd crown k≥5 has explicit finite signed negative witness, including CCHLL order10 residual G4. Stable involution sufficiency for k≤3 classical; even k≥4 already nonpositive by Conlon–Lee–Versteegen arXiv:2404.17467v1 (connected all vertices odd degree cannot be positive), or Sidorenko arXiv:2110.05349v3 odd-uniform pair-cover hypergraph. New odd-k infinite classification uses three Paley Hadamard matrices. Prior Lee–Schülke arXiv:1910.08454v2 Theorem1.6 proves all crowns k>3 not norming, not equivalent to negative sign. CCHLL arXiv:1205.6510v2 §5 left k5 as residual G4. Targeted Dec22 searches for positive graph crown, Hadamard, Paley, G4 yielded no matching negative family proof. External priority provisional, independent audit requested. Full PGC not claimed solved.

## 1. Exact Hadamard parity generating formula
Let H be n×n Hadamard with entries ±1 and orthogonal rows. Define asymmetric signed hom sum T_k for crown C_k into H, labels x_1,...,x_k for left vertices and y_1,...,y_k right, entries H_{x_i,y_j} on all i≠j. For each x tuple, let R⊂[n] be row-label set occurring odd number times. Define
 f_i(R)=Σ_{y=1}^n ∏_{j∈R Δ {i}} H_{jy}.
This is exactly the integrated contribution at right vertex i's position (when corresponding omitted left row label is i). If row i appears m_i times, resulting product of all right variables is ∏_i f_i(R)^{m_i}. Number of ordered tuples with multiplicities m_i is k!/∏ m_i!. For odd k, R odd. Thus
 T_k = k! [t^k] S_H(t),
 S_H(t) = Σ_{R odd} ∏_{i∈R} sinh(f_i(R)t) ∏_{i∉R} cosh(f_i(R)t).
Indeed each factor series allows exactly odd or even m_i with coefficient f_i^m/m!, respectively. Terms with f_i=0 for some i∈R vanish. Otherwise write sign s_R=∏_{i∈R}sign f_i; absolute-value profile is two sorted multisets (|f_i|: i∈R), (|f_i|: i∉R). Terms with same profile have identical absolute series and aggregate signed integer coefficient Σ s_R. Zero outside R contributes cosh0=1. This exact formula handles ALL repetitions and all odd k, no asymptotic limit or ignored assignments. It is computationally efficient for fixed n.

For any k≥3 crown connected bipartite, symmetric 2n×2n host W=[[0,H],[H^T,0]] has signed hom sum 2T_k, because any nonzero assignment uses opposite host blocks for source shores, two orientations equal by exact crown automorphism exchanging shores. Thus T_k<0 suffices.

## 2. Explicit Paley Hadamard matrices and finite profile checker
For q=11,19,79 primes ≡3 mod4, n=q+1, index 0,...,q. H_{0j}=1, H_{i0}=−1 for i>0, H_{ii}=1, H_{ij}=χ(i−j mod q) for distinct positive indices where χ quadratic character. Classical Paley type I; all row dot products checked directly, exact degree n. Checker positive-graph-crown-all-k-Paley-profile-checker-1732.js enumerates every odd subset R for q11 and q19, storing XOR of row sign masks from subset recurrence; f_i=n−2 popcount(mask_R XOR mask_i). It checks row orthogonality, discards any zero required odd factor, groups full profiles and signed sums. Exact integer recurrence to extract T_k, without factorial fractions: process one row value a=|f_i| with required parity p∈{0,1}; if dp[l] counts coefficient times l!, then update dp'[l+m]+=binom(l+m,m) dp[l] a^m for all m≥0 of parity p. Start dp[0]=1. At end weighted sum by profile signed multiplicity. All T values BigInt, no approximation. The checker verifies the q11 coefficient identity below for odd k≤25 and exact inequality at k15; all 4 q19 required finite values negative. Reproducible ~1s hosted V8.

## 3. Every odd k≥15 from q11 alone
For n=12, all 2048 odd subsets examined; 1024 have no zero required factor. Exactly three nonzero aggregated profiles:
Odd abs factors | even nonzero abs factors | signed multiplicity
[12] | none | +12
[4,4,4,4,4] | [8] | +792
[4,4,4,4,4,4,4,4,4] | none | −220.
Consequently S_H(t)=12 sinh(12t)+792 sinh(4t)^5 cosh(8t)−220 sinh(4t)^9.
Put x=4t. Elementary exponential expansion (e.g. sinh x=(e^x−e^{−x})/2) gives
 64 S_H(t)=−55 sinh(9x)+2079 sinh(7x)−9900 sinh(5x)+22812 sinh(3x)−30690 sinh(x).
For example sinh^5 x cosh2x=(sinh7x−5 sinh5x+11 sinh3x−15 sinh x)/32, and sinh^9 x=(sinh9x−9 sinh7x+36 sinh5x−84 sinh3x+126 sinh x)/256.
Thus for odd k,
 64 T_k /4^k = −55·9^k +2079·7^k−9900·5^k+22812·3^k−30690.
For k≥15, drop negative lower terms and divide by 9^k. Upper bound −55+2079(7/9)^k+22812(1/3)^k decreases with k and strictly negative at k15: exact gap 55·9^15−2079·7^15−22812·3^15 = 1,453,504,558,767,714>0. Thus every odd k≥15 has same order24 symmetric negative host. T_15 exact = −29,454,559,939,945,524,363,264.

## 4. Odd k=7,9,11,13 from q19
n=20, all 524288 odd subsets examined; 262144 survive zero-factor test, nine nonzero aggregated profiles:
Odd abs factors | even nonzero abs factors | signed multiplicity
[20] | none | 20
[4×5] | [8×5] | −10944
[4×4,12] | [8×3] | 4560
[4×9] | [8×4] | 109440
[4×8,12] | [8×2] | −54720
[4×9] | [16] | 3800
[4×13] | [8×3] | −41040
[4×12,12] | [8] | 36480
[4×16,12] | none | −1140.
Here x multiplicity denotes repeated entries (e.g. 4×5 means five 4s). Omitted even entries zero. Exact profile DP yields
T_7 = −539,215,462,400
T_9 = −21,378,643,782,533,120
T_11 = −141,479,656,425,311,436,800
T_13 = −299,652,185,378,837,674,065,920.
All negative; same symmetric order40 host. For k7 independently checked full parity subset formula: R sizes1,3,5,7; |R|1 all-equal n^8, other profiles |R|1 or3 zero by row orthogonality; |R|5 extra two occurrences either one odd row (coefficient840) or a new even row (2520); |R|7 distinct coefficient5040. Exact sums A=2,017,198,080, B=−896,532,480, C=0 give same T_7. DP proof covers all four.

## 5. Odd k=5 from q79; remaining cases
Use exact Paley80 certificate positive-graph-crown-five-Paley-counterexample-1715.md and JS checker, independently root C++ replay. All 24,040,016 distinct five-subsets; repeated tuple parity simplifies to all-equal only. T_5=−1,288,574,074,880, hence negative symmetric order160 host.
Even k≥4: crown connected (k≥3), all vertices degree k−1 odd ⇒ nonpositive by CLV theorem. Independent direct Waring proof: integrate one shore to arbitrary symmetric odd order-(k−1) tensor on other; support on tuples of distinct labels. Because every pair of source left vertices shares some right neighbor (k≥3), every surviving assignment injective into k labels, hence bijective. Choose F value −1 on one (k−1)-subset and +1 on all others; any bijection uses each subset once ⇒ negative. Normalize realization by positive scalar. Symmetric host block lift as before.
k1 edgeless positive; k2 two disjoint edges, square; k3 C6, trace even power ≥0. Thus exact iff k≤3, entire crown family. These are stable involution graphs: k2 swap components, k3 reflection fixing opposite independent vertices, k1 fix all.


