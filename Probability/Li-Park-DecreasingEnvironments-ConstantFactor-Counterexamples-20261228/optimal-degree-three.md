# Optimal simultaneous degree three and bounded total conductance for decreasing-recurrence counterexamples

Two independent internal mathematical reviews passed (see linked audit receipts), with priority provisional. Substantial concluding strengthening of the finite-expander reduction exact19596B SHA8a0cf380f8d389fe5aea1b616661b70ace57f602e463428a33e3855420682f45. Source Li–Park arXiv:2609.28848v2 Remark6.5 and final §7 ask for uniformly bounded degree or total conductance and for a.s. transience. The probability lane direct degree-five construction (SHA fc98421e51b8a9455718022215db72374ef16c6bedeadf9960eb658d9a716a96) has larger explicit comparability range α<1/2. The earlier finite-expander construction (joint independent mechanism with geometry lane credited therein) gives degree four/total four for sufficiently small α. This note shows degree three AND bounded totals simultaneously, and proves degree three is the minimum possible combinatorial degree under the fixed-comparable decreasing-recurrence assumptions. No separate source solution count.

**Theorem.** There exists a fixed connected countable simple graph of maximum degree three and a deterministic nonincreasing discrete-time conductance assignment c_t with 0<c_t(e)≤1, each edge changing at most once by one fixed α∈(0,1), all vertex totals at most three, every frozen network c_t including c_0,c_infty irreducible and recurrent, and the actual walk from any fixed starting vertex transient almost surely. Moreover no such fixed-factor-comparable decreasing-recurrence counterexample exists on any connected simple graph of maximum degree at most two. Thus degree three is optimal, even without a uniform total bound in the lower bound. The constant three for total conductance is only a normalization; global scaling can make it one without changing discrete-time walks. No simultaneous uniform positive lower bound on edge weights or continuous-time claim.

## 1. Exact gadget geometry with ports of degree two

Start from any finite simple cubic connected graph Q with random-walk positive spectral gap at least a fixed γ_0>0. Arbitrarily large such graphs exist by the classical cubic expander theorem, e.g. Friedman, arXiv:cs/0405020; positive gap alone suffices at this step. Replace each old vertex v with a triangle of three corners v_1,v_2,v_3. Assign its three old incident edges bijectively to these corners. For every old edge uv, instead put a new midpoint z_(uv) and the two edges from the assigned corner of u to z_(uv) and from z_(uv) to the assigned corner of v. No direct intertriangle edge. Give every internal edge conductance one. Denote resulting graph H.

H is connected and simple, with all corners degree three (two triangle edges and one midpoint edge) and all midpoints degree two. If Q has q vertices, H has 3q+3q/2=9q/2 vertices and 3q/2 midpoint ports. Assign external ports only to distinct midpoint vertices, with at most one external edge per midpoint; after attachment, maximum degree three. By arbitrarily increasing q we can provide arbitrary port count and internal size, independently of the common spectral gap established next.

## 2. Uniform positive and negative spectral gaps after replacement

Let f be a real function on H. Write
 E(f)=Σ_{xy∈E(H)}(f(x)−f(y))²,
 E_+(f)=Σ_{xy∈E(H)}(f(x)+f(y))²,
 a_v=(f(v_1)+f(v_2)+f(v_3))/3,
 abar=q^(-1) Σ_v a_v.
Sums here are over undirected edges once. Each triangle satisfies
 Σ_{triangle edges xy}(f(x)−f(y))²=3Σ_{corners x}(f(x)−a_v)².
For every old edge uv with assigned corners x_u,x_v and midpoint z, Cauchy-Schwarz gives
 (a_u−a_v)² ≤4[(a_u−f(x_u))²+(f(x_u)−f(z))²
                +(f(z)−f(x_v))²+(f(x_v)−a_v)²].
Summing old edges uses each corner exactly once and every intertriangle half-edge exactly once. Hence Σ_{uv∈E(Q)}(a_u−a_v)²≤C E(f). The normalized Poincare inequality of old cubic Q is
 Σ_v (a_v−abar)² ≤ (3γ_0)^(-1) Σ_{uv∈E(Q)}(a_u−a_v)²,
so bounded by C_(γ0) E(f). Combining with triangle deviations proves Σ_{corners x}(f(x)−abar)²≤C_(γ0) E(f). For each midpoint z choose either endpoint corner x_u; then
 (f(z)−abar)²≤3[(f(z)−f(x_u))²+(f(x_u)−a_u)²+(a_u−abar)²].
Sum: each chosen corner appears at most once, each old u at most three times. Therefore Σ_{all x}(f(x)−abar)²≤C_(γ0) E(f).

Let d_x∈{2,3} be internal degrees in H, S=Σ d_x, π_x=d_x/S the internal simple random-walk stationary law, P its transition matrix. The π-weighted mean fbar minimizes Σ d_x(f−constant)², so
 Σ_x d_x(f(x)−fbar)² ≤ 3Σ_x(f(x)−abar)² ≤ C_(γ0) E(f).
The Dirichlet identity <f,(I−P)f>_π=E(f)/S proves a uniform positive Poincare gap.

To rule out near −1 eigenvalues, each triangle has exact
 Σ_{triangle edges xy}(f(x)+f(y))²=(f(v_1)+f(v_2)+f(v_3))²+Σ_{corners x}f(x)²
 ≥Σ_{corners x} f(x)².
For every midpoint z, f(z)²≤2(f(z)+f(x_u))²+2f(x_u)². Sum, again choose one corner per midpoint, each corner used at most once. It follows Σ_{all x}d_x f(x)²≤C E_+(f). The signless identity <f,(I+P)f>_π=E_+(f)/S proves a uniform spectral gap from −1, on all of L²(π). Combined with connectedness and the Poincare lower bound on nonconstants, there is a common γ>0 depending only on original γ_0 such that every nontrivial eigenvalue has absolute value at most 1−γ. These are explicit bounded-size replacement arguments, not an assumption that subdividing preserves absolute gap (subdivision alone would create a bipartite obstruction).

## 3. Uniform exit-law and holding estimates for degree 2–3 gadgets

Generalize the two lemmas of the degree-four parent to any H as above. Let N=|H|, let each vertex x have at most one external edge of current frozen weight w_x≥0 (zero if unused), with s=Σ w_x>0, max w=w_max. The internal transition upon not exiting is P; exit hazard
 p_x=w_x/(d_x+w_x).
Because π_x=d_x/S, 2≤d_x≤3, we have π_min≥2/(3N), π_max≤3/(2N) and ratio π_max/π_min≤3/2. All estimates here use the usual unweighted vector norm || · ||_2 in R^N where specified.

For |f_x|≤1 test on exit port, u_x expected value at first external exit solves u=p f+(1−p)Pu, exactly as before, since in a finite connected gadget with at least one positive external hazard the eventual exit is finite a.s. Let g=(I−P)u=p(f−Pu); π g=0. By the reversible spectral gap inverse,
 ||u−mean_π u||_(2,π) ≤ γ^-1 ||g||_(2,π) ≤ 2 γ^-1 ||p||_(2,π).
Hence ||u−mean_π u||_∞≤2γ^-1 sqrt(π_max/π_min)||p||_2≤C_γ||p||_2. Averaging the defining equation against π gives Σ π_x p_x f_x =Σ π_x p_x(Pu)_x; thus actual exit expectation from any x differs from the normalized π p-weighted f-average by at most 2C_γ||p||_2. But
 π_x p_x = w_x/[S(1+w_x/d_x)].
The factor 1/(1+w_x/d_x) belongs to [1/(1+w_max/2),1], so after normalization, its law differs in TV by at most C w_max from the desired weights w_x/s. Therefore actual exit law TV error≤C_γ||p||_2+C w_max uniformly any entry vertex. If s≤D and w_max≤(i+1)^(-8), then ||p||_2²≤(1/4)D w_max, giving the same error η_i≤C(i+1)^(-4) as in the parent. Pushforward by destination preserves the inequality.

For holding until an epoch under any time-dependent exit weights bounded by initial w_x^0, couple path up to first exit to immortal P-walk killed at those time-dependent hazards. A union bound on initial hazards gives at most Σ_{t<H} P^t p^0(x), for H-step deadline. By common absolute gap and π-weighted mean,
 P^t p^0(x)≤π p^0 +π_min^(-1/2)(1−γ)^t ||p^0−π p^0||_(2,π)
 ≤π p^0 +C(1−γ)^t ||p^0||_2.
Here π p^0=Σ w_x^0/[S(1+w_x^0/d_x)]≤D/(2N). Sum gives
 P(external departure by H)≤ DH/(2N)+C_γ||p^0||_2,
uniformly any initial internal vertex, and conditional on any past/arrival history if internal graph fixed and exit weights subject to the stated upper bound. Thus both the frozen exit approximation and the pre-epoch holding bound are identical in substance to the parent, including arbitrary entry port and summable errors. Degree regularity is not necessary; the stationary weighting in the exit law is essential and is accounted for explicitly.

## 4. Substitution into the audited degree-four construction

Keep literally the locally finite coarse base of parent §2 (indices i<j≤2i+1; a_|i−j|=|i−j|^-5/2; α chosen with strict slack using Li–Park Lemma6.1 and retained upward sink part), and its predetermined port counts K_ij=(max(i,j)+1)^8 per coarse edge. For each i use the gadget of §1 with sufficiently large old cubic expander size q_i to supply at least Σ_{j∼i} K_ij distinct midpoint ports and total internal size N_i=9q_i/2 satisfying N_i≥D(T_i+1)/(2 ε_i) for the chosen summable epsilon_i. Choose it after predetermined epoch T_i and future port slots known in advance; a deterministic sufficiently large expander exists for each choice. Assign ports bijectively in matching pairs for each coarse edge, all assignments disjoint. Each external matching edge weight a_|i−j|/K_ij drops once by α at epoch T_max(i,j), as before. Each internal edge unit weight forever. Every actual degree≤3 since external ports internal degree2 and nonports degree≤3. Vertex total≤3, because each individual edge≤1. Graph countable, locally finite, simple, connected.

The parent static recurrence proof is unchanged: extend compactly supported coarse cutoff constantly on each finite gadget; internal energy zero and total matching-edge weight equals original coarse conductance, decreasing freezes preserve recurrence. All edges positive. Full-prefix scheduling still uses finite union of already assigned finite gadgets; future internal sizes do not enter the stopped first future-gadget entrance law, because prescribed ports and weights into future gadgets are known. Thus choose deterministic durations with failure≤epsilon_i, independent of realized path. At T_i choose gadget size to meet required holding horizon bound, as above; arbitrary stopping-time first entry before epoch has premature exit probability at most epsilon_i+C(i+1)^(-4) by §3. Hence H_i and F_i defects summable uniformly every fixed start. Eventual synchronization gives gadget index≥scheduled epoch for all sufficiently large indices.

For frozen phase n starting from any internal vertex of gadget n, couple consecutive gadget exits to parent truncated Li–Park coarse chain; at any matching interior index i>m_n=n−floor(n/3), TV≤C(i+1)^(-4) by §3. Parent §2 shows source truncated chain absorption count expectation ≤C(n+1)^(3/2) (retained unswitched upward sink hazard ≥c(n+1)^(-3/2)). Thus chance of a mismatch before absorption ≤C(n+1)^(-5/2) by summing conditional mismatch probabilities over source unabsorbed stages. Source bounded-supermartingale backtracking probability ≤(floor(n/3)+1)^(-5/4), exact in parent truncation proof. So actual frozen gadget backtracking bound summable, uniformly in starting port/vertex. Restriction to the corresponding actual finite phase is a subset event in the frozen law since transitions through deadline identical; Markov conditional at deterministic epoch gives unconditional summable actual-stage B_n events. No global-good-event conditioning. On eventual absence of H_i,F_i,B_i and synchronization, if a phase starts in future gadget it stays held; if in current gadget, exit toward a future index occurs by deadline and prior coordinate remains>m_n, then future holding. Thus minimum gadget index throughout phase n≥2n/3 eventually almost surely; epochs→∞, actual gadget coordinate→∞. This proves desired all-start actual transience, with no further change to source timing or α.

## 5. Sharp lower degree obstruction; exact prior and line extension

Gideon Amir, Itai Benjamini, Ori Gurel-Gurevich and Gady Kozma, *Random Walk in Changing Environment*, arXiv:1504.04870, Theorem 4.4 printed p.9, https://arxiv.org/pdf/1504.04870, published Stochastic Processes and their Applications 130 (2020), 7463–7482, explicitly proves that a monotone decreasing even adaptive walk on N with recurrent initial weighted halfline and lower bound C_t≥c C_0, some c>0, is recurrent. The mathematical content below is its elementary resistance-potential argument, included to verify applicability and the precise two-sided line extension, not a first one-dimensional theorem.

Consider any fixed connected simple graph with maximum degree ≤2. It is a finite path/cycle, a one-sided ray, or a two-sided line. On finite graphs all transition probabilities along a fixed edge have uniform positive lower bound α c_0(e)/π_0(x), so finite path arguments give recurrence a.s. Fix any root on an infinite graph. Its halfline edge resistances to any infinite end sum to infinity if the initial graph recurrent: on a ray this is series resistance, and on a two-sided line the two rays from root are in parallel, so finite resistance along even one ray would imply transience of the initial network. If the root splits a one-sided ray into one finite and one infinite segment, the finite side is trivial to return from by bounded path probabilities.

For any infinite side orient its coordinates j=0,1,2,... with root0 and positive side visited until root. Fix a deterministic or conditionally fixed starting time t_0 and current position x≥1. Let C_t(j)=c_t(j,j+1) along this side. For t≥t_0, monotonicity gives C_t≤C_(t_0), and fixed-factor comparability to initial gives C_t≥α C_0≥α C_(t_0). Since initial side resistance infinite, at time t_0 it remains infinite. Choose a finite L>x such that
 Σ_{j=x}^{L−1} C_(t_0)(j)^(-1) ≥ (1/2) Σ_{j=0}^{L−1} C_(t_0)(j)^(-1).
For y∈[0,L] define F_t(y)=Σ_{j=y}^{L−1} C_t(j)^(-1). It is harmonic at interior of that segment for the current weighted nearest-neighbor walk, and nondecreasing in time. Stop at first hit of 0 or L. Then F_t(X_t) stopped at this time is a bounded submartingale (uniform upper bound α^-1 F_(t_0)(0) before the stop), as in source Theorem4.4. Stop finite a.s. by uniform positive finite-path transition probabilities on [0,L]; the process cannot escape this interval without hitting an endpoint because it is nearest-neighbor. This works on either side of the original two-sided line or ray since transitions before encountering root or L are exactly those within the oriented segment. Optional stopping yields, conditionally from x at t_0,
 F_(t_0)(x)≤ E F_tau(X_tau) ≤ P(hit 0 before L) α^-1 F_(t_0)(0).
Therefore conditional probability of eventual root hit at least α/2 uniformly for every present nonroot vertex and any starting time.

To upgrade to a.s., for fixed starting time consider event A of never hitting root thereafter. On paths still without root by integer t, the conditional probability of a future hit is at least α/2 by the just-proved bound for present state/time, so P(A | F_t)≤1−α/2 on A. The martingale convergence theorem for conditional expectations of 1_A implies P(A|F_t)→1 on A a.s., contradiction unless P(A)=0. This also covers finite sides (future hit probability one) and any deterministic or stopping start time by conditioning on its countable possible times. Thus after each departure from root a return occurs a.s. Repeated conditioning yields infinitely many root hits. Any finite path from root to a chosen vertex has a uniformly positive conditional probability of being followed, by edgewise lower transition bound α c_0(e)/π_0(v), so independent-trial not needed: repeated separated root visits give infinitely many target visits a.s. Countable intersection proves recurrence at all vertices. Consequently no degree≤2 counterexample of the claimed kind, even if vertex totals unbounded; proof is source-prior one-dimensional theorem plus straightforward exact reduction of graph components. Since our construction achieves degree≤3 together with uniform totals, the combinatorial degree bound is best possible.

## 6. Scope and audit

Check source exact Remark6.5 alternatives and Theorem4.4 degree-two obstruction prior. Parent frozen proof exact dependencies for coarse truncation, choice K_ij, scheduling and coupling; only changed parts are bounded graph replacement with a genuine absolute spectral gap (odd triangle energy), stationary-weighted expander lemmas, and port eligibility. Degree-three optimum makes this a meaningful final same-program refinement of degree-four and degree-five examples, not a separate named result or stronger α range. Our α remains some sufficiently small fixed positive (see parent); probability lane's degree-five direct construction works for every α<1/2. Uniform total bound normalized arbitrarily by constant weight scaling. No external acceptance claim.
