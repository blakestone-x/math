# The remaining d6 novel-bearing crossing supports: exact finite profiles and three phase variables

This note gives an exact finite profile/parameter reduction for the **remaining**, possibly asymmetric, degree-four six-chord crossing supports; it is not a census or a proof of their nonexistence. It uses the [true crossing construction](diameter-degree-four-structure.md) and [all-old exclusion](diameter-degree-four-d6-all-old.md), so a true crossing must expose the sole novel squared length among its arc incidences. The [reflection-symmetric case](diameter-degree-four-d6-symmetric.md) is handled separately and need not be treated again for seventeen points.

## 1. The shared novel angle and exact projection

Write \(x,y,z\) for the positive arc gaps and orient \(x<z\). Put \(\delta=x+y+z<\pi/3\). The six old nonunit labels are specified by the ordered positive arc differences \(x,y,z,x+y,y+z,\delta\) in one of the five reflected generic angular chambers. Angleify the novel squared label as \(2-2\cos n\), \(0<n<\pi/3\). The four arc incidences at either endpoint are strictly increasing in its own orientation; the only possible unit incidence is the far extreme. Thus each endpoint chooses either all old short labels or one occurrence of \(n\) in its nonunit slots, and if it contacts the extreme, an appended unit. At least one endpoint chooses \(n\). Both endpoints, if they use it, use the same \(n\).

There is an unconditional coarse scale bound \(\delta>1/2\). If some anchor has both incidences old and nonunit, then \(1<|P-A_i|+|Q-A_i|\le4\sin(\delta/2)<2\delta\). Otherwise each of the two interior anchors, which cannot have a unit contact, has a novel incidence. There is at most one novel incidence at each endpoint, so these use their separate novel slots and all extreme incidences are old. If there are fewer than two contacts at the extremes, at least one extreme has both labels old and nonunit, giving the same bound. In the remaining case the two near angles are old and below \(\delta\), and the [double-contact chord bound](diameter-degree-four-d6-double-contact-old.md#2-reconstruction-in-diameter-coordinates) gives \(\delta>\pi/5>1/2\). Therefore \(0<n<(44/21)\delta\).

Apply strict contraction to every pair of consecutive nonunit angleified incidences in its own orientation. Their positive difference must be less than the corresponding gap. If the unit occurs, the last short label \(\lambda\) and the terminal gap \(g\) satisfy \(\lambda+g>\pi/3>\max(\delta,n)\). Replace this by the two homogeneous necessary inequalities against \(\delta\) and \(n\). The contact-free lists have only the consecutive strict gap inequalities. These are necessary conditions; the relaxation of the fixed unit scale is not a geometric sufficiency claim.

Each paired profile now has a system of strict linear forms in \((x,y,z,n)\). Use exact Fourier–Motzkin projection in \(n\): retain inequalities with coefficient zero, and compare every lower bound \(n>-L/a\) to every upper bound \(n<H/b\), for \(a,b>0\), by the strict linear inequality \(bL+aH>0\). Normalize the remaining gap ratios by \(x+y+z=1\), and intersect the simplex using rational polygon clipping as in the all-old packet. Reject the zero strict forms and the intersections without planar interior. Physical configurations are covered; unmodeled nonlinear conditions can rule out additional rows. Testing the shared real angle also ensures any two imposed novel-rank windows are mutually compatible.

The exact profile receipt, summed over four contact patterns in each angular chamber, is:

| Angular chamber | Excluded later by all-old theorem | One endpoint exposes novel | Both expose novel |
|---:|---:|---:|---:|
| 0 | 48 | 692 | 802 |
| 1 | 15 | 268 | 283 |
| 2 | 32 | 632 | 879 |
| 3 | 6 | 206 | 440 |
| 4 | 57 | 760 | 808 |
| Total | 158 | 2,558 | 3,212 |

Thus 5,770 paired ordered profiles remain for geometric tests, prior to excluding the already-closed symmetric subfamily. These counts enumerate possible assignments of incidence labels, not physical supports.

## 2. No fourth continuous variable is needed

Use origin-centered unit-circle anchors with rational tangent parameters \(t_i=\tan(\alpha_i/2)\), \(t_0=0\), \(0<t_1<t_2<t_3\), \(3t_3^2<1\). Then
\[
 A_i=\left(\frac{1-t_i^2}{1+t_i^2},\frac{2t_i}{1+t_i^2}\right),\qquad
 |A_i-A_j|^2=\frac{4(t_i-t_j)^2}{(1+t_i^2)(1+t_j^2)} .
\]
For either endpoint, each actual assigned non-novel squared distance is one of these rational functions or the unit. There are at least three such assigned arc incidences at each endpoint. For a point \(X\), subtract the three equations \(|X-A_i|^2=d_i\). Since three distinct unit-circle anchors are noncollinear, the resulting two-by-two linear system for \(X\) is nonsingular; hence \(P,Q\) are rational functions of \((t_1,t_2,t_3)\) determined by their profile.

Check an absolute incidence at each recovered endpoint, remaining prescribed old incidences, \(|P-Q|^2=1\), and both radial squared lengths against the palette. Compute the novel squared length by evaluating one selected novel incidence; test its distinctness from every old label, its range below one, and equality at the other novel slot if present. Check the angle-order chamber and that the endpoints lie on the two expected exterior sides of the arc. All these conditions are rational equalities or inequalities, and positive squared denominators can be cleared. In particular \(n\) has been eliminated, not retained as a fourth continuous parameter.

Since the seven-point support now supplies the entire palette, any further point is among \(8^3=512\) candidates obtained by assigning its squared distances to a fixed triple of noncollinear arc anchors. Linear subtraction again makes all candidate coordinates rational in the three \(t_i\) for each profile. Testing the eight-label distances to the remaining references and between candidates is therefore a finite collection of algebraic conditions over the three-variable support domain. This is a prospective route, not a completed check for all asymmetric supports.

**Replay.** Standard Python 3:
`python diameter-degree-four-d6-novel-profiles.py | diff -u diameter-degree-four-d6-novel-profiles-replay.txt -`.
