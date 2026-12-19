# Separable permutations avoiding an arbitrary finite set of displacements

December 19, 2026. Independently internally audited. Let \(S\subset\mathbb Z\) be finite and nonempty, and write \(q_n(S)\) for the probability that a uniform length-\(n\) separable permutation has no value-minus-position in \(S\). Then
\[
q_n(S)=\frac{C_S}{(\log n)^2}\left[1+O_S((\log n)^{-1/5})\right],\qquad
C_S=\tfrac12[V_S(0)+\mathbb E V_S(J)]>0.
\]
Here \(J\sim\nu\) is the usual critical Schröder negative-spine jump, \(h_{S,\pm}(x)=\Pr_{\pm}(\text{the critical finite Boltzmann tree hits }S-x)\), \(P_S(x)=\psi'(h_{S,-}(x))\), and \(V_S\) is the unique positive solution of \(V_S(x)=P_S(x)\mathbb EV_S(x+J)\) normalized by \(V_S(x)\sim\log^2(2+|x|)\) at both ends. Strict inclusion \(S\subsetneq T\) implies \(C_T<C_S\). Consequently the occupied-displacement indicator field of a uniform separable derangement has a limiting law on \(\{0,1\}^{\mathbb Z}\) in the product topology, with 0 absent almost surely, and with full support on that closed subspace. Its probabilities that all offsets in a finite \(A\) are absent are \(C_{A\cup\{0\}}/C_{\{0\}}\).

## References and scope

Inputs: canonical GitHub 3657, exact singleton occupation, Schröder jump and drift estimates; 3663 theorem.md and spine.md, time/exit survival and finite transfer. 3746 and 3751 give \(\psi\) and \(W\) forms. Primary background: Dougherty-Bliss, Galván, Polley and Shuster, Enumerating separable derangements, https://arxiv.org/abs/2608.27583 ; Davis's proofs https://itsdavis.com/solved-conjectures/results/separable-derangements-limit/proof/ and https://itsdavis.com/solved-conjectures/results/separable-derangements-asymptotic/proof/. Targeted public source searches on Dec 19 for simultaneous avoidance of fixed finite displacement sets alongside this critical asymptotic found only related single-displacement or occupied-diagonal enumeration work; do not certify priority. No numerical \(C_S\), growing sets, or independence assertion. All implicit constants may depend on the fixed set.

## Exact two-sign occupation equation

Convolutions below use the convention \((f*g)(x)=\sum_y f(x-y)g(y)\); the jump law is even. Write \(h_\pm=h_{S,\pm}\), \(a_S(x)=\mathbf 1_{x\in S}\), \(W(x)=h_-(x)-\psi(h_-(x))\); \(\psi(u)=\sum_{k\ge2}p_k[1-(1-u)^k]\), \(\kappa=\sum_{k\ge2}p_k k(k-1)/2>0\). The direct-sum root gives \(h_+=p_0a_S+\psi(h_-)\). At a negative root let M be the number of children whose global displacement set hits \(S-x\) (set \(M=0\) for a leaf). Then \(e(x)=\mathbb E[(M-1)_+]\ge0\), and the ordinary expectation of \(M\) equals \((\nu*h_+)(x)\): conditional on arity, the offset of each chosen child depends only on its siblings and hence is independent of that child. Thus \(h_-=p_0a_S+\nu*h_+-e\). In particular
\[
 (I-\nu*)h_+=F-W,\qquad F=2p_0a_S-e.
\]

The overlap loss is \(e(x)=O_S((1+|x|)^{-3/2})\). Conditional on \(k\) children with leaf sizes \(N_1,\ldots,N_k\), sorted by position, at the cut after \(i\) all displacements of children through \(i\) are at least \(B_i+1\), and all later children have displacements at most \(B_i-1\), where \(B_i=\sum_{j>i}N_j-\sum_{j\le i}N_j\). This follows directly from the child offset plus intrinsic range \([1-N_j,N_j-1]\). If \(M\ge2\), at least one cut has \(B_i \in[\min S-x,\max S-x]\), and \((M-1)_+\le k\) times the indicator of that union. For any integer in this fixed-width interval, when \(|x|\) is larger than twice the largest absolute target, \(|B_i|\ge |x|/2\). Some \(N_j\ge |x|/(2k)\) must contribute. For each candidate \(j\), conditioning on all other sizes fixes \(N_j\) at most once for each possible \(B_i\); the size masses satisfy \(p_m^{\mathrm{size}}\ll(1+m)^{-3/2}\). Thus a fixed cut event costs \(O_S(k^{5/2}|x|^{-3/2})\) after union over \(j\) and values; there are at most \(k-1\) cuts and an extra \(k\) for loss. Summing the finite arity moment against \(p_k=s^{k-1}\) proves the bound.

## Saturation and sharp asymptotics

Comparison with one chosen singleton and the union bound over singletons give \(h_\pm(x)\asymp_S 1/(\sqrt{|x|}\log |x|)\) for large \(|x|\), by the singleton result. Hence \(W(x)\asymp_S 1/(|x|\log^2|x|)\), by \(W=\kappa h_-^2+O(h_-^3)\), and \(F,W\) are absolutely summable. Iterate the equation for \(h_+\); the remainder \(\nu^{*t}*h_+\) tends to zero pointwise, since \(h_+\) is bounded and vanishes at infinity, and the spread bound \(\|\nu^{*t}\|_\infty=O(t^{-2})\) implies escape from each finite set. Interchange signed sums using bounded Green \(G=\sum\nu^{*t}\) and \(\ell^1\) of both input sequences. Therefore \(h_+=G*F-G*W\).

For \(r=|x|\to\infty\), \(G*F(x)=G(x)\sum F+O_S(r^{-1})\). On \(|y|\le r/2\), compare the leading \(c_G|x-y|^{-1/2}\) to \(c_G r^{-1/2}\) with difference \(O(r^{-3/2}|y|)\) plus \(O(r^{-1})\) remainders. The truncated first absolute moment of \(F\) is \(O_S(\sqrt r)\). For \(r/2<|y|\le 2r\), use \(F(y)=O_S(r^{-3/2})\), \(\sum_{|z|\le3r}|G(z)|=O(\sqrt r)\), and \(\sum_{|y|>r/2}|F(y)|=O_S(r^{-1/2})\) for the centered constant term. Farther away \(G(x-y)F(y)=O_S(|y|^{-2})\). All errors are \(O_S(r^{-1})\).

Put \(A(r)=\sum_{|y|>r}W(y)\asymp 1/\log r\). Similarly \(G*W(x)=G(x)(\sum W-A(r))+O_S(r^{-1/2}\log^{-2}r+r^{-1})\). The small band uses first absolute moment \(\sum_{|y|\le r/2}|y|W(y)=O_S(r/\log^2r)\) (split at \(\sqrt r\)); the intermediate band uses \(W(y)=O_S(r^{-1}\log^{-2}r)\) and the Green sum as above; the far band uses \(\sum_{|y|>2r}|y|^{-3/2}\log^{-2}|y|=O(r^{-1/2}\log^{-2}r)\). The intermediate centered constant term concerns only \(r/2<|y|\le r\). Since \(h_+(x)=o(G(x))\), these estimates force \(\sum F=\sum W\). Consequently
\[
 h_\pm(x)=c_G r^{-1/2}A(r)[1+O_S(1/\log r)]
\]
(the difference between root signs is \(W(x)\) when \(x\notin S\)). No evenness of \(S\) is needed: the tail increment \(A(r-1)-A(r)=W(r)+W(-r)\) is \(2\kappa c_G^2 A(r)^2 r^{-1}[1+O_S(1/\log r)]\). The rough bounds give \(A(r-1)/A(r)=1+O_S(1/(r\log r))\). Inverting and summing the difference yields \(A(r)^{-1}=2\kappa c_G^2\log r+O_S(\log\log r)\) and thus
\[
 h_{S,\pm}(x)=\frac{1}{2\kappa c_G\sqrt{|x|}\log|x|}
 \left[1+O_S\!\left(\frac{\log\log|x|}{\log|x|}\right)\right].
\]

## Killed spine and finite transfer

At every \(x\), \(h_{S,-}(x)>0\): any integer displacement is attainable by a singleton or a skew sum of two identities. Also \(h_{S,-}(x)<1\), since a negative-root skew sum of two identities of the same sufficiently large length \(M\) has exactly displacements \(M,-M\), both outside \(S-x\). Both witnesses have positive Boltzmann probability. Thus \(P_S(x)=\sum_{k\ge2}kp_k(1-h_{S,-}(x))^{k-1}\in(0,1)\). The asymptotic just proved and \(\psi'(u)=1-2\kappa u+O(u^2)\) give
\[
P_S(x)^{-1}-1 = 2b/(\sqrt{|x|}\log(2+|x|))\,[1+O_S(\log\log|x|/\log|x|)],
\quad b=1/(2c_G).
\]
This matches precisely the quantitative potential hypothesis of 3663 spine.md, with its unchanged jump and log-drift estimates. Its proof applies: the \(L^2\pm D L\log L\) barriers and finite-core shifts, exit exhaustion and comparison, uniform exit estimate and two-radii time bracket use those inputs alone. Only the assertion of evenness of the normalized harmonic function is omitted. In particular survival through \(H\) positive levels is \(V_S(x)/(4\log^2 H)\) with the same relative \(O_S(\log\log H/\log H)\), uniformly for \(|x|\le H\), by the respective radii in 3663; \(V_S\) is strictly positive with positive global infimum and \(V_S=O_S(\log^2(2+|x|))\). This also yields the same error for initial \(J\), truncating \(|J|>H\) with the jump-tail estimate.

For finite transfer the two sign probabilities still average equally for \(n\ge2\); initial shift is 0 or \(J\), respectively. The 3663 proof transfers with the following precise replacements. Positive records are marked by survival against all of \(S\); all conditioning and raw-record laws remain the same. The finite upper bound using \(H'=\lfloor\sqrt n/(\log n)^4\rfloor\) follows because any positive side hit is an actual whole-permutation hit, using the same contracted-record weight lower bound and the \(O(H'/\sqrt n)\) side-size tail.

For the finite lower bound use \(H=\lfloor\sqrt n/(\log n)^{1/5}\rfloor\). For histories of total side size \(L_{\rm rec}\le n/3\), every recorded negative sibling has every global displacement of absolute value at least \(n-2L_{\rm rec}+1\), by the deterministic calculation in 3663, so cannot hit the fixed bounded set \(S\) for large enough \(n\). For the terminal subtree with size \(m=n-L_{\rm rec}\in[2n/3,n]\) and incoming shift \(D\), replace \(B_{m,-}(-D)\) by \(\Pr(\text{terminal hits }S-D)\le\sum_{s\in S}B_{m,-}(s-D)\). Estimate (1) of 3663 holds on \(|d|\le n+\max|S|\) with the same \(O(n^2/\log n)\) bound (uniform Boltzmann occupation and size law); for each \(s\), the map from pair \((L_{\rm rec},D)\) to \((m,s-D)\) is injective. The late negative-record \(\ell^\infty\) atom bound is still \(O(H^{-4})\) jointly in size and shift, obtained conditioning on the early records and late raw positive records, and retaining only the early survival event. The cost is \(O_S((\log n)^{-2-1/5})\). The rare \(L_{\rm rec}>n/3\) surviving histories cost the same, with 3663’s early/late split at \(\lfloor\sqrt H\rfloor\) and the new \(O_S((\log H)^{-2})\) survival bound. Contracted-record exact ratios are unchanged. Thus finite-to-infinite lower/upper bounds with their errors prove the displayed finite result.

## Strict comparison and conditioned profile

If \(S\subsetneq T\), choose \(t\in T\setminus S\). Pointwise \(h_{S,-}\le h_{T,-}\). At \(x=t\) strictness follows from the singleton tree (it hits \(T-t\) and misses \(S-t\)). Since \(\psi'\) is strictly decreasing, \(P_T\le P_S\), strictly at \(t\). Exit payoffs \(L^2\) on a fixed radius give \(V_{T,R}\le V_{S,R}\) under a shared walk and shared uniforms, hence \(V_T\le V_S\). At \(t\), applying the harmonic identity and strict \(P_T(t)<P_S(t)\) to strictly positive expected \(V_T\) proves strict inequality. At any other site there is positive one-jump mass to \(t\), giving strictness there as well. Averaging 0 and \(J\) gives \(C_T<C_S\).

For the derangement-conditioned random indicator field the finite avoidance events have limiting probabilities \(C_{A\cup\{0\}}/C_{\{0\}}\), including when \(A=\varnothing\). Inclusion–exclusion gives convergence of each finite-coordinate pattern. The limiting patterns are consistent, hence define the distribution on the countable product (and compactness or the usual product metric gives weak convergence). To prove full support, consider any finite pattern off 0; let \(A\) consist of all prescribed absences plus 0, and \(B\) the prescribed presences. If \(B=\varnothing\) the limiting mass is already positive. Otherwise take a positive integer \(M>\max\{|a|,|b|:a\in A,b\in B\}\). For each \(b>0\) in \(B\), the skew sum of identities of lengths \((M,b)\) has exactly offsets \(b,-M\); for \(b<0\), the lengths \((|b|,M)\) give \(M,b\). Let \(\beta\) be the direct sum of all these blocks and let \(m=|\beta|\). Then \(\beta\) hits \(B\) and avoids \(A\). The injection \(\alpha\mapsto\beta\oplus\alpha\) from length-\((n-m)\) separable permutations avoiding \(A\) produces the required pattern and a length-\(n\) derangement. The total separable counts satisfy \(a_{n-m}/a_n\to\rho^m\) for fixed \(m\), so the limiting conditional mass is at least \(\rho^m C_A/C_{\{0\}}>0\), finishing the proof.

## Reproduction

Run `node check.cjs` for the independent finite skew-cut, union-loss and support-witness smoke checks. This checks the new combinatorial mechanism, not the analytic asymptotics. The latter were checked by a separate internal reconstruction of the occupation, killing and terminal transfer arguments.
