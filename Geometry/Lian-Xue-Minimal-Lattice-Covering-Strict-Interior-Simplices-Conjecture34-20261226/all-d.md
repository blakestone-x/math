# All-dimensional strengthening: strictly interior unimodular simplices in minimal lattice covering bodies, every d≥3

**Review status:** Independently checked by separate internal mathematical audit(s); original frozen source SHA256 `9d57da25ff5ddd12cbe5a3593dcfce4f85f4d69dbb7e6eb5721faff2eaa11743`. No external peer review or settled priority. 

Companion to the exact 3D counterexample to Lian–Xue arXiv2606.14584 current Conj3.4, frozen manuscript 9946B SHA6e20833437322fb6a7e65040aacc26427663516f85444284a0756c5191034c66 and exact Python arithmetic certificate. The present theorem shows the same strongest strict-interior counterexample exists in every dimension d≥3, using an elementary extension of the standard minimal-cover fiber construction of Codenotti–Freyer–Krivokuća arXiv2606.14442 Props2.8–2.9 (https://arxiv.org/pdf/2606.14442, pp10–11), fully credited. Their polytopality Theorem 2.4 and ≥2d facets Theorem 2.7 are also credited. The new ingredient is using nonaffine fiber heights to enlarge precisely the fibers over an already interior unimodular simplex, preserving inclusion-minimality. No new separate named conjecture count. Priority provisional; independent audit required.

## Theorem
For every d≥3 there is a full-rank lattice Λ_d⊂R^d and an inclusion-minimal compact convex lattice covering body P_d for Λ_d which contains a translate of a Λ_d-unimodular d-simplex entirely in int P_d. In fact Λ_d can be taken as the exact three-dimensional congruence lattice from the main paper times Z^(d−3). All d+1 simplex vertices are strictly interior. Their differences form a basis of Λ_d.

## 1. General vertical minimal-cover lift

Suppose P⊂R^d is a full-dimensional inclusion-minimal lattice covering polytope with vertices v_1,...,v_m for a full-rank lattice Λ. Given arbitrary real heights h_1,...,h_m, define
 P'=conv{(v_i,h_i),(v_i,h_i+1): i=1,...,m}⊂R^(d+1).
Then P' is a full-dimensional inclusion-minimal covering polytope for Λ×Z. This is the unit-interval case of CFK Props2.8–2.9; we include the direct proof to make the extension transparent.

The projection of P' onto the first d coordinates is P. For each p∈P its fiber is a nonempty closed interval [A(p),B(p)] whose length is at least1: take any convex representation p=Σ a_i v_i, then (p,Σa_i h_i+s)∈P' for every 0≤s≤1 since the two endpoint convex combinations lie in P'. Therefore for arbitrary (x,y), choose p∈P with x−p∈Λ, then choose representant y−n∈[A(p),B(p)] for integer n using interval length≥1. Thus P'+(Λ×Z)=R^(d+1), and P' full-dimensional, e.g. coverage excludes zero-volume sets.

Minimality follows via private points. The exposed-cap lemma of Lian–Xue (source Lemma3.2) gives for every vertex v_i of P a sequence p_j∈P tending to v_i whose Λ-cosets have only p_j as representative in P. At v_i itself, the fiber of P' is exactly [h_i,h_i+1], since vertex-extremality prohibits any convex representation using other base vertices. As p_j→v_i, all limiting points of fiber endpoints lie by compactness in this interval. Since B(p_j)−A(p_j)≥1 at all j, necessarily A(p_j)→h_i and B(p_j)→h_i+1. Proof: every subsequence has convergent subsubsequence of endpoint pair with limit in that interval and difference at least1, forcing the two endpoints exactly. In particular eventually length <2.

When [a,b] has 1≤b−a<2, its private modulo-Z representatives include every y∈(b−1,a+1): y∈[a,b], because b−1≥a and a+1≤b, while y−1<a and y+1>b. Their open interval length 2−(b−a)>0. In the fibers at p_j, choose two such y_j tending respectively to h_i and h_i+1 (e.g. within min(1/j, one-fourth interval length) of corresponding endpoint). Then (p_j,y_j) are private in P': any competing lattice point has first component a lattice translate of p_j in P, forcing same p_j, and then vertical private point forces same y_j. Hence both endpoints (v_i,h_i),(v_i,h_i+1) lie in closure of P' private points. All generating vertices are therefore forced in every covering subbody; by convexity P' itself is minimal.

All 2m displayed points are actual vertices of P'. Indeed choose a linear functional on the base exposing v_i, so its pullback exposes the fiber face exactly the length-one segment, and the segment endpoints are vertices of the polytope. Thus P' has exactly 2m vertices. If P is nonsimplex then m≥d+2 and 2m>d+2, so P' remains nonsimplex.

## 2. Choose nonaffine heights to give long fibers at every interior point of a finite prescribed set

Let P be nonsimplex as above. There exists a nonzero affine relation c=(c_i) with Σ c_i=0 and Σ c_i v_i=0, because m>d+1. Set heights h_i=H c_i with H>0 to be chosen. For any p∈int P there is a strictly positive convex representation over all vertices: let b=m^−1 Σ v_i; for sufficiently small ε∈(0,1), q=(p−ε b)/(1−ε) remains in P by interior openness. Express q as any convex combination, then p=(1−ε)q+ε b gives each weight at least ε/m>0.

Choose any finite prescribed p_0,...,p_d∈int P. For each j write p_j=Σ a_{ji}v_i with all a_{ji}>0, Σa=1. There exists δ_j>0 such that both vectors a_j±δ_j c remain nonnegative and sum1; for example δ_j=min_{i:c_i≠0} a_{ji}/(2|c_i|)>0. They both represent the same p_j. The corresponding lower-endpoint height convex combinations differ by
 2 δ_j H Σ_i c_i²,
which is positive and arbitrarily large with H. Consequently every prescribed fiber interval [A(p_j),B(p_j)] has length >3 for sufficiently large single H (take max over finite j). We can then choose an integer z_j strictly between the endpoints in each fiber, with z_0 and z_0+1 both strictly between endpoints for j=0. Such a consecutive integer pair exists in every open interval of length >3 (indeed >2 enough).

For interior base p∈int P and strict interior fiber y∈(A(p),B(p)), (p,y) lies in int P'. Otherwise a nonzero supporting linear functional (a,b) would attain its maximum there, but both positive and negative vertical perturbations stay in P', forcing b=0. Then p maximizes a·x on P, impossible for a nonzero a at an interior point. This proves all chosen points lie genuinely inside, not just relative fiber interiors.

## 3. Inductively lift lattice bases

Suppose p_0,...,p_d are the vertices of a translated Λ-unimodular simplex in int P, so p_j−p_0 (j≥1) is a basis of Λ. Using chosen heights and integers as in §2, take in P' the d+2 points
 (p_0,z_0), (p_1,z_1),...,(p_d,z_d), (p_0,z_0+1).
All lie in int P'. Their differences from the first point form a basis of Λ×Z: the first d differences project to the basis p_j−p_0 and have integer vertical coordinates, and last difference is (0,1); any (λ,n) is obtained by expressing λ in that basis and correcting the vertical integer by the last vector. Independence follows by the same projection, then last coordinate. Thus their convex hull is a translate of an actual unimodular (d+1)-simplex in int P'. P' is minimal and nonsimplex by §1.

The main 3D proof produces P_3 for congruence Λ_3. Its polytopality follows from Lian–Xue Prop3.3; it is nonsimplex by CFK Theorem 2.7, which establishes at least 2d facets for a minimal covering polytope, namely at least six in d=3, versus four for a simplex. Apply the theorem after an invertible linear map identifying lattice Λ_3 with Z³ (inclusion, facet number, coverage invariant). The induction then proves the asserted result for all d≥3. The convex hull of all selected interior points remains inside int P' by convexity. No claim in dimensions1–2; those minimal bodies are known tiles and cannot contain a full-dimensional lattice orbit strictly interior.

Scope: this generalizes the primary strict-interior counterexample, using credited minimal-cover lifting and new nonaffine height insertion. It does not provide explicit vertex coordinates of unknown minimal P_3, nor minimum volume or new classification. No accepted erratum or settled priority.
