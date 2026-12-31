# A compact doubling self-contracted unrectifiable arc without infinite SRA subsets

## Source and claim

E. Durand Cartagena and J. T. Tyson, Metric spaces with small rough angles and the rectifiability of rough self-contracting curves, arXiv:2504.03362, https://arxiv.org/pdf/2504.03362, p.3 defines SRA(α)-free to mean a uniform finite cardinality bound and SRA(α)-full to mean the existence of an INFINITE SRA(α) subset. Definition4.1 pp.24–25 defines rough λ-self-contracted curves by d(y,z)≤d(x,z)+λd(x,y) for all chronological triples, with self-monotone meaning either self-contracted or self-expanded (orientation reversal). In §5 p.39, Question5.8 asks whether a bounded unrectifiable self-monotone curve forces the ambient space to be SRA(α) full for some 0≤α<1. The journal version DOI10.1112/jlms.70691 directly retains the question with wording "self-contracted"; it also retains the exact definition of full as an infinite subset. These distinctions matter: we answer this question negatively, not the statement with "arbitrarily large finite SRA subsets." Their Appendix A credits Hytönen with a doubling space neither SRA(α)-free nor SRA(α)-full, but it is an unbounded product of discrete levels [0,1)×N and not the compact continuous self-contracted arc of the present theorem.

Theorem. There exists a compact doubling metric space X homeomorphic to [0,1], with a continuous injective parametrization γ that is simultaneously self-contracted and self-expanded (λ=0), has infinite length, and whose ambient space X has no infinite SRA(α) subset for any 0≤α<1. In fact every exact ultrametric subset of X has at most two points, whereas for each α>0 there are arbitrarily large finite SRA(α) subsets. Thus X is SRA(0) free, but neither SRA(α) free nor SRA(α) full for every 0<α<1. Its threshold λ_0^*(X)=0 in the terminology of Question5.1. This disproves Question5.8, and excludes α=0 in the separate Question5.7 seeking an α≤1/2 for which a uniform positive rough rectifiability threshold holds in SRA-free spaces. No claim to settle positive α in Q5.7 or the prescribed Laakso space Q5.9.

## 1. Uniformly doubling interval gadgets

For each integer j≥1 take r_j=j^(−2) and ε_j=j^(−2). Define for u≥0 (continued beyond one for convenience)

    g_j(u) = u/√ε_j      for 0≤u≤ε_j,
             √u          for u≥ε_j.

This function is continuous, strictly increasing, concave (derivative drops from 1/√ε_j to 1/(2√ε_j) at the join and decreases thereafter), and g_j(0)=0. For nonnegative a,b, concavity with origin gives g_j(a)≥a/(a+b)g_j(a+b) and similarly for b, so g_j(a+b)≤g_j(a)+g_j(b). Thus

    d_j(s,t)= r_j g_j(|s−t|),   0≤s,t≤1,

is a metric on I_j=[0,1] inducing its usual topology. Its diameter equals endpoint distance r_j because g_j(1)=1. Since g_j is strictly increasing, for s<t<u both d_j(s,t)<d_j(s,u) and d_j(t,u)<d_j(s,u). The natural parametrization is both self-contracted and self-expanded. It has length r_j/√ε_j=1/j: every partition sum is at most r_j/√ε_j (g_j(u)≤u/√ε_j for u≥ε_j as well), and any partition mesh ≤ε_j attains this value exactly. For later use g_j(u)≥u on [0,1], by concavity with g_j(0)=0,g_j(1)=1.

These interval gadgets are uniformly doubling. For every u≥0,

    g_j(u/4) ≤ (1/2) g_j(u).                                     (1)

If both arguments are in the linear portion the ratio is 1/4; if both are in the square-root portion it is 1/2. In the mixed case u/4≤ε_j≤u≤4ε_j, ratio is √u/(4√ε_j)≤1/2. For any metric ball of radius R>0 in I_j centered at s, let h=1 if R≥r_j and otherwise h=g_j^{-1}(R/r_j). Its parameter interval has length ≤2h. Partition that interval into at most eight subintervals of length ≤h/4 (intersecting the ball and keeping endpoints as needed). By (1), each has d_j-diameter at most r_j g_j(h)/2≤R/2. A nonempty subinterval portion can thus be covered by a closed ball of radius R/2 at one of its points, proving a uniform doubling constant eight in the closed-ball convention. Open-ball version follows with e.g. partition into 16 pieces of diameter ≤R/4. No dimension-dependent bound is used.

Each I_j contains no infinite SRA(α) subset for any fixed α<1: an infinite subset has an accumulation point in the compact parameter interval; choose three distinct elements whose parameter span is less than ε_j. All three distances are then the same positive multiple (r_j/√ε_j) of Euclidean interval distance. Their largest side is the sum of the other two, strictly greater than max(B+αA,αB+A) for positive A,B and α<1. This argument works for any infinite subset, not just closed ones.

## 2. A compact chain with exact distances

Identify the right endpoint b_j=1 of I_j with the left endpoint a_{j+1}=0 of I_{j+1}, for all j≥1. Form the metric chain X_0 by repeated gluing at the common single point: within I_j retain d_j, and for x∈I_i and y∈I_j, i<j, put

    d(x,y)=d_i(x,b_i) + Σ_(i<k<j) r_k + d_j(a_j,y).               (2)

This is the metric amalgamation at a point on each finite prefix. For clarity if metric spaces A,B are identified at one common endpoint o, cross distances d(a,b)=d_A(a,o)+d_B(o,b) complete a metric: triangles with two points a,a' in A and b in B have d(a,a')≤d_A(a,o)+d_A(o,a')≤d(a,b)+d(a',b), and the other inequalities reduce to the triangle inequality in A (and similarly interchanging A,B). Repeating preserves all old distances, yielding exactly (2) because each intervening gadget's endpoint distance is r_k. Ambiguity of common endpoint representations is harmless since its distance to itself is zero, and to its other endpoint is r_j.

Let S_j=Σ_(k≥j) r_k, so S_j↓0. The diameter of the tail chain from I_j onward is at most S_j, by (2) and diam I_k=r_k. In particular the junction points form a Cauchy sequence, and all tail points converge to a single terminal ω in the completion. No other completion points are needed: a finite prefix is compact as a finite union of compact sets, and the tails have diameters tending to zero. Add the terminal ω with distances

    d(x,ω)=d_i(x,b_i)+Σ_(k>i) r_k,      x∈I_i,                   (3)

obtained by taking the limit in (2). The space X=X_0∪{ω} is compact, since every sequence either has infinitely many points in a finite prefix (compact subsequence) or a subsequence escaping to infinite indices tending to ω. Its natural total order has all points in earlier gadgets before those in later gadgets (identifying junctions) and ω last.

To make a continuous injective parametrization γ:[0,1]→X, assign I_j affinely in its original parameter to [1−2^(−j+1),1−2^(−j)], using the common junction value at endpoints, and set γ(1)=ω. Each restriction to a gadget is continuous, the two adjacent parameter intervals agree at their common endpoint, and continuity at parameter 1 follows from S_j→0. The map is bijective, since each gadget parametrization is bijective and only adjacent endpoints are identified. Compactness of [0,1] and the Hausdorff metric topology give a homeomorphism. Its length is infinite: for each finite J choose partitions containing all junction points through I_J and fine subdivisions attaining each gadget's length, to obtain partition sum at least Σ_(j=1)^J 1/j. These diverge.

## 3. Exact self-contraction and expansion on the full arc

For an ordered triple x≤y≤z it suffices to prove

    d(x,y)≤d(x,z),       d(y,z)≤d(x,z).                            (4)

Both inequalities are strict for distinct ordered x<y<z, as we verify. This gives simultaneous self-expansion and self-contraction, also exact ultrametric subsets have size at most two. For distinct points in one gadget, this follows from strict increase of g_j.

If x,y lie in the same earlier gadget I_i and z in a later one (or ω), then d(x,z)−d(y,z)=d_i(x,b_i)−d_i(y,b_i)>0 by strict monotonicity along the interval; and d(x,z)≥d_i(x,b_i)≥d_i(x,y), with strictness unless z is just b_i and y=b_i, impossible for distinct x<y<z. More explicitly for z>b_i the later tail contribution in (2)/(3) is positive, and if z=b_i all three can be assigned to the one gadget. If x lies in an earlier gadget and y,z in the same later I_j, similarly d(x,z)−d(x,y)=d_j(a_j,z)−d_j(a_j,y)>0, while d(x,z)≥d_j(a_j,z)≥d_j(y,z) with strictness either from x<a_j or y>a_j.

For x∈I_i,y∈I_j,z∈I_k with i<j<k, the differences are obtained from (2):
    d(x,z)−d(y,z)=d_i(x,b_i)+Σ_(i<l<j)r_l + r_j−d_j(y,b_j),
    d(x,z)−d(x,y)=r_j−d_j(a_j,y)+Σ_(j<l<k)r_l+d_k(a_k,z).
Each term is nonnegative. The first is strictly positive unless x=b_i, j=i+1, and y=a_j, giving x=y, excluded. The second is strictly positive unless y=b_j, k=j+1, and z=a_k, giving y=z, excluded. These checks handle junction representations exactly; repetitions allowed in (4) are immediate. For z=ω and earlier points in different gadgets, the first formula is unchanged and the second replaces the last two terms by the full positive tail Σ_(l>j)r_l. Thus (4) holds strictly for distinct triples also at the terminal.

It follows any exact ultrametric subset has at most two points because a triple x<y<z has unique largest side d(x,z), violating ultrametricity. Meanwhile the curve γ of §2 has infinite length and is self-contracted. For any λ<0 and any bounded rough λ-self-contracted curve with ordered partition x_0,...,x_m, fixing the final x_m and summing d(x_{i+1},x_m)≤d(x_i,x_m)+λ d(x_i,x_{i+1}) gives (−λ)Σ d(x_i,x_{i+1})≤d(x_0,x_m) bounded by the diameter. This proves rectifiability for all λ<0 in any metric space, also self-expanded by reversal. Thus λ_0^*(X)=0 (unrectifiable at zero and rectifiable below zero).

## 4. The whole compact chain is doubling

Define the backbone coordinate π:X→[0,S_1] by

    π(x)=Σ_(l<i) r_l+r_i s   for x∈I_i with parameter s,   π(ω)=S_1.

It is consistent at junctions and is 1-Lipschitz: for points in one gadget d_i≥r_i|s−t| since g_i≥u on [0,1]; cross-gadget use (2) and the same lower bound on endpoint distances, and terminal by limit. Thus any ball of radius R>0 meets only points whose π-coordinate lies in an interval W of length ≤2R.

Call a gadget large if r_j>R/8, small otherwise. The intervals π(I_j) of length r_j are consecutive with disjoint interiors. The large intervals intersecting W consist of those contained in W, at most 16 since their lengths exceed R/8, together with at most two not contained in W (straddling its ends). Therefore the ball meets at most 18 large gadgets (even endpoints counted; if an endpoint coincides with the boundary, only one interval on each side can just meet without interior). In each large gadget choose any point of the ball intersection; every other point of that intersection is at distance ≤2R within that gadget (its internal metric is its subspace metric). Two iterations of the uniform gadget doubling cover the radius-2R ball in that gadget by at most 8² balls of radius R/2. These are also balls in X restricted to the gadget, hence cover the relevant points.

For small gadgets and the terminal, subdivide W into at most eight intervals of length ≤R/4 (use closed subintervals, overlaps harmless). Consider the points of the original ball lying in small gadgets or at ω, with π-coordinate in one such interval. If two points are in the same small gadget their distance is at most R/8. Otherwise (2) and the endpoint upper bounds d_i(x,b_i)≤r_i, d_j(a_j,y)≤r_j give

    d(x,y)−(π(y)−π(x))
       =[d_i(x,b_i)−r_i(1−s_x)] + [d_j(a_j,y)−r_j s_y]
       ≤ r_i+r_j ≤ R/4.

For the terminal just omit its endpoint term. Hence d(x,y)≤R/4+R/4=R/2. This applies also at a junction assigned to any incident small gadget; points at large gadget junctions may already be covered in the large-gadget part. Each nonempty small-gadget subinterval portion has diameter at most R/2 and is covered by a ball of radius R/2. Along with the large-gadget cover this gives a uniform doubling bound 18·64+8 in closed-ball convention (constants not intended sharp; as usual closed-ball doubling implies open-ball doubling with larger constant by applying the bound to closed balls twice to get strictly smaller radii). Thus X is compact doubling.

## 5. No infinite SRA(α) subset at any α<1

Fix α∈[0,1) and suppose F⊂X is infinite. If F has infinite intersection with one gadget, §1 supplies a triple violating SRA(α). Otherwise the indices of gadgets containing points of F are unbounded. Ignore ω if present, and choose a fixed point x∈F in an early gadget I_i. For arbitrarily large j>i choose y∈F∩I_j. Then d(x,y)→d(x,ω)>0 by tail diameters, while all distances between points of tail j are at most S_j→0. Let T_j=Σ_(l>j)r_l; because r_j=1/j², T_j≥1/(j+1) from the integral bound, so r_j/T_j→0. Choose j so large that

    r_j < (1−α)T_j/2         and         d(x,y)>S_j.

Then pick a point z∈F from a sufficiently later gadget I_k such that Σ_(j<l<k)r_l≥T_j/2, possible by unbounded indices. From (2), d(y,z)≥T_j/2 and d(y,z)≤S_j<d(x,y). Also exact subtraction of the three cross distances gives

    d(x,y)+d(y,z)−d(x,z)=d_j(a_j,y)+d_j(y,b_j)−r_j∈[0,r_j],

using the metric triangle inequality and each endpoint distance ≤r_j. Hence

    d(x,z)≥d(x,y)+d(y,z)−r_j > d(x,y)+αd(y,z).

Since d(x,y)>d(y,z) and α<1, the right side is the maximum of the two allowed SRA(α) expressions. The triple fails. Therefore F cannot be SRA(α), proving that X is never SRA(α) full for α<1 even though γ is bounded, continuous, exactly self-contracted and unrectifiable.

## 6. Arbitrarily large finite SRA subsets for all positive α

For any α>0 choose 0<θ<1/2 with θ/(1−θ)≤4α². For a prescribed integer M consider the finite parameter set {θ^i:1≤i≤M} in [0,1]. For any three increasing parameters u<v<w the adjacent gaps A=v−u and B=w−v satisfy A/B≤θ/(1−θ): v≤θ w, A≤v and B≥(1−θ)w, so A≤B. In the square-root metric the sides are √A≤√B<√(A+B), and
    √(A+B)−√B = A/(√(A+B)+√B) ≤ A/(2√B)
                       = (1/2)√(A/B)√A ≤ α √A.
Thus this finite set is SRA(α) for the square-root metric. Choose j sufficiently large that ε_j is below the minimum positive gap of the fixed parameter set. Its distances in gadget I_j are then exactly r_j times the square-root distances, so it is SRA(α) within X. Since M is arbitrary, X is not SRA(α) free for any α>0. Together with §3 and §5, this proves the asserted exact phase (SRA0-free, neither free nor full at positive α), compatible with the main rectifiability theorem of Durand Cartagena–Tyson.

## Scope and priority

Full negative Q5.8 in original and journal formulations. The metric space is compact, doubling, and homeomorphic to an interval, with a continuous injective both-orientation exactly self-monotone parametrization, not just a discrete sequence or a rough λ>0 example. We specifically distinguish infinite SRA subsets from arbitrarily large finite subsets, as the source does. Source Appendix A Hytönen neither-free-nor-full example is credited as adjacent but not this claim. Own exact source2504.03362 prior to our own separate companion packets returned zero; raw WRS/AIRR source and SRA terms zero. Recent and historical directed Q5.8/self-contracted/no infinite SRA compact counterexample searches returned only the source question and its current journal version, not this theorem. Independent priority/cold requested. No claim about the prescribed Laakso graph or positive α in Q5.7.
