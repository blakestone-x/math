# A sparse rational affine core from squared-distance defect

Let P be a finite set of distinct planar points, let Λ be its set of positive squared distances, and put r = |Λ| − dim_Q span_Q Λ. For an integer k ≥ 1, let S_k consist of all sites appearing with a nonzero coefficient in a rational affine dependence with at most k nonzero coefficients. Equivalently, S_k is the union of all rational affine circuits of size at most k. Then

    |S_k| = O_k(r log(2+r)).

The proof gives a common palette and a geometric description of remaining positive squared distances.

## Common support

Let e_λ be the coordinate basis vector in Q^Λ and put e_0 = 0. For a rational affine dependence w with support size at most k and a site y, set F_w(y) = Σ_x w_x e_(|x−y|²). Because Σ_x w_x = 0 and Σ_x w_x x = 0, the linear map e_λ ↦ λ sends F_w(y) to Σ_x w_x |x|², independent of y. Thus the paired-pin vectors F_w(y) − F_w(z) lie in the length-relation space of dimension r. This space imposes no coefficient-sum condition. Each original paired-pin vector has at most 2k nonzero entries. Choose a basis of their span from among the vectors themselves, and take B_0 ⊆ Λ to be the union of its supports. Then |B_0| ≤ 2kr. Every paired-pin vector vanishes off B_0; hence F_w(y)_λ is constant as a function of y for every λ outside B_0 and every eligible w.

In fact, if r = 0 then there is no nonzero rational affine dependence of any support size. For any such dependence, the argument gives that F_w(y) is constant as a vector. Its coordinate sum is Σ_{x≠y} w_x = −w_y, so w is constant on P, and its total sum zero forces w = 0. Consequently S_k is empty, and for nonempty P its rational affine defect q = |P| − 1 − dim_Q span_Q(P−P) is zero: fixing an origin at one site identifies all rational relations among the remaining displacement vectors with rational affine dependences.

## Exceptional radius and line geometry

Call λ outside B_0 exceptional if its constant coordinate is nonzero for at least one eligible w. Then every point of P lies in one of at most k circles of radius √λ centered in the support of w. If two distinct exceptional labels occur, possibly for different dependencies, every circle from one family meets every circle from the other in at most two points because the radii differ. The two covers therefore give |P| ≤ 2k², the claimed estimate when r ≥ 1. Otherwise add the at most one exceptional label to B_0, giving a palette B of size t ≤ 2kr+1.

For each x in S_k, choose an eligible w with w_x ≠ 0. For any y in P other than x with λ = |y−x|² outside B, the equality F_w(y)_λ = 0 forces another x′ in the support of w with |y−x′|² = λ. Consequently all outside-palette neighbors of x lie on at most k−1 fixed perpendicular bisectors, none containing x.

In particular a line L meeting S_k contains at most 2t+k points of P: choose x in L ∩ S_k, include x itself, count at most two neighbors on L per palette radius, and at most one per bisector of x (none can coincide with L). Thus each of the bisectors chosen for any x in S_k contains at most 2t+k points of S_k, whether it meets S_k or not. Each x therefore has at most D = (k−1)(2t+k) outside-palette neighbors within S_k.

## Energy and inversion

Write m = |S_k|. If m ≤ 2+2D, the desired estimate follows from t ≤ 2kr+1 and r ≥ 1. Otherwise m(m−1−D) > m²/2 directed segments within S_k have labels in B, so t > 0. If a_λ denotes the number of directed segments within S_k of positive squared-distance label λ, Cauchy–Schwarz gives Σ_λ a_λ² ≥ m⁴/(4t).

Guth–Katz, Proposition 2.2, bounds the same sum by C_GK m³ log(2m) for an absolute C_GK. The sum counts ordered pairs of directed segments, exactly their ordered positive-distance quadruples; squaring lengths preserves the equality relation. Thus m ≤ Kt log(2m), with K = max(1, 4C_GK). Set s = m/t > 0. If s > 1, then s ≤ K log(2t) + K log s. Using log s ≤ s/(2K) + log(2K) − 1 gives s ≤ 2K(log(2t)+log(2K)). The case s ≤ 1 is immediate. Since t ≤ (2k+1)r here, this proves the estimate.

For the equivalence with circuits, any dependence with w_x ≠ 0 expresses the augmented vector (1,x) in the rational span of other augmented vectors of its support. Choose a minimal subset of those other vectors spanning (1,x). It is independent (a dependence would permit removal of one vector), and adjoining (1,x) produces a circuit containing x. The converse is immediate. Empty sets, singletons, and k < 3 give empty cores.

Reference: Larry Guth and Nets Hawk Katz, *On the Erdős distinct distances problem in the plane*, Annals of Mathematics 181 (2015), 155–190, Proposition 2.2, p. 160. DOI: 10.4007/annals.2015.181.1.2. [Published article](https://annals.math.princeton.edu/2015/181-1/p02), [printed proposition](https://annals.math.princeton.edu/wp-content/uploads/annals-v181-n1-p02-p.pdf#page=6).

Scope: This bounds short rational affine dependences, not arbitrary rotations or unrestricted angular energy.

Finite diagnostic (optional): run `python3 verify.py` and compare with `replay.txt`. The probe checks common support, r = 0, and the bisector count on exact Q(√2) inputs. It is not a substitute for the proof, and the sample does not encounter an exceptional label.
