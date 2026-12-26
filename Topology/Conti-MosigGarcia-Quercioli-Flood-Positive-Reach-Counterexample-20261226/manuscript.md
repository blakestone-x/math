# A positive-reach counterexample to Flood-complex homology recovery at the quadratic landmark scale

Internally independently audited mathematical manuscript, December 26, 2026. Two mathematical reviews passed. External peer review and research priority remain outstanding.

## Source and result

F. Conti, E. Mosig García, N. Quercioli, *Homology inference via the Flood complex with random landmarks*, arXiv:2612.30495v1 (18 December 2026), https://arxiv.org/pdf/2612.30495, printed p. 11 after Proposition 13 and before §4.4, ask whether in Theorem 15's positive-reach setting the intermediate persistent Betti numbers are at most those of the underlying set throughout the indicated scale range. More precisely, the question is whether for 1≤i≤D−2,

    β_i^{s,r}(Flood(X,L)) ≤ β_i(M) whenever s*≤s≤r<τ−ν.

Their Theorem 15 (printed p. 12) assumes a compact M⊂R^D of reach at least τ>0, finite general-position X⊂M^ν, nonempty L⊂X, ε_X=max_{p∈M}dist(p,X), ε_L=max_{p∈M}dist(p,L), ε_L+ν<τ and ν≤ε_L, and sets

    s*=ε_X+ν+τ−sqrt(τ²−(ε_L+ν)²).

We give a negative answer already for D=3, i=1 and ν=0, with M a contractible smooth embedded compact arc, four landmarks, and data X on M of arbitrarily fine mesh in general position. A nonzero interval of spurious first persistence lies entirely above s*, strictly below τ, even as ε_X/ε_L tends to zero. This does not contradict Theorem 15's proved lower bound. It does not establish failure when L=X, when M is a closed manifold without boundary, in every intermediate degree, or at every scale.

The source's Proposition 13 and independent prior papers of M. Campos and W. Ott, *Persistent homology of full Flood complexes*, arXiv:2612.05455, and F. Graf and P. Pellizzoni, *The Flood complex: sharper guarantees and faster computation*, arXiv:2612.22594, already give counterexamples to the original all-cloud conjecture of Graf et al. in general point clouds. We credit that prior and the four-vertex cycle mechanism. Our construction places such a mechanism on an explicitly smooth positive-reach arc, at the exact scale in the newer question. Graf–Pellizzoni §4.2, Lemmas 15–17, treat quadratic lower/cokernel bounds (with closed C^{1,1} manifold assumptions), not this exact upper question. Campos–Ott's paper concerns full Flood complexes, not this positive-reach proper-landmark construction. Direct conventional search on December 26, 2026 for source ID, Flood complex + positive reach + intermediate homology counterexample, and related source titles disclosed these papers, not this arc construction. Internal repository exact-source ID search returned no result. Priority is provisional and no external peer review is claimed.

## 1. Construction

Fix a rational parameter 0<h≤1/100. Define

    y(t) = (9−t²)(1−t)/16,
    z(t) = y(−t) = (9−t²)(1+t)/16,
    f(t) = h (y(t),z(t)),
    γ(t)=(t,f(t)),   −3≤t≤3,
    M=γ([-3,3]).

This polynomial graph is a smooth embedded compact arc with boundary. Its first coordinate gives its inverse parameterization, so M is homeomorphic to a closed interval, contractible. Let landmarks

    P0=γ(−3)=(−3,0,0),
    P1=γ(−1)=(−1,h,0),
    P2=γ(3)=(3,0,0),
    P3=γ(1)=(1,0,h),
    L={P0,P1,P2,P3}.

The four points are affinely independent when h>0 (the two transverse directions and x direction span R³). In particular Del(L) is the full tetrahedron and all its faces: its unique circumsphere is empty of additional landmarks, so its center belongs to all four Voronoi cells. There is no Delaunay condition on the points of X beyond L.

Choose a finite X⊂M containing L, in general position and with covering radius ε_X≤h/200; such X can be chosen arbitrarily dense. Proof of existence: γ(t) is an invertible affine transformation of the moment curve (t,t²,t³), since y+z=(9−t²)/8 determines t², and z−y=t(9−t²)/8 determines t³ from t. Hence every four distinct parameters give affinely independent points, and likewise every subset of at most four; equivalently use the Vandermonde determinant. For any sphere in R³, substituting γ(t) into its squared-distance equation gives a degree-six polynomial with strictly positive leading coefficient from the cubic transverse terms (h>0). Thus the curve is not contained in the sphere, and meets it at finitely many parameters. Starting from L, choose finitely many additional parameters in any prescribed finite mesh of adequately fine nonempty intervals, avoiding existing parameters and the finitely many parameters on spheres through any four previously chosen points. Every open parameter interval contains infinitely many rational choices, so rational coordinates are possible. By uniform continuity of γ, choose mesh fine enough for ε_X≤h/200. Any desired stricter bound is obtained similarly. General position is exactly the source definition (any at most four affinely independent, no five cospherical). Because X consists of points on M, ν=0. The dense choice is proper L⊊X.

## 2. Quantitative reach and landmark error

Writing derivative norms explicitly gives

    ||f'(t)||² = h² [2(9−3t²)²+8t²]/256,
    ||f''(t)||² = h² [72t²+8]/256.

For t²∈[0,9], the first polynomial in t² is convex, hence its maximum occurs at an endpoint; the larger endpoint value is 720h²/256 <4h². The second is at most 656h²/256=41h²/16<(13h/8)². Hence ||f'||≤2h and ||f''||≤13h/8.

We now prove directly that reach(M)≥τ:=8/(13h), including the endpoints. Let q∈R³ satisfy d(q,M)<τ. Choose any nearest point p=γ(t) (exists by compactness), and set u=q−p. Differentiating the function ||q−γ(v)||² at a minimum on the interval gives

    ⟨u,γ'(t)(v−t)⟩≤0  for all v∈[-3,3].

For interior t the derivative vanishes; at either endpoint the one-sided sign gives exactly the displayed inequality. Taylor's theorem with integral remainder gives

    ||γ(v)−γ(t)−γ'(t)(v−t)|| ≤ (13h/16)(v−t)².

Since the first coordinate satisfies |v−t|≤||γ(v)−γ(t)||, we obtain

    ⟨u,γ(v)−p⟩ ≤ (13h/16)||u|| ||γ(v)−p||²,

and consequently

    ||q−γ(v)||² ≥ ||q−p||² + (1−(13h/8)||u||)||γ(v)−p||².

For v≠t the final term is strictly positive (||u||<τ), proving uniqueness of the nearest point. Every point within distance less than τ of M therefore has unique nearest point, which implies reach(M)≥τ in the source's definition as well.

Each t∈[-3,3] is within parameter distance at most 1 of a landmark's parameter. The derivative bound on f yields

    ε_L² ≤ 1+4h² ≤ 2501/2500 < 2.

Also τ≥800/13>60, so ε_L<τ. For the exact source scale,

    s* = ε_X + ε_L²/[τ+sqrt(τ²−ε_L²)].

Since ε_L²<2 and τ>60, sqrt(τ²−ε_L²)>(9/10)τ. Therefore

    s* < h/200 + (2501/2500)(10/19)(13h/8) < (9/10)h.

The last inequality is literal rational arithmetic (coefficient approximately 0.861). Thus the interval

    (217/200)h ≤ s≤r≤(11/10)h

lies strictly above s* and strictly below τ. It is nonempty, and its endpoint difference is (3/200)h>0.

## 3. An exact four-cycle in the Flood complex throughout this interval

Recall source Definition 1: a Delaunay simplex σ of L belongs to Flood_r(X,L) iff its entire convex hull lies inside the union X^r of radius-r closed balls centered at X. Equivalently sup_{p∈convσ}d(p,X)≤r. Because X⊂M and ε_X bounds M-to-X distances,

    d(p,M) ≤ d(p,X) ≤ d(p,M)+ε_X

for all ambient points p. The elementary bounds below yield strict filtration gaps.

**The long edge P0P2 enters early.** This segment has points (t,0,0), −3≤t≤3. Their distances to γ(t) bound d(p,M) by ||f(t)||. Compute exactly

    y(t)²+z(t)² = (9−t²)²(1+t²)/128.

Put u=t²∈[0,9]. The derivative of (9−u)²(1+u) is (9−u)(7−3u), so its maximum is at u=7/3 and the normalized maximum is 125/108. Since sqrt(125/108)<27/25=1.08,

    sup_{p∈P0P2} d(p,X) ≤ h sqrt(125/108)+h/200 < (217/200)h.

**The consecutive edges P0P1, P1P3, P3P2 enter early.** Their transverse coordinates as functions of t are the piecewise linear interpolation f_lin(t) of f at −3,−1,1,3. On [−1,1] the normalized interpolant is ((1−t)/2,(1+t)/2), and the normalized difference is ((1−t²)(1−t),(1−t²)(1+t))/16. Its norm is at most 2/16=1/8, since 1−t²≤1 and sqrt((1−t)²+(1+t)²)≤2. On [1,3] the normalized interpolant is (0,(3−t)/2), and the normalized difference has components

    −(3−t)(t−1)(t+3)/16,
     (3−t)(t−1)(t+5)/16.

Their norm is at most 10/16=5/8, since (3−t)(t−1)≤1, t+3≤6, t+5≤8. By reflection t↦−t and swapping coordinates the same bound applies on [−3,−1]. Therefore each point (t,f_lin(t)) of these edges is within 5h/8 of γ(t), hence within 5h/8+h/200 of X, strictly below (217/200)h. All four indicated cycle edges belong to Flood_s.

**The two remaining edges stay absent.** On P1P2 take the point Q=(1,h/2,0) at parameter t=1 (midpoint of the segment). The graph's value is γ(1)=(1,0,h), giving vertical discrepancy A=√5 h/2. For any t, the Lipschitz bound ||f'||≤2h yields

    A = ||(h/2,0)−f(1)||
      ≤ ||(h/2,0)−f(t)|| + 2h |t−1|
      ≤ sqrt(1+4h²) ||Q−γ(t)||

by Cauchy–Schwarz. Thus

    d(Q,X)≥d(Q,M)≥ (sqrt(5)/2)h/sqrt(1+4h²) > (11/10)h.

The last strict inequality follows on squaring since (5/4)/(1+4h²)≥(5/4)/(2501/2500)>121/100 for h≤1/100. By reflecting the graph via (t,u,v)↦(−t,v,u), the other diagonal P0P3 has a corresponding witness of exactly the same distance bound to M, and therefore to X even though X need not have symmetry. Neither diagonal belongs to Flood_r. Every triangle among the four vertices contains at least one excluded diagonal, as does the tetrahedron. Thus for every t in the specified interval Flood_t(X,L) is exactly the cycle P0P1P3P2P0 with no higher simplices. Its geometric realization is a topological circle (edges of the full geometric tetrahedron meet only at vertices).

Consequently the inclusion from s to r is the identity on this complex, and for any field of coefficients

    β_1^{s,r}(Flood(X,L))=1>0=β_1(M)

for the entire nonzero scale interval. This disproves the universal inequality in the stated positive-reach setting, with explicit rational parameter bounds and no numerical inference.

## 4. Consequences and limitations

The data-cloud covering radius ε_X can be much smaller than the spurious interval length: choose it arbitrarily below h/200 for the fixed positive h. Thus no upper-bound repair that merely requires s and r to differ by a fixed multiple of ε_X (with no further landmark/reach correction) can hold generally. Indeed for every fixed C≥0 choose ε_X less than (3h/200)/(C+1), and use both interval endpoints, which still satisfy the exact s* bound. This is not a claim about a shift proportional to ε_L or to ε_L²/τ; those scales can be much larger than ε_X and need separate treatment. It is also not a claim that the statistical lower guarantee in the source is wrong. If landmarks are drawn with full-support law on finite X, the particular four-landmark set occurs with positive probability under four independent draws, but we make no lower bound uniform in X for that probability and no high-probability failure claim.

The source's question is universal over compact positive-reach sets and landmark subsets; a smooth embedded arc with boundary is an admitted case. Whether analogous spurious persistence appears for closed manifolds without boundary, for full landmarks L=X, or for all other intermediate degrees remains separate. We have not altered the source's existing general point-cloud counterexamples.

## References

- Conti, Mosig García, Quercioli, arXiv:2612.30495v1, 2026.
- Campos, Ott, arXiv:2612.05455, 2026.
- Graf, Pellizzoni, arXiv:2612.22594, 2026.
- Graf, Pellizzoni, Uray, Huber, Kwitt, *The Flood complex: large-scale persistent homology on millions of points*, NeurIPS 2025, 118356–118389, DOI 10.52202/085713-3948.
- Federer, *Curvature measures*, Trans. Amer. Math. Soc. 93 (1959), 418–491, DOI 10.1090/S0002-9947-1959-0110078-1.

End of manuscript.
