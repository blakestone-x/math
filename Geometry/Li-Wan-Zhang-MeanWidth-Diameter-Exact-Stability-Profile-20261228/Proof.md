# Exact two-sided mean-width profile at prescribed diameter and distance from a diameter segment

Two independent cold mathematical/source audits passed on the exact frozen proof, December 28, 2026. Direct source Haizhong Li, Yao Wan, Yijia Zhang, On the Minimization of Total (n−2)-th Mean Curvature in R^n, J. Geom. Anal.36 (2026), 363, published September 21, 2026, DOI 10.1007/s12220-026-02609-4, https://link.springer.com/content/pdf/10.1007/s12220-026-02609-4.pdf. Actual Theorem 1.9 p7 gives w(K)≥c_n diam(K)+σ_n^* b²/diam(K) for some dimension constant, where b is maximal distance from K to a specified diameter segment. Remark 1.11 confirms this interpretation; §5.3 pp23–24 proves it via axisymmetric symmetrization and a nonsharp coefficient. Corollary 1.10 gives Hausdorff stability. The present elementary unified theorem gives the exact lower envelope, best possible universal quadratic coefficient and inverse modulus, exact upper envelope in the same parameters, and full attainment range. This is a refinement of that theorem, not a claimed solution of their distinct immersed-surface Topping conjecture or other curvature inequalities.

Mandatory related prior: Böröczky–Wintsche, Extremal mean width when covering the 1-skeleton, Bull. London Math. Soc. 39 (2007), DOI 10.1112/blms/bdm081, https://www.renyi.hu/~carlos/meanwidth.pdf p2 Eq(1) proof and p3 Eq(4) setup already use a triangle containing a diameter segment and a farthest transverse point, in their argument for 2-dimensional inradius and extremal coverings. This farthest-triangle observation is PRIOR; it is not new geometry. Classical support integral, first intrinsic-volume normalization, strict support monotonicity, symmetric difference bodies, and the planar Reuleaux triangle constant-width property are standard and credited. The source itself credits Alexandrov for w>c_n D in full dimension. The present result is the exact two-sided profile and sharp constants in the source's specific parameters. Direct indexed queries of the title/DOI and mean-width diameter stability triangle, and live repository DOI search, found the source and the earlier triangle observation but no identical two-sided formula. Priority remains provisional; no separate named open-problem count.

## Theorem

Let n>=2 and let K be a nonempty compact convex set in R^n of positive diameter D. Fix any segment of length D with endpoints in K. Translate and rotate so it is L=[−R e_1,R e_1], R=D/2. Put b=max_{x∈K}dist(x,L). Define c_n=2 omega_{n−1}/[(n−1)omega_n], where omega_j=surface area of S^(j−1), exactly the source mean-width normalization. Thus w(K)=2 integral h_K dσ with σ spherical probability, w(segment of length D)=c_n D, and w(K)=c_n V1(K) for the usual first intrinsic volume (segment value equals length).

The feasible values are 0<=b<=sqrt(3)D/2 (for full-dimensional bodies b>0). The exact possible mean widths form the interval

    lower(D,b) <= w(K) <= upper(D,b),

where

    lower(D,b) = c_n/2 · [D + sqrt(D²+4b²)],                    (1)

and

    upper(D,b) =
      w(B(0,R) intersect {||proj_(e1-perp)x||<=b}),  0<=b<=R;
      D,                                            R<=b<=sqrt(3)R.     (2)

Both ends are attained among compact convex sets. If b>0 all intermediate values above the lower endpoint are attained by full-dimensional bodies, and the lower endpoint is attained by a full-dimensional body precisely in n=2. In all dimensions it is the exact infimum over full-dimensional bodies for b>0.

For 0<b<=sqrt(3)R, equality in (1) holds precisely for an isosceles triangle with base L and vertex at transverse distance b from its midpoint; b=0 gives K=L. For b<=R, equality in (2) holds precisely if the central symmetral (K−K)/2 equals the ball-cylinder intersection in (2); for b>=R, equality in (2) holds precisely for constant-width-D bodies. At b=R both equality descriptions agree.

The upper envelope can equivalently be given by an explicit one-dimensional integral: if t=|u·e_1| for uniform u∈S^(n−1), with probability density

    p_n(t) = [2 Gamma(n/2)/(sqrt(pi) Gamma((n−1)/2))] (1−t²)^((n−3)/2),
    0<t<1,

then for 0<=b<=R,

    upper(D,b)=2 int_0^1 H_{R,b}(t) p_n(t) dt,

    H_{R,b}(t)= R                            if R sqrt(1−t²)<=b,
                t sqrt(R²−b²)+b sqrt(1−t²)  otherwise.

In particular the sharp universal quadratic constant in source Theorem 1.9 is

    σ_n^* = 2c_n/3,

and the exact inverse Hausdorff estimate, writing q=w(K)/(c_n D), is

    b/D <= min(sqrt[q(q−1)], sqrt(3)/2).                        (3)

In the near-segment regime the best asymptotic coefficient in (1) after subtracting c_n D is c_n b²/D, not the universal worst-case coefficient 2c_n/3. No statement about the diameter of immersed nonconvex surfaces is made.

## Proof

Every x∈K is within distance D of both endpoints of L. Writing x=a e_1+v with v perpendicular to e_1 and r=||v||, these two constraints give |a|<=R and (R+|a|)^2+r²<=D². Thus the orthogonal projection lies on L, dist(x,L)=r, and r<=sqrt(D²−R²)=sqrt(3)R. In particular b is exactly maximum transverse radius relative to this coordinate origin.

For the lower bound, take a maximizing point p=a e_1+b e_2 (choice of unit transverse e_2 when b>0). K contains the triangle T=conv{−R e_1,R e_1,p}. By monotonicity and ambient invariance of V1, and planar first intrinsic volume equal to half the perimeter,

    w(K)/c_n >= V1(T)
       = 1/2[D+sqrt((R+a)^2+b²)+sqrt((R−a)^2+b²)].

For b>0 strict convexity of x -> sqrt(x²+b²) makes the sum of the last two roots minimal uniquely at a=0, with value sqrt(D²+4b²). This proves (1). Mean width is strictly monotone for proper inclusion of compact convex sets: if T is a proper subset of K, separation supplies a direction where h_K>h_T, and by continuity a positive spherical-measure open set. Thus equality iff K=T and a=0. The isosceles triangle with base D and height b has diameter D because b<=sqrt(3)R implies its other two sides are at most D; by convexity its maximum transverse radius is b. When b=0 all of K lies on the segment and contains it, hence equals L. This establishes feasibility and lower attainment.

For the upper bound when b<=R, use the central symmetral C=(K−K)/2. Support additivity and rotation/reflection invariance give w(C)=w(K). For any x,y∈K, the norm of (x−y)/2 is at most D/2=R and its transverse norm at most (||proj x||+||proj y||)/2<=b. Hence C⊂C_max=B(0,R)∩{||proj_(e1-perp)x||<=b}. This intersection is compact convex symmetric, contains both endpoints and the point b e_2, and lies within the ball of radius R, so its diameter and transverse maximum are precisely D and b. Monotonicity gives (2); strictness characterizes equality by C=C_max. The support formula H is elementary constrained maximization: for u with |u·e1|=t, choose transverse vector of length r along the transverse projection of u, and longitudinal coordinate with its favorable sign; support = max_{0<=r<=b} [t sqrt(R²−r²)+sqrt(1−t²)r]. The free unconstrained maximizer r=R sqrt(1−t²) is either feasible or is replaced by r=b (endpoints t=0,1 via continuity). Integrating gives the stated explicit upper expression; spherical marginal density is standard and applies including n=2.

For b>=R, the universal bound w(K)<=D follows from width in every direction<=D, and equality holds iff each directional width equals D, by support continuity. We now realize every b in this region. In the plane spanned by e1,e2, let T_R be the Reuleaux triangle of width D with defining vertices −R e1,R e1,sqrt(3)R e2. It is symmetric about the e2 axis, and is the intersection of disks of radius D around the three vertices. Revolve it about e2 in R^n (in n=2 retain the planar triangle-shaped curved body). In coordinates x=z e2+u, u∈e2-perp, the rotational body C_R has sections ||u||<=f(z), where the planar T_R section is the interval [−f(z),f(z)]. The function f is concave and nonnegative on its axial interval by convexity of T_R; the resulting rotational body is therefore convex by the triangle inequality and concavity. It is full-dimensional, and any directional support is exactly that of T_R in the corresponding meridian, by rotational invariance. Since T_R has constant width D, the rotational body has that width in every direction as well. It contains the specified endpoints and the apex sqrt(3)R e2, hence its b is exactly sqrt(3)R by the universal feasibility bound. 

The ball C_0=B(0,R) has diameter D, contains the same endpoints, and its transverse maximum is R attained at R e2. For lambda∈[0,1], the Minkowski convex combination C_lambda=(1−lambda) C_0+lambda C_R retains constant width D by support additivity, retains both endpoints, and has maximal transverse radius exactly (1−lambda)R+lambda sqrt(3)R. The upper bound on this radius follows from the triangle inequality; its lower bound follows from the aligned specified apex points. Thus all b>=R are realized by full-dimensional constant-width bodies, proving the upper bound with attainment. The equality criterion follows from the all-direction width condition. At b=R, equality w=D implies the central symmetral has support D/2 every direction, hence is B(0,R), agreeing with the previous case.

To realize the entire interval, choose for each b>0 the isosceles lower triangle and one of the just-constructed maximizing bodies with the same chosen b e2 apex and the same endpoints. Both have all their points in the transverse cylinder of radius b. Their Minkowski convex mixtures retain the endpoints and the apex, have diameter at most D by the Minkowski diameter bound and at least D by those endpoints, and have transverse radius at most b by the common convex-cylinder inclusion and at least b by the apex. Mean width is affine under the mixture. For n>=3 and positive mixture weight of the maximizing body the mixture is full-dimensional. The upper body is full-dimensional for every b>0 by the constructions. Thus all intermediate widths above the lower endpoint are realized in full dimension, and its infimum is approached in the limit of vanishing mixture weight. For n=2 the lower triangle itself is full-dimensional.

Lastly, elementary algebra gives from (1)

    w(K)−c_n D >= c_n b²/D · 2/[sqrt(1+4(b/D)²)+1].

The rational factor decreases from 1 at zero to 2/3 at b/D=sqrt(3)/2. The latter value is realized by the equilateral triangle (approached by full-dimensional mixtures in n>2), so 2c_n/3 is the largest valid universal coefficient. The expansion at zero is c_n b²/D+O(b^4/D^3) for the exact lower isosceles triangle, establishing the sharp local coefficient. Rearranging (1) with q>=1 gives 1+4(b/D)^2<=(2q−1)^2 and therefore (3), with the feasibility cap. The equality and realization arguments prove sharpness throughout the entire admissible range. 
