# At most one new diameter-contact point for a regular nonagon with eight distances

**Theorem.** Let Y be a finite planar set containing a regular nonagon V0,...,V8, and suppose the diameter of Y equals the diameter of that nonagon. If Y determines at most eight positive distances, at most one point of Y outside the nine vertices is at diameter distance from a nonagon vertex.

This is stronger than forbidding two leaves at adjacent parents: it treats every pair of distinct parents. It does not bound additional points having no diameter contact with the core, does not treat irregular diameter nine-cycles, and does not assert a closure of any h12 search sector by itself.

## Any new diameter-contact point is forced onto one radial position

Normalize the nonagon's circumradius to1 and let its diameter be L. We have1<L<2. Rotate so a new point Q has |Q−V0|=L with V0=(1,0). Since all core points have norm1, subtracting squared distances gives

    |Q−Vj|²−|Q−V0|² = 2 Q·(V0−Vj) <= 0.

Taking j=1,8 confines Q to the closed angular cone centered on the negative x-axis with half-angle π/9. Indeed if Q=(x,y), the two inequalities are

    x(1−cos(2π/9)) ± y sin(2π/9) <= 0,

so x<=0 and |y|<=−x tan(π/9). Q is nonzero because its distance to V0 is L>1. Its polar direction lies between8π/9 and10π/9.

The two boundary rays contain V4,V5 respectively. Each ray has exactly one positive-radius intersection with |Q−V0|=L: the quadratic in the ray radius has constant term1−L²<0 and hence one positive and one negative root. Since V4,V5 are already on that circle, the boundary intersections are precisely those old vertices. Q is new, so its direction lies strictly inside the cone.

If the nine distances from Q to the nine core vertices were all distinct, Y would have at least nine positive distances. Thus some two of them are equal. The perpendicular bisectors of pairs of regular-nonagon vertices are exactly its nine reflection-axis lines through the circumcenter; their rays have angles that are integer multiples of π/9. The only such ray strictly between8π/9 and10π/9 isπ. Therefore Q lies on the negative x-axis, and its radius is forced by |Q−V0|=L:

    Q=−r V0,    r=L−1>0.

For any chosen parent Vi the sole possible new point is therefore Qi=−r Vi. This argument did not assume in advance that a new point had exactly one diameter parent. The forced Qi does have a unique parent, because the negative radial direction is in the interior of the farthest-vertex cone. Two distinct new contact points must correspond to distinct parents.

## One contact point already uses eight distances

Write t=2cos(2π/9). The triple-angle identity gives

    f(t)=t³−3t+1=0.

The polynomial is irreducible over Q: the only possible rational roots±1 are not roots. Put

    T1=t,  T2=t²−2,  T3=−1,  T4=2−t²−t,
    cj=2−Tj  (j=1,...,4),    q=c4=t²+t=L².

Here Tj=2cos(2πj/9), and c1,...,c4 are the four distinct squared core lengths. For Q0=−rV0, its distance to V0 is L, already a core length. Its remaining distances occur in four symmetric pairs, with squared lengths

    sj=1+r²+rTj = q+2−Tj+(Tj−2)L,    j=1,...,4.

The sj are distinct because r>0 and T1>T2>T3>T4. The exact certificate below proves sj differs from every ci, for all16 pairs. Thus the core plus one new contact point already determines exactly eight squared lengths, the palette {c1,...,c4,s1,...,s4}.

## Every second contact point forces a ninth distance

For two distinct forced points Qi,Qj, let k in {1,2,3,4} be their shorter cyclic parent separation. Their squared separation is

    |Qi−Qj|² = r² ck = (q+1−2L)ck.

The certificate verifies, for all four k, that this number is different from all eight palette members. Hence a second new contact point forces a ninth positive distance, contradicting the hypothesis. This proves the theorem.

## Exact algebraic certificate

Every comparison has the form A(t)+B(t)L with A,B reduced modulo f. If it vanished at the actual t and positive L, then

    N(t)=A(t)²−q(t)B(t)²

would vanish. In the field K=Q[t]/(f), multiplication by N is a rational3×3 matrix. A nonzero determinant makes N invertible and in particular nonzero in every real embedding. Thus a nonzero determinant certifies the desired inequality without numerical approximation or a choice of algebraic root.

`verify.py` implements polynomial arithmetic modulo t³=3t−1 with integer triples and evaluates the3×3 determinant directly. It regenerates48 certificates:16 comparisons sj−ci and32 comparisons r²ck against the eight palette members. Every rational norm is nonzero. The file `certificates.json` records A,B, the relative norm N and its integer determinant for every comparison; the verifier compares it exactly to the regenerated data and checks the full expected48-norm list.

The separate `interval-check.py`, supplied independently by the root researcher, gives a corroborating standard-library rational-interval proof. It isolates t in a rational interval within(1,2), where f is strictly increasing, propagates exact intervals for L and the palette, and checks disjointness for all four parent gaps. Decimal displays in its output are only labels; every decision uses exact Fraction inequalities.

## Replay and scope

Run `python3 verify.py` and `python3 interval-check.py`; no external packages are needed. This is a classical geometric proof with two exact arithmetic checks, not Lean formalization. Applications to an arbitrary diameter nine-cycle additionally require a complete classification of its nonregular branches; none is assumed here.
