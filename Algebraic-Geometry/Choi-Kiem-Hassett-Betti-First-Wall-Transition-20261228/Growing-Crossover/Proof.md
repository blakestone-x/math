# Exact square-root crossover of symmetric Hassett Betti laws for growing collision cutoffs

Candidate same-program theorem. Resolves the precise √n transition across a broad growing-cutoff regime, including the critical window; slower divergent cutoffs not all covered.

## 1. Source and theorem

Choi–Kiem, PNAS123 (2026) DOI10.1073/pnas.2601111123, latest arXiv2601.08369v2 https://arxiv.org/html/2601.08369v2 §5.3 after Fig7 asks where Gaussian Betti distribution emerges along Kiem–Moon's sequence of blowups. Kiem–Moon Thm1.1 and proof pp3–4, https://arxiv.org/pdf/1002.2461, gives odd n=2m+1 stages indexed by collision cutoff r=m+1−k, 3≤r≤m, symmetric rational weight 1/r<ε≤1/(r−1). Li Li Thm3.1, https://arxiv.org/pdf/math/0611459, gives prior positive motive decomposition. Exact dependencies:
- fixed-r Gaussian theorem 20875B SHA8340a220c6e371b84a6899725e278fa825203811b5747ff2f11e142f81986c65 [fixed-cutoff proof](../Fixed-Late-Gaussian/Proof.md) establishes exact quotient-diagonal building set, positive forest formula (4), core bound and children combinatorics.
- proportional-cutoff triangular theorem 13823B SHA063acd0321a5667652e61529a83bcb4587a609663d444f8b290b7abf998ebed9 [proportional-cutoff proof](../Proportional-Triangular/Proof.md) gives fixed positive r/n limit and initial exact chain formulas. The current proof makes its skeleton estimates uniform for growing leaf count, then obtains exact Gaussian chain-extension fluctuation law from elementary pole generating function.
No separate named count, no claim of new prior topology, no external priority certification. Same source/prior gates as dependencies; direct searches for square-root cutoff transition in Hassett Betti laws found no matching result, latest source still explicitly asks transition. Related authors' arXiv2610.38161 concerns fixed genus≥1 all-light weights, not this genus0 symmetry stage. Repo exact 1002.2461 searches no earlier overlap beyond our same program.

Assume odd n→∞, integer r=r_n with
 r→∞,  r=o(n),  (r log r)/log n→∞.                      (1)
Third condition is sufficient for uniform superpolynomial suppression below; in particular includes all polynomial-growing sublinear r, and cutoffs moderately larger than log n/loglog n. We make no theorem for arbitrary slower divergence. Let K_n be half-degree under normalized even Betti weight of actual Y_{n,r}. Let U_1,U_2 iid uniform[-1/2,1/2], G independent N(0,1/12). Then:

If r/√n→c∈[0,∞), 
 (K_n−(n−3)/2)/√n ⇒ G+c(U_1+U_2),                      (2)
in distribution and every absolute polynomial moment. If r/√n→∞,
 (K_n−(n−3)/2)/r ⇒ U_1+U_2,                             (3)
again all moments. In full range (1), including sequences without a ratio limit,
 Var K_n ∼ n/12 + r²/6.                                 (4)
Thus within (1), standardized Gaussian holds iff r=o(√n); every finite positive c gives Gaussian convolved with triangular, non-Gaussian as fourth cumulant negative −c⁴/60; c=∞ triangular. Earlier proportional r/n→α result gives triangular under scale n, and fixed-r result gives Gaussian with explicit ν_r→1/12 sequentially. This establishes an exact √n crossover for the broad diverging-cutoff regime (1) and explains the geometry, but leaves slowly growing r not satisfying (1) open. No all-stage, even-n, unordered or singular-stack theorem.

## 2. Exact forest mixture and chain building blocks

From fixed-r companion, finite positive Poincaré decomposition (valid each n,r):
 P_Y(u)=Σ_F P_core(u) ∏_{internal S} (u+...+u^(d_S−2)).
Forest internal sets laminar, sizes r≤|S|≤m; ordinary singleton leaves, d_S children including singletons, only d_S≥3 nonzero. Maximal internal blocks plus remaining singleton groups form weighted GIT core, all weights≤m, odd total n ensures smooth generic and nonempty. With k root groups, 1≤B_core≤k 2^k (HK polygon bound) and half-degree center (k−3)/2. Twist product means conditional independent uniforms; sum centers exactly (n−3)/2 since Σ internal(d_S−1)=n−k. Our random mixture is weighted by true positive cohomology term mass at u=1.

Let Q be number of minimal internal nodes (no internal children), b number nontrivial root components; 0≤b≤Q≤n/r. Distinguish from l ordinary singleton root groups. Define
 γ=(r−2)/r!, B_r(z)=Σ_{c≥r}(c−2)z^c/c!,
 A(z)=Σ_{q≥2}(q−1)z^q/q!=(z−1)e^z+1,
 C(z)=(1−A(z))^-1=e^-z/(1−z)=Σ c_j z^j.
c0=1,c1=0, 1/3≤c_j≤1 for j≥2. B_r(1)≤C_0 γ and B_r tail beyond r ≤C_0 γ/r uniformly r≥3 by factorial ratios (increase C_0 for initial small r). Single minimal leaf component is a chain, exact labeled coefficient divided by s! equals q_{r,s}=[z^s] B_r C. Thus q≤C_0γ all s and q≥γ/3 if s≥r with s−r≠1. Marked bottom-size tail c≥r+d bounded ≤C_0 γ (C_0/r)^d for d≥1 and r large (consecutive ratio ≤2/r). These facts from proportional companion rechecked. Assumption (1) implies γ n^A→0 for every fixed A>0 by Stirling.

Two separate chain roots (Q=b=2) mass divided by n! is exactly
 (1/2) Σ_{r≤s1,s2≤m; l=n−s1−s2≥1} q_{r,s1} q_{r,s2} B_core(s1,s2,1^l)/l!.          (5)
Lower ≥cγ² by s1=s2=m (or m−1 when m−r=1), l=1 or3, each chain coefficient≥γ/3 and core≥1. Uniform upper for l fixed divided by γ² ≤C l(l+2)2^(l+2)/l!, since at most l ordered sizes. Thus l under global Betti measure restricted to two chains has uniform exponential tails of every fixed exponential order; probability both bottom sizes exactly r tends1 by marked tail, indeed excess c−r has uniform geometric tail O((C_0/r)^d) jointly with summable residual-l factor. In particular excess bottom sizes have uniformly bounded moments/exponential moments, and tend0 in probability. All inequalities use full denominator≥cγ² rather than conditional unknown.

## 3. Uniform skeleton count: superpolynomial concentration on two chains

The proportional theorem used fixed Q; upgrade constants as follows. Strip all singleton leaves, contract all unary internal-child stretches to edges/stems. Remaining PLANE skeleton forest has Q terminal internal nodes, b nontrivial roots, at most Q−b branch nodes (each has ≥2 internal children), at most2Q−b vertices and ≤2Q−b unary stretches (one stem per root included). Artificial ordering of internal children overcounts each unordered forest at least once; no extra n-dependent factor because root and child arrangement encoded by plane shape, allocation of original label sets accounted by EGFs. Number plane rooted forest shapes with ≤2Q vertices ≤C_1^Q: append an artificial root, ordered rooted trees with v vertices counted by Catalan C_(v−1)≤4^(v−1), sum v≤2Q+1 yields exponential bound. Restricting leaf count/branch degree only reduces count.

For each terminal minimal leaf factor B_r. Unary stretch factor C. At a branch with d≥2 internal children, allowed q singleton children with d+q≥3, weight d+q−2, so factor P_d(z)=Σ_(q≥max(0,3−d))(d+q−2)z^q/q!, with P_d(1)=e(d−1) (for d=2 omitted q=0 term zero). Product over branch nodes ≤e^Q ∏(d−1)≤e^Q 2^Q: indeed Σ_branch(d−1)=Q−b in contracted forest, and for integer d−1≥1, d−1≤2^(d−1). Thus branch factor constants exponential ONLY in Q, no assumption fixed Q. Label allocations of terminal blocks and attachment groups divide by their factorial sizes in exponential series, exactly as chain case; for ordered skeleton roots/children the product counts all labeled configurations consistent with those groups, at least each original unordered forest once. This produces an upper bound for arbitrary true forests. Core depends on root sizes but upper bound (b+l)2^(b+l) independent of them. Singleton roots contribute 1/l!, because unordered individual groups.

Coefficient of z^(n−l) for product B_r^Q ∏P_d · C^p, p≤2Q, is bounded by (C_0γ)^Q ·(2e)^Q ·(n+1)^(2Q): coefficients of each C bounded1, at most (n+1)^p index choices, other factors nonnegative summed at1. Ignoring root cap≤m and all internal size restrictions only enlarges this upper bound. Multiply shape count C_1^Q and sum over l≥0 core/l! ≤C_2 (b+1)2^b≤C_3^Q for Q≥1 (exact sum e²2^b(b+2)). Therefore total divided mass for each Q≥1 bounded
                    (C n² γ)^Q                         (6)
for an absolute constant C independent of n,r,Q. In particular after dividing by two-chain lower mass cγ², all Q≥3 probability ≤C' γ^-2 Σ_{Q≥3}(C n²γ)^Q = O(n^6γ). This is superpolynomially small by (1); a weaker sufficient condition for mass alone is n^6γ→0, but we use (1) to obtain all degree moments without extra exceptional bounds.

Q=2,b=1: skeleton coefficient for specified root size ≤C n^4 γ² by same proof with fixed Q; one heavy root s≤m, l=n−s, T=m−s, exact HK short-subset core bound
 B_core(s,1^l)/l!≤l(T+1)/[T!(m+1)!].
Summing over s (distinct T) divided mass ≤C n^5 γ²/(m+1)!, probability factorial-small. Q=1 one chain coefficient ≤Cγ, same bound yields probability ≤C n γ^-1/(m+1)! =C n/(r−2)·r!/(m+1)!, superpolynomial because r=o(n). Q=0 base B_Yn/n!≤C2^n√n/n!, probability dividing by γ² superpolynomial because 2 log(r!)=o(n log n) if r=o(n) (indeed ≤2r log n=o(n log n)). Thus all except Q=b=2 superpolynomially small. Unlike previous proof with fixed Q constants, (6) rigorously uniform for all Q≤n/r. No unbounded plane ordering factors left.

Consequently with overwhelming probability exact two chain roots; l tight and bottom sizes r with probability→1, excess moments controlled geometrically as §2. Since s_i≤m and sum s1+s2=n−l, each s_i=m+O_P(1); since r=o(n), unary extension lengths j_i=s_i−bottom_i satisfy j_i/n→1/2, sum j_i/n→1. This holds even conditioning bottom sizes since exact b=r with probability→1. Core half-degree centered range ≤(l−1)/2, negligible at any scale considered.

## 4. Exact renewal-extension Gaussian

At unary node with q≥2 attached singleton leaves, total decoration choices q−1 with centered exponent j−q/2, j=1,...,q−1 (node d=q+1, shift center(d−1)/2=q/2). Mark attachment composition by centered mgf:
 A_v(z)=Σ_{q≥2} Σ_{j=1}^{q−1} exp(v(j−q/2)) z^q/q!,
 C_v(z)=1/(1−A_v(z)).
For fixed extension count J, centered total decoration mgf μ_J(v)=[z^J]C_v/[z^J]C_0, exactly because labeled allocation factorial factors cancel and composition normalization c_J. Possible J=0 or J≥2. A_v entire in z, jointly analytic small complex v by factorial tail, even v. At v=0, 1−A_0(z)=(1−z)e^z, unique simple zero1 in whole complex plane. For fixed disk |z|≤1+δ small δ>0, Rouché on boundary for small |v| shows unique zero ρ(v) near1, simple analytic by A'_0(1)=e. It is even with ρ(0)=1. Subtract simple pole:
 C_v(z)=D(v)/(1−z/ρ(v))+H_v(z),
 D(v)=1/[ρ(v) ∂_z A_v(ρ(v))],
where H_v analytic on fixed disk slightly smaller than1+δ and uniformly bounded there (remove pole analytically, then maximum bound on circle with denominator separated). Thus uniformly small complex v,
 [z^J]C_v=D(v) ρ(v)^(-J)+O((1+δ')^-J)
for fixed δ'>0, D nonzero analytic. Relative error exponentially small since |ρ(v)|<1+δ'/2 after shrinking v. This is stronger than required quasi powers; no square-root transfer here.

Compute ρ''(0)=−∂_v² A_v(1)|0 / A'_0(1). For q, centered weight squared sum (q−1)((q−1)^2−1)/12 = q(q−1)(q−2)/12. Sum over q≥3 divided q! gives e/12. A'_0(1)=e, so ρ''(0)=−1/12. Evenness, nonzero analytic amplitudes and Cauchy on the small complex disk bound log relative error after normalization by O(e^(-cJ)|v|²) (even with value0 at v0); extend finitely many J by bounded even analytic finite mgf. Therefore uniformly over possible J,
            log μ_J(v) = J v²/24 + O(J|v|⁴+|v|²).       (7)
In particular variance J/12+O(1), CLT with centered scaled size J and all moments. Conditional on root sizes and bottom sizes, the two unary chain decoration sums independent with this law (their label sets disjoint, exact product formula). Their centers are J_i/2 and bottom twist center (c_i−1)/2. Positive mixture makes these ordinary independent random variables conditional on size data, no hidden geometric dependence.

## 5. Combining bottom twists and Gaussian extension

Let scale d_n=√n if ratio r/√n→c<∞, and d_n=r if ratio→∞. In either case d_n≥c_0√n up to fixed constant and r/d_n bounded along sequence. Alternative d_n=max(√n,r) equivalent piecewise. Conditional on two chains and sizes, centered extension mgf at v=θ/d_n by (7) equals
 exp[ (J1+J2)θ²/(24d_n²)+O_θ(n/d_n⁴+1/d_n²)].
Uniform error→0. With probability→1 bottom sizes c1=c2=r and l bounded in probability, hence J1+J2=n−l−2r∼n. Thus extension part tends N(0,1/12) at √n scale, and 0 at r scale when r≫√n. Each bottom twist uniform integers1..c_i−2, centered (c_i−1)/2; scaled by d_n when c_i=r, tends independent c U_i at finite ratio, or U_i at infinite ratio. Core centered support ≤(l−1)/2, so divided d_n negligible. Exact product conditional mgf or characteristic function gives independence of limiting Gaussian and uniform variables as conditional factors converge to deterministic limits; simultaneous dependence via sizes disappears. All other forests probability→0. This proves weak limits (2),(3).

For actual all moments ensure exceptional contributions cannot dominate. On main two-chain sector, (7) bounds rooted extensions' centered mgf at θ/d_n by exp(C_θ) uniformly, since J1+J2≤n and n/d_n² bounded. Bottom centered twist mgf ≤exp[|θ|(c1+c2)/(2d_n)] ≤exp(C_θ) exp[|θ|((c1−r)+(c2−r))/(2d_n)], since r/d_n bounded. Core centered mgf ≤exp(|θ|l/(2d_n)). Residual l bound factorial and excess bottom geometric tails from (5) give uniform expectation of these products: directly sum l and excess with weight ≤C l(l+2)2^(l+2)/l! times (C_0/r)^(excess), times their exponential factors, normalized by ≥cγ². Hence uniform exponential moments on two-chain sector in both signs, enough all polynomial UI there. On complement probability superpolynomial in n by §3, and absolute scaled centered degree ≤n/d_n=O(√n) (as r≫√n scale still ≥√n), so every fixed polynomial moment contribution negligible. This gives all absolute polynomial moments without asking exponential UI on exceptional forests. Conditional mixture variance exact leading from (2),(3), giving (4) along any subsequence where r/√n converges in compactified [0,∞]; every sequence admits such further subsequence, so ratio Var/(n/12+r²/6)→1 globally. For finite positive c, fourth cumulant=−c⁴/60 because uniform[-1/2,1/2] has var1/12 and κ4=1/80−3/144=−1/120; sum independent two and Gaussian. Infinite ratio triangular similarly non-Gaussian. Thus standardized Gaussian iff ratio→0 within (1).

## 6. Remaining window and geometric meaning

For (1) the count is dominated by two nested collision chains, but their large minimal clusters' decorations have scale r, while remaining singleton attachments along those chains form a renewal process of extensive Gaussian variance n/12. This explains the exact square-root balance and non-Gaussian critical convolution. Late fixed r (previous companion) retains its own explicit ν_r, sequential ν_r→1/12. Early proportional r/n→α (previous companion) triangular n scale. The slower divergent band r log r=O(log n) is NOT all solved here: factorial suppression (6) may lose against entropy, and uniform fixed-r singularity scheme not established there. Do not claim entire sequence or that r=o(√n) universally sufficient outside proved regimes. Source full geometric transition remains partly open but exact critical and broad diverging regimes now solved. Independent mathematical/prior audit required.
