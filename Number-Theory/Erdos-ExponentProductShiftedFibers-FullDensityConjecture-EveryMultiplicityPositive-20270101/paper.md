# Every multiplicity occurs with positive density for Erdős's exponent-product shift

Blake Stone — January 1, 2027 — manuscript for independent verification

## Abstract

In 1979 Paul Erdős asked whether the set of integers having exactly i preimages under n ↦ n+d₀(n), where d₀(n) is the product of the positive prime exponents of n, has a natural density βᵢ, with the densities summing to one. He also explicitly left their positivity uncertain. We establish the full assertion and prove βᵢ>0 for every integer i≥0. The limiting law and all its moments are given by an exact profinite stationary model, and it admits certified finite rational approximations of arbitrary accuracy. The key positivity step is a finite CRT prescription forcing exactly i chosen small-offset hits while suppressing the automatic squarefree hit at offset one, together with conditional moment estimates uniform in the increasing CRT cutoff. These estimates control all other offsets, not merely any fixed window.

## 1. Historical statement and notation

For n≥1, write

    d₀(n)=product_{p^a || n} a,

with the empty product one at n=1. Equivalently, writing F(a)=max(1,a) for nonnegative integers a, d₀(n)=product_p F(v_p(n)). This is not the divisor count, the radical, nor the power-exponent gcd.

The exact source is P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), 71–80, original author PDF https://www.renyi.hu/~p_erdos/1979-23.pdf (printed p.80, last paragraph). He defines Sᵢ to consist of integers m for which n+d₀(n)=m has exactly i solutions. He asks whether each density βᵢ exists, whether their sum is one, and notes uncertainty about positivity for every i. The same question is reproduced as conjectural in the *Handbook of Number Theory II*, J. Sándor and B. Crstici, Springer (2004; electronic edition 2006), Chapter 4, printed pp.333–334 (their notation β(n) is the exponent product). See §6 below for precise source scope. Erdős's earlier Theorem 1 in the 1979 paper, establishing positive density of barriers for this function, is a different result and is fully credited.

Define the shifted fiber count

    R(m)=#{n≥1:n+d₀(n)=m}
        =sum_{1≤k<m} 1_{d₀(m−k)=k}.                  (1)

In particular all n counted satisfy n<m; there is never an offset zero.

Let Z=(Z_p)_p be a Haar-uniform point of the profinite integers, viewed as independent uniform p-adic coordinates Z_p∈Z_p. For any integer k, the valuation V_p(k)=v_p(Z_p−k) is finite almost surely and has

    Pr(V_p(k)≥a)=p^(−a)   (a≥0).

The valuations for distinct primes are independent. Dependence between different k at a single prime is retained exactly, not replaced by independent valuations. For each integer k, almost surely only finitely many primes have V_p(k)≥2, by sum_p p^(−2)<∞. Thus simultaneously for all integer k define

    D(k)=product_p F(V_p(k)),     R_*=sum_{k≥1} 1_{D(k)=k}.      (2)

The infinite products here are almost surely finite products of nonunit factors.

**Theorem 1.** If M_X is uniform on {1,...,floor X}, then the law of R(M_X) converges in total variation to that of R_*. This limiting count is finite almost surely. Every power moment converges:

    E[R(M_X)^r] → E[R_*^r] < ∞    (r>0).

In particular the exact densities asked for by Erdős exist, satisfy

    β_i=Pr(R_*=i)>0  (i=0,1,2,...),
    sum_{i≥0} β_i=1,       sum_{i≥0} i β_i=1.                     (3)

The probabilities β_i and all fixed positive integer moments are computable reals, by finite rational residue sums with explicitly vanishing error bounds.

**Theorem 2.** For every finite set of integer displacements t, the joint law of R(M_X+t) converges in total variation and all mixed nonnegative integer moments to the stationary process

    R_t(Z)=sum_{k≥1} 1_{product_p F(v_p(Z_p+t−k))=k}.             (4)

Define R(m)=0 when m≤0, which affects no limit. Formula (4), with its true common p-adic coordinates, gives all joint distributions and mixed moments by the same finite rational approximation. No assertion of mixing or independence is made for this stationary process.

The proof of existence is by uniform moment truncation and exact finite-prime residue approximation. The strictly positive probability of every count, including zero, requires a further conditional argument.

## 2. Uniform moments and finite residue approximation

Fix a positive integer s. The multiplicative function d₀(n)^s has the nonnegative divisor expansion

    d₀(n)^s = sum_{d|n} g_s(d),

where g_s is multiplicative, g_s(1)=1, g_s(p)=0, and for a≥2,

    g_s(p^a)=a^s−(a−1)^s.

This is elementary telescoping on each prime power. Its reciprocal sum is finite and effectively bounded:

    C_s := sum_{d≥1} g_s(d)/d
         = product_p [1+sum_{a≥2}(a^s−(a−1)^s)/p^a] <∞.        (5)

Indeed put

    B_s=sum_{a≥2} (a^s−(a−1)^s) 2^(2−a)<∞.

The p-th local factor is at most 1+B_s/p², so C_s≤exp(B_s sum_{j≥2}j^(−2)), an effective finite bound. For integer s, B_s is explicitly computable from a convergent polynomial-times-geometric series, or by its rational generating function. Summing floor(X/d) yields

    (1/X) sum_{n≤X} d₀(n)^s ≤ C_s.                             (6)

The Haar model also has E[D(k)^s]=C_s, by the same local telescoping, independent of k. For each p, E F(V_p)^s = 1+sum_{a≥2}(a^s−(a−1)^s)/p^a; independence and monotone convergence give the product.

Let R^{≤K}(m) and R_*^{≤K} be (1),(2) restricted to 1≤k≤K, with the same arithmetic restriction k<m. For fixed positive integer r and s>r, Minkowski and Markov give the uniform tail estimates

    ||R(M_X)−R^{≤K}(M_X)||_r
       ≤ C_s^(1/r) sum_{k>K} k^(−s/r),
    ||R_*−R_*^{≤K}||_r
       ≤ C_s^(1/r) sum_{k>K} k^(−s/r).                         (7)

For the arithmetic term at each k, the uniform probability is bounded using

    Pr(k<M_X, d₀(M_X−k)=k)
       ≤ k^(−s)/floor X * sum_{1≤n≤floor X−k} d₀(n)^s
       ≤ C_s k^(−s),

with the empty sum interpreted as zero. The model bound is the same. If needed first sum over a finite number of k, and then take monotone limits of the nonnegative sums. In particular R_* is finite almost surely and all its moments finite. For r=1, (7) also bounds the probability that the truncated and full counts differ. The estimates are computable, since the series tail is bounded by the integral of x^(−s/r) on [K,∞).

Now fix K, Y≥2 and integer A≥2. Replace d₀(m−k) or D(k) by

    D_{Y,A}(m−k)=product_{p≤Y} F(min(v_p(m−k),A)),

and the analogous Haar quantity. These truncated products are determined by the residue of m modulo the single integer

    Q=product_{p≤Y} p^A.                                      (8)

For positive m−k, a mismatch with the original product requires either a prime p>Y whose square divides m−k, or a prime p≤Y with v_p(m−k)≥A+1. The same criterion holds in the Haar model. By the union bound the probability of any mismatch for k≤K is at most

    K [sum_{p>Y}p^(−2)+sum_{p≤Y}p^(−A−1)]                     (9)

in either model, apart in arithmetic from the first K nonpositive inputs, of probability ≤K/floor X. For arithmetic, each fixed divisibility event among positive m−k has count at most (floor X)/p^b by the elementary count of positive multiples. The tail in (9) is bounded by K[1/(Y−1)+sum_{j≥2} j^(−A−1)], explicitly tending to zero as Y,A→∞.

Uniform residues of M_X modulo Q tend in total variation to uniform residues modulo Q with error ≤Q/floor X. Haar residues modulo Q are exactly uniform by the CRT. Thus for fixed K the law of the finite-offset count converges in total variation, by first choosing Y,A large, then X→∞. Combining (7) for r=1 with this finite-offset law proves the full total-variation convergence of Theorem 1. It also gives a finite rational approximation of each β_i by evaluating the finite truncated product at the Q residue classes, with certified model probability error at most (9) plus the r=1 tail in (7).

For power moments, for any positive integer r choose an even larger moment index if needed. Estimate (7) shows convergence of the r-norms and uniform boundedness of those norms, because fixed-K truncated counts are bounded between 0 and K and converge in distribution. Hence convergence of E[R^r] follows. The same argument, or uniform integrability from any higher integer moment, gives every real r>0. For explicit rational approximation of integer moments, the finite-count moments are rational; the difference in r-norms is bounded by the tail (7) plus K times the r-th root of (9). All relevant moments and norms have computable upper bounds from (7) with K=1 and the bound one for the first offset, so the difference of r-th powers has an explicit bound as well.

Finally Tonelli and Haar shift invariance give the exact mean

    E[R_*]=sum_{k≥1} Pr(D(k)=k)
          =sum_{k≥1} Pr(D(0)=k)=1.                            (10)

This establishes all assertions in (3) other than strict positivity.

## 3. Conditional CRT model: a uniform far-offset estimate

We now prove β_i>0 for every fixed integer i≥0.

Fix distinct positive squarefree integer offsets k_1,...,k_i greater than one, for example the first i prime numbers. These offsets will be the only hits. Use one additional offset k_0=1 with prescribed exponent a_0=2 to suppress the default hit at one. Define a_j=k_j for 1≤j≤i. When i=0 the list of desired hits is empty and only the suppressing offset is used. All these offsets and exponents are fixed for the rest of the argument.

Choose a large integer K exceeding all k_j and at least 2. Set

    Y=K³,       A=ceil(log_2 K)+1.

For each j=0,...,i choose distinct primes q_j>Y+2K. Consider the following finite p-adic CRT cylinder E_K:

    Z_p ≡ 0                  (mod p^A)       for each p≤Y,
    Z_{q_j} ≡ k_j+q_j^(a_j) (mod q_j^(a_j+1))   (0≤j≤i).     (11)

There are no conditions at other primes. The cylinder has exactly positive Haar probability

    Pr(E_K)=product_{p≤Y}p^(−A) * product_{j=0}^i q_j^(−a_j−1).

Under this conditioning, coordinates at distinct primes remain independent; the uniform distributions are simply the uniform distributions on the specified residue balls. Within a prime, different offsets remain dependent. We will use one-offset moment bounds and union bounds, never any unjustified independence between offsets.

The essential estimate is, for each fixed positive integer s, a constant C_{s,i} independent of K, Y, the chosen large primes, and k≥1, such that

    E[D(k)^s | E_K] ≤ C_{s,i} d₀(k)^s
                     ≤ C_{s,i} k^(3s/5).                     (12)

The constant may depend on the initially fixed desired offsets k_j.

For p≤Y, put b=v_p(k) in the usual integer valuation. If b<A, then (11) forces v_p(Z_p−k)=b exactly. If b≥A, write Z_p=p^A U with U uniform on Z_p; then v_p(Z_p−k)=A+G, with G geometric on the nonnegative integers having Pr(G≥h)=p^(−h). Since b≥A≥1,

    E[F(v_p(Z_p−k))^s | E_K] / F(b)^s
      ≤ E[(1+G/A)^s] ≤ 1+C_s'/(Ap).                          (13)

Here C_s' can be chosen universal in p≥2 and A≥1: expand the integer power, use A^(−j)≤A^(−1) for j≥1 and E G^j≤C_j/p, the latter following directly from sum_{h≥1} h^j p^(−h)≤p^(−1) sum_{h≥1} h^j 2^(1−h). Multiplication of (13) over the small primes gives a factor bounded independently of K:

    product_{p≤Y}(1+C_s'/(Ap))
        ≤ exp[(C_s'/A)(1+log Y)] ≤ exp(C_s'').

We used only the ordinary harmonic upper bound for the prime reciprocal sum and Y=K³, A≥log_2 K.

At a forced prime q_j, (11) fixes a residue modulo q_j^(a_j+1). For every integer k, either the valuation of Z_{q_j}−k is determined and at most a_j, or it has law a_j+1+G with G geometric of parameter q_j as above. Its s-th F-moment is therefore bounded by a constant depending only on s,a_j, uniformly in K,q_j,k. The product of these finitely many constants is finite. At every other prime p>Y the coordinate is unrestricted; its s-th local moment is at most 1+B_s/p² by (5). All forced, small and unrestricted primes are distinct, and the conditional coordinates are independent, so multiplication proves the first inequality of (12) since all F(b)≥1.

For the second inequality in (12), for every integer a≥1 one has a≤2^(3a/5)≤p^(3a/5). Indeed check a=1,2,3 directly; for the induction from a≥3 use (a+1)/a≤4/3<2^(3/5). Thus d₀(k)≤k^(3/5), including k=1. This completes (12).

Take s=5 in (12). Markov and the union bound give

    Pr(there exists k>K with D(k)=k | E_K)
       ≤ C_{5,i} sum_{k>K} k^(−2)
       ≤ C_{5,i}/K.                                         (14)

This is the all-offset estimate. It is independent of how large the finite CRT modulus in (11) is. In particular we do not bound the far tail by an error that grows with the modulus.

## 4. Strict positivity of every fiber multiplicity

For each 1≤k≤K, the small-prime valuations under (11) are precisely those of k, because v_p(k)≤log_2 K<A. Also all prime factors of k are at most K≤Y.

At every forced prime q_j>Y+2K, the valuation of Z_{q_j}−k is exactly a_j when k=k_j and is zero for any other k in [1,K], since reduction modulo q_j gives the nonzero integer k_j−k with absolute value<q_j. Thus the forced prime impacts only its intended offset in this finite window.

Let G_K be the event that for every 1≤k≤K no unrestricted prime p>Y has p² dividing Z_p−k. Since these coordinates are unaffected by (11),

    Pr(G_K^c | E_K) ≤ K sum_{p>Y} p^(−2) ≤ K/(Y−1).           (15)

No independence across k is needed for this assertion.

On E_K∩G_K the product D(k) for all k≤K is now exactly known. At each selected offset k_j, j≥1, the squarefree condition d₀(k_j)=1 and the forced valuation a_j=k_j make D(k_j)=k_j. At k=1 the forced valuation 2 makes D(1)=2≠1. For every other k≤K, D(k)=d₀(k)<k, since k>1 and d₀(k)≤k^(3/5). Therefore

    R_*^{≤K}=i  on E_K∩G_K.                                  (16)

Choose K sufficiently large depending only on the fixed i and offsets to make C_{5,i}/K<1/4 and K/(Y−1)<1/4. Equations (14),(15) imply by the union bound

    Pr(R_*=i | E_K) ≥ 1−C_{5,i}/K−K/(Y−1)>1/2.

Multiplying by the strictly positive cylinder probability proves

    β_i ≥ (1/2) product_{p≤K³} p^(−A)
                    * product_{j=0}^i q_j^(−a_j−1) >0.       (17)

This argument handles i=0 as written; then the sole small-window forced valuation suppresses the hit at one. The conditional moment constants can be taken explicit from the displayed series, so (17) is even an effective positive lower bound for each fixed i. It is not asserted sharp.

For completeness, the passage from Haar probability to natural density does not require any uniform comparison for growing moduli. Fix the chosen cylinder (11) after K is selected. The unconditional total-variation result of §2 already gives the desired natural density. If one wishes to assert the stronger conditional natural density in that fixed progression, the same finite residue argument gives convergence for finite K, and the tail can be dominated using the unconditional bound (6) divided by the asymptotic positive progression proportion. Indeed for a fixed progression of modulus M its conditional tail probability is ≤2M C_s sum_{k>J}k^(−s) for all large X, which vanishes as J→∞. Thus the conditional limiting law also exists and equals the conditional Haar law. No choice of K is made after incurring this modulus-dependent arithmetic estimate.

Combining §2 and §4 proves Theorem 1, including strict positivity for every count and the exact mean.

## 5. Stationary joint fiber process

For a finite collection of integer shifts t, apply the same truncation to each R(M_X+t). The uniform bound (6) for each positive argument M_X+t−k holds with a factor at most 1+max(0,t)/floor X, since the summed range lies in [1,floor X+max(0,t)] and only positive inputs are counted. Thus (7) holds with one fixed constant for this finite family and all large X. Finite-window residue approximations use the same Q for all selected t and k; the probability of an error has the corresponding finite union bound, with an additional O(max|t|/X) arithmetic boundary error. The CRT comparison is joint because a single residue M_X mod Q determines every truncated quantity.

The same argument as in §2 now proves convergence of the finite vector in total variation. Its mixed moments of fixed nonnegative integer orders converge by uniform integrability: the product of its component powers is bounded by a suitable power of the sum of the finitely many nonnegative components, and the latter has uniformly bounded moments of all integer orders by Minkowski and (7). Finiteness of the joint model follows from (2) for each shifted coordinate.

Addition of an integer h to Haar Z does not change its law, and R_t(Z+h)=R_{t+h}(Z), which proves stationarity of (4). The explicit finite rational approximations extend to this joint law and its mixed moments by the same estimates; for moments one combines the finite cutoff error using Hölder and the uniform higher-moment bounds. No claim of independence or mixing of the process follows from this, and none is used.

## 6. Sources, novelty scope, and limitations

* P. Erdős, *Some unconventional problems in number theory*, Acta Math. Acad. Sci. Hungar. 33 (1979), 71–80. Original primary text https://www.renyi.hu/~p_erdos/1979-23.pdf ; alternate author archive https://static.renyi.hu/~p_erdos/1979-23.pdf . The actual closing paragraph, printed p.80, asks for existence of the densities of the preimage multiplicities of n+d₀(n) and their normalization, and explicitly leaves their positivity uncertain. Theorem 1 of that article already proves positive density of barriers for d₀, and its last page also announces existence of the barrier-height densities. Neither is claimed here as new.
* J. Sándor and B. Crstici, *Handbook of Number Theory II*, Springer, ©2004 (electronic edition 2006), DOI 10.1007/1-4020-2547-5, Chapter 4, pp.333–334 (chapter DOI 10.1007/1-4020-2547-5_4); the exponent-product function is denoted β(n) there. It explicitly repeats the shifted-fiber density and positivity question as conjectural, distinct from the preceding established barrier-height densities. 
* Classical CRT, Haar probability on profinite integers, Euler-product moment expansions, Markov, Minkowski and Tonelli are used in elementary forms and not claimed as novel general tools. The new scope is the complete answer to the 1979 fiber-multiplicity question, including the previously uncertain positivity for every i, together with the exact stationary law and effective approximations.

Current prior gate (1 January 2027): direct actual original source p.80 and Handbook pp.333–334 checked. Broad current searches under Erdős 1979 unconventional, d₀(n) exponent-product shifted function, n+d₀(n) multiplicities, preimage densities, β_i positivity, arithmetic function fibers and barriers found the original question, the Handbook restatement, earlier barrier work, and unrelated shifted ω/Ω/τ or aliquot-fiber literature. The analogous question for n+ω(n), n+Ω(n), n+τ(n), n+φ(n), n+σ(n) is separate, and this theorem does not claim to answer those questions. Raw WRS14,045 entries (title/abstract/source) returned zero relevant hits under the original-source and semantic exponent-product/shifted-fiber/barrier queries; AIRR5,212 returned four inspected unrelated broad-regex hits (Latin squares, Turán convex bodies, Birkhoff permanents, finite-field cone doubling). Broad indexed Luminary Oddities exact searches found no matching result; native archive query was unavailable. Fresh own repository full untruncated tree at ddcffedc (86,168 paths), under broad barrier/fiber/exponent-product and source-title searches, returned only unrelated hits and no matching shifted exponent-product fiber result, as independently checked by the root. Independent cold reviews by the root and discovery reviewer reconstructed the mathematical core and found no blocking gap. This is scoped historical/current clearance, not an exhaustive mathematical literature proof.
