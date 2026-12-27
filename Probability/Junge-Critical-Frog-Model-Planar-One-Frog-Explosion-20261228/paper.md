# One frog per site suffices for almost sure explosion in the planar critical frog model

Two independent internal mathematical/source audits passed; specialist priority coverage incomplete and external review unconfirmed.

## 1. Source and precise scope

Matthew Junge, *Critical percolation and A+B → 2A dynamics*, arXiv:1906.00988v1 (3 June 2019), https://arxiv.org/pdf/1906.00988v1, published J. Stat. Phys. 181 (2020), 738–751, DOI10.1007/s10955-020-02597-x. Direct preprint §1.1 PDF page 3 (index2), immediately following Theorem1, conjectures that the critical frog model with one frog per site explodes on both unoriented and oriented integer lattices in all d≥2. Theorem1 proves the unoriented square lattice with m=4, oriented square lattice with m=2 under a critical-exponent hypothesis, and regular trees with m=1. Here we settle the unoriented square lattice m=1 unconditionally, hence every integer m≥1 there by monotonicity. This is the full planar unoriented instance, not the complete all-dimensional/oriented conjecture. No higher-d or oriented lattice assertion, no continuum Brownian-frog assertion, no exact explosion-time law.

The source model on Z² is independent critical bond percolation p_c=1/2 with one sleeping frog per vertex. At time zero awaken the entire zero-edge cluster of the origin. Each awakened frog starts independent rate-one continuous-time simple symmetric nearest-neighbor walk; each visited sleeping vertex awakens its entire critical percolation cluster. Explosion means a.s. some finite time by which infinitely many vertices are activated (or equivalently finite pre-explosion accumulation of activation times). The source's finite m=4 proof assigns separate frogs to each incident edge and couples to independent symmetric first-step costs. That argument does not immediately work at m=1 because a frog cannot make multiple independent first steps.

Our new mechanism samples an exponential race of four directed clocks at each frog's home vertex. The undirected auxiliary edge costs remain i.i.d., although most nonzero edges are not actual first-step edges. We show nevertheless that a finite-cost infinite invasion-constrained geodesic can be selected whose entire sufficiently distant positive-cost suffix consists of actual compatible first jumps. The key is a local mixed-arm conditioning observation: conditioning an edge on a disjoint mixed four-arm witness can amplify the chance that a neighboring edge lies in the tiny near-critical middle interval by only a bounded factor, because that neighboring edge can be promoted/demoted to one of the extreme colors without destroying the witness. Therefore competing clock failures are summably rare on candidate geodesic edges. This is not iid stochastic domination by the actual frog transition field.

Direct priority: Damron, Lam and Wang, *Asymptotics for 2D Critical First Passage Percolation*, arXiv:1505.07544v2, https://arxiv.org/pdf/1505.07544, Ann. Probab. 45(5) (2017), 2941–2970, DOI10.1214/16-AOP1129, §2.1 and §2.2 Eqs(2.4)–(2.6), Lemmas3.2–3.3 are essential earlier invasion/geodesic estimates used below, explicitly credited. Their i.i.d. FPP criterion alone does not prove one-frog explosion: the auxiliary clocks can conflict. Theorem1(i) of Junge uses these estimates for four distinct frogs; we retain that prior and solve the competing first-step restriction differently. The direct author homepage https://www.mathjunge.com/ all-articles list through 2026 (lines66–377) lists original source item24, later tree drift, frog death and other ARW work but no exact planar one-frog explosion follow-up. The published bibliographic record and abstract directly checked; journal full text unavailable through current web tool, so precise conjecture quote location is the arXiv v1. Focused recent title, author, one-particle, exact source ID and indexed specialty archive queries did not identify an exact settlement; direct specialty catalog coverage incomplete. Live repository exact arXiv1906.00988 search zero at start. The related 2026 model PMDLA (arXiv2610.19622) uses Poisson occupation cluster engulfment in a different diffusion-limited aggregation system, not this critical sleeping-frog process; ordinary continuous-time frog explosion on Z with heavy-tailed particle counts is distinct. No first-priority claim.

## 2. Exact exponential-race coupling

On each undirected nearest-neighbor edge e={x,y}, sample independently a Bernoulli B_e of parameter p_c, two independent exponential variables C_{xy},C_{yx}, each rate 1/4, and an auxiliary U_e uniform on (0,1). All these random variables are mutually independent across edges and within an edge. The critical bond configuration is B_e=1.

At each vertex x define its frog's first holding time H_x=min_{y~x} C_{xy}, and first displacement to the unique neighbor attaining that minimum. Ties have probability zero countably simultaneously. The exponential race gives H_x∼Exp(1) and argmin uniform on the four neighbors independent of H_x. Since distinct vertices use disjoint directed clocks, their first holding times and directions are independent. Percolation is independent of all these. Give each frog all subsequent jumps and holding times via fresh independent standard randomness. This exactly realizes the source CFM(Z²,1), not a process with multiple first jumps.

Define auxiliary undirected cost
 w_e=0 if B_e=1,
 w_e=max(C_{xy},C_{yx}) if B_e=0.
These costs are independent across undirected edges, with common distribution
 F(t)=p_c+(1−p_c)(1−e^{−t/4})² for t≥0; F(t)=0 for t<0.
In particular F(0)=p_c, F is strictly increasing on t>0, and F(+∞)=1. For p sufficiently close to p_c from above,
 t(p)=F^{-1}(p)=−4 log(1−sqrt[(p−p_c)/(1−p_c)]) ≤C sqrt(p−p_c).
Set the uniform invasion mark ω_e=p_c U_e on B_e=1 and ω_e=F(w_e) on B_e=0. Conditional on B_e=0 the continuous maximum law transforms to uniform (p_c,1). Therefore ω_e are i.i.d. uniform on (0,1), B_e=1 iff ω_e≤p_c and w_e=F^{-1}(ω_e).

Call a positive-cost edge *good* if C_{xy}=H_x and C_{yx}=H_y, otherwise bad. A critical-open edge needs no such condition. If x becomes activated at time τ(x), then for a good edge e={x,y}, the frog home x jumps to y at absolute time τ(x)+H_x≤τ(x)+w_e, regardless of whether some other frogs previously visited y. Hence τ(y)≤τ(x)+w_e, and the same in reverse. For zero edges τ(y)=τ(x) because the entire critical cluster activates simultaneously. These deterministic inequalities apply before any explosion. No independence of good-edge indicators is claimed: neighboring positive good edges cannot meet since each frog has only one first hop.

## 3. Earlier precise planar invasion estimates

We recall only published estimates from Damron–Lam–Wang (DLW), with their uniform marks on undirected edges. Let B(R)=[−R,R]²∩Z² and E(B(R)) its internal edges. I is their invasion cluster grown from the origin, adding at each step lowest-mark edge in the edge boundary of the current explored graph. Use their definition §2.1: edge boundary includes all unadded edges incident to a current vertex, even when both endpoints already explored. Almost surely the critical pc-open clusters are all finite; I is infinite connected. If a vertex of I is in a pc-open cluster then all edges of that cluster belong to I. Indeed any still unadded incident zero-edge would remain available at all later times, forcing the infinite sequence of remaining invaded edges all to have mark≤pc; since there are finitely many currently explored vertices at any finite time, this would confine future invasion to finitely many finite critical clusters, impossible. Induct on the edges of any fixed pc-open path. This is the precise version of DLW §2.1 first bullet; it also justifies substituting a zero path in a constrained invasion geodesic.

For integer j≥0 define
 \hat p_j=sup{ω_e:e∈I and e∉E(B(2^j))}.
Let L(p), p>pc, be DLW's finite-size correlation length (§2.2). For integer m≥1 put p_m=min{p:L(p)≤m}. The following are direct DLW citations, with constants absolute independent of m,j,p:
(i) Eq(2.4): c m ≤ L(p_m) ≤ m.
(ii) Eq(2.5): p_m−pc ≤m^{-ε_0} for some ε_0>0 and all m≥2.
(iii) Eq(2.6): P(\hat p_j>p) ≤ C exp(−c 2^j/L(p)), p>pc.
No numerical critical exponent is assumed, and no new near-critical scaling theorem is needed.

Write E_k=E(B(2^{k+1}))\E(B(2^k)), k≥0, with the remaining finite near-origin edges separately. For e in this shell, pick its endpoint e_x as in DLW (leftmost or bottommost). Let A_e(r,p) be the event defined at DLW p9 (PDF index8) lines611–620: mark ω_e∈(pc,p], two vertex-disjoint p-open primal arms from the endpoints of e to boundary at distance r about e_x, two vertex-disjoint pc-closed dual arms from the endpoints of the dual edge to the corresponding dual boundary. Define N(r,R,p) as the count of these edges e in E(B(2R))\E(B(R)). DLW Lemma3.3 p11 (PDF index10) gives for L(p)<r≤R:
 E N(r,R,p) ≤ C (R/L(p))².
In fact they give all factorial moment bounds, but we use only first moment. Their input is Lemma5.1 of Damron–Sapozhnikov–Vágvölgyi, *Relations between invasion percolation and critical percolation in two dimensions*, Ann. Probab.37 (2009), 2297–2331, arXiv:0806.2425, also explicitly credited.

We will need the stronger witness event A'_e(r,p)⊂A_e(r,p) where the two primal arms and two dual arms do not cross each other, and all arms avoid e and its dual except their respective starting endpoints. In particular no edge variable f≠e is required to be simultaneously p-open and pc-closed by one fixed witness. This is the actual conclusion of the proof of DLW Lemma3.2 (pp10–11, PDF indices9–10, lines657–694), including the sentence that the two pc-closed dual paths are disjoint from the primal paths and e.

For clarity, the geometric reason in our use is the following. For n≥1 choose a simple minimum-w_e-cost path γ_n in I∩B(2^{n+1}) from origin to ∂B(2^{n+1}); choose any deterministic tie rule. Such a path exists by infinite connectedness. Suppose e is a positive edge of γ_n in shell E_k and n≥k+1, k≥3. Set R=2^k, r=2^{k−2}. The box B(e_x,r) omits both endpoints of γ_n and lies inside B(2^{n+1}); every edge in it is outside B(2^{k−2}) because ||e_x||∞≥R (up to harmless one lattice step), and r=R/4. On \hat p_{k−2}≤p, the parts of γ_n on each side of e give two disjoint p-open primal arms out to radius r (take their first exit portions). If there were a pc-open path joining these two primal arms inside the box, all its edges would belong to I, by cluster closure above, and could replace the portion of γ_n containing e. Removing loops gives a path in the same admissible graph with strictly smaller cost (zero replacement drops at least the positive e and introduces no positive edge). Contradiction. The planar dual crossing alternative used in DLW Lemma3.2 now gives two pc-closed dual paths from the endpoints of e^*, into the two sides of the primal crosscut consisting of the two arms plus e, to the dual boundary, disjoint from each other and the primal crosscut. Otherwise the separating region without such dual crossing has a pc-open primal bridge joining the two arms, by ordinary rectangle/disc primal-dual crossing duality. This is precisely the local topological step from source proof, not additional arm-probability estimate. Thus A'_e(r,p) holds. We use the more conservative \hat p_{k−2} rather than only shell E_k maximum, ensuring all local arms are p-open even when box extends inward. All boundaries can be chosen with the same vertex/dual conventions as DLW; r integer and slack factor 1/4 absorb any one-step offset.

## 4. Local three-color surgery controls the actual first-step conflict

Fix p>pc close enough that p≤3/4, t=F^{-1}(p)≤1. The iid marks ω_e give independent category variables
 low: ω_e≤pc, probability pc;
 middle: pc<ω_e≤p, probability p−pc;
 high: ω_e>p, probability 1−p.
These are the only information used by A'_e(r,p), a finite local event.

For distinct edges e,f, let one of the two directed clocks of f be C_f. We claim the uniform inequality
 P(A'_e(r,p), C_f≤t) ≤ C t P(A'_e(r,p)).             (4.1)
The constant does not depend on e,f,r,p.

To prove condition on the categories of every edge other than f. For the resulting fixed colors, let S⊂{low,middle,high} be exactly the values of the f-category for which A'_e occurs. If middle∈S then choose any witnessing four disjoint arms with f middle. If the undirected f is used by a primal arm, its color can be changed to low; no dual arm crosses its dual. If f^* is used by a dual arm, change f to high; no primal arm uses f. If neither uses it, either change works. The status of e itself is unaffected since f≠e, and all other witness edges unchanged. Thus whenever middle∈S, at least one extreme category lies in S. (If f lies outside the witness box both obviously work.) This is the pivotal elementary point.

Let α=pc=1/2, β=p−pc, γ=1−p≥1/4. For nonempty S, the conditional probability of middle given A'_e and the other categories is, if middle allowed, β/(sum of probabilities of colors in S)≤β/min(α,γ)≤4β. If middle not allowed it is zero. If empty S the desired event has zero conditional probability. For f low, B_f=1, its directed clocks are independent of that category and of all other categories, so P(C_f≤t|low)=1−e^{−t/4}≤t/4. For f high, B_f=0 and max(C_f,C_f^rev)>t, so
 P(C_f≤t|high)≤P(C_f≤t)/P(max(C_f,C_f^rev)>t)
 ≤C_0 t
uniformly t≤1, using denominator 1−(1−e^{−t/4})² bounded below. For f middle simply bound by 1. Given f-category and others no further clock information enters A'_e. Hence the conditional probability of C_f≤t given A'_e is at most C_0 t+4β≤C_1 t, since β=(1−pc)(1−e^{−t/4})²=O(t²). Integrate over other categories to prove (4.1), without any arm-separation asymptotic, independent conditional-clock assumptions about the chosen random path, or selection bias.

If A'_e holds, e is middle so w_e≤t and both its directed clocks ≤t. If the edge is bad then some competing clock at one of its endpoints is smaller than its own directed e-clock, hence ≤t. There are at most six such competing directed clocks, belonging to f≠e. By (4.1) and union bound,
 P(A'_e(r,p), e bad) ≤6 C t P(A'_e(r,p)).
Consequently the expected number of bad eligible A'_e edges in shell E(B(2R))\E(B(R)) is at most
 6 C t E N(r,R,p) ≤C_2 t (R/L(p))²                  (4.2)
when L(p)<r≤R. The bound holds even if which edges the eventual invasion geodesic chooses depends globally on all marks, since we bound every eligible edge in the shell at once. No conditioning on the entire fine-resolution geodesic is performed.

## 5. A finite-cost infinite path with all distant positive edges good

For large k take m_k=floor(2^k/k²), p^{(k)}=p_{m_k}, L_k=L(p^{(k)}), t_k=F^{-1}(p^{(k)}), r_k=2^{k−2}, R_k=2^k. Then L_k between c m_k and m_k, so L_k<r_k eventually, R_k/L_k=O(k²). By Eq(2.5) and F-inverse bound,
 t_k≤C m_k^{-ε_0/2}≤C' k^{ε_0} 2^{-ε_0 k/2}
for all sufficiently large k. In particular p^{(k)}→pc, t_k→0, ∑ k⁴t_k<∞. Eq(2.6) gives
 Σ_k P(\hat p_{k−2}>p^{(k)}) ≤Σ_k C exp(−c 2^{k−2}/L_k)<∞.
Thus by Borel–Cantelli almost surely all sufficiently distant shells meet the required invasion weight condition.

Let N_k=N(r_k,R_k,p^{(k)}), with E N_k≤C k⁴ by Lemma3.3. Tonelli and summability give
 Σ_k t_k N_k<∞ almost surely.
By (4.2),
 Σ_k P(there exists a bad edge in E_k with A'_e(r_k,p^{(k)}))
 ≤Σ_k C k⁴ t_k<∞.
Therefore almost surely beyond a finite random index K there are NO bad A'_e edges in any shell, AND invasion weights satisfy the local maximum condition in every such shell, AND the displayed weighted count sum is finite.

On each such realization choose any simple finite minimizing γ_n as above. There are only finitely many possible prefixes of length l starting from origin in the locally finite lattice, and lengths tend to infinity with n. Iterated subsequence extraction (or König's infinity lemma) gives an infinite simple path γ starting from origin such that each finite prefix is the exact prefix of γ_n for infinitely many increasing n. Every fixed positive edge e of γ in shell k≥K appears in some γ_n with n≥k+1. Thus by the geometric argument in §3 it has A'_e(r_k,p^{(k)}), and by the shell property it is good and w_e≤t_k. The total positive edges of γ in that shell at most N_k since γ is simple. Therefore γ has finite total cost: tail at most Σ_{k≥K} t_k N_k<∞, while the finitely many inner edges contribute a finite random amount (all auxiliary costs finite). Furthermore all positive edges outside B(2^{K+1}) are good. Because γ is simple and each finite box has finitely many vertices, it eventually leaves that box for good. Delete its finite initial segment through last visit to that box. We obtain an infinite simple path η=(v_0,v_1,...) such that every edge is either critical-open or good, and S=Σ_j w_{v_j v_{j+1}}<∞.

Neither path selection nor its initial vertex needs to be independent of the frog clocks. The result is an almost sure pathwise geometric property of the preassigned environment and first jumps. The argument specifically avoids requiring every candidate edge to be a legitimate frog edge, which would be false, and avoids invoking iid FPP explosion directly for a dependent thinned process.

## 6. Transfer to the actual CFM(Z²,1)

The frog at the origin starts at time zero and follows a standard rate-one nearest-neighbor simple symmetric walk on Z², independent of percolation but not necessarily of the selected path. Its infinite preassigned trajectory visits every lattice vertex almost surely, by recurrence and irreducibility of the planar simple random walk (holding times finite and nonexplosive). This simultaneous countable property holds regardless of random v_0. If the CFM already explodes earlier there is nothing to prove; otherwise the origin frog visits v_0 at some finite time, hence v_0 is activated by some finite τ_0. (This is why we only assert unoriented planar result; no oriented or transient recurrence surrogate is being assumed.)

For each j, actual activation times satisfy τ(v_{j+1})≤τ(v_j)+w_{v_jv_{j+1}} by §2, either through critical cluster coactivation or through the single frog's actual first jump. Earlier activation of a home frog cannot invalidate the inequality: its first jump is then earlier by the same amount, so the target has already activated no later. Inductively all v_j activate by τ_0+S, unless explosion has occurred before then, which itself suffices. As η has infinitely many distinct vertices and τ_0+S finite a.s., explosion occurs almost surely.

This completes the claimed planar m=1 case, hence also m≥1 since additional frogs can only hasten activations under the usual common preassigned-path coupling. It proves more specifically that from some a.s.-finite randomly located lattice vertex there is an infinite finite-cost route using only critical-open edges and mutually compatible first steps; it does not assert explosion for the first-step-only process started at the origin (its entire root cluster could have no suitable outgoing first jump). No need to continue interacting system after explosion.

## 7. Significance and verification boundaries

The proof removes the need for four independent frogs per site from Junge's planar explosion theorem by an exact clock-race coupling and a local three-color witness repair. All probabilistic dependence is kept: the frog directions are true single first steps; the auxiliary costs alone are iid; actual valid-edge indicators are not, and their compatibility is established only on a specifically selected eventual path. Planar invasion/percolation estimates are established prior, not a new general near-critical theorem. Finite d=2 critical bond value 1/2 and absence of infinite critical cluster are classical. We use no assumed exact critical-arm exponent, no numerical simulation, and no oriented percolation critical-exponent hypothesis. No claim to solve arbitrary d, continuum analogue, exact distribution or rates. Both independent mathematical reviews reconstructed the three-color surgery, DLW geometric occurrence with the conservative annulus index, and pathwise activation with previously used frogs. Priority remains provisional pending independent current specialist search; not externally reviewed or published.