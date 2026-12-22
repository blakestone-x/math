# Elementary exact finite P4 random-completion inequality (q≥1/6)
Primary Zhao–Wang–Zhou arXiv:2612.25514v1 Conjecture 6.1 explicitly identifies P4 as first nondominating open case. Targeted literature search Dec22 found the primary paper and no matching external resolution; check our prior repository before attributing novelty. Combined with prior universal finite high-fill q≤1/(2m) theorem batch1533, this proves full P4 at all p. This proof uses only elementary degree ANOVA, sign split, and rational polynomial Bernstein positivity.

Let W graphon, d=W1, ρ=E d, f=d−ρ, V=E f². Hoeffding elementary orthogonality: W−ρ=f(x)+f(y)+Z(x,y), Z row-zero, so 2V≤∫(W−ρ)²≤ρ(1−ρ). Also ∫f(x)W(x,y)f(y)≥−2(E f_+)(E f_−)=−(E|f|)²/2≥−V/2, using W∈[0,1], centered f. Hence t(P4,W)=∫W d_x d_y≥ρ³+(2ρ−1/2)V. Expand t(P4,p+qW) via subsets of 3 path edges (two adjacent pairs, one disjoint pair). Exact gain
 Ψ=p³+3p² qρ+p q²(3ρ²+2V)−(1−q³)t(P4,W)
 ≤(p+qρ)³−ρ³+[2pq²−(1−q³)(2ρ−1/2)]V.
If bracket negative, scalar maximum Λ_3 attained only when V=0 and ρ=rho_3. If bracket ≥0, substitute V≤ρ(1−ρ)/2 and divide by p. With C=1+q+q², cubic cancels, giving
 Ψ/p≤p²+Aρ−Bρ²≤p²+A²/(4B),
 A=(1+13q−7q²)/4, B=(5+5q−3q²)/4>0.
Let x=√q≥1/√6>2/5. Scalar Λ_3/p=(1+x)²/(1+x+x²)². Difference from upper bound after multiplying positive 16(5+5x²−3x⁴)(1+x+x²)² equals polynomial
 P(x)=−1−2x−29x²+106x³+86x⁴−42x⁵−69x⁶−42x⁷−10x⁸+10x⁹+3x¹⁰−2x¹¹−x¹².
Exact Bernstein certificate: write Q(t)=5^12 P((2+3t)/5), t∈[0,1], degree12. Its monomial coefficients are
 [429776599,5391999102,10357732719,2556041670,−8274746970,−6637789458,−1990608129,−125520678,56621430,−23816430,−24151041,−6022998,−531441].
Bernstein degree12 coefficients are b_k=Σ_{j≤k} Q_j binom(k,j)/binom(12,j). Multiplied by 12!, they are respectively
 [205863678563558400,421095028318272000,711498659054400000,1082639789179200000,1532076329952000000,2045344350420000000,2590911611100000000,3114023251500000000,3529418508000000000,3712900275000000000,3491515125000000000,2631234375000000000,818606250000000000].
All strictly positive. Thus P>0 throughout [2/5,1], and the bracket-nonnegative case is STRICTLY below optimum. Hence equality requires bracket<0, V=0 and scalar optimal ρ, exactly regular graphons. Covers q≥1/6 including p→0 (at q=1 polynomial continuation; p>0 original).
For q≤1/6 invoke prior all-tree finite high-fill theorem q≤1/(2m) with m=3. No new proof of that endpoint here.
Counterexample search: 2/3-block random hillclimb over unlabeled trees through 13 edges, 4000 runs each, 500 coordinate mutations each, varied q; no gain ratio >1+1e−8 observed. Numerical search not proof, no significance beyond exploratory negative evidence.
## Self-contained high-fill q≤1/6 (replaces prior endpoint reference)
No earlier exact high-fill receipt located; the following reconstructs endpoint specifically for P4. For ρ>0 define edge probability measure with density W(x,y)/ρ; both endpoint marginals have density d/ρ. Jensen log (zero-degree vertices carry zero endpoint measure) yields
 A=t(P4,W)=ρ E_edge[d(x)d(y)]≥ρ exp((2/ρ) E[d log d]).
Since x log x is 1-strongly convex on [0,1], E[d log d]≥ρ logρ+V/2. Thus A≥ρ³ exp(V/ρ)≥ρ³+ρ²V. (ρ=0 is zero graphon, strictly suboptimal for 0<q<1.) The exact gain expansion from above now gives Ψ≤h(ρ)+[2pq²−(1−q³)ρ²]V, h(r)=(p+qr)^3−r^3. If bracket<0, strict unless V=0 and scalar optimal density. If bracket≥0, ρ≤a=q sqrt(2/(1+q+q²)). Extra gain ≤2p q² V≤p q² ρ≤p q² a≤sqrt(2)p q³<(1/10) p q^{3/2} for q≤1/6 (1/(6sqrt3)<1/10). Scalar maximizer R=p sqrt(q)/(1−q^{3/2})≥(5/6)sqrt(q), while a≤sqrt(2/7)sqrt(q)<(11/20)sqrt(q) since q/(1+q)≤1/7. Hence R−a> (7/25)sqrt(q), and h is increasing on [0,R]. Exact cubic gap:
 h(R)−h(a)=(1−q³)(R−a)^2[a+2R−3q²/(1+q+q²)].
Bracket ≥(5/3−1/(2sqrt6))sqrt(q)>(7/5)sqrt(q). Thus the gap exceeds p*(7/25)^2*(7/5)q^{3/2}=(343/3125)p q^{3/2}>(1/10)p q^{3/2}, dominating the extra gain. This also makes the zero-bracket case strict. Combining with Bernstein proof for q≥1/6 gives full P4 exact all p, independently of any other theorem. Equality precisely regular at rho_3. No external novelty claim yet; primary literature check and independent audit pending.