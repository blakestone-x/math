# Sharp nilpotency-class obstruction to normalized heat diffusion: class two at every prime, with minimal exponent

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `055f574d741fa3d6c3507ffd7a04888e46eb7977e07b6d84d89acd5911098d4b`. No external review or settled priority.

December 26, 2026. Internally audited companion to the all-prime nilpotent Cayley theorem. Kubo–Namba, “Monotonic normalized heat diffusion for regular bipartite graphs with four eigenvalues,” arXiv:2103.08149, printed p12 final question, asks whether all finite nilpotent Cayley graphs enjoy monotonic normalized heat diffusion (MNHD). Original Regev–Shinkar, “A counterexample to monotonicity of relative mass in random walks,” Electron. Commun. Probab. 21 (2016), DOI 10.1214/16-ECP4392, arXiv:1506.08631, §§2–3, provides binary full lamplighter counterexample; its p-power order and inverse-closed clique lift yield a prior-derived negative answer to the literal question. The frozen all-prime companion extends that construction to every prime using a Hamming base and full cyclic lamps. We credit the entire bridge mechanism, and instead prove a stronger structural threshold by compressing the lamp group to a two-step nilpotent central extension, with minimal possible exponent. Price, “An inequality for the heat kernel on an Abelian Cayley graph,” Electron. Commun. Probab. 22 (2017), Theorem1.1, establishes MNHD for weighted Abelian Cayley graphs; hence nilpotency class two is the smallest possible class of counterexamples. Direct primary Kubo–Namba final paragraph expressly cites Price, and 2020 Nica paper repeats this attribution. Conventional class-two nilpotent/Heisenberg/normalized heat diffusion searches found the original works and unrelated nilpotent random walk/heat kernels, no matching class-two construction. Exact priority remains provisional; no first binary MNHD counterexample claim. The different four-Laplacian-eigenvalue question is not addressed.

## Theorem

For every prime p there is a finite p-group G of nilpotency class exactly two, and an inverse-closed generating set S⊂G\{e}, for which the simple undirected Cayley graph fails MNHD. Moreover G has exponent exactly p if p is odd and exponent exactly 4 if p=2. These are minimal possible exponents of nonabelian p-groups (nontrivial p-group exponent is a positive power of p, and exponent 2 forces commutativity since (gh)^2=e gives gh=(gh)^−1=hg). In particular the smallest nilpotency class in which counterexamples can occur is two, at every prime, by Price's prior abelian theorem.

The weighted precursor group has order p^(2d+1), rather than p^(p^d+d) of the full lamp group on the Hamming d-cube. The final unweighted graph includes an additional elementary abelian factor of order p^m, chosen finite sufficiently large. No numerical optimal group order, degree or fixed finite d is asserted.

## 1. Return bridge on the Hamming base (credited mechanism)

Let B=(F_p)^d. Give each nonzero one-coordinate additive jump rate 1/[d(p−1)]; the total base jump rate is one. Coordinates evolve as independent complete-graph continuous-time chains, each with nonzero eigenvalue p/[(p−1)d]. Thus return probability
\[
 r_d(t)=P(Z_t=0)=f(t/d)^d,\quad
 f(x)=b+c e^{-a x},\quad b=1/p,\ c=1-1/p,\ a=p/(p-1).
\]
Let C_d(t)=E[∫_0^t 1_{Z_s=0}ds | Z_t=0]. Independent increments and conditioning give C_d(t)=∫_0^t r_d(s)r_d(t−s)/r_d(t)ds. At t=√d, log f(x)=−x+O_p(x²), so return probability≤e^(−√d+C_p) for a constant C_p, while no jumps has probability e^(−√d) and occupies origin all √d time. Hence C_d(√d)≥e^(−C_p)√d→∞.

At t=d let h(x)=f(x)f(1−x)/f(1), x∈[0,1]. Since the numerator b²+c²e^−a+bc(e^−ax+e^−a(1−x)) is convex and symmetric, h(0)=h(1)=1 and h(1/2)<1 because f(1)−f(1/2)²=bc(1−e^−a/2)²>0. Put Δ=1−h(1/2)>0. On [0,1/2], convexity gives h(x)≤1−2Δx≤e^−2Δx. Consequently C_d(d)=2d∫_0^(1/2)h(x)^d dx≤1/Δ. Choose finite d≥2 with strict drop between t_1=√d and t_2=d. This is exactly the previously audited generalization of the Regev–Shinkar base argument, not novel here.

## 2. Compress the lamp action to a class-two group

Let F=F_p⊕F_p^d written (a,z), and let the additive B act by
\[
 T_x(a,z)=(a,z+a x),\qquad x\in B.
\]
These are invertible additive maps, T_{x+y}=T_xT_y, so form a group action. Set W=F⋊B, with elements (a,z,x) and product
\[
 (a,z,x)(a',z',x')
   =(a+a',\,z+z'+a'x,\,x+x').
\tag{1}
\]
All coordinates in their finite fields. The identity is (0,0,0), inverse (−a,−z+a x,−x). Associativity also follows by expanding the bilinear cocycle a′x. Thus |W|=p^(2d+1). Projection to (a,x) is a surjective homomorphism with central kernel {(0,z,0)}. The commutator of g=(a,z,x) and g′=(a′,z′,x′), using gg′g^−1g′^−1, is
\[
 [g,g']=(0,a'x-a x',0).
\tag{2}
\]
It can be any nonzero central z by choosing a′=1, x=z, a=0, x′=0. All commutators central, some nontrivial, so the nilpotency class is exactly two. The power formula
\[
 (a,z,x)^k=(ka,\ kz+\tbinom{k}{2}a x,\ kx)
\tag{3}
\]
follows by induction. At odd p, kth power for k=p is identity, because p divides binom(p,2); the nontrivial elements (1,0,0) and (0,0,x) have order p, so exponent exactly p. For p=2, every square is (0,a x,0), central of order dividing two, and with a=1,x nonzero square nonidentity. Hence exponent exactly4.

Let base generators be s_y=(0,0,y), y as in §1, and rare lamp generators ℓ=(1,0,0), ℓ^−1=(−1,0,0) (same generator p2). Base translations conjugate the lamp by
\[
 (0,0,x)\ell(0,0,-x)=(1,x,0).
\tag{4}
\]
These conjugates are distinct for all x∈B. Indeed there is an exact surjective module map from the full lamp group F_p^B to F defined by e_b↦(1,b); shift by x becomes T_x because (1,b+x)=T_x(1,b). This explains compression, but the explicit group law establishes all claims independently. Lamp and base generate W: they contain all (0,0,x); commutators with ℓ give every (0,z,0); powers and products generate first coordinate. The generators are inverse-closed.

Equip each base move with rate 1/[d(p−1)] and total rare lamp rate ε>0, evenly split between ℓ and ℓ^−1 when p odd, single event rate ε when p2. Independent Poisson clocks give a reversible weighted Cayley heat semigroup. Base coordinate evolves exactly as §1, independently of total lamp count. By (1), right multiplying by a lamp adds (±1,±x,0) to first two coordinates at current base x, while base moves change only x. In particular after exactly one lamp event starting from identity, ending at target v=ℓ=(1,0,0) occurs exactly if final base x=0, the event was positive, and its current base location was 0, since a single positive event contributes central vector equal to that location. For odd p a negative event has first coordinate −1≠1, and for p=2 there is no distinction. A single lamp event cannot end at the identity because its first coordinate nonzero. This is all the detection property needed by the first-order Regev–Shinkar mechanism; we need not remember the full lamp occupation configuration or distinguish multiple events.

Write w_ε(t;u,v) for weighted transition probabilities and u=e. Conditioning on the base path and zero/one rare events gives
\[
 \begin{split}
 w_\epsilon(t;u,u)&=e^{-\epsilon t}r_d(t)+E_0,\\
 w_\epsilon(t;u,v)&=q_p\epsilon e^{-\epsilon t}r_d(t)C_d(t)+E_1,\quad
 q_p=\begin{cases}1&p=2\\1/2&p>2.\end{cases}
 \end{split}
\]
The errors are nonnegative and ≤P(Pois(εt)≥2)≤ε²t²/2. Indeed each displayed leading term counts exactly the respective zero or one event contribution; extra possibilities require at least two events. For fixed d, t>0 return r_d(t)>0, so
\[
 w_\epsilon(t;u,v)/w_\epsilon(t;u,u)
       =q_p\epsilon C_d(t)+O_{d,p,t}(\epsilon^2).
\]
At the fixed t_1,t_2 from §1 this ratio strictly drops for sufficiently small positive ε. Choose rational ε in this interval. The weighted graph already lies on class-two minimal-exponent W.

## 3. Unweight without increasing nilpotency class or exponent

Multiply all rates by a positive integer to obtain positive integer rates w_s=w_(s^-1); this only rescales time. Write S_0 for weighted distinct generators. For some sufficiently large m, let E=(F_p)^m of order N=p^m, with N>2max_s w_s+2. Form G=W×E (central elementary abelian extension). Its class is exactly two because its commutator subgroup is that of W times identity, and exponent unchanged because direct-product exponent is least common multiple of factors. This is why the clique factor is elementary abelian rather than cyclic, unlike prior unweighting.

Take the generating set consisting of every (e,z), z∈E\{0}, and exactly w_s elements (s,z), z∈A_s⊂E, for each s∈S_0. For one representative of each distinct inverse pair choose any w_s-element subset and define A_{s^-1}=−A_s. A nonidentity involutive s can occur only p=2, in which case negation on E is identity and any subset satisfies inverse closure. For odd p all nonidentity s are noninvolutive. These choices are possible by N>w_s; all generators nonidentity and pairwise distinct. They generate G because internal shifts generate E and adjustments yield (s,0) for each projection s. Thus ordinary undirected Cayley graph is simple, regular and connected. Combinatorial heat gives rate one to each generator.

External clocks project precisely to integer-rate weighted W, together with some second-coordinate displacement in E. Internal clocks independently form the complete-graph walk on E, with probability at z after time t equal to
\[
 K_N(t;z)=N^{-1}+e^{-Nt}(1_{\{z=0\}}-N^{-1})
\]
because jumps by all nonzero vectors at rate one have generator N times uniform reset minus identity. This formula does not require E cyclic. Conditional on every external clock and increment, internal displacement independently adds to the second coordinate, so for x,y∈W,
\[
 |N H_t^G((x,0),(y,0))-w(t;x,y)|\le N e^{-Nt}.
\]
Indeed the conditional endpoint probability is external first-coordinate endpoint indicator times K_N evaluated at negative external displacement, and its N-multiple differs from the indicator by at most N e^-Nt. Thus at each fixed weighted comparison time (rescaled by integer multiplication), the normalized heat ratio of G tends to corresponding weighted ratio as m→∞. Denominator limiting weighted return strictly positive. Strict weighted gap therefore survives at some finite m. G retains exactly class 2 and minimal nonabelian exponent. Normalized regular-graph Laplacian only rescales times by degree.

## Scope and attribution

The underlying origin-bridge nonmonotonicity and fast clique unweighting are Regev–Shinkar 2016 prior, and the binary full-lamp p-group already gives the Kubo–Namba original literal negative answer. The every-prime full cyclic-lamp extension is the other audited companion. The new sharp structural content is compression by the two-step action (1), with single-event detection intact, and elementary abelian lift preserving minimal exponent. Price's prior Abelian monotonicity proves class two is the first possible class. No claim all class-two graphs fail, exact smallest counterexample order, new proof of Price, four-eigenvalue counterexample, or physical hardware. All priority remains provisional pending expert review.
