# Setwise distinguishable permutations: the logarithmic-order deficit

Internally audited after two independent mathematical and source checks. No external priority or exact polynomial exponent claimed.

## Source and precise result
Ishay Haviv, *Setwise Distinguishable Permutations*, MFCS 2026, LIPIcs 386, article 83, DOI 10.4230/LIPIcs.MFCS.2026.83, published August 21, 2026. Direct full text https://drops.dagstuhl.de/storage/00lipics/lipics-vol386-mfcs2026/html/LIPIcs.MFCS.2026.83/LIPIcs.MFCS.2026.83.html . Latest arXiv https://arxiv.org/abs/2606.21298 is v2 August 18, 2026. Definition 1: for each permutation in the family there is a subset whose image differs from that under every other permutation. Lemma 4 is equivalent to pairs (A_i,B_i) having witness permutations pi_i with pi_i(A_j)=B_j iff i=j. Theorem 8 and Section 3 give 2^(2n−O(sqrt(n log n))) ≤ m(n) ≤ 2^(2n−(log_2 n)/2); Section 3 explicitly asks narrowing the gap. The construction in Theorem 6 additionally covers all permutations by at least one pair, necessary for its kernelization application, and fixes pair sizes n/2. Our result is for the extremal m(n) of Definition 1, NOT that stronger covering construction.

**Theorem.** There is an absolute c>0 such that for every n≥2,
  c 4^n/n^3 ≤ m(n) ≤ C_n = binom(2n,n)/(n+1).
Consequently 2n−log_2 m(n)=Theta(log n), and more precisely
  2n−3 log_2 n−O(1) ≤ log_2 m(n) ≤ 2n−(3/2)log_2 n+O(1).
Also m(1)=1. An explicit construction and finite deterministic bound are given below. The sharp polynomial exponent remains open; this settles the scale of the exponent deficit, not the exact asymptotic or Theorem 6's covering refinement.

## 1. Lower bound: strict prefix pairs
Write [t]={1,...,t}. Consider ordered pairs A,B ⊂ [n] with |A|=|B|, such that h(t)=|A∩[t]|−|B∩[t]|>0 for every 1≤t<n, and h(0)=h(n)=0. Let a_1<...<a_k and b_1<...<b_k enumerate A and B. Then a_i<b_i for all i. Indeed h≥0 gives a_i≤b_i; equality at x would imply h(x)=0, since both counts equal i. It cannot occur at x<n; at x=n it is impossible because h(n−1)=1 and the last step is necessarily −1 (so n∉A). Similarly, enumerating complements c_i,d_i in increasing order gives c_i>d_i: prefix differences reverse signs, and no equality before n; both complements containing n is impossible. Both parts are nonempty.

Define pi_{A,B}(a_i)=b_i, pi_{A,B}(c_i)=d_i. These assignments yield a permutation whose strictly positive displacements pi(x)−x occur exactly on A and all remaining displacements are strictly negative. Its unique maximizing subset X for sum_{x∈X}(pi(x)−x) is A, with maximum
  Delta(A,B)=sum_{y∈B}y−sum_{x∈A}x=sum_{t=1}^{n−1} h(t).
The equality follows by summing n−x contributions from membership indicators, using |A|=|B|.

Fix one integer D and restrict to pairs with Delta=D. If pi_{A,B}(A')=B' for another such pair, the displacement sum over A' is Delta(A',B')=D; the unique-maximizer property implies A'=A and therefore B'=B. Hence all witness permutations are distinct and Lemma 4 applies directly. Any area level gives a setwise distinguishable family, regardless of varying subset sizes. There is no pairwise intersection comparison assumption (which would be subject to Haviv Proposition 9).

## 2. Exact counting and concentration of areas
Every prefix pair is a strictly positive excursion with increments +1 (A only), −1 (B only) and 0 with two distinguishable colors (both or neither). First step is +1, last −1. Removing those, and subtracting 1 from interior heights, gives a nonnegative two-colored Motzkin excursion of length n−2. Conversely reconstruct the pair from its step labels.

Such excursions of length m=n−2 are bijective with Dyck paths of length 2(m+1)=2(n−1): add one initial up-step U, replace each Motzkin increment +1 by UU, −1 by DD, and the two flats by UD and DU, then add a final D. At each block boundary the Dyck height is 1+2 times the Motzkin height; a DU at height 1 touches zero but does not fall below. Conversely remove the first and last steps of any Dyck path, pair consecutive remaining steps and invert; odd boundary heights are positive, so the resulting Motzkin path is nonnegative. Standard reflection counting gives exactly C_{n−1} such pairs.

The area D is positive and at most n²; the largest area level immediately gives m(n)≥C_{n−1}/n² (an elementary finite bound for all n≥2). To get the stronger polynomial exponent, let a Dyck path of length 2N, N=n−1, be uniform and denote its height at time t by H_t. We show E H_t≤K sqrt(N+1) uniformly.

The number B(t,h) of nonnegative walks of t unit steps from 0 to h≥0 is zero for impossible parity/range, and otherwise reflection gives
  B(t,h)=binom(t,(t−h)/2)−binom(t,(t−h)/2−1)
        =(h+1)/((t+h)/2+1) binom(t,(t−h)/2).
For absolute K,c>0, the binomial estimate
  binom(t,(t−h)/2) ≤ K 2^t (t+1)^(−1/2) exp(−c h²/(t+1))
holds uniformly: for even t=2r, write h=2j and compare the coefficient to binom(2r,r) via the product over i=1,...,j of (r−i+1)/(r+i); its logarithm is at most −sum_i (2i−1)/(r+i)≤−j²/t. For odd t=2r+1 and h=2j+1 the analogous product is (r−i+1)/(r+i+1), giving ≤exp(−j(j+1)/(t+1)). Central binomial estimates follow from Stirling, and t=0,1 are absorbed by constants. Thus B(t,h)≤K(h+1) 2^t (t+1)^(−3/2) exp(−c h²/(t+1)) because ((t+h)/2+1)≥(t+1)/2.

By reversal of remaining path, P(H_t=h)=B(t,h)B(2N−t,h)/C_N. For t≤N, use C_N≥c0 4^N (N+1)^(−3/2) and 2N−t+1≥N+1, drop the second exponential, and obtain P(H_t=h)≤K(h+1)^2 (t+1)^(−3/2) exp(−c h²/(t+1)). Summing h times gives E H_t≤K' sqrt(t+1) by comparison with the Gaussian integral (h(h+1)^2≤4h³ for integer h≥1 and sum h³ exp(−c h²/L)≤O(L²)). For t≥N use time reversal. This proves the uniform expectation bound.

Under the exact bijection, h(t)=1+Motzkin height after t−1 steps for 1≤t≤n−1, and the Dyck height at time 1+2(t−1) equals 2h(t)−1. Hence E Delta≤K'' n^(3/2). Markov: at least half of C_{n−1} pairs have Delta≤2K'' n^(3/2). There are at most floor(2K'' n^(3/2))+1 integer levels there. The largest such level contains at least c C_{n−1}/n^(3/2)≥c'4^n/n³ pairs, using Stirling. No asymptotic Brownian-excursion theorem is needed. Generation is explicit by enumerating the 2-colored path words and grouping by area; equivalently dynamic programming can find the most populated area before enumeration.

## 3. Upper bound: rank of the Boolean cube permutation action
Let V=C^2 with standard vectors e0,e1, and W=V^{tensor n} with basis e_A indexed by subsets A⊂[n] (e1 in positions in A). The symmetric group S_n acts by permuting tensor positions, so rho(pi)e_A=e_{pi(A)}. In this basis the matrix entry in row B and column A is exactly the indicator of pi(A)=B.

Given a family and witnesses as in Lemma 4, the row B_j column A_j entry of rho(pi_i) is delta_ij. Therefore the matrices rho(pi_i) are linearly independent (apply each designated coordinate linear functional to any dependence). It follows that m(n)≤dim_C span{rho(pi):pi∈S_n}.

By the classical Schur–Weyl decomposition of (C^2)^{tensor n}, the appearing S_n irreducibles are precisely Specht modules S^{(n−j,j)} with 0≤j≤floor(n/2), each with positive multiplicity. On the isotypic decomposition rho(pi) acts as identity on the multiplicity factor and as the irreducible action on that Specht module. Thus the span of these matrices has dimension at most sum_j (dim S^{(n−j,j)})². This inequality alone suffices; equality follows from the complex semisimple group algebra decomposition, but is not required.

By the classical hook-length formula, f_j=dim S^{(n−j,j)}=binom(n,j)−binom(n,j−1) (with out-of-range binomial zero). Extend f_j to j=0,...,n+1. Then f_{n+1−j}=−f_j and, if n+1 even, the central term is zero. Vandermonde gives
  2 sum_{j≤floor(n/2)} f_j²
    =sum_{j=0}^{n+1}[binom(n,j)−binom(n,j−1)]²
    =2 binom(2n,n)−2 binom(2n,n+1)
    =2 C_n.
Hence m(n)≤C_n. This is also the classical dimension of the Temperley–Lieb image for the two-dimensional tensor representation, not a new representation-theoretic identity; the use of the witness identity submatrix gives the extremal upper bound.

## 4. Scope and priority gates
Current latest arXiv abstract and publisher full text checked directly; no later source revision seen. Exact title searches (including Catalan, lower bound, solution, WRS, Hexagon, AIProofWatch/certXiv, LeftToSolve/itsdavis, GitHub) returned original paper, secondary mirrors, and MathArena arxivlean-0626 dataset formalizing only the original liminf leading exponent; no stronger directly matching theorem found. Repository connector search for Haviv setwise distinguishable returned no matching files. These negative search gates are not priority certification. The Schur–Weyl, hook-length, Dyck counting, reflection-principle, and Vandermonde ingredients are classical and explicitly credited. Two independent mathematical and source audits passed; priority remains provisional.

This result improves both bounds in Haviv Theorem 8 and addresses the order of the gap posed in Section 3. It does not determine the exact polynomial factor, does not claim a kernelization lower-bound improvement (coverage condition absent), does not claim a fixed common subset cardinality lower bound of the same n^-3 order, and does not require any new representation theory. This is an internally audited proof. 
