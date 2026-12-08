# A245212 v2=36, p53: all fourteen ordinary-positive arithmetic envelopes

Scope: n=2^36·53^b q^c r^d with prime 53<q<r and positive b,c,d, for the fourteen ordinary-positive q from the smallest-prime-53 support partition. This note gives exhaustive, disjoint **bounds**, not a terminal exclusion. No candidate last base, congruence or terminal equation is evaluated in the preflight source.

Set A=37, t=2^37, G=36t+1, J=t−1. For each q choose positive caps (b0,c0) with G h_53(b0) h_q(c0)>At. Since h_v increases and h_r>1, every solution has b<b0 or c<c0. Own it in exactly one of the two disjoint orientations b<b0, or b≥b0 and c<c0. The exact checker exhausts positive cap pairs in increasing sum, then chooses the most balanced at minimum sum and smaller b on a tie. It tests the first doubled E₀ as a separate class assertion. This minimality concerns only the H-product criterion, not every possible mathematical cap proof. For all reachable frozen exponents e, the least prime r_min>q satisfies e+1<r_min and A,u,v<r_min; so r∤At(e+1)u^e for the first prefix. No exceptional fixed-last-prime loop from (59,97) is needed.

For a frozen first factor, H=G H(u^e), S=J σ(u^e), W=AtU(u^e), γ=H v/(v−1), M=H+S. There is no mixed pole γ=W. As in the older ordinary-positive proof, compute the valuation-product lower bound F₂ on (f+1)(d+1) with the relaxed 2-adic sieve. In every negative prefix verify Sv≤2γ: using h_v=L_v(1−s_v/v), h_r<L_r and s_r<L_r/2, this gives W<γL_r at a solution, hence r≤1+floor(γ/(W−γ)). There is no late negative branch. The uniform mutual divisibility and minimum exponent inequalities from the p71/q73 proof apply because r∤W as just verified. Using upper r=R gives K=3+ℓ(2M(v+R+1))+ℓ(R); take the least k≥1 with v^k>MR²[(K+1)(k+1)+2R+1]. The general bounds are f≤ceil(log_v(2M(v+k+1)R^{k−1})), with d+1≤k+ceil(log_v(2M(R+k+1))) when f<k, and d+1≤k otherwise.

For every positive prefix the source verifies the necessary H>S(v−1) hypothesis of the signed positive-tail cut. Initially f≤F=floor(γ/[(v−1)(γ−W)])−1 and d≤f+1+ceil(log_v(2M(f+1))). The signed tail proof then applies with C₊=F+1, D₊=F+2+ceil(log_v(2M(F+1))), E₊=D₊H+S(v−1), N₊=(D₊−1)Hv(v−1)C₊+Sv(v−1), R₊=2(N₊+1)+1, Z*=8(Hv²C₊+Sv(v−1)R₊). The necessary v^f≤max(2E₊,8E₊R₊²,8E₊Z*) is applied by a logarithmic comparison without forming v^F.

Finally, for each bounded f set P=H H(v^f), Q=S σ(v^f), W'=W U(v^f), η=W'−P, g(D)=Dη−Q, N(D)=(D−1)P+Q. At a solution η>0 and N/r≤g<N/(r−1), so there is at most one possible r=ceil(N/g). The preflight does not form it. Intersect the tentative integer D interval by exact affine signed rounding with g>0, N>(r_min−1)g and, when available, N≤Rg. The derivative of N/g has constant sign. Its floor base-two logarithms are obtained by a cross-multiplication comparison on the two endpoints. Those floors give 2^L≤r<2^U using L=max(ℓ(r_min)−1, the smaller floor), U=two plus the larger floor, clipped with ℓ(R) if applicable. The integer Z=(r−1)Q−P cannot vanish at a solution, even if r divides W' after both fixed exponents: if Z=0, its local equation forces W'=rQ; r must divide e+1 or f+1, yielding H(x^j)/σ(x^j)>j≥r−1 on that factor, hence P/Q>r−1, a contradiction. Thus r^d|Z supplies d L < max(ℓ(P), U+ℓ(Q)). Iterate the upper endpoint shrink (at most four passes here). This proves the final candidate-free owner windows and their bit guards.

| q | E₀ | (b₀,c₀) | Prefixes | Columns | Slots |
|---:|---:|:---|---:|---:|---:|
| 59 | 4 | (3,4) | 5 | 75 | 1,056 |
| 61 | 4 | (3,4) | 5 | 83 | 1,065 |
| 67 | 8 | (4,5) | 7 | 111 | 1,477 |
| 71 | 8 | (5,5) | 8 | 121 | 1,468 |
| 73 | 8 | (5,6) | 9 | 135 | 1,689 |
| 79 | 8 | (6,7) | 11 | 197 | 2,722 |
| 83 | 8 | (7,8) | 13 | 254 | 3,547 |
| 89 | 16 | (10,9) | 17 | 358 | 5,701 |
| 97 | 16 | (15,12) | 25 | 632 | 11,314 |
| 101 | 32 | (19,15) | 32 | 902 | 18,051 |
| 103 | 32 | (21,18) | 37 | 1,055 | 23,344 |
| 107 | 32 | (29,23) | 50 | 1,724 | 44,875 |
| 109 | 32 | (35,27) | 60 | 2,283 | 66,695 |
| 113 | 64 | (55,45) | 98 | 5,018 | 205,398 |
| **Total** | | | **377** | **12,948** | **388,402** |

Maximum prospective f=138, d=90, r bit length=34, power bit length=1,500, coefficient bit length=1,191 at final retained windows. Negative numeric cap is at most 232,669; the largest symbolic raw positive f cap is 4,989 and is not materialized as an exponent. Maximum actual preflight exponent is 193. The smallest suggested ordinary exact pilot is q=67, u=67, e=4, zero-based q67 owner index 110, one column with v=53, f=4, D∈[6,8]; the exact owner row is 67,4,53,4,6,8,17,119. Its owner row SHA-256 is 2bac7ffbb4758a7ef2f7b08b07657a67d3bde65a925a9e3025f3a2b707543942. This source again performs no exact terminal check.

    timeout -k 1 45 node --max-old-space-size=64 ordinary-preflight.js all
    timeout -k 1 45 node --max-old-space-size=64 ordinary-preflight.js 67 rows
    timeout -k 1 45 node --max-old-space-size=64 ordinary-preflight.js 67 columns 110 111

Optional exact q selector is restricted to the fourteen ordinary primes. Each requested column fragment emits at most 500 rows and checks that q's full pinned arithmetic digest before emission. All-source canonical output SHA c82096c96663fcddebf14dbdedae165bf0d3f3ac1720e9f4337f60866e4c76fb. Source SHA 87a7ff25bb25823aa279b2e3953c827153ab4230ec82df75bac26dbb270fb97e. Full observed preflight 0.164 s and 54,524 KiB; all guards as in the fixed proof.
