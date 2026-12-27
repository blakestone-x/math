# Welsh's matroid basis-count problem: uniform eventual theorem over all ranks
## Independently internally audited theorem

Frozen 2026-12-28. Discovery lane hypercube_recovery3.  A uniform eventual existence theorem for abstract matroids, reducing the Mayhew–Royle conjecture to a genuinely finite set of sizes; this does NOT resolve all finite sizes or the stronger complex-representable version. The asymptotic quantifier is uniform over both ranks, unlike the source's fixed-rank or fixed-corank theorem. The method combines classical disjoint direct sums and truncation, Chen–Whittle free-basis tightening, and Graham–Sloane modular Johnson coloring, with a new greedy exact-deficit and uniform free-basis abundance argument. Prior search below. No first claim for any standard ingredient.

Primary: E. S. T. Fan and T. W. H. Wong, *Building matrices with prescribed size and number of invertible submatrices*, European Journal of Combinatorics 83 (2020) 103016, arXiv:1402.6048v4, https://arxiv.org/pdf/1402.6048v4 (direct abstract and PDF checked); publisher https://www.sciencedirect.com/science/article/pii/S0195669819301179. Conjecture 1.2 (p. 2) attributes to Mayhew and Royle that for every n,r,b with 1≤b≤binomial(n,r), except (6,3,11), an n-element rank-r matroid with exactly b bases exists. De Mier's exception is known impossible. Conjecture 1.3 asks the stronger complex matrix version, and its equivalent Conjecture 1.6 uses square minors of an identity-augmented matrix. We address only first, weaker abstract matroid conjecture. Source Theorem 1.8 (p. 4, proof p. 15) gives for each fixed corank k≥3 a threshold R(k) such that all base counts are attainable over C for rank ≥R(k). Proposition 1.4 is representable duality, Theorem 2.2 handles corank at most two for all sizes, and Lemma 1.7 gives the elementary monotonicity via loops/coloops. These are mandatory prior. The 2012 thesis *On a conjecture of Welsh*, https://etd.ohiolink.edu/acprod/odb_etd/ws/send_file/send?accession=osu1354645035&disposition=inline, section 5, reports n≤12 checks; no new finite-small classification claimed.

Current gates: direct public Left to Solve inventory https://lefttosolve.com/p/mayhew-royle-conjecture-for-vector-configurations-every-m-r-p-0099 describes the stronger vector configuration question and explicitly cites the fixed-rank / fixed-corank result. Do not mark that stronger LTS problem solved. Exact searches for Welsh Mayhew Royle bases uniform all sufficiently large, disjoint circuits and sparse paving constructions, exact title/reference followups, and indexed itsdavis/trureturing/ProbXiv/AIRR/openproofs/WRS/Hexagon/AIProofWatch/Diderot intersections did not identify the uniform theorem proved here. Search is not exhaustive priority certification. GitHub live default-branch exact searches for 1402.6048, Mayhew Royle Welsh number bases, and Welsh conjecture matroid found no relevant existing repository source (one unrelated matroid rank note). No overlap with current swarm known. Primary current unversioned arXiv and v4 published edition checked. 

Terminology and classical ingredients: a free basis is one such that adjoining every outside element makes an (r+1)-circuit, equivalently all its Johnson neighbors are bases. Chen and Whittle introduced the reverse of circuit-hyperplane relaxation (tightening a free basis); see direct preliminaries of *Infinitely many excluded minors for frame matroids and for lifted-graphic matroids*, https://www.sciencedirect.com/science/article/pii/S0095895618300261. We give the simultaneous tightening proof from the basis axiom, so do not rely on an unstated stability generalization. Graham and Sloane, *Lower bounds for constant weight codes* (1980), https://fanchunggraham.ucsd.edu/ron/papers/80_05_constant_weight.pdf, modular sum coloring of Johnson graph; standard in sparse paving matroid enumeration (Knuth, Pendavingh–van der Pol). The novel candidate contribution is the uniform exact interval of base counts and proof, not these well-known tools.

## 1. Main theorem, stronger high-shell intermediate and scope

There exists an absolute integer N such that for every n≥N, every 0≤r≤n, and every integer 1≤b≤C(n,r), there is an abstract matroid on n elements of rank r and exactly b bases.

In fact there is absolute N0 such that for all n≥N0 and 200≤r≤n/2, every integer
C(n−1,r) ≤ b ≤ C(n,r)
is realized by a rank-r truncation of a direct sum of circuit matroids on disjoint blocks and free singleton elements, followed by simultaneously tightening a family of pairwise Johnson-nonadjacent free bases. This stronger interval construction applies uniformly to all growing and bounded rank ratios r/n, including r=200 fixed and n arbitrarily large. No polynomial-size explicit representation asserted, and no representability after the final tightening. For the eventual full-range theorem, low fixed ranks use Fan–Wong's stronger prior.

This reduces the abstract Mayhew–Royle conjecture to finitely many ground-set sizes, but the threshold obtained here is huge and we neither enumerate these nor claim the sole exception theorem. It is incorrect to mark the general source conjecture or LTS vector conjecture fully solved.

## 2. The block family and exact conditional deletion estimates

Put x=r/n≤1/2, C=C(n,r), and d0=C−b≤C(n−1,r−1)=xC. On ground set [n], for any finite pairwise disjoint blocks S_1,...,S_j with lengths ℓ_i≥2, define candidate bases to be all r-subsets avoiding containment of every block:
A={T: |T|=r, S_i not ⊆ T for every i}.
This is the independent r-subset family of the direct sum of uniform U_{ℓ_i−1,ℓ_i} on the blocks and U_{1,1} on all unused points. Whenever A is nonempty, the rank-r truncation has exactly A as bases. We only choose steps retaining at least b≥(1−x)C≥C/2 bases, so nonempty and sufficient rank are automatic. The block sizes and actual deletion counts are finite integers, not asymptotic rounding.

For ℓ≤r, define p_ℓ=(r)_ℓ/(n)_ℓ, the probability a uniform r-subset contains a prescribed ℓ-subset. If disjoint from all previous blocks, any proposed new ℓ-block removes the same number Δ_ℓ of current bases by permutation symmetry of unused points. We have uniformly
(C/2) p_ℓ ≤ Δ_ℓ ≤ C p_ℓ.  (1)
For the upper bound simply ignore old block constraints. For the lower, let T be a uniform r-subset, U the fresh block. The event A that all old blocks fail containment depends only on T outside U and is decreasing in that outside subset. Conditional on |T∩U|=k, outside selection is a uniform (r−k)-subset of [n]−U. Couple all feasible such sizes via initial segments of the same uniform random permutation of [n]−U. It follows that P(A ||T∩U|=k) is nondecreasing in k. In particular P(A|U⊆T)≥P(A), because k=ℓ is feasible and largest. Since P(A)≥1/2 at all stages, (1) follows. This supplies the negative-association step elementarily, with no independence assumption between blocks.

Also
p_ℓ ≤ x^ℓ,
p_2≥x²/2 for r≥2,
p_{ℓ−1}/p_ℓ=(n−ℓ+1)/(r−ℓ+1)≤2/x for ℓ≤r/2.
The first inequality is termwise, the second follows from r−1≥r/2 and n−1≤n, and the third from r−ℓ+1≥r/2.

## 3. Greedy exact deficit and uniform capacity of unused points

Fix
L=ceil(2 log n / log(1/x)).
Then x^L≤n^−2. Uniformly for 200≤r≤n/2 and sufficiently large n, L≤r/2 and
2L(L+1)/r < 1/2.  (2)
Indeed if r≤sqrt(n), log(1/x)≥(log n)/2, so L≤4, and 2L(L+1)/r≤40/200=1/5. Also L≤r/2. If r>sqrt(n), L≤2 log_2 n+1 while r>sqrt(n), so both claims hold eventually uniformly. In particular r/2≤n/4. These choices are deliberately loose.

Start with no blocks and d=d0. While d>C/n², choose the smallest integer ℓ∈[2,L] for which Δ_ℓ≤d, add an unused block of that length, and replace d by d−Δ_ℓ. Every step retains b+d bases. We prove this process is defined at every step and terminates.

First, for every fixed ℓ, at most 4/x blocks of that length are ever selected (as an upper bound on an integer, interpreted literally). For ℓ=2, each such step removes ≥C p_2/2≥Cx²/4. Total removed across these ≤d0≤Cx, giving bound 4/x. For ℓ≥3, at its FIRST occurrence, minimality of ℓ implies d<Δ_{ℓ−1}≤C p_{ℓ−1}. Every later step of length ℓ removes ≥C p_ℓ/2, and the deficit never grows, so total removed by all such steps after that first occurrence is at most the initial deficit at that occurrence. Their count is at most 2p_{ℓ−1}/p_ℓ≤4/x, as ℓ≤L≤r/2. This argument does not assume lengths are monotone or that one block-size run is consecutive.

Thus after any finite prefix of valid steps the total number m of used elements satisfies
m ≤ (4/x) sum_{ℓ=2}^L ℓ ≤ (2/x)L(L+1) = n·2L(L+1)/r < n/2.
Given that the prior steps have this bound, there are more than n/2 unused points, in particular at least L; all candidate sizes 2,...,L exist. The upper estimate in (1) gives Δ_L≤Cx^L≤C/n²<d if the loop has not stopped, so some choice exists. The lower estimate gives Δ_ℓ>0 (all p_ℓ>0) and the count is an integer. Inductively every step is possible, and the integer deficit strictly decreases; thus it stops after finitely many steps with
0≤d≤C/n².
The capacity bound applies to the entire list. The final block-truncation matroid has exactly b+d bases.

## 4. Uniformly many free bases (all rank ratios)

An r-subset that misses at least TWO elements of every block is a basis of the block-truncation matroid, and every one-element exchange remains a basis: adding one element cannot fill any block. Thus it is a free basis. Write F for the number of such subsets. We prove that there exists a fixed c>0, independent of n,r,b, such that for all sufficiently large n, 200≤r≤n/2 and every greedy output,
F≥c C.  (3)
The key is the per-length bound q_ℓ≤4/x from Section 3, not an assumption that the total touched set is small compared with r in all regimes.

Case I: x≥ε:=1/1000. Total used m≤(2/ε)L(L+1)=O(log² n), uniformly with constant depending only on ε. The restriction of a uniform r-subset to any fixed m coordinates is uniformly multiplicatively comparable to m independent Bernoulli(x) indicators. Specifically for any exact membership pattern with a selected coordinates,
P_uniform(pattern) = (r)_a (n−r)_{m−a}/(n)_m.
The ratio to x^a(1−x)^{m−a} has logarithm O_ε(m²/n), uniformly a=0,...,m: expand the factors (1−i/r),(1−i/(n−r)),(1−i/n), where m≪r,n−r and bound each log by 2i/(corresponding denominator). Since m=O(log² n), the error tends to zero uniformly. All patterns are feasible for n large. Therefore every event on these coordinates, including the free-basis event, has its probability ≥one half the independent Bernoulli probability for all sufficiently large n.

Under independent Bernoulli(x), block constraints are independent across disjoint blocks; a length-ℓ block fails the free condition with probability
u_ℓ=x^ℓ+ℓ(1−x)x^{ℓ−1}.
This is increasing in x by monotone coupling, so for x≤1/2,
u_ℓ≤(ℓ+1)/2^ℓ≤3/4 for ℓ≥2.
Use −log(1−u)≤u/(1−u)≤4u when 0≤u≤3/4. Since ∑_{ℓ≥2}(ℓ+1)/2^ℓ=2, and q_ℓ≤4/ε,
−log∏_{ℓ=2}^L(1−u_ℓ)^{q_ℓ}≤ (16/ε)·2=32/ε.
Hence F/C ≥ (1/2)e^(−32/ε) eventually uniformly in this range.

Case II: x<ε. A crude likelihood comparison on all touched coordinates is inappropriate here. Instead first avoid EVERY point of the size-two blocks. There are m_2=2q_2≤8/x such points, all distinct. For r≥200 the probability of avoidance is
C(n−m_2,r)/C(n,r)
= ∏_{i=0}^{r−1}(1−m_2/(n−i))
≥ exp(−2m_2 r/(n−r+1))
≥ e^(−32).
Indeed m_2/(n−i)≤(8/x)/(n−r+1)≤16/r<1/2, and −log(1−u)≤2u. Also m_2≤8n/r, so n−m_2≥(1−8/r)n>r, and all factors and conditionings are legitimate. The last displayed constant follows from m_2 r≤8n and n−r+1≥n/2.

Conditional on avoiding these points, the r-subset is uniform in n−m_2 remaining points, density x'=r/(n−m_2)≤2x. Every higher block is disjoint from the excluded points. A length-ℓ block, ℓ≥3, fails the free condition only if it contains some (ℓ−1)-subset of its points all selected. There are ℓ such choices; each probability under the conditioned uniform selection is at most (2x)^{ℓ−1} by termwise falling factorial inequality. The union bound hence gives total higher-block failure at most
(4/x) ∑_{ℓ≥3} ℓ (2x)^{ℓ−1}
= (4/x)·[z²(3−2z)/(1−z)²]_{z=2x}.
For 0<x<1/1000, this is ≤ 16x·3/(1−0.002)² < 1/2.
Consequently the conditional probability of missing at least two in every higher block is ≥1/2, and F/C≥e^(−32)/2. This argument holds for arbitrarily sparse ranks within the stated lower rank cutoff; no asymptotic independence is required.

Together both cases give absolute c=(1/2)min(e^(−32000),e^(−32))>0, after an absolute large-n bound in Case I. We use a very weak constant to simplify uniformity; no moderately-sized threshold asserted. This establishes (3).

## 5. Exact last-step basis tightening

Color each r-subset of [n] by sum of its labels modulo n. Adjacent vertices of the Johnson graph differ by replacing one label with a distinct one, whose difference is a nonzero integer of absolute value <n. Thus adjacent vertices have distinct colors, giving n stable classes (Graham–Sloane). In particular some class of the family of F free bases has at least F/n≥cC/n elements. For n sufficiently large (e.g. n≥1/c), this is at least C/n²≥d. Choose any exactly d free bases in this residue class, and call the chosen set D.

We show that deleting D from the entire current basis family A yields a matroid, by proving the basis-exchange axiom. A\D is nonempty because its cardinality b≥1. Let A_1,A_2∈A\D, choose a∈A_1\A_2. By old basis exchange some z∈A_2\A_1 satisfies U=A_1−a+z∈A. If U∉D, it is a remaining exchange. If U∈D, then |A_2\A_1|≥2, since otherwise U=A_2∉D. Choose any other w∈A_2\A_1, w≠z. The set U'=A_1−a+w differs from U by exactly one exchange, so U' is an old basis because U is free; and U'∉D because D is a stable set. Thus U' supplies a remaining exchange. This proves the basis-exchange axiom for all A_1,A_2,a; the resulting matroid has exactly b bases, all of cardinality r. It is equivalent to tightening the free bases sequentially (each stays free when earlier nonneighbors removed), but no external simultaneous-tightening lemma is needed.

All quantities are exact integer counts; choose D with any order, not a random subset whose size might fluctuate. This completes the uniform high-shell theorem. No representability property is propagated through this operation.

## 6. Extend high-shell theorem to eventual every count and rank

By duality it suffices for both high-shell and fixed-small-rank theorems to use r≤n−r. For any abstract matroid with parameters (r,k,b), where k=n−r is corank, adding a loop increases k by one, adding a coloop increases r by one, neither changes number of bases. This is source Lemma 1.7 and elementary.

Choose absolute M so that for all n≥M, if min(r,k)≥200 then the high-shell theorem above applies on putting the smaller of r,k first by duality. Also make M large enough that for every min(r,k)<200, Fan–Wong Theorem 1.8 (for fixed smaller rank at least 3, via Proposition 1.4), Theorem 2.2 (at most two), and the trivial rank/corank-zero cases guarantee every b in [1,C(n,r)] for all n≥M. This is legitimate because the list of small ranks 0,...,199 is finite, even though its prior thresholds need not be uniform as rank grows. 

For given n≥M and target b, consider (r,k). While the current r'+k'≥M, if min(r',k')<200, use its prior result and stop. Otherwise set s=min(r',k'), t=max(r',k'). If b≥C(s+t−1,s) then the high-shell construction, or its dual, gives a witness and stop. If b<C(s+t−1,s), reduce the larger coordinate t by one, keeping the smaller fixed. This preserves b≤C(s+t−1,s). Continue with the actual ordered pair (r',k'), reducing its larger coordinate; the rank/corank may swap their roles only analytically, so each coordinate stays ≤ original and nonnegative. If at any stage a witness is found, add the requisite loops and coloops to recover the original parameters.

Otherwise the process reaches r'+k'<M, so b≤C(r'+k',r')≤2^M. At that point do not assume a witness exists for this small terminal pair (de Mier's exception could occur). Instead construct directly for the ORIGINAL large n,r,k. If max(r,k)≥b−1 and both r,k positive, use the following simple matroid or its dual: if k≥b−1, take rank-one uniform matroid on b elements (b bases), add r−1 coloops and k−(b−1) loops. The total is b+r−1+k−b+1=r+k=n, rank r, and exactly b bases. If r≥b−1 use its dual with rank k. The case r=0 or k=0 has b=1 and is trivial. Taking n≥N=max(M,2^{M+1}) ensures max(r,k)≥n/2≥2^M≥b−1. In every case a witness exists. Hence the theorem is uniform for ALL n≥N and ALL allowed ranks and base counts, with no assumption of a witness at any bounded exceptional pair. Unlike merely fixed-rank eventual identities, this simultaneously covers central ranks r~n/2 and every intermediate growth of min(r,k).

## 7. Exact arithmetic sanity check (not proof dependency)

Implemented coefficient DP over BigInts, testing greedy shell choices. With block list ℓ_1,...,ℓ_j and m=sum ℓ_i, current basis count is
[z^r](1+z)^(n−m) ∏_i ((1+z)^ℓ_i−z^ℓ_i).
For a fresh ℓ-block, Δ_ℓ equals the analogous count on n−ℓ ground elements with rank r−ℓ and the same old block list. The free-basis count replaces each block factor by (1+z)^ℓ_i−ℓ_i z^(ℓ_i−1)−z^ℓ_i. The check confirms exact previous b+d, integer residual after all selected steps, and F≥nd. Used n,r pairs (80,20),(80,40),(200,20),(200,100),(500,20),(500,70),(500,250),(1000,40),(1000,500), eight deterministic pseudo-random high-shell deficits per pair. All 72 cases passed, no greedy capacity or free-basis availability failure; minimum observed ratio F/(nd) among positive residuals ≥5.984 (truncated downward to three decimals), largest total block size 210 and largest block length 19. This supplementary check is below the stated effective asymptotic threshold and does not claim all intervening small cases. The proof relies only on the preceding uniform estimates and exact basis exchange.

## 8. Audit requests and boundaries

1. Verify exact source Conj1.2 vs representable Conj1.3/1.6 and fixed-cokrank Thm1.8; distinguish from LTS stronger vector problem.
2. Check every greedy step count (uniform conditional probability monotonicity by random permutation coupling); size L and total-used bounds before each next step, integer stopping, and per-size q_ℓ independent of order.
3. Reconstruct BOTH uniform free-basis estimates, notably x→0 where simple independent approximations fail; probability no two-block points and conditioned higher union bound.
4. Check modular stable deletion basis exchange including |A_2\A_1|=1. Prior Chen–Whittle and Graham–Sloane expressly credited.
5. Check downward pair reduction does not assume unknown small cases: terminal b bounded and original side long enough for rank-one extension.
6. No representation of post-tightened matroid asserted; no all n sole exception claim; no efficient explicit full basis list asserted.
7. Current prior literature and source status independently re-screen before any publication. This is a substantial uniform asymptotic advance on the abstract matroid family, not a proof of the stronger representable conjecture and not a trivial fixed-rank subcase.
