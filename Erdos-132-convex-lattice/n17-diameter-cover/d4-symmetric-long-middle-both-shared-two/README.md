# Long-middle both-shared two-novel: all asymmetric supports are impossible

**Theorem.** In the degree-four short-arc chamber with gaps (a,b,a), 0<a<b, δ=2a+b<π/3, a true crossing revealing exactly two distinct novel labels must have reflected endpoints. This includes the disjoint and one-shared support exclusions proved separately; the new content here treats the both-shared subclass and rules out all fifteen asymmetric rows. One of its sixteen symmetric rows is also ruled out. Thus at most one true crossing in this chamber can reveal exactly two distinct novelty labels, since any two distinct reflected diameter edges would be disjoint and parallel. The remaining fifteen symmetric two-novel rows and any three-novel rows are not claimed excluded here.

Use the checked long-middle affine necessary ledger (batch 619). Regenerate it by the supplied JavaScript cohort enumerator and retain rows in which N1,N2 both occur on both lists (four total novel occurrences). It gives 31 radius-tagged rows, of which sixteen have identical near-to-far lists (hence reflected). Index those 31 rows from 0 in the regenerated order. Among the fifteen unequal-list rows, the chord-addition determinant below is nonzero in twelve, and identically zero in rows 12,14,20.

## 1. Complementary chord relation and the twelve regular rows

Set γ=δ/2, β=b/2 with γ>β>0. In the O-centered frame the unit anchor coordinates in physical order are
    (C,−u), (D,−v), (D,v), (C,u),
where C=cos γ, D=cos β, u=sin γ, v=sin β. For any point T let w_i be its four squared distances in this physical order. Squared subtraction gives
    v(w3−w0)=u(w2−w1).
Indeed the two complementary anchor chords are parallel with lengths 2u and 2v. The same linear equation holds in reverse order for Q. Each list has exactly two known tags and both novel tags, so its coefficients in the order of the slots are (−v,u,−u,v) on the corresponding squared labels. For the two unknown novel squares, take these two equations from P and Q. The determinant, divided by v², is a polynomial in k=u/v>1. The verifier computes it directly from the positions of N1,N2, and checks that in all twelve regular rows it has no zero on k>1 (factors k−1 can be ignored). Consequently both novel squares are rational functions of the phases.

Write x=tan(δ/4), y=tan(b/4). Then 0<y<x<tan(π/12)=2−sqrt(3)<27/100. The respective sine and cosine values u,C and v,D are the usual rational transforms of x,y. The four old squares are
    2−2(CD+uv), 4v², 2−2(CD−uv), 4u²;
unit has square one. For each fully assigned squared list in physical order, the endpoint coordinates recover rationally by
    T_x = (w0+w3−w1−w2)/(4(D−C)),
    T_y = (w1−w2)/(4v).
Both denominators are strictly positive in the chamber. Test the original squared incidence at A0 from P and Q, and the equation PQ²=1. These are rational residuals in x,y. The exact verifier constructs their numerator polynomials directly from the above field operations.

## 2. Rational recovery for the three singular asymmetric rows

In rows 12,14,20, P's two known slots are its two extremes and Q's two known slots are its two interiors. Let mP be the mean of P's extreme squared labels, and mQ the mean of Q's interior squared labels. Their vertical coordinates P_y,Q_y are fixed by the corresponding known squared differences. Their unknown novel-mean incidences are on the other slot pairs, and equality of the two novel means gives
    K=P_x+Q_x=(mP−mQ)/(2(D−C)).
Also the two novel differences must agree: P_y v+Q_y u=0. Write BP=1+P_y²−mP, BQ=1+Q_y²−mQ. The mean equations are P_x²−2C P_x+BP=0 and Q_x²−2D Q_x+BQ=0. Substitution Q_x=K−P_x and subtraction recover
    P_x=(K²−2DK+BQ−BP)/(2(K−C−D)),  Q_x=K−P_x.
The denominator does not vanish in any actual crossing: P is strictly outside the wedge of the extreme anchors, while Q is strictly outside the wedge of the two interior anchors. In the midpoint radial/tangential coordinates, an exterior point with radial coordinate at least the pair's positive cosine would have tangential magnitude strictly larger than the pair's sine, and radius greater than one. Hence P_x<C and Q_x<D and K−C−D<0. This argument uses each point's positive radial coordinate, which follows from its being within distance one of both extreme anchors while having positive radius. More explicitly the actual polar interval in the uncentered frame is (δ−π/2,π/2), and subtracting γ fits inside (−π/2,π/2).

Use four rational residuals: the novel difference equation, one original old incidence for each endpoint, and the unit PQ equation. No determinant or square-root continuation is needed at the phase boundaries.

## 3. Exact univariate elimination

The Python verifier removes only polynomial factors known nonzero on 0<y<x<2−sqrt(3) (x, y, x−y, x+y, 1+x², 1+y²), and multiplicities can be dropped. It computes the resultant eliminating y of the first residual numerator with each of the others and gcds these resulting polynomials in x. Every actual phase must be a root of this gcd: specialization of a Sylvester determinant at a common finite root gives zero even if degrees drop. Remove x and x²−4x+1 from the projection polynomial, as neither is zero in the strict x domain. The verifier counts roots exactly on [0,27/100] after these removals. Fourteen rows have none.

The sole exceptional projection is regular row 6. The exact gcd has just one root on the enlarged interval, necessarily the root α∈(13/100,14/100) of x^4+8x³+2x²−8x+1. In the exact number field Q(α), the gcd of the three specialized residual polynomials in y is
    y+(-α³−9α²−9α+3)/4.
The constant exceeds 39/100 on the isolating bracket, and hence the required y would be negative. This is impossible. The coefficient is verified directly in the ground field (some pretty printers display its algebraic sign misleadingly). This finishes all fifteen asymmetric supports without an angular mesh or a phase-boundary exception.

## 4. One further symmetric row and final scope

The identical-list row (N1,b,a+b,N2) is also impossible: reflected diameter coordinates give S_(a+b)−S_b=ell_b. In the earlier one-novel argument we proved (S_(a+b)−S_b)/ell_b<1 throughout b>a, δ<π/3 (strictly decreasing in b at fixed δ, and already <1 at b=δ/3). That same purely geometric inequality applies to this row regardless of which other slots are novel.

Thus fifteen reflected two-novel rows remain. Their symmetric support phase can be evaluated from any known squared incidence and the fixed horizontal coordinates: with P=(0,0), Q=(1,0), the anchor of centered angle θ has abscissa 1/2+sin θ and height Y_O+cos θ, and the known incidence gives the positive root for that height. The portable 3-of-5 candidate rule from the one-novel manuscript then controls their at-most-one-hidden-label extension, but an exclusion of those fifteen phase families is not asserted here.

## Reproduction

Run the standalone cohort generator with Node, piping its full JSON into the standard Python/SymPy verification source. It recomputes the cohort from the affine profile rules rather than assuming a separately hand-entered table. The Python assertions check the regular/singular split, determinant root exclusions and every exact resultant/field result. No geometric sampling or ambient set census is used.
