---
title: "Decidability of normalescence rank through dimension four"
author: "Independent research manuscript"
date: "December 31, 2026"
geometry: margin=0.9in
fontsize: 11pt
mainfont: DejaVu Serif
monofont: DejaVu Sans Mono
---

**Abstract.** We give a terminating exact algorithm for numerical semigroups of normalescence rank at most four. A fixed-generator rational hull, planar and three-dimensional flatness, and a second simultaneous lattice normalization reduce all exclusions to finitely many rational linear integer-feasibility problems. We also obtain effective intersection envelopes. The proof does not resolve rank-four quotientability or ranks above four.


**Source and scope.** Bogart–O'Neill–Woods, *Numerical semigroups via projections and via quotients*, arXiv:2306.11564v3, Discrete Comput. Geom. (2025), DOI10.1007/s00454-024-00643-z, Question 1.9 p.5 explicitly asks for computation of normalescence rank and quotient rank, stating that decidability is unknown already for k≥3. Their Proposition 2.1 and Remark 2.2 reduce to a cone in R^k with primitive first-coordinate projection after dividing out the gcd; these are credited. The preceding rank-three result by the project (exact proof frozen 16128 bytes SHA51aff25fe523412798208e182d08beb60092cde02928965afd6997cb20d1c08c) resolves both rank decisions through three using planar flatness. Here a different fixed-generator-hull representation and a second simultaneous flatness direction settle the normalescence recognition problem for all k≤4. **No rank-four quotientability claim** (the generator hull is not required simplicial), no rank≥5 claim, no complexity assertion beyond effective decision.

## Theorem

Given finitely many positive integers generating a numerical semigroup S, there is an exact terminating algorithm to decide whether its normalescence rank is at most four. If yes, it produces a rational cone certificate in R^4, with first-coordinate projection. The same procedure gives a decision for whether S is a finite intersection of numerical semigroups each of normalescence rank at most four, and constructs the smallest such intersection envelope. Equivalently, the main algorithm decides whether there exists a compact rational polytope P⊂R³ with

 S={n≥0:nP∩Z³≠∅}.                                      (1)

We allow lower-dimensional polytopes. The proof uses only the ordinary flatness theorem in dimension two and three. For definiteness use Flt(2)<3 (Hurkens, cited in the preceding rank-three proof) and Flt(3)<4, an already established upper bound 3.972 (Averkov–Codenotti–Macchia–Santos, see Codenotti–Hall–Hofscheier arXiv:2110.02770v1, published DOI10.1007/s00229-021-01363-x, introduction). The recent claimed sharp 2+sqrt(2) is unnecessary. A larger explicit classical bound would work equally well.

## 1. Fix the generator witnesses, not the facets

By BOW Remark 2.2 we can divide the generators by their gcd and assume it is one. Write G={g_1,...,g_s} for the supplied distinct positive generators (not necessarily minimal), E for the finite set of positive gaps. Compute E effectively by Boolean membership dynamic programming until m=min G consecutive members are found, after which adding m shows all later integers belong. For E empty (S=N) output the single-point certificate P={(0,0,0)}. Henceforth E nonempty, F=max E≥1.

We first prove a crucial exact equivalence. S has normalescence rank ≤4 if and only if there exist integer triples v_i∈Z³ such that the compact rational generator hull

       P=conv{v_i/g_i: i=1,...,s}                         (2)

satisfies nP∩Z³=∅ for every n∈E. For necessity, start with BOW Proposition 2.1 giving a cone with projection onto its first coordinate; if ambient rank≤3 embed it by adding zero coordinates. Choose a lattice point (g_i,v_i) in the cone for each generator g_i. Then (2) is contained in the height-one section, whether or not that section is bounded or full-dimensional, and every gap dilate is lattice-free because otherwise the original cone would project that gap. Conversely form C=cone{(1,v_i/g_i)}⊂R^4, a rational cone with positive heights. Its integer-point projection is additive; it contains every g_i and no n∈E by the height-slice identity. Thus it equals S and the cone dimension is ≤4. In particular this establishes the equivalence (1), since any compact rational P satisfying (1) contains generator witnesses whose hull satisfies the criterion (2). Notice that the coordinates of each vertex witness lie on the fixed rational grid (1/g_i)Z³, regardless of their size. The number of points is fixed by the input.

For the intersection-envelope statement we shall also use this equivalence with a nonempty subset E'⊂E as the only excluded tests: then existence means a rank≤4 semigroup containing S and omitting all tests in E'. The same proof works, because the hull contains every g_i, so its dilation semigroup contains S and is cofinite; excluding any specified test has precisely the asserted effect. We prove the algorithm for a general nonempty finite E'⊂E, replacing F by max E' throughout. The main theorem takes E'=E.

Every affine lattice automorphism v↦Uv+b (U∈GL_d(Z), b∈Z^d) preserves the test nP∩Z^d=∅ because under n-fold dilation it is the bijection w↦Uw+nb. It preserves each generator witness grid (1/g_i)Z^d for the same reason. We use this often below.

## 2. First simultaneous flat direction

Given any candidate hull (2), since FP is lattice-free there is a primitive integer functional w whose width on P is <4/F. If P is full dimensional this is the classical 3D flatness bound applied to FP, dividing by F and making the functional primitive (which cannot increase width). If P is lower dimensional, its affine span is rational and has a nonzero rational annihilator on its direction space, which can be scaled to a primitive integer functional of width zero. In either case every primitive integer vector can be completed to a row of a unimodular matrix (integer Euclidean algorithm / Smith normal form). Perform this coordinate change so w is the first coordinate x, and translate by an integer in x to make the minimum x coordinate belong to [0,1). Then the witness abscissae x_i belong to the finite computable sets

       x_i∈[0,5]∩(1/g_i)Z.                              (3)

All possible tuples are enumerated. Once fixed, let a=min_i x_i, b=max_i x_i. We shall not need to know w or the change of coordinates; existence of this normalization proves the completeness of the enumeration, and any feasible normalized hull is already an exact witness in the original abstract lattice.

At gap n the only possible first coordinates of lattice points of nP are integers j with a≤j/n≤b. Call the finitely many rational abscissae j/n, over all n∈E', tested abscissae. If a<b, they are either interior to [a,b] or at its endpoints. If none lies in the interval, every choice of residual y,z coordinates is allowed (generator witnesses may choose zero). The next two cases cover all remaining tuples and use only finite computations.

## 3. Fixed-base linear feasibility lemma

The following elementary observation eliminates the last unbounded coordinate from any finite set of tests. Suppose we are given rational base points b_i∈Q^k, with k=1 or 2 here, belonging to the appropriate grids (1/g_i)Z^k. We seek unknown heights h_i∈(1/g_i)Z and their convex hull P=conv{(b_i,h_i)}⊂R^{k+1}, requiring nP to avoid lattice points on a given finite set of tested base coordinates q∈(1/n)Z^k for each tested n. For each q define the fixed rational polytope

  Λ(q)={λ∈R^s : λ_i≥0, Σ_i λ_i=1, Σ_i λ_i b_i=q}.

If empty, the section is empty for every height assignment. Otherwise enumerate its finitely many rational vertices λ^(j). (This follows by elementary rational linear programming, including lower-dimensional singleton cases.) The set of last-coordinate values of points of P above q is the interval [min_j Σ λ_i^(j) h_i, max_j Σ λ_i^(j) h_i], because a linear map sends the compact convex polytope to an interval, and extrema are attained at vertices. The n-dilate section avoids integer last coordinates exactly if there exists an integer t_q with

     t_q < n Σ_i λ_i^(j) h_i < t_q+1       for every j.       (4)

Indeed a nonempty closed bounded interval meeting no integer lies strictly between two consecutive integers, including the case of an interval reduced to one point; conversely these strict bounds exclude all integer coordinates. There is a separate t variable for each pair (n,q), even when the same rational base q appears at different dilations.

Writing h_i=H_i/g_i with H_i∈Z, (4) is a finite system of strict rational linear inequalities on integers H_i,t_q; rational denominators are fixed once the base points and tests are fixed. Clear positive denominators and convert strict inequalities to weak integer inequalities by a unit adjustment. Integer linear feasibility is decidable (e.g. Presburger arithmetic), with witnesses found by enumerating integer vectors after affirmative decision if needed. This proves the lemma, with no products of unknowns. In particular if the bounded base points are enumerated from finite known grids and the tested base points range over bounded boxes, all relevant tested coordinates are finite and the lemma is a complete decision procedure.

## 4. Interior tested slice: a second global flat direction

Suppose a<b and some tested abscissa q=j/n, n∈E', satisfies a<q<b. Choose one such pair effectively from the fixed x_i. For any genuine witness hull, its fiber P_q={(y,z):(q,y,z)∈P} is nonempty compact rational, since its x-projection is [a,b]. The set n P_q avoids Z² because j=nq is integer and nP avoids Z³. Apply the planar flatness bound (or a rational width-zero annihilator if the fiber has smaller dimension) to obtain a primitive integer functional on residual (y,z) of width ≤3/n on P_q. Complete to a unimodular residual transformation leaving x unchanged, so it is the second coordinate y. Let W be the width of y on P_q; W≤3/n≤3.

We must control all witness y coordinates, not merely this fiber. Choose a reference witness at x=a, of y coordinate y_a, and at x=b, of y coordinate y_b. Let L(x)=y_a+((y_b−y_a)/(b−a))(x−a) be their interpolating affine function. The segment between reference points lies in P, so L(q) is one of the y values in P_q. For any point (x,y,z)∈P with x≤q, combine it with the reference point at x=b using weight θ=(b−q)/(b−x) on the given point. Then θ∈(0,1], its combined x is q, and its combined y differs from L(q) by θ(y−L(x)). Both combined y and L(q) belong to the same y-projection interval of width W. Thus |y−L(x)|≤W/θ. For x≥q use instead the reference point at x=a and θ=(q−a)/(x−a). In both cases

      θ ≥ min(q−a,b−q)/(b−a) =: τ > 0,
      |y−L(x)| ≤ W/τ ≤ 3/τ.                             (5)

The positive rational τ depends ONLY on the already fixed abscissae and chosen test, not on unknown residual coordinates. This is the simultaneous nature of the bound; preserving it is why generator witness grids were fixed before choosing the second flat direction.

The slope L' may be arbitrarily large. Choose integer k nearest L' and perform the integral shear y↦y−kx, leaving x,z unchanged; this is a unimodular matrix. Then translate y by an integer m to make the modified L(a) belong to [0,1) (take m=floor of its value and subtract). The modified affine slope has absolute value at most 1/2. Under these operations differences y−L(x) are unchanged, and therefore every transformed witness y_i satisfies

    |y_i| ≤ 1+(b−a)/2+3/τ =: B.                          (6)

This finite rational bound uses only input and first-coordinate tuple. All transformations preserve each witness grid and every n-dilation lattice condition, including the shear (integer coefficient k).

Enumerate y_i∈[−B,B]∩(1/g_i)Z. Fix these base pairs (x_i,y_i). For every tested n, any possible lattice point in nP has projected first two coordinates in [na,nb]×[−nB,nB], a finite integer grid. Apply Section 3 with k=2 to these all-base tests and unknown heights z_i∈(1/g_i)Z. If a genuine witness existed, the preceding normalization puts it in one of these finite enumerations; then its integer z assignments satisfy (4). Conversely any affirmative solution of (4) yields an actual rational generator hull with all required gap exclusions, since projected coordinates outside the box are impossible by convexity. Thus the procedure is exact on this branch, with no requirement that P be full dimensional.

## 5. Boundary-only tested slices: independently normalized faces

Suppose now a<b but no tested abscissa is strictly interior. Any possible lattice point in nP for tested n must then have x-coordinate na or nb, when that number is integer. The slice at a is exactly the convex hull of those generator witnesses whose abscissa equals a: a convex combination with x=a cannot use a point of strictly larger abscissa with positive weight. The analogous statement holds at b. Let I_a,I_b denote the corresponding nonempty disjoint index groups, and put E_a={n∈E': na∈Z}, E_b={n∈E':nb∈Z}. The exclusions at a are exactly n Q_a∩Z²=∅ for n∈E_a, where Q_a=conv{(y_i,z_i):i∈I_a}, and similarly at b. No interior witness affects either face. Conversely if both face tests hold, no lattice point at any tested n is possible: there is no interior integral first-coordinate slice at those n, by assumption on the abscissa tuple. Thus these are independent problems, with freely selectable residual coordinates of all other witnesses (choose zero).

For a face with no tests choose all its residual coordinates zero. For a face with nonempty test set, choose n_0 in it and normalize its planar hull Q in its own residual lattice: flatness of n_0 Q gives a primitive direction of width ≤3/n_0 on Q (or width zero if rational lower-dimensional); apply its own unimodular coordinate change and integer translation so the first residual coordinate y ranges in [0,4]. This operation is allowed **independently** for the two disjoint index groups: we are constructing a new hull, not applying one global map, and each transformed endpoint face keeps all of its own dilation exclusions. All generators retain their grids; no new interior gap slice can appear because their x coordinates were unchanged. This is the only branch where independent transformations are used, justified by the disjoint endpoint tests. Enumerate each face's y_i∈[0,4]∩(1/g_i)Z. For its tested n, enumerate the integer first residual coordinates in [0,4n], and use Section 3 with k=1 and unknown z_i∈(1/g_i)Z to enforce all lattice exclusions. This decides the face problem and supplies witnesses; combining the two affirmative faces with zero residuals on the other indices yields the required global hull. Completeness follows by applying the independent affine lattice normalizations to any genuine solution and retaining the feasible endpoint representations.

Finally if a=b, there is a single face with all generator indices. Treat exactly the same planar method with E_a={n∈E': na∈Z}; all other tests have empty first-coordinate slices. (In fact gcd G=1 implies a is integer in this collapsed case, so E_a=E', but the algorithm does not need that observation.) Thus the collapsed case is fully covered, including a point or segment fiber.

## 6. Conclusion and computation of an intersection envelope

The outer enumeration (3) is finite. Each branch is either immediately feasible or a finite enumeration of second coordinates with a finite mixed-height decision as above, or two independent such decisions. There are no unbounded unknown slopes or multiple simultaneous lattice-normalization directions; every unbounded unknown appears only as an integer height in a rational linear system. Each successful case produces the exact rational generator hull (2), hence the cone certificate. Conversely any original rank≤4 semigroup has a hull satisfying all exclusions, and the normalizations prove that some enumerated case succeeds. This establishes a terminating yes/no algorithm for rank at most four, hence determines the exact rank whenever it is ≤4 by combining with the already proved lower-rank criteria. It also decides the generalized finite-test containment question with any nonempty E'⊂E.

For the envelope, say h∈E is separable if any rank≤4 normalescent semigroup contains S and omits h. Apply the algorithm with E'={h}, constructing a containing semigroup for each separable gap. Intersect these finitely many semigroups; the intersection consists of S plus exactly the inseparable gaps, by definition of separability, hence is the smallest intersection envelope over all containing rank≤4 semigroups. If none are separable use N. This decides whether S is itself a finite intersection and constructs one when so. No closure assumption on the class is needed.

## Prior and limits

Actual BOW arXiv2306.11564v3 p.5 Q1.9 and Prop2.1/Rmk2.2 directly checked; earlier 2212.08285 concerns quotientability, and 2605.14775 fixed-quotient recognition/rank direction does not settle unrestricted normalescence. The existing project rank-three theorem uses planar flatness, finite rational abscissae and halfplane tests. Here the new further ingredient is the fixed generator hull plus a single interior tested slice giving a simultaneous second direction via (5), with a separate disjoint-face normalization when there is no such slice. Once two base coordinates are bounded, the exact section extremal formula uses fixed barycentric coefficients. Flatness, unimodular bases, convexity and integer linear feasibility are classical. Targeted actual source, current/historical and raw registry exact queries found no rank-four normalescence recognition theorem. Scope is only the rank≤4 normalescence problem; a generator hull may have many vertices even when a simplicial witness exists, so rank-four quotientability is NOT settled by this method. In higher dimensions, boundary gap fibers may occupy several incident faces and independent normalizations can interact at shared vertices; no general extension is claimed.


## Further primary references and companion

- Averkov, Codenotti, Macchia and Santos, *A local maximizer for lattice width of 3-dimensional hollow bodies*, arXiv:1907.06199v2, Corollary 1.3 and Theorem 5.2; [DOI 10.1016/j.dam.2021.04.009](https://doi.org/10.1016/j.dam.2021.04.009). Only the upper bound below 4 is needed.
- [Rank-three companion](https://github.com/blakestone-x/math/tree/63b1e97652182a944ccde0b3e899b44ae987b9d1/Number-Theory/BogartONeillWoods-QuotientAndNormalescenceRankThree-Decidability-20261231): quotient and normalescence rank through three.
