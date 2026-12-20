# Exact-five rigidity for global proper fixed-length fence successors

> **Corrected December 20, 2026.** The disk conclusion stated below is not established by this proof. See [the indexing correction and exact scope](CORRECTION.md). The historical text remains for auditability.

December 19, 2026. Historical proof attempt.

**Original claim (unsupported by the argument below).** Let a strictly convex planar wall with positive curvature and C² normal support-point parametrization have a global proper fixed-length chord successor as in [3686](https://github.com/blakestone-x/math/blob/509280cb419ef5afafcefd37900c4dd2e02887b0/Square-Partitions/continuous-fence-successor-rigidity-3686/theorem.md), with normal-angle lift f a smooth increasing degree-one map, advances in (0,π), satisfying f^5(θ)=θ+2πp. Then p∈{1,2} and the wall is a disk. No proximity to a disk, near-equal orbit or special pressure alphabet is required. This strengthens the exact finite-order-five near-turn result [3707](https://github.com/blakestone-x/math/tree/main/Square-Partitions/fence-finite-order-five-near-turn-rigidity-3707); it does NOT treat a general successor merely with rotation number 1/5 or 2/5, establish a successor for general extremizers, or settle arbitrary-share disk fence optimality. Minimality is not separately required once the proper fixed-length contact law holds. The proof uses the [exact rank-monodromy census](../period-five-rank-monodromy-3964/theorem.md) and the [repeated-turn analysis](../period-five-all-repeats-transverse-3962/theorem.md). Its companion checker below additionally verifies singleton-label shifts.

Assume a nonround wall. The preceding rank monodromy reduction, established only as a step of this reductio, shows the repeat-event count is N=10k>0, with k≡2 mod 5 for p=1, k≡3 mod 5 for p=2. Every event is a double palindrome r,r,s,t,s with r,s,t distinct. The exact rank cycle confirms that the index l of the singleton t advances by p modulo five at successive events in positive basepoint order. We now exploit more geometric information than the rank graph: each palindrome gives a true reversibility axis of the entire wall and of its successor.

## Normalized autonomous equations

Use lifted normals θ_i=f^i(θ_0), all integer indices, so θ_(i+5)=θ_i+2πp. Set τ=(θ_0+...+θ_4)/5. This is a smooth increasing lift with positive derivative, increases by 2π when the physical starting normal advances by 2π, and under f changes to τ+2πp/5. Let X_i be the corresponding boundary positions and let s_i be positively oriented local arclength coordinates along trajectories of the boundary. Put b_i=dθ_i/dτ and x_i=ds_i/dτ. These are positive and five-periodic in i, and Σ_(i=0)^4 b_i=5. The standard differentiated contact law (3752, 3686) is
  x_i=C(u_i)b_i+D(u_i)b_(i+1),   x_(i+1)=D(u_i)b_i+C(u_i)b_(i+1),
where u_i=θ_(i+1)−θ_i, C,D are smooth on (0,π), D>0, and C+D=A(u_i). The transfer on the state column (b_i,x_i) is the matrix
  T_u = [ -C/D, 1/D ; D−C²/D, C/D ].
It has determinant −1 and is an involution. The product M=T_(u_4)…T_(u_0) has determinant −1, hence a simple positive and simple negative eigenvalue. On an actual exact-five orbit it fixes the nonzero state (b_0,x_0), so its positive eigenvalue is 1 there. The rates for arbitrary nearby u are defined smoothly by taking the positive-eigenvalue eigenline, propagating its state through the first four transfers, and scaling so Σ b_i=5. More precisely one can apply the smooth spectral projector for the simple positive eigenvalue to the actual initial state at the center of the chart; the resulting rates give nonzero Σ b_i nearby, allowing normalization. This produces a unique normalized state and all rates locally. Therefore the actual lifted functions and points solve a locally smooth autonomous system
  θ_i'=b_i(θ_1−θ_0,…,θ_0+2πp−θ_4),   X_i'=x_i T(θ_i),
where T is the positive unit tangent. No actual solutions away from the assessed wall, nor global chart across degenerate turns, are needed. Local uniqueness then holds along both the actual and reflected trajectories.

## A palindromic event gives a global reflection

At a palindrome at τ_0 choose singleton edge index l in {0,…,4}. Cyclic reversibility of the turns says u_i=u_(l−i) at the mark, so θ_i+θ_(l+1−i) is constant as i varies in Z. Write 2a for the constant. Let R be Euclidean reflection in the line through the midpoint of X_l and X_(l+1) with direction n(a). The chord law X_(l+1)−X_l=A(u_l)(n_(l+1)−n_l) makes the line their perpendicular bisector, so the endpoints exchange. The same chord law and u_i=u_(l−i) propagate X_i=R X_(l+1−i) from this singleton edge to every i. Averaging θ_i+θ_(l+1−i)=2a over i=0,…,4 gives
  a = τ_0 + πp(l−3)/5.
Indeed the reversed indices range from l−3 to l+1 and shifting the range of five by one adds 2πp to their sum.

For arbitrary τ put σ=2τ_0−τ and define mirrored functions
  tilde θ_i(τ)=2a−θ_(l+1−i)(σ),   tilde X_i(τ)=R X_(l+1−i)(σ).
They have the required lift shifts; their mean is τ by the preceding formula for a. Their angular and arclength rates are those of the original indices l+1−i at σ, reversed in spatial index but positive because time and orientation both reverse. This can be checked explicitly: differentiating the point reflection gives −R_lin[x_j T(θ_j)] = x_j T(2a−θ_j), since a Euclidean reflection reverses the tangent orientation. An edge exchanges endpoints, and the two transfer equations are symmetric under that exchange. Thus all mirrored rates satisfy the same equations, are exactly periodic and normalized, and by uniqueness of the positive eigenline satisfy the same autonomous ODE. Their initial θ and X agree at τ_0 as just proved. Local uniqueness yields equality around τ_0, then an open-and-closed argument extends equality to all real τ: both trajectories are global and smooth with all advances in (0,π), so the local ODE applies at every point where they agree. In particular R maps the wall onto itself and reverses f (the reflected i and i+1 points correspond to original j and j−1). Also the turn word at τ is the reversal-permutation of the word at σ, so the repeat-event set in τ is invariant under τ↦2τ_0−τ.

## Consecutive reflection axes contradict a nonround wall

Each event admits the preceding reflection in canonical parameter. This exchanges its nearest repeat neighbors, whose distances on the oriented lifted parameter line must therefore be equal. The N consecutive circular event spacings thus all equal 2π/N. Consecutive geometric axes consequently differ in angle, modulo π, by
  Δa = 2π/N + πp²/5:
the τ parameter increases by 2π/N and the singleton label l increases by p modulo five, as independently checked in the exact rank cycle. Composing reflections in their two lines gives an orientation-preserving physical rotation of angular difference 2Δa. The lines are not parallel: modulo one the fraction of a full turn equals
  2/N + p²/5 = (1+p²k)/(5k), with N=10k.
It has exact order 5k, because numerator is coprime to k and is 3 mod 5 in either allowed (p,k) case. The composition commutes with f, because each reflection reverses f, and its cyclic powers include a physical positive normal rotation by 2π/5. This in particular commutes with f on the normal circle.

The commutation holds for the real lifts with exact angular increment d=2π/5: f(θ+d)−f(θ)−d is a constant integer multiple of 2π by continuity, and iterating the identity five times plus degree one forces this multiple to vanish. The canonical parameter τ consequently obeys τ(θ+d)=τ(θ)+d. But f also advances τ by 2πp/5, and τ is injective. So f(θ)=θ+2πp/5. This gives an equal-turn periodic orbit and forces the circle by 3686, a contradiction. Alternatively direct differentiation of chord law for a constant turn gives equal constant radii at both endpoint normals since their tangents are linearly independent.

Scope and status: global exact order five only, both windings. The cited prior 3707 result had a near-equal-turn orbit premise. The original global all-shares fencing comparison is open; no outside peer review or priority claim. Primary background [Bogosel–Oudet](https://ems.press/content/serial-article-files/36673), [Wang–Wang](https://arxiv.org/abs/2104.04954), and the separate [half-area theorem](https://arxiv.org/abs/1011.6248).

Run `node check.cjs` to reproduce the directed graph, cycle congruences and singleton-label shifts. The reflection extension and resulting disk classification are analytic.
