# Near-complete Erdős–Rényi expected meeting times: full Gaussian-to-Poisson phase and sparse matching laws

Candidate new near-complete complement to van Belle–Klimovsky, *A central limit theorem for expected meeting times on Erdős–Rényi graphs*, arXiv2612.00436v1 (submitted 30 November 2026), https://arxiv.org/abs/2612.00436 and https://arxiv.org/html/2612.00436v1. Current unversioned abstract explicitly assumes limsup p_n<1 and np_n≫log n. Theorem A Eq1.5 is quenched conditional expectation fluctuation over graphs, not the random trajectory meeting time; we preserve that definition exactly. Their exact resolvent Proposition5.3, Lemma5.4, Eq6.1–6.2, degree linearization Lemma4.3 and quadratic form mechanism fully credited. Their result leaves p→1 outside scope. No priority claim to those identities or standard moment techniques. Direct recent conventional author/title/identifier and "near complete expected meeting time" searches, direct Diderot library and indexed WRS/AIProofWatch terms found no corresponding complementary Gaussian/Poisson phase. Live math repo source ID 2612.00436, author terms empty, broad meeting searches unrelated. Priority provisional.

## 1. Statement

Let G∼G(n,1−q_n), where q_n→0. Two independent discrete-time simple random walks start independently from the graph's stationary law π, meeting at the first integer t≥0 when positions coincide. Let t=t_meet^π be their conditional expected meeting time, with source convention t=0 on disconnected or bipartite graph. Let t_K=(n−1)^3/[n(n−2)] be same quantity on K_n (n≥3). Let M=#missing edges and W=#unordered adjacent pairs of missing edges (complement wedges). Write q=q_n.

(A) If n^(3/2)q→∞,
 (t−E t)/(√2 q/√n) ⇒ N(0,1),
 Var(t)∼2q²/n.
Thus the original normal scale actually remains valid for every p→1 above the new n^(−3/2) threshold, including sparse complement n q→0, where IPR alone is not a valid proxy. We claim weak convergence and variance, not all high moments in this entire regime.

(B) If n^(3/2)q→c∈(0,∞),
 n²(t−t_K) ⇒ c²−2P,   P∼Pois(c²/2),
and every positive absolute polynomial moment converges. In particular n²(E t−t_K)→0 and n⁴ Var(t)→2c². Hence centered source-normalized fluctuation is genuinely non-Gaussian here.

(C) If n^(3/2)q→0, complement is a matching w.h.p. Then for M≥2 on that event,
 t−t_K=4M(M−1)/n³+O((1+M)²/n⁴),
uniformly for M≤n/4. For M=0 exact equality; M=1,
 t−t_K ∼12/n⁴.
If n²q→a∈[0,∞), then n³(t−t_K)⇒4P(P−1), P∼Pois(a/2). This limit is in distribution only: rare wedges have different scaling and moments need not converge. If n²q→∞ while n^(3/2)q→0, then t−t_K∼4M²/n³∼n q² in probability, a typical positive shift from the complete graph despite possible rare-event mean cancellation. If n²q→0, t=t_K w.h.p. No deterministic centering statement for this entire sparse regime; no trajectory-meeting distribution claim.

Thus all p→1 subsequences have a normal phase, wedge Poisson critical phase, or ultra-sparse matching laws, with exact stated scaling and no claim that small probabilities of traps do not affect finer moments in (C).

## 2. Exact source identity and deterministic expansion

For a connected nonbipartite graph write d_i degrees, S_1=Σd_i, S_2=Σd_i², c_π=||π||²=S_2/S_1², IPR=1/c_π. Let P̂=D^−1/2 A D^−1/2 symmetric normalized adjacency, v=√π, φ=v⊗v, E orthogonal projection off diagonal ordered pairs, u=Eφ, and K=E(P̂⊗P̂−φφ^T)E. Then ||K||≤λ*=||P̂−vv^T||. Under λ*<1, source Sherman–Morrison yields t=(1−u^T(I−K)^−1u)^−1−1. (This follows from killed product transition E(P̂⊗P̂)E=K+uu^T, survival sum, inverse rank-one correction.) Let w=Ku, δ=w^T(I−K)^−1 w and ρ=(c_π S_1)^−1−c_π+δ/c_π. Source Eq6.1–2, valid when |ρ|<1:
 t=IPR−2+H+δ/c_π²+F, H=S_1³/S_2²,
 F=c_π^−1 ρ²/(1−ρ).                             (1)
One can derive u^T K u=1/S_1−c_π² by expanding projection as source Eq5.17–5.19. All identity factors thus exact. For K_n, survival from distinct pair has per-step meeting (n−2)/(n−1)², initial distinct probability1−1/n, proving t_K as given.

Write complement degrees r_i, maximum Δ, a=2M/n, d̄=n−1−a, and V=Σ(r_i−a)²=2M+2W−4M²/n. Exact
 S_1=n d̄, S_2=n d̄²+V,
 IPR=n−V/(d̄²+V/n), H=(n/d̄)(1+V/(n d̄²))^−2.       (2)
In the bounded-complement-density region q≤C/n, use good event Δ≤log²n and M≤A n for a sufficiently large constant A depending C, probability complement superpolynomial by binomial Chernoff/union bound. Original graph all degrees n−O(log²n), connected nonbipartite. Deterministically λ*≤(1+Δ)/d_min: write P̂=D^−1/2 J D^−1/2−D^−1/2(I+B)D^−1/2, B complement adjacency. The first is rank one; second singular bounded by norm of second term via rank-one approximation, which is ≤(1+Δ)/d_min. Top eigenvalue1 simple, so λ* equals second singular value. Therefore ||K|| small.

Refine source Lemma5.6 bound by removing mixed stationary coefficient exactly. Since w=−E(P̂⊗P̂−φφ^T)(I−E)φ, expand diagonal vector (I−E)φ in eigenbasis of P̂. Mixed coefficients squared sum excluding (1,1) equals Σπ_i³−c_π² (on each of two sides), while doubly-bulk norm² ≤c_π. Thus
 ||w||² ≤2λ*²(Σπ_i³−c_π²)+λ*⁴ c_π.
The first parenthesis is variance of π_i under law π, at most Σπ_i(π_i−1/n)²≤(max π_i)(c_π−1/n)=O(V/n⁵), by (2). Hence on good event
 δ/c_π² ≤C n² ||w||² = O((1+Δ)² V/n⁵+(1+Δ)^4/n³)
 =O(log^8 n/n³),                            (3)
using V≤nΔ². Also
 (c_π S_1)^−1 = d̄/(d̄²+V/n)=1/d̄+O(V/n⁴),
 c_π=1/n+V/(n²d̄²).
Since a bounded, V≤nΔ², and δ/c_π=O(log^8n/n⁴), get ρ=O(n^-2) uniformly on good event. Then F=O(n^-3).

Taylor in (2), using d̄=n−O(1) and V/n≤Δ², gives
 IPR−n=−V/n²+O(V/n³+V²/n⁵),
 H−n/(n−1)=2M/n²+O(M/n³+V/n³).
Here H difference first from n/d̄−n/(n−1)=2M/[d̄(n−1)], then factor differs by O(V/n³). Also V²/n⁵≤C V log⁴n/n⁴≤C V/n³ for sufficiently large n. t_K−(n−2+n/(n−1))=O(n^-3) by its explicit formula. Combining:
 t−t_K=−2W/n²+4M²/n³+R,
 |R|≤C[(M+W)/n³+log^8 n/n³]                  (4)
on good event; V≤2M+2W. Constants depend on C. Off good event all variables polynomially bounded: t=0 as convention or ≤n^6 by hitting-time commute bound on undirected connected categorical product graph, with ≤n² vertices, ≤n⁴ edges, path distance ≤n²−1; original connected nonbipartite ensures product connected. Thus off-event contribution negligible at every fixed polynomial scale in L^r.

## 3. Degenerate wedge form, all high moments and central Poisson counts

Let B_e iid Bernoulli(q) over all edges of complete graph, η_e=B_e−q. Let ℰ unordered adjacent edge pairs, |ℰ|=n binom(n−1,2). Define Z=Σ_{ℰ} η_e η_f. Exact
 W−E W=2(n−2)q (M−EM)+Z,
 Var Z=|ℰ| q²(1−q)²,
 Cov(Z,M)=0.                                (5)
Each distinct wedge product is mean zero, and cross products vanish unless exact same pair.

For every sequence q→0 with n^(3/2)q→∞, Z/sd(Z)⇒N(0,1) and all fixed integer moments converge. Elementary diagram proof (parallel to source de Jong mechanism but establishes all moments): expand rth power into r wedge monomials. Form components by shared **edge variables** (not merely shared primal vertices). Any edge variable appearing once kills the expectation. A connected component with h monomials uses e distinct edge variables, 2≤e≤h, and those e primal edges form a connected graph (each wedge joins incident edges, components share edges), so at most e+1 primal vertices. Bounded h gives finitely many combinatorial shapes, count O(n^(e+1)), moments magnitude ≤C_h q^e because each independent centered Bernoulli power of degree≥2 has absolute expectation≤2q. Normalize component by (n^(3/2)q)^h. For e≥3, bound
 n^(e+1−3h/2) q^(e−h) ≤ n^(1−e/2)
eventually because q≥n^-3/2 and exponent e−h≤0. For e=2 it equals (n³q²)^(1−h/2), vanishes for h>2. Thus only components with h=e=2 repeated identical wedge survive (h=1 impossible). Products across edge-disjoint components factor; upper counts product bounds even if primal vertices overlap. For even r=2s, each pairing of monomial positions gives asymptotic |ℰ|^s choices of mutually edge-disjoint wedges (each selected wedge intersects by edge at most O(n) other wedges out of Θ(n³)), exact expectation [q²(1−q)²]^s, hence Gaussian moment (2s−1)!!. Odd r vanishes. Standard normal moment determinacy and UI from higher even moments prove assertion.

At q n^(3/2)→c∈(0,∞), factorial moments of W give Poisson(c²/2). This time group distinct selected wedges by **primal vertex connectivity**. Each component with e distinct edges and v vertices has v≤e+1 and e≥2, contribution O(n^v q^e)=O(n^(1−e/2)). If component contains more than one distinct wedge then e≥3 (two edges define exactly one wedge), so negligible. Thus vertex-disjoint wedges dominate with exact count asymptotic |ℰ|^r and q^(2r), giving all factorial moments →(c²/2)^r. Similarly whenever q≤C/n and n³q²≥c_0>0, for any fixed positive integer r, ordinary moments satisfy
 ||W||_r=O_r(n³ q²).
Indeed even with repeated wedges each primal-vertex component uses e≥2 edges and ≤e+1 vertices, contribution ≤C n(nq)^e≤C' n(nq)²=C'n³q² since n q bounded and e≤2r. At most r components, and n³q² bounded below, so summing finitely many shapes gives O_r((n³q²)^r). Binomial M similarly ||M||_r=O_r(n²q) when n²q≥1.

## 4. Bounded-density complement: Gaussian and Poisson

Assume q≤C/n and n^(3/2)q bounded below positive. From (4) and the last moment bounds,
 ||R||_r ≤C_r [(n²q+n³q²)/n³+log^8n/n³]+O(n^-K)
           =o(q/√n)                           (6)
for fixed r≥1, since q≤C/n, q≥c/n^1.5 and log^8n=o(n). In particular valid at critical for all moments. For critical q n^1.5→c, binomial M/√n→c/2 in all moments (variance O(√n), elementary binomial moments), and W→Pois(c²/2) with all moments. Multiply (4) by n², giving c²−2P and moment convergence including mean/variance.

If n^(3/2)q→∞, center (4) by expectation. Let L=M−EM. From (5) and identity M²−E M²=2 EM L+(L²−E L²), we have exactly
 −2(W−EW)+4(M²−EM²)/n
 =−2Z+[−4(n−2)q+8EM/n]L+4(L²−E L²)/n
 =−2Z+4q L+4(L²−E L²)/n,                     (7)
because EM=n(n−1)q/2. Here notation EM² in (7) means expectation of the square, E(M²), not (EM)^2. Binomial ||L||_4=O(n√q) since n²q→∞. Thus centered residual terms divided by n² have L² norms O(q√q/n) and O(q/n), each o(q/√n). By (6) centered R negligible in L². Hence t−Et=−2Z/n²+o_L²(q/√n), giving CLT and exact variance from §3. The edge-linear term of IPR alone would not cancel when n q bounded; the H term is essential.

## 5. Larger-density near-complete complement n q→∞

Now q→0 with n q→∞, not necessarily O(1/n). Good event min,max degrees comparable n and λ*=O(n^-1/2) with superpolynomial complement. Proof: degree Chernoff; centered adjacency matrix norm O(√n) with exp(−c n) tail by fixed 1/4-net of sphere (size≤9^n) and Hoeffding for centered quadratic forms using independent edges and Σ_{i<j}(2x_ix_j)²≤2. Approximate normalized adjacency by rank-one p D^-1/2 J D^-1/2; residual norm O(n^-1/2) including −pI term. Second singular value bounded by this rank-one approximation. As before graph good connected/nonbipartite. From the refined diagonal expansion already established, V=|| (A−p(J−I))1−mean ||²≤n||A−p(J−I)||²=O(n²) on this good event. With λ*=O(n^-1/2) and c_π≈1/n, the mixed squared-norm contribution is O(n^-4) and the bulk O(n^-3). Thus ||w||=O(n^-3/2), δ=O(n^-3), ρ=O(n^-1). Source identity (1) holds. We show all correction terms H, δ/c_π², F have one-edge toggle difference O(n^-2) on good pairs of graphs, then retain exact resampling probability q.

For H smooth degree formula, one edge changes S_1 by2 and S_2 by O(n); derivatives O(n^-2),O(n^-3) give O(n^-2). For c_π=S2/S1², one-edge difference O(n^-3), its inverse square changes O(1). For normalized adjacency P̂, changing one undirected edge gives ΔP̂ norm O(1/n): changed adjacency rank2 norm1 divided by n; degree reciprocal square-root diagonal changes O(n^-3/2) only at endpoints, multiplied by operator norms O(n) and O(n^-1/2) gives O(1/n). Δu norm O(n^-3/2): Δv endpoint entries O(n^-3/2), others from S1 normalization O(n^-5/2), then tensor and projection. Hence ΔK norm O(1/n), and inverse resolvent Δ(I−K)^−1 norm O(1/n).

Use exact source matrix Eq6.11 offdiag entry for w:
 w_ij = (c_π d_i d_j−(A²)_ij)/(S1 √(d_i d_j)), i≠j, diagonal0.
For pairs touching either endpoint of toggled edge, numerator change O(1) (Δc_π d_i d_j=O(1/n), Δ products times c=O(1), common-neighbor count change ≤2), denominator ~n³ with relative change O(1/n); numerator itself O(n). Thus Δw_entry=O(n^-3) for O(n) pairs. For all other pairs only c_π and S1 change, A²_ij unchanged; numerator change O(1/n), denominator relative O(n^-2), yielding O(n^-4) each. Consequently ||Δw||=O(n^-5/2). With ||w||=O(n^-3/2) and bounded resolvent,
 |Δδ| ≤ C||Δw|| (||w||+||w'||)+C||w||²/n=O(n^-4).
Then Δ(δ/c_π²)=O(n^-2). For ρ=(c_π S1)^−1−c_π+δ/c_π, Δρ=O(n^-3) by Δc_π=O(n^-3), ΔS1=2, Δδ=O(n^-4); specifically (c_π S1)^−1~1/n and its relative change O(n^-2). F=c_π^−1 ρ²/(1−ρ), Δ(c_π^-1)=O(n^-1) and |ρ|=O(n^-1), so ΔF=O(n^-3). All claimed toggle bounds hold.

Set correction C_G=t−IPR+2 (IPR=n on empty graph, matching the source convention), polynomially bounded all graphs as above. On good pairs (1) gives Δ C_G=O(n^-2). Efron–Stein over N≈n² independent edges, exact probability toggle under independent resampling 2q(1−q), exceptional bad probability superpoly. Thus
 sd(C_G)=O(n√q/n²)+O(n^-K)=O(√q/n)=o(q/√n)
because nq→∞.

It remains IPR. Let p=1−q, L_A=Σ(A_e−p)=−L and Z same degenerate wedge as complement (signs cancel). Put β=1+(n−2)p. Exact centered degree sums:
 S1−E S1=2 L_A,
 S2−E S2=(4β−2)L_A+2Z,
 E S2=β E S1.
For second line expand total squared degrees, each squared centered Bernoulli equals (1−2p)η+pq, giving coefficient 4(n−1)p+2(1−2p)=4β−2. Taylor f(S1,S2)=S1²/S2 at means gives source linearization Q=2(L_A−Z)/β². On deterministic box S1~n²,S2~n³ Hessian entries O(n^-3), O(n^-4), O(n^-5). By binomial fourth moment and §3 Gaussian fourth moment, ||L_A||_4=O(n√q), ||Z||_4=O(n^1.5 q)≤O(n²√q), so centered S2 fourth norm O(n²√q). Taylor remainder L²=O(q/n) plus negligible bad; box contains mean and good event. Centering by actual expectation doubles at most this norm. Linear L_A contribution O(√q/n)=o(q/√n), and β∼n. Thus t−Et=−2Z/β²+o_L²(q/√n), proving (A) for nq→∞. Every sequence in (A) has further subsequences with nq bounded or tending infinity, so §4–5 together give full asserted result and variance.

## 6. Ultra-sparse matching and exact one-deletion coefficient

If n^1.5q→0, EW=Θ(n³q²)→0, hence W=0 w.h.p., meaning missing edges form a matching. Also M=o_P(√n) by its binomial expectation. Fix deterministically a matching of m=M≤n/4 missing edges. Then r_i=0 or1, a=2m/n≤1/2, V=2m−4m²/n. From (2) expand d̄=n−1−a:
 IPR−n=−V/n²−2V/n³+O((m+m²)/n⁴),
 H−n/(n−1)=2m/n²+4m/n³−2V/n³+O((m+m²)/n⁴)
             =2m/n²+O((m+m²)/n⁴).
For first, denominator inverse n^-2[1+2(1+a)/n+O(n^-2)] and aV/n³=O(m²/n⁴). Second uses exact n a/[s(s−a)], s=n−1, and correction −2V/d̄³+O(V²/n⁶·n/d̄), a≤.5. Thus sum differences =4m(m−1)/n³+O((m+m²)/n⁴).

Sharpen δ relative baseline: for matching, common-neighbor count for i≠j exactly
 (A²)_ij=n−2−r_i−r_j+2B_ij.
With c_π=1/n+O(m/n⁴), d_i=n−1−r_i, numerator in w expression equals
 c_π d_i d_j−(A²)_ij=−2B_ij+O(1/n)
uniform m≤n/4. Hence each of 2m ordered missing pairs has |w_ij|=O(n^-3), all others O(n^-4). So ||w||²=O((1+m)/n⁶), δ/c_π²=O((1+m)/n⁴), including m=0. For F compare to K_n: ρ−ρ_K=O((1+m)/n³), ρ_K=O(n^-2) and ρ=O(n^-2) for m≤n/4, IPR−n=O(m/n²); therefore F−F_K=O((1+m)/n⁴), by derivative bounds. All combined prove matching formula (C).

For m=1, expand exactly further. Let s=1/n temporarily. V=2−4s,d̄=n−1−2/n. Compute (d̄²+V/n)=n²−2n−3+6/n, inverse n^-2(1+2s+7s²+O(s³)). Thus IPR−n=−2s²−6s⁴+O(s⁵). Also n/d̄=1+s+3s²+5s³+11s⁴+O(s⁵), V/(n d̄²)=2s³+O(s⁵), and n/(n−1)=1+s+s²+s³+s⁴+O(s⁵). Hence H−H_K=2s²+6s⁴+O(s⁵), exact cancellation through order4.

For δ difference, ||K||=O(1/n), so δ=||w||²(1+O(1/n)). The two ordered missing pairs each w_ij=−2/n³+O(n^-4), contribute 8/n⁶+O(n^-7). Baseline K_n offdiag w_ij=1/[n²(n−1)²] (write c=1/n,d_i=n−1 in exact formula), all n(n−1) entries. In one-deletion graph, pairs neither endpoint (all but O(n)) have w_ij=w_ij^K+O(n^-5) from Δc_π=O(n^-4), degree unchanged and S1 changes2; pairs touching endpoint but not the missing pair have O(n^-4). Thus their total squared contribution differs from baseline by O(n^-7). It follows δ−δ_K=8/n⁶+O(n^-7); c_π^-2=n²+O(1/n), so δ/c_π²−δ_K n²=8/n⁴+O(n^-5).

Finally c_π−1/n=O(n^-4), (c_π S1)^−1−[(1/n)n(n−1)]^-1=2/n³+O(n^-4) from d̄ comparison, δ/c_π=O(n^-5), so ρ−ρ_K=2/n³+O(n^-4), ρ_K=1/[n(n−1)]+O(n^-5)∼n^-2. Then F−F_K=4/n⁴+O(n^-5) by Taylor ρ²/(1−ρ) and c_π^-1−n=O(n^-2). Sum with previous cancellation yields 12/n⁴+O(n^-5). Thus even a single missing edge has nonzero but fourth-order shift.

For random q in (C), when n²q→a, binomial M⇒Pois(a/2) (M=0 w.h.p. if a=0), matching event whp and M tight. Multiply formula by n³ to get weak limit 4P(P−1); rare nonmatching event may obstruct higher moments, no such claim. When n²q→∞ but n^1.5q→0, M/EM→1 in probability, M→∞ and M=o_P(√n), so matching formula gives t−t_K∼4M²/n³∼n q² typically. This completes the stated complementary phase diagram.

No claim external priority or publication before independent audits.
