# Long-middle reflected three-novel double-contact crossing is excluded

**Theorem.** In a seventeen-point planar set with at most eight distances and diameter vertex-cover number at least four, take a degree-four center whose successive short-arc gaps are (a,b,a), 0<a<b and δ=2a+b<π/3. A reflected full-palette true crossing cannot have both extreme contacts. The contactless reflected rows are not part of this note.

Let γ=δ/2, β=b/2 and T=sin γ, C=cos γ, s=sin β, c=cos β. The reflected geometry, as in the prior long-middle extra-contact proof, has
    A0=(C,−T), A1=(c,−s), A2=(c,s), A3=(C,T),
    P=(h,−1/2), Q=(h,1/2).
Both extreme unit contacts give h=C−w, where η=1/2−T and w=sqrt(2η−η²). Put ρ=h²+1/4 and let D=S_δ=4T². The nonunit labels N1,N2,N3 in near-to-far order are all novel; their squared values are n1=2η, n2=(c−h)²+(1/2−s)² and n3=(c−h)²+(1/2+s)². The old squares are S_a=(c−C)²+(T−s)², S_b=4s², S_(a+b)=(c−C)²+(T+s)², and D. These seven labels, together with unit, exhaust the palette; ρ must be one of the seven nonunit labels.

The two contacts create the diameter 5-cycle O,A0,Q,P,A3. By the unrestricted odd-trunk lemma all other diameter edges are leaves on its vertices, and unless a new contact touches an extreme the three vertices O,P,Q cover all diameter edges. Reflection allows the extra contact R=(x,y) at A0. The same exact lens argument as in the long-middle two-novel packet gives 0<x<h, 0<y<1/2, OR²,RQ²<ρ<RP² and strictly increasing distance from Q to R at the three nonhost anchor positions. As R is an additional leaf, RP,RQ<1. In particular RA1²>QA1²=n3 and RA1<1, so RA1 is one of the four old lengths; consequently n3<D. The ratio n1<D forces T>.3.

## Directed phase and leaf check

Use the exact phase rectangle T∈[.3,.5], s∈[0,.5], keeping s<T and T<3s−4s³ from b>a (since γ<3β<π/2). The directed test checks the radius match and for each old squared choice at A1 strictly above n3, constructs the one possible contact-circle branch
    A0+α V+sqrt(1/m−α²) V^perp,
    V=A1−A0, m=|V|², α=(1+m−RA1²)/(2m).
The positive branch is forced by x<C,y>0, V_x,V_y>0. A denominator not strictly separated from zero goes on to subdivision. Check the coordinates, outside ray, the radial and strict leaf inequalities, membership of all five unassigned squared incidences in the seven nonunit labels, and strict anchor order. No missing global label is permitted because the crossing already measures all eight. The high-phase radius test omits D for T>.49 by the exact identity D−ρ=2Cw−η(6T+4)>0; this inequality follows from η<.01 and w²=η(2−η). The verifier uses only necessary comparisons on outward intervals.

## Regular-pentagon terminal box

The directed guard certifies that only S_a is short (<.01 squared) and every other measured squared label is in one of the bands [.372,.392], [.990,1.010]. Short adjacency is an equivalence relation (two short lengths sum to less than the smallest long one), and each short class is equilateral with at most three points. By the doubled four-point Gram determinant, all four-point representative labels at the two long bands must come from the 25 allowed binary patterns. Adding vertices, the exact prefix counts are 4,7,9,0 at orders 3,4,5,6. Thus at most five classes, giving at most fifteen points. No exact limiting pentagon phase is assumed.

## Saturated terminal box

The remaining terminal guard certifies .499<T<.5 and T−s<.06, implying 0<a=γ−β<.07 because arcsin has derivative at most 1/C<1/.866 on [s,T]. Thus η<.001, w<.04474, .866<C<.867 and η/w<.0224. We show no leaf in this whole range.

Write m=γ−a/2 and e=(sin m,cos m), so A1−A0=ell_a e. If RA1=S_(a+b), its contact equation forces
    R·e=(1−S_(a+b))/(2ell_a) > sin(δ−a/2).
But Q·e−sin(δ−a/2)=η cos m−w sin m<0 (sin m>.468 and η/w<.0224), and R·e<Q·e since x<h,y<1/2. So RA1 cannot be S_(a+b) or either smaller old square, leaving RA1²=D. In particular
    R·e=η(1+2T)/ell_a.

The available radius matches here are only S_b,S_(a+b),n3. Indeed A and the near novels n1,n2 have square below .073 (n1=2η and n2−n1<=ell_a), whereas ρ>.92. Unit is barred by |OP|<1 and D by the previous identity. The following generous bounds hold on this terminal guard:
    1.57w < D−ρ < 1.74w,
    1.65a < D−S_(a+b) <1.74a,
    3.16a < D−S_b <3.48a,
    1.62a < ell_a K_f <1.76a,
where K_f=cos m+2h sin m and n3=1−ell_a K_f. For the first bound use η/w<.0224 and C>.866. The next two are the chord-difference identities 2ell_a sin(δ−a/2) and 2ell_(2a) sin(δ−a) (use U−δ<=2η/.866, ell_a/a and ell_(2a)/(2a) both >.999, and sin U=√3/2). The last uses .468<sin m<.5, .866<cos m<.884, and .821<h<.867. Also 1−D<.09w. Hence a lies between .45w and .56w if ρ=S_b, and a>.89w if ρ=S_(a+b) or n3.

Write r=|R|. Its midpoint angle is π/2−γ−arcsin(r/2) because RA0=1. Consequently R·e=r cos(a/2+arcsin(r/2)). The measured equation above puts R·e between .999 w²/a and 1.002 w²/a: use η/w²=1/(2−η) and ell_a/a>.999. Since r<1 and a<.07, the cosine exceeds .84, first giving r<2.66w<.12, and then the sharper cosine exceeds .995. Thus
    .999 w²/a < r < 1.008 w²/a,    R_y/r>.83.
The last inequality follows from R_y/r=C sqrt(1−r²/4)−Tr/2.

If ρ=S_b, then 1−RA3²=4T R_y>2.95w, while 1−S_b<1.83w. All other high levels exceed S_b: in particular D−n3<1.76a<.986w versus D−S_b>1.57w. The square RA3 is still high (> .76), so it matches neither a high nor a low measured value. If ρ is S_(a+b) or n3, then S_b<ρ and
    0<RP²−ρ=2w R_x+2η R_y<2.34w²<D−ρ.
It follows that RP² must equal the other of S_(a+b),n3, since this is the only remaining measured value that could lie between ρ and D.

### Exact algebra for the two remaining radius matches

If ρ=S_(a+b), set z=sqrt(ρ−ρ²/4); the addition formulas for γ+β give c=C(1−ρ/2)+Tz, s=Cz−T(1−ρ/2). Then the target RP² is n3. If ρ=n3 then 2hc=1+s, giving c=4h/(4h²+1), s=(4h²−1)/(4h²+1); target RP² is S_(a+b). In either case R is subject to the two linear equations
    2(c−C)x+2(T−s)y=1−4T²,
    2w x+2η y=target−ρ.
Use their determinant-cleared numerators for R in the unit-contact residual. This necessary residual, even at a vanishing determinant in a relaxed cell, is algebraic over the rational field in T with radicals C,w and optionally z. Their squares are 1−T², 1−(1/2+T)², and ρ−ρ²/4. Successive quadratic norms give the exact necessary univariate numerator. The Python checker computes them without a phase cutoff at .5: after removing only the forbidden root T=.5, the polynomial degrees are 38 and 14 and both have zero roots on [.499,.5]. Therefore neither radius branch can give the required R.

## Replay

Run the Node directed cover and the Python/SymPy radical-norm checker. Directed replay: 8347 visits, depth 28; 2375 phase rejects, 1695 direct leaf rejects, 101 saturated guards, 3 regular-pentagon guards, unresolved 0. Every interval bound is outward with integer arithmetic, children overlap on the split, and unresolved caps throw. This excludes only the double-contact reflected full-palette row; other long-middle full-palette profiles are separate.
