# Edge-skeleton reconstruction without edge directions: an unconditional exponential oracle lower bound

Candidate research note, 27 December 2026. Proof-ready for independent mathematical and source-priority audit. No claim of accepted resolution or external priority.

## 1. Source and exact question

Ioannis Z. Emiris, Vissarion Fisikopoulos, Bernd Gärtner, "Efficient edge-skeleton computation for polytopes defined by oracles," J. Symbolic Computation 73 (2016), 139–152, DOI 10.1016/j.jsc.2015.06.001, arXiv:1412.3987. Direct published author-hosted PDF https://vissarion.github.io/publications/EFG15_JSC.pdf, §5 printed p.151, gives a total polynomial-time algorithm with supplied edge directions and then explicitly asks for the problem without them. The immediately preceding open question, concerning a strongly total polynomial-time algorithm with directions, is separate and not answered here.

The relevant source model is explicit. Section 1 (p.140) asks for vertex coordinates along with graph edges. Section 1.2 (p.142) assumes an implicit H-representation with a known uniform bound on individual inequality encoding length and no restriction on their number. Section 2 Definition 2 (p.143) calls this well-described and sets the input encoding parameter to dimension plus that bound. The exact optimization, violation and separation oracles in Section 2 are used below. In particular the oracle is a black box, not access to its source code or hidden explicit description. Total polynomial means polynomial in these input parameters and output size, not in an unavailable list of all facets.

**Theorem.** In this unrestricted black-box model without edge directions, there is no total polynomial-time algorithm for exact vertex or edge-skeleton enumeration. This remains true if the algorithm has simultaneous access to exact optimization, exact strong separation, violation and membership oracles, even with polynomial-time implementations, a common explicit polynomial facet-encoding bound, a common inner and outer ball, full dimension, integral vertices of polynomially bounded magnitude, and a promise of at most 2d+1 vertices in dimension d>=2.

More precisely, any deterministic exact algorithm requires at least 2^d calls on one fixed instance having exactly 2d vertices. Any randomized algorithm correct with probability at least 1-eta for each legal oracle instance, where 0<=eta<1/2, must make at least (1-2eta)2^d expected calls on this same fixed instance. These assertions are unconditional information-theoretic lower bounds; they impose no bound on computation between queries. Even a promise of an exactly known vertex count 2d+1 does not save coordinate enumeration: deterministic worst-case calls are at least 2^d-1 and fixed bounded-error randomized worst-case expected calls are Omega(2^d).

The elementary construction is explicitly prior-derived (see §7): Goyal–Rademacher already used cross-polytope facet peaks for learning convex bodies, and Kaibel–Weltge used hiding sets for relaxation complexity. The contribution here is the exact oracle impossibility in the source's specific output-sensitive model, including simultaneous exact strong oracles, small explicit integer outputs, and randomized bounds, not the invention of facet peaks.

## 2. An integer family with exponentially many disjoint alternatives

Write d>=2, R=2d^2, a=2d+1, and S={-1,+1}^d. Let

\[
 P=\operatorname{conv}\{\pm R e_i:1\le i\le d\}
   =\{x:\|x\|_1\le R\}
   =\{x:t\cdot x\le R\quad\forall t\in S\}.
\]

For each s in S define y_s=a s and Q_s=conv(P union {y_s}). The following strict inequalities hold:

\[
 s\cdot y_s=ad=R+d>R,\qquad
 t\cdot y_s=a(d-2\,\mathrm{Ham}(s,t))\le a(d-2)<R\quad(t\ne s).
\]

Also for s!=t,

\[
 \left\|\tfrac12(y_s+y_t)\right\|_1
 =a(d-\mathrm{Ham}(s,t))\le a(d-1)=R-d-1<R .
\]

Thus y_s violates only the s-facet of P, and the midpoint of any two distinct extra vertices is strictly inside P. In particular Q_s is contained in all the old facet halfspaces except possibly s. Any x outside P violates at least one old facet, and can be in at most one Q_s. More generally any one valid halfspace containing P can exclude at most one y_s, since otherwise the midpoint of two excluded points would also be excluded.

The vertex set of P is exactly the displayed 2d axis vertices. Every one remains a vertex of Q_s: objective +e_i or -e_i uniquely exposes it because a<R in d>=2. The new point y_s is uniquely exposed by objective s. Hence Q_s has exactly 2d+1 vertices. Each pair Q_s,Q_t is distinct, and each is distinct from P. All are full-dimensional and satisfy

\[
 (R/\sqrt d)B_2^d\subseteq P\subseteq Q_s\subseteq [-R,R]^d\subseteq R\sqrt d B_2^d.
\]

For common rational geometric bounds one may instead use R/d as inner ball radius and dR as outer radius. All vertices are integral with coordinates of magnitude at most R. The explicit V-list is O(d^2 log d) bits and even the naive full edge set list is polynomial in d: at most binom(2d+1,2) unordered vertex pairs. Consequently the coordinate and edge output lengths are polynomial, despite the input cross-polytope's exponential number of facets.

The rational facet complexity is polynomial, uniformly. One way to see this without relying on the unknown number of facets is that every facet has d affinely independent integer vertices with coordinates bounded by R. The augmented matrix of these vertices has d rows and d+1 columns, with last column 1. A nonzero null vector is given by its signed maximal minors; after choosing sign, it gives a supporting inequality. Each such integer coefficient has magnitude at most d! R^d, so individual coefficient bit length is O(d log d), and total inequality encoding length is O(d^2 log d). A common explicit larger polynomial bound may be supplied for all instances.

For completeness strong separation can be implemented inexpensively for Q_s: retain all t-facets with t!=s, replace the s-facet by the d inequalities
\[
 a\sum_{i\ne j}s_i x_i+(d+1)s_j x_j\le aR,\quad j=1,\ldots,d.
\]
Here the hyperplanes pass through y_s and the d-1 corresponding vertices of the old s-facet; direct substitution proves every vertex satisfies each. Conversely, if x satisfies all the unchanged facets but is not in P, then s·x>R. Set z_i=s_i x_i and Z=sum z_i. The d new inequalities give aZ-d z_j<=aR, i.e. z_j>=a(Z-R)/d>0. With theta=(Z-R)/d, summing yields Z>=da theta=(R+d)theta; since Z=R+d theta, this forces theta<=1. Now write x as theta y_s plus the combination of s_i R e_i with coefficients (z_i-a theta)/R>=0. Their sum is (Z-da theta)/R=1-theta. Hence x belongs to Q_s. This proves the H-description. A largest violating old facet is found by maximizing a sign dot product; if a maximizing sign equals the excluded s, choose the best single-coordinate flip instead. Test the d new inequalities. Thus the oracle can be implemented by direct rational arithmetic in polynomial time; no exponential facet listing is required. Equivalently, the explicit short V-list permits a rational LP separation routine.

## 3. Fixed consistent oracle transcripts

The exact oracles accept rational query vectors and return exact answers. We allow the algorithm to choose each query type adaptively. Fix one deterministic collection of base oracles for P, as follows.

- OPT(c): maximize c·x, returning a vertex p(c) of P, chosen by a fixed lexicographic rule.
- VIOL(c,b): if c·p(c)>b return p(c); otherwise report that there is no violating point. If the convention instead asks for a weak inequality, make the analogous comparison including equality.
- SEP(x): if x is in P report membership; otherwise let t(x) be a deterministic maximizing sign vector for t·x=||x||_1 and return t(x) as strict separator, with supporting threshold R if required.
- MEM(x): answer membership.

The optimization oracle may return an optimal value along with its point. The source permits an arbitrary maximizing point, so our vertex choice is legal.

For each s construct a fixed oracle collection on Q_s, agreeing as much as possible with these base answers.

OPT: if c·y_s<=h_P(c):=c·p(c), return p(c), which is still an optimizing vertex. Otherwise return y_s. Thus a base OPT call has a different answer for at most one s, by the midpoint condition. At ties the old vertex is a legal answer. Even if one requires a common canonical lexicographic optimum, the same at-most-one conclusion persists: for c≠0 the strict interior midpoint excludes two distinct y_s with c·y_s>=h_P(c), and at c=0 the lexicographically first vertex is -Re_1 for every Q_s.

VIOL: keep the base positive witness whenever it exists, since P⊆Q_s. If the base reports none, only a new violating point y_s can change this answer; there is at most one such s by the same midpoint argument. If the threshold convention is weak, a base negative response means h_P(c)<b and again two new qualifying points cannot exist. Additional optimal-value data, if required, can be coupled through OPT.

SEP: whenever the base reports membership, the answer remains true on all Q_s. For x outside P, keep the base separator t(x) on every Q_s with s≠t(x): indeed t(x)·z<=R<t(x)·x for all z∈Q_s. Only the one exceptional sign s=t(x) can force a different answer. In that case use the explicit rational H-description above to answer membership or provide a strict separating inequality. For a normalized separator divide by its infinity norm. The unchanged base separators already have infinity norm one. Moreover they are actual supporting facet inequalities of the Q_s for s≠t(x), because the old facet remains contained in Q_s and retains dimension d-1. Thus the argument even allows an oracle required to return an actual violated facet rather than merely any strong separator. If an optimal separating hyperplane in a specified geometric metric were required, that would be a different oracle from the source's.

MEM: retain the membership answer unless x is in Q_s\P, which can hold for at most one s since such an x violates an old facet.

All four base oracles and all four oracles for each alternative are fixed functions, not adversarially modified over time. Each collection is internally consistent with the specified polytope, and the oracle's permitted tie rules are fixed. For any input and any one query type, at most one alternative has an answer that differs from the base oracle's answer. This holds without limiting the query precision. In particular arbitrarily complicated directions do not allow one to test many hidden facets at once.

## 4. Deterministic and randomized lower bounds

Run any exact deterministic algorithm on the base instance P with the specified oracle collection. Suppose it stops after T calls. Let D be the union of the alternative indices on which at least one answer along this transcript differs from the base oracle answer. Section 3 gives |D|<=T, independent of adaptivity.

If T<2^d, select s not in D. On Q_s every query and answer coincides along this entire run by induction on the call number. Hence the algorithm stops at the same time with the same output for P and Q_s. The correct vertex lists differ, as do even their vertex counts. This is impossible. Therefore T>=2^d.

For randomized algorithms let eta<1/2 and couple the runs on P and Q_s using identical internal random coins. If the expected number of calls on P is infinite there is nothing to prove; otherwise the base run stops almost surely. For each s define D_s to be the event that some base-transcript answer differs from the corresponding Q_s answer before the base stops. On D_s^c all transcripts and outputs coincide. The base run succeeds with probability >=1-eta, and the alternative run succeeds with probability >=1-eta. By the union bound these successes occur simultaneously with probability >=1-2eta, and simultaneous success forces D_s. Therefore

\[
 (1-2\eta)2^d\le\sum_{s\in S}\Pr(D_s)
 =\mathbb E\left[\sum_{s\in S}{\bf1}_{D_s}\right]
 \le\mathbb E[T].
\]

This is a worst-instance expected lower bound, not merely an average under a random hard input, and it applies to Las Vegas exact algorithms (eta=0).

Since d, the common known facet bit bound, vertex coordinate bit sizes and the entire edge-skeleton output length are polynomial in d, this contradicts any total polynomial-time exact algorithm in the unrestricted model. In particular the impossibility is even stronger than the failure of strongly polynomial computation. It does not depend on P versus NP.

## 5. Exactly known count promise

For the coordinate enumeration required in the source, the lower bound persists even if the algorithm is told the number of vertices, and hence restricted to the subfamily {Q_s:s∈S}, all with 2d+1 vertices. These polytopes are congruent via coordinate sign flips, so even their edge counts and abstract combinatorial types are the same.

Put M=2^d. Simulate the algorithm with any fixed internal random tape against the reference P oracle, while giving the extra promise that the unknown input is a Q_s. Although P is not now a valid promised input, the simulation is just a deterministic transcript. After q calls at most q indices could have deviated. If the simulated run stops at or before q, all untouched inputs give the same output, and at most one of them can be correct. If the simulated run does not stop by q, no untouched input can stop before that. In the latter case the simulation might instead diverge between queries; then all untouched inputs diverge as well, which contributes no success. Thus at most q+1 indices s have a correct output within q calls, for each random tape. For deterministic exact enumeration, any q<M-1 cannot cover all candidates and the worst instance requires at least M-1 calls.

For a randomized algorithm, sample s uniformly and its tape independently; let T be the actual call count. The counting inequality gives
\[
 \Pr(\text{correct and }T\le q)\le(q+1)/M .
\]
Assuming finite expected calls and per-instance success >=1-eta, this implies
\[
 \mathbb E T\ge q\Pr(T>q)
 \ge q\bigl(1-\eta-(q+1)/M\bigr).
\]
Take q=floor((1-eta)M/2), yielding a positive dimension-independent multiple of M for fixed eta<1/2 as d increases. The expectation averaged over all s lower-bounds the worst-instance expected cost. This result concerns the embedded skeleton with coordinates. An oracle task asking only for the unlabeled abstract graph under this last restricted promise would be trivial, since all Q_s are congruent.

## 6. General facet-by-facet certification interpretation

There is a matching structural principle behind this example. Let K be any known full-dimensional rational polytope with f facets a_j·x<=b_j, irredundantly listed for the purpose of analysis. Choose p_j in the relative interior of facet j, for example the average of d affinely independent rational vertices of that facet. Then a_i·p_j<b_i for i≠j. For every j≠k, the midpoint of p_j,p_k is strictly interior to K, because at least one of the points is strict for each facet inequality. Take y_j=p_j+delta a_j with a common sufficiently small positive rational delta. There are finitely many strict conditions and by continuity a sufficiently small delta ensures y_j still satisfies every other facet strictly, violates its own facet, and every pairwise midpoint is strictly interior. Let K_j=conv(K union {y_j}). These polytope alternatives have at most one additional vertex and are rational. The exact same oracle argument gives a deterministic f-call lower bound for distinguishing K from its f one-peak superpolytopes, and (1-2eta)f expected calls on K for randomized error <=eta. Sufficiently large common finite facet-bit bound must allow all alternatives; this general statement does not assert a bound for any preassigned unusually tight bit parameter.

Conversely, when the explicit candidate K is supplied and the unknown polytope Q is promised to contain K, the f facet objectives suffice to decide whether Q=K. Query h_Q(a_j) and compare to b_j. All h_Q(a_j)<=b_j imply Q⊆K and hence equality; any strict violation disproves equality. Thus f is the exact deterministic query cost on K for this promised family. This supplies an explanatory separation: checking a candidate V-polytope against an optimization oracle can require exponentially many calls in its vertex-list size even when candidate K is explicitly known. It is not solely a difficulty finding the initial vertices.

This certificate is consistent with classical incremental beneath-beyond methods output-sensitive in BOTH the vertex and facet counts, such as Emiris–Fisikopoulos–Konaxis–Peñaranda arXiv:1108.5985 (output-sensitive oracle calls per vertex and per facet). The present bound shows why the facet count cannot uniformly be replaced by a polynomial of the vertex and edge counts without further information. It also leaves entirely open the source's separate strongly total polynomial question when a superset of edge directions is provided, or structured classes admitting stronger oracle information.

## 7. Prior evidence and appropriate claims

1. Source: EFG journal 2016 §5 p151 explicitly states the no-edge-direction open question alongside the strong-polynomial question. Section 2 Definition 2 permits arbitrary number of hidden H inequalities and a known bound on individual bit length. The theorem answers the general output-sensitive interpretation negatively, not the mere possibility of reconstructing a polytope using finitely many queries; such reconstruction was already known.
2. Navin Goyal and Luis Rademacher, "Learning convex bodies is hard", arXiv:0904.1227v1 (2009), §3.1 Proposition 3 pp4–5 https://arxiv.org/pdf/0904.1227. The inner family is explicitly a cross-polytope augmented by arbitrary subsets of outward peaks at scaled facet centroids, and the paper proves convexity even with maximal scale d/(d-1). Their §4 uses random and membership query indistinguishability for approximate reconstruction in volume/symmetric-difference distance. Our integer one-peak construction is a smaller strict-midpoint version of this prior geometry; the proof here transfers it to exact strong optimization/separation/violation and small geometric skeleton output.
3. Volker Kaibel and Stefan Weltge, "Lower Bounds on the Sizes of Integer Programs Without Additional Variables", arXiv:1311.3255 §4 Definition 1, Proposition 7 p9, https://arxiv.org/pdf/1311.3255. Their hiding-set condition is precisely that the segment between distinct external candidates intersects the base convex hull. Their proof that no valid halfspace excludes two candidates is the geometric information bottleneck used here. Their objective is the minimum number of inequalities in lattice relaxations, not edge-skeleton reconstruction. Both precedents are expressly credited.
4. I. Emiris, V. Fisikopoulos, C. Konaxis, L. Peñaranda, "An output-sensitive algorithm for computing projections of resultant polytopes", arXiv:1108.5985, 2013, Int. J. Comput. Geom. Appl. 23,397–423. Explicit vertex-and-facet output reconstruction is already possible with one oracle call per vertex and facet. This is not a contradiction.
5. Current indexed exact-title/source-ID searches of the live project repository (1412.3987 and author/title variants) returned no matches before this freeze. Conventional searches for exact optimization/strong-separation oracle vertex-enumeration lower bounds, facet spikes, hiding sets, and source author followups returned the source and the cited related works, but no directly equivalent published exact skeleton impossibility statement. The author's directly accessible thesis summary also reiterates the oracle/edge-direction setting. Targeted indexed WRS/AIProofWatch/Hexagon/Zenodo exact ID searches produced no exact resolution. These negative searches are provisional, not a guarantee of first priority or expert acceptance. The geometric mechanisms are established prior art, and this should be described as a prior-aware, source-specific oracle lower-bound transfer even if no earlier full theorem is located.
6. No claim is made that edge-skeleton enumeration from an explicit H- or V-representation is computationally hard in this sense, or that a problem-specific algorithm cannot exploit oracle implementation details. No claim is made about a stronger nonstandard oracle giving entire optimizer faces, nearest boundary points or access to the full defining facets; the theorem relies on the exact black-box models explicitly stated above.

## 8. Independent audit checklist

- Check actual journal §5 wording and §2 conventions against the exact output-sensitive interpretation, particularly permitted arbitrary optimizer and strict separator.
- Verify d>=2, strict midpoint identity, all old vertices exposed, all alternatives distinct, and integer facet coefficients. Check the new facets by substitution and the reverse convex-combination proof.
- Reconstruct each of the four fixed coupled oracles. Verify validity for equal objective values and weak/strict violation threshold; SEP returns genuine strict inequality for all but the unique potentially changed alternative.
- Verify adaptive deterministic indistinguishability and randomized pairwise identical-coin coupling. No distributional assumptions or computational complexity hypothesis are needed.
- Verify the known-count restricted promise argument uses the reference transcript only as a deterministic simulation and counts at most one correct untouched output.
- Independently compare known Goyal–Rademacher and Kaibel–Weltge constructions and check exact-source followups, specialist archives and current public repository again before claiming novelty.
