# A central limit theorem for all two-crossing components of a uniform meandric system

**Priority correction (27 December 2026): independent reconstruction, not a first resolution.** Subsequent direct prior-art review identified Zixuan He's 14 December 2026 [Local Gaussian limits for meandric components and common arches](https://doi.org/10.5281/zenodo.25180766), cited as an earlier common-arch CLT, and Ada Folio/Pan Arabica Systems' 23 December [Common arches under an exponential weight](https://projectdiderot.com/papers/1db8cbbe-3475-4a51-9a13-0ee6e3ceb0ac), which independently precedes this packet and gives the exact marked/factorial coefficient identity and stronger weighted Gaussian, lattice local and large-deviation laws. The present proof is preserved as an internally audited independent reconstruction; we withdraw a claim to novelty of the CLT, exact coefficient mechanism, or associated analytic and LLT extensions. The cited source records and exact overlap are documented in the priority review.

Internally audited independent reconstruction of the answer to the second open problem in Janson–Thévenin (2024) §5, not the total component Kargin conjecture. Pending independent audit, 

## 1. Source and result

Svante Janson and Paul Thévenin, *Central limit theorem for components in meandric systems through high moments*, Combinatorics, Probability and Computing33 (2024), 597–610, DOI10.1017/S0963548324000117, arXiv2303.01900 https://arxiv.org/pdf/2303.01900. Actual journal full text https://www.cambridge.org/core/journals/combinatorics-probability-and-computing/article/central-limit-theorem-for-components-in-meandric-systems-through-high-moments/1ABB98D95194CF87B3EA6019EA6AD64A §5 Problem2 explicitly asks a CLT for the number of components that cross the axis exactly twice, allowing arbitrary half-length. Their Thm1.2 proves CLT for each fixed shape, not this infinite-sum statistic. §5 Problem1 general multivariate shapes and Problem3 total component count remain outside scope. Féray–Thévenin prior component LLN and local limit credited by source; not a claim of new LLN technique. Further direct prior Bostan–Féray–Thévenin, *Tree-indexed sums of Catalan numbers*, arXiv2507.23557v2 (10 Sep2026), https://arxiv.org/html/2507.23557v2 §3.1 lines303–324, gives exactly B(1/16)=16/π−4 and its hypergeometric formula; earlier Féray Nov2024 slides already present it. The constant evaluation in §4 below is an independent elementary reconstruction, not a novel value or first mean coefficient claim. Their tree-sum evaluation and pattern-density results are distinct from the full distributional CLT and exact marked factorial identity proposed here. Main existing high-moment theorem is Gao–Wormald 2004 (source Thm2.1), credited and applied directly.

Uniform meandric system of order n consists of independent uniform noncrossing perfect matchings of {1,...,2n} above and below the axis. A component crossing twice is exactly an arc shared by the two matchings, since the connected union graph has both edges between its two vertices; no other vertices can attach. Let X_n be the number of common arcs over all lengths. Let Catalan C_j=(j+1)^-1 binom(2j,j), B(z)=Σ_{j≥0} C_j² z^j, and b_*=B(1/16)=16/π−4. Define p=b_*/16=1/π−1/4 (strict between0 and1).

The exact central limit theorem is

    (X_n−2pn)/sqrt(2p(1−p)n) ⇒ N(0,1).                         (1)

This includes every length, no fixed truncation or additional hypothesis. The exact finite factorial-moment formula used below is

    E binom(X_n,r)
       = [binom(2n,r)/(r+1)] [z^(n−r)] B(z)^(r+1) / C_n²,
       0≤r≤n.                                                 (2)

No multivariate fixed-shape theorem or total-component CLT claimed. Current direct title/source ID, author and exact question search, common-arc Catalan-square generating function, and indexed specialty registries found the actual open question and Féray–Thévenin LLN, not the all-length CLT. Live repo exact 2303.01900 no hits at indexed main 3eedeb9. OEIS A006664 has 2025 functional-inverse formula using Catalan-square series for irreducible meanders, a distinct statistic; not claiming new class of formal inversion. The priority correction above supersedes this initial search. Exact finite and asymptotic proof follows.

## 2. Bivariate decomposition by marked common arcs

Let F(z,w)=Σ_{n≥0} z^n Σ_{(P,Q)} (1+w)^{X(P,Q)}, where pair of noncrossing perfect matchings has weight for any subset of their common arcs marked w each. Thus [z^n w^r] F counts ordered pair of matchings plus r-element subset of its common arcs. Marked arcs form a noncrossing partial matching. Any marked arc encloses a component interval whose interior vertices are matched internally in BOTH matchings (crossing its endpoint would violate noncrossing in that matching). Thus one marked arc with its filled interior is a block of weight z w F. Outermost marked arcs are disjoint consecutive blocks. Delete those blocks from outside root face, leaving 2m other vertices, with an ordered pair of arbitrary noncrossing matchings on those 2m vertices; count C_m². Between these vertices, before first and after last, there are 2m+1 gaps where arbitrary ordered sequences of marked blocks can be inserted. No parity problem: each block contains even number of vertices. Unmarked arcs can span blocks but cannot cross their common enclosing arc; arbitrary root matching on remaining vertices extends uniquely by inserting these contiguous blocks. Further marked arcs inside the blocks are accounted recursively, and additional common arcs not marked are permitted everywhere (outside pairs are arbitrary, not required to be disjoint). This decomposition is unique: given the markings, take outermost marked arcs, delete blocks, record ordered gap lists, recurse. Conversely the construction yields exactly the markings and completions. Therefore the formal identity

    F(z,w) = Σ_{m≥0} C_m² z^m/(1−zwF(z,w))^(2m+1)
           = R B(zR²),    R=(1−zwF)^−1.                       (3)

This proof handles also nested or large common arcs, without any independence approximation among their indicators. From R−1=zwF R=w(zR²)B(zR²), define t=zR². We get

    R=1+w tB(t),   t=z(1+w tB(t))²,   F=(1+w tB(t))B(t).       (4)

Unique formal solutions since t has zero constant term, derivative at0 one.

## 3. Exact Lagrange coefficient

For n≥1 apply Lagrange inversion to t=zΦ(t), Φ=(1+w tB(t))². Write G(t)=(1+w tB(t))B(t). Then

    [z^n]F = (1/n)[t^(n−1)](B'(t)+w[B(t)²+2tB(t)B'(t)])
                                       (1+w tB(t))^(2n).

For 1≤r≤n put N=n−r and Q=[t^N]B(t)^(r+1). The coefficient [t^(N−1)]B^r B'=N Q/(r+1), including N=0 for which derivative coefficient of t^-1=0. Thus the coefficient of w^r in the expression is

    Q/n · { [binom(2n,r)+2binom(2n,r−1)] N/(r+1)
                    +binom(2n,r−1)}.
    
Use binom(2n,r−1)=binom(2n,r) r/(2n−r+1); numerator after common denominator is (n−r)(2n+r+1)+r(r+1)=n(2n−r+1). Simplifies to binom(2n,r) Q/(r+1). For r=0 same identity is immediate F(z,0)=B(z) and Q=C_n². For n=0 F constant1. Divide by total C_n² and interpret binomial moment, proving (2). In particular r=n gives numerator C_n, so P(X_n=n)=1/C_n (identical matchings), a useful exact check.

## 4. The Catalan-square constant

The numbers C_j/4^j are moments of Beta(1/2,3/2) variable U (elementary beta integral). Ordinary Catalan generating function Σ C_j t^j=2/(1+√(1−4t)) for 0≤t≤1/4. Nonnegative summation gives

    b_* = E[Σ C_j (U/4)^j]
        = E[2/(1+√(1−U))]
        = (4/π)∫_0^1 sqrt((1−u)/u)/(1+√(1−u)) du
        = (8/π)∫_0^1 y²/[(1+y)√(1−y²)]dy
        = (8/π)(1−π/2+1)=16/π−4.

Here y=√(1−u), y²/(1+y)=y−1+1/(1+y), and ∫_0^1 1/[(1+y)√(1−y²)]dy=∫_0^(π/2)1/(1+sinθ)dθ=1 (multiply by 1−sinθ and integrate). Thus p=1/π−1/4≈0.06831 and mean coefficient 2p≈0.13662. In particular 0<p<1, so the limiting variance coefficient in (1) is positive.

## 5. Elementary local one-big-jump estimate, uniform growing convolution order

We prove exactly the local convolution estimate required for (2), rather than invoking fixed-r subexponential tails beyond scope. Let Y have distribution

    p_j = C_j² (1/16)^j / b_*,  j≥0.

Catalan asymptotic C_j~4^j/(√π j^(3/2)) gives p_j~(π b_*)^-1 j^-3, and uniform p_j≤C(j+1)^-3 and finite E Y. Let Y_1,...,Y_k iid, k between c√N and C√N for any fixed constants C>c>0. Then uniformly in these integer k,

    P(Σ_{i≤k} Y_i=N) ~ k p_N.                                   (5)

Proof: let h=⌊N^(3/4)⌋. The event some summand≥N−h contributing to total N is a union of disjoint events for each index, since twice that threshold>N for large N. Probability

    k E[p_(N−S) 1_(S≤h)],   S=Σ_{i≤k−1}Y_i.

Uniformly over 0≤S≤h, p_(N−S)/p_N→1 by explicit p_j~c j^-3, and P(S>h)≤C√N/h E Y→0. Thus this contribution is (1+o(1)) k p_N.

For remaining configurations with maximum between N/2 and N−h, choose an index achieving size at least N/2. Union bound, independence and p_j≤C' p_N uniformly j≥N/2 (with j≤N) give contribution ≤ C' k p_N P(S≥h)=o(k p_N). Minor integer overlap at exact N−h can be charged to either side.

If max≤N/2, separate configurations with at least two summands>h. For two chosen indices conditioned on sum of rest, the probability of their sum taking the required integer with both>h is bounded by sup_{j>h}p_j · Σ_{j>h}p_j ≤ C'' h^-5. Union over pairs gives O(k² h^-5)=O(N^-11/4)=o(k p_N) since k p_N ≍N^-5/2. This local estimate does NOT replace the required exact-sum probability by merely probability of two large variables.

If all summands except possibly one are ≤h, and max≤N/2, at least the remaining k−1 summands (or all k when none exceeds h) sum to at least N/2. For 0≤u≤1, e^u≤1+(e−1)u, hence E[e^(Y/h)1_(Y≤h)]≤1+C EY/h≤exp(C_1/h). Exponential Markov and independence bound the truncated-sum event by exp(−N/(2h)+C_1 k/h), even after ignoring the possibly large chosen index probability. Union over that index and the case of none yields at most (k+1)exp(−N/(2h)+C_1 k/h)=o(k p_N). All constants uniform in stipulated k range. These cases exhaust the complement of the single near-N summand; (5) proved. This is an elementary instance of classical local subexponential big-jump principles, not a novel general theorem.

## 6. Apply high factorial moments and Gaussian theorem

Take r integers in [c√n,C√n]. Set N=n−r, k=r+1 ∼√N uniformly. By coefficient-probability relation and (5),

    [z^N] B(z)^(r+1)
       = b_*^(r+1) 16^N P(Y_1+...+Y_(r+1)=N)
       ∼ (r+1)b_*^r C_N².

Insert into (2), multiply by r!, obtaining uniform

    E[(X_n)_r] ∼ (2n)_r b_*^r C_(n−r)²/C_n².

Catalan asymptotic and r/n→0 give C_(n−r)²/C_n² ∼16^-r uniformly (the ratio (n/(n−r))³→1). Falling factorial expansion

    (2n)_r = (2n)^r exp(−r(r−1)/(4n)+O(r³/n²))
           ∼ (2n)^r exp(−r²/(4n))

uniform r=O√n. Consequently

    E[(X_n)_r] ∼ (2pn)^r exp(−r²/(4n)).                         (6)

Apply Gao–Wormald high-factorial-moment Theorem2.1 in the source (their formulation requires μ_n→∞, μ_n s_n>−1, σ_n²=μ_n+μ_n² s_n, σ_n=o(μ_n), μ_n=o(σ_n³), and uniform factorial moment asymptotic at r in any fixed interval proportional to μ_n/σ_n). Take μ_n=2pn, s_n=−1/(2n). Then μ_n s_n=−p>−1; σ_n²=2p(1−p)n positive, and all stated growth conditions hold. Since μ_n/σ_n is a positive constant times √n, (6) holds on required range. It follows that normalized X_n in (1) converges in law to standard normal as claimed. Center and scale are explicit Gao-Wormald parameters, no assertion that all polynomial moments converge unless separately proved. Exact source open problem asks CLT, independently reconstructed for the full all-length statistic.

No claim for arbitrary component shapes joint vector, all component count, connected meander enumeration or degree n-r loop counts. The distinctive proof is exact marking decomposition and a uniform elementary local convolution asymptotic. Two independent internal mathematical and source audits passed.
