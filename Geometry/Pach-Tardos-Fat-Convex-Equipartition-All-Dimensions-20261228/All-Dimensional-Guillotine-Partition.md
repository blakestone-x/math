# Uniformly fat equal-volume convex partitions in every dimension and for every count

Two independent mathematical/source audits passed, 28 December 2026 UTC; direct WRS/Diderot and conventional prior screens found no exact matching all-dimensional theorem. Historical priority and external review remain provisional.

## 1. Source and statement

János Pach and Gábor Tardos, *Cutting a convex body into fat parts and approximating Euclidean distance by graph distances*, arXiv:2609.20702v1, Sept17 2026, https://arxiv.org/html/2609.20702v1. Their Theorem 1 proves that every plane convex body S can be cut into 2^k equal-area convex pieces with roundness at least min(C(S),1/12), where their roundness C is a midchord ratio comparable to classical fatness r(S)/R(S). Their Lemma8(1) actually treats arbitrary parallel slab fraction and immediately extends their planar diameter-axis recursion to arbitrary number m via ratios in [1/3,2/3]; this extension is fully prior-derived and not our novelty. Our contribution is a different all-dimensional partition proof, with axis-parallel guillotine cuts in one fixed arbitrary coordinate frame and uniform fatness linear in original fatness for every number of pieces. No claim of first planar theorem or improvement of their planar constant, nor solution of their separate lattice graph additive-distance question.

For a compact convex body K⊂R^d with nonempty interior denote its inradius r(K), circumradius R(K), diameter D(K), and fatness ρ(K)=r(K)/R(K). Let
   γ_d=1/(3d√d), b_d=γ_d/(1+γ_d), c_d=(b_d)^(2d)/2.
**Theorem.** For every integer d≥2 and m≥1, every convex body K⊂R^d admits a partition into m compact convex bodies K_i with pairwise disjoint interiors, all volume |K|/m, and
   ρ(K_i) ≥ c_d ρ(K)     for every i.
Moreover the partition is produced by exactly m−1 axis-parallel guillotine cuts in any fixed orthonormal frame, and the same lower bound applies to every intermediate piece. In particular all final diameters are bounded by
   D(K_i) ≤ [|K|/(m κ_d c_d^d ρ(K)^d)]^(1/d),
where κ_d is the unit ball volume. Indeed r(K_i)≥c_d ρ(K) D(K_i) by the stronger proof below, or one may use r≥c_dρ R≥(c_dρ/2)D if only the displayed fatness theorem is invoked.

A stronger key lemma treats any finite sequence of axis cuts along a nested branch, provided each cut direction has coordinate width comparable to its parent diameter and retained volume is a fixed positive fraction. The proof pays for at most 2d historical most-restrictive halfspaces, not for depth. This is what removes accumulation of fatness loss.

## 2. Balanced axis recursion

Fix the orthonormal coordinates. A current compact convex body P carries an integer quota j≥1, meaning its prescribed final number of pieces; initially j=m. If j=1 keep it. Otherwise choose a coordinate e_l with maximum actual width
   W=max_{1≤i≤d}(max_{x∈P} x_i−min_{x∈P}x_i).
Since the distance between any two points is at most √d W, W≥D(P)/√d. Choose a hyperplane perpendicular to e_l that cuts P into portions of volumes floor(j/2)|P|/j and ceil(j/2)|P|/j. Such threshold exists by continuity of the distribution of a coordinate under Lebesgue measure, and both portions have positive volume (hence interiors). Each fraction lies in [1/3,2/3]. Assign quotas floor/ceil respectively and recurse. The volume quota invariant |P|=j|K|/m proves equality at leaves. Binary tree has m−1 internal nodes, each a guillotine cut; all bodies compact, overlaps only along separating hyperplanes, so interiors disjoint. Ties in longest coordinate and cut direction are arbitrary.

We need only a quantitative historical witness for each retained cut. For a convex body P and unit coordinate direction e, write coordinate projection interval [a,b] of length W. Let A(s) be (d−1)-dimensional area of the section at coordinate s. Let Amax=sup A(s), finite positive. For any nondegenerate section at s, the convex hull of the section with a point of P at coordinate a and with a point at b consists of two cones of total d-dimensional volume W A(s)/d (if s is an endpoint one cone has zero volume). Both are contained in P, with their interiors lying on opposite sides of the section plane. Thus |P|≥W Amax/d by taking the supremum, without any section-attainment assumption. By Fubini, the volume of an end cap of projection width w is at most w Amax. Therefore if that cap C is at least a fraction α of P's volume, then
   w ≥ α W/d.
In our recursion α≥1/3 and W≥D(P)/√d, so for either retained child there exists a point q in it with signed perpendicular distance from the cutting hyperplane at least γ_d D(P). This is simply the extreme coordinate point on that retained side; compactness gives existence. Every q is a point of its historical parent P and respects all strictly earlier cuts along that branch.

## 3. Historical extreme halfspaces and ball blending

Let C be any intermediate or final body of the recursion; put D=D(C)>0 and choose arbitrary x∈C. Along its ancestral branch, C=K∩H_1∩...∩H_s where H_j are retained closed axis halfspaces, with each of 2d possible signed unit normal directions. For each signed orientation keep only its most restrictive halfspace (for duplicates choose the earliest occurrence attaining it). These retained halfspaces are a subset of actual historical cuts, and their intersection with K is exactly C. There are at most 2d; process them in their original chronological order. No earlier cut with other direction is being assumed absent from the historical parent: each new witness will in fact satisfy *all* earlier actual cuts.

Choose a largest inscribed ball of K, radius r(K)>0 (exists by compactness). Shrink K toward x by the factor D/D(K)≤1, obtaining a homothetic set contained in K by convexity and contained in the closed Euclidean ball B(x,D), since every point of K is at distance ≤D(K) from x. The corresponding shrunken inscribed ball B_0 has radius
   r_0 = D r(K)/D(K) ≥ (ρ(K)/2) D,
using D(K)≤2R(K). In particular B_0⊂K∩B(x,D). This first ball need not satisfy any cut.

Suppose B is our ball after all older retained cuts have been processed. Thus B⊂K∩B(x,D) and B satisfies every processed halfspace. Consider the next retained halfspace H from an actual historical parent P, with its chosen deep point q∈P∩H given by Section 2. Because C⊂P, D≤D(P), and x∈C, the point
   q′=x+[D/D(P)](q−x)
lies in P by convexity and in B(x,D) since |q−x|≤D(P). In particular q′ satisfies every earlier retained cut: all such cuts occurred before this historical parent and hence contain P. Also q′ lies at signed depth at least γ_d D inside H. To see this, let ℓ(z)=ν·z−h be the unit signed linear distance with H={ℓ≥0}. Then ℓ(x)≥0 and ℓ(q)≥γ_d D(P); affine interpolation gives
   ℓ(q′)=(1−D/D(P))ℓ(x)+(D/D(P))ℓ(q) ≥ γ_d D.

Every point y of B lies in B(x,D), hence ℓ(y)≥ℓ(x)−D≥−D. Form the homothetic ball
   B_new={ b_d y+(1−b_d) q′ : y∈B },      b_d=γ_d/(1+γ_d).
It has radius b_d times the radius of B. It is contained in K, B(x,D), and all earlier processed halfspaces by convexity, since both B and q′ are contained there. For the new halfspace,
   ℓ(b_d y+(1−b_d)q′)≥−b_d D+(1−b_d)γ_d D=0.
Thus B_new lies fully in H (tangency to the closed hyperplane harmless). No lower bound on any future cut depth relative to the current ball is needed.

Repeat for at most 2d retained halfspaces. The resulting ball lies in K and every retained most-restrictive halfspace, hence in C exactly, with radius
   r(C)≥b_d^(2d) r_0 ≥ c_d ρ(K)D.
Any circumradius R(C)≤D, by centering at x, so this gives the claimed fatness. All intermediate bodies also satisfy the same argument by choosing that body as C. The diameter estimate follows immediately from |C|≥κ_d r(C)^d. This proves the theorem for every dimension and m, including m=1 trivially and any prescribed coordinate frame.

Observe that we did not claim each individual cut preserves the parent's fatness without loss. A naive iteration of such a bound would deteriorate with m. Instead one shrinks historical deep witnesses down to the final diameter and blends only for the at most 2d extreme defining halfspaces. Non-retained looser cuts are automatically respected at the end; witnesses also satisfy them at their own historical time as appropriate. No assumption on position or aspect of original K relative to coordinate axes is made.

## 4. Extensions within the same proof (not separate named claims)

(A) For any fixed finite set of unit cut directions U with norming constant η>0 such that max_{u∈U}|u·v|≥η||v||_2 for every v, choose a maximum-width direction in U, and require both volume fractions at least α>0 at every split. Then W≥ηD(P), deep witness constant γ=αη/d, and at most 2|U| extreme halfspaces. Repeat verbatim with b=γ/(1+γ), obtaining r(C)≥(1/2)b^(2|U|) ρ(K) D(C) throughout. The orthonormal case η=1/√d. This formulation highlights the finite-direction guillotine property.

(B) Replace Lebesgue-volume equipartition by equal masses of an absolutely continuous measure whose density on K is bounded between constants 0<m0≤M0<∞ a.e. The same quota recursion obtains conditional mass fractions ≥1/3 because coordinate hyperplanes null; any child of mass fraction α has volume fraction at least α m0/M0 of parent. Thus exact same proof with γ=(m0/M0)/(3d√d). This gives uniformly fat convex equal-mass pieces for every d,n and every such density, not any arbitrary measure nor simultaneous perimeter/fairness equalization. Diameter bound in terms of total mass uses |C|≤μ(K)/(m0 n). Constants depend on density contrast, not n. These extensions require no additional technical assumptions.

## 5. Priority and scope

Direct source arXiv2609.20702v1 Theorem1 and Lemma8(1) checked. The source explicitly handles planar roundness and dyadic counts, and the arbitrary-count planar variant follows using its existing lemma; do not claim first planar or stronger constants. In d≥3 our proof uses only maximal section/cone volume and a fixed finite set of historical halfspaces; no planar angle lemma. It works also for all bounded positive density as stated. Equal volume and surface area/perimeter fair partition literature (Aronov–Hubard, Karasev, Akopyan–Avvakumov–Karasev arXiv1804.03057v13, Adv.Math493 (2026)110927) uses weighted Voronoi/topology and is a different property; no claim equal perimeter or simultaneous measures. Indexed broad searches for all-dimensional fat convex equal-volume guillotine partitions, longest-side convex subdivision, uniform diameter equal-mass convex cells found the source and fair partition or optimization literature, not this exact theorem. Current internal repository search at commit51a4a24709fd28db9607da695d03fa662f873438 returned zero exact source ID2609.20702 and no matching convex equipartition fat result; unrelated archived fat tiling record. Independent prior lane asked direct WRS/Diderot/Luminary and source aliases plus known meshing/quadtree fat partitions. Priority provisional pending that review. The d-dependent bound is conservative; no optimal constant, dimension-free lower, equal perimeters, or graph-distance consequence asserted. Mathematical proof is self-contained.

[Sharp dependence companion](Sharp-Linear-Fatness-Obstruction.md) · [Energy audit](Audit-Energy.md) · [Prior joint audit](Audit-Prior.md).
