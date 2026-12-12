# Three revealed novel arc labels in the long symmetric degree-four chamber

**Proposition (finite fibers, not exclusion).** Let a 17-point planar set with at most eight distances and diameter vertex-cover number at least four have a degree-four diameter vertex \(O\) with successive anchor gaps \((a,b,a)\), \(b>a>0\). Consider only a true crossing that reveals exactly three distinct novel squared labels in the union of its two ordered arc lists. Put \(\lambda=\sin(a+b/2)/\sin(b/2)\in(1,3)\). For each fixed \(\lambda\) and full arc/radial label profile, at most eleven values of the other angular parameter are possible, each giving at most one support. For reflected profiles eleven improves to ten. This is not a bound on the number of possible \(\lambda\)'s or an exclusion of the three-novel regime.

Use the [long symmetric chamber input](../d4-symmetric-long-middle/README.md): every crossing endpoint reveals at least one novel arc label. It has at least one old incidence because its four arc incidences are distinct and there are only three novel values. The palette is complete; each squared radius \(\rho\) is positive below one and uses one of seven nonunit palette labels.

## 1. Full linear rank at every phase

Rotate the anchors to \((-c,-d,d,c)\) with \(c=a+b/2\), \(d=b/2\), so \(0<d<c<\pi/6\) and \(c<3d\). Define
\[
 \lambda=\sin c/\sin d,\qquad \mu=\cos c/\cos d,\qquad
 D=\lambda^2-\mu^2,\qquad H=(1-\mu^2)/D=\sin^2d.
\]
The geometric box has \(1<\lambda<3\), \(0<\mu<1\), and its additional strict tests are \(\lambda^2H<1/4\) and \(\lambda<3-4H\). Indeed the first is \(c<\pi/6\), and on satisfying it we have \(3d<\pi/2\), so \(c<3d\) is equivalent to \(\sin c<\sin(3d)\). Conversely recover \(d=\arcsin\sqrt H\), \(c=\arcsin(\lambda\sqrt H)\). The old chord squares are ordered by the angles \(c-d,2d,c+d,2c\), followed by the diameter square one. The identities \(\cos(c\mp d)=\mu(1-H)\pm\lambda H\) and \(\sin^2c=\lambda^2H\) make all old squared labels rational, with denominator \(D\) and numerator of degree at most two in \(\mu\) at fixed \(\lambda\).

For an endpoint \((x,y)\), set \(X=x\cos d,\ Y=y\sin d\). Its four incidences \(f_0,\ldots,f_3\) in anchor order obey the affine relation with row \(W=(1,-\lambda,\lambda,-1)\). Moreover
\[
 Y=(f_0-f_3)/(4\lambda),\quad
 X=(f_0+f_3-f_1-f_2)/(4(1-\mu)),\quad
 f_0-\mu f_1-\mu f_2+f_3=2(1-\mu)(1+\rho).
\]
These follow by expanding; conversely they give the unique linear reconstruction of \(X,Y,\rho\). For a chosen radial label, the radius row's coefficients on novel values come from \(U=(1,-\mu,-\mu,1)\) after subtracting \(2(1-\mu)\) at the chosen novel label, if any.

Represent old slots with zero, and novel slots by increasing labels 1, 2, 3. For each endpoint choose one to three novel slots and labels in the appropriate order, increasing for \(P\), decreasing for \(Q\). Insist that the pair covers all three. There are 616 ordered coefficient patterns. In 612, the two \(W\) rows are independent throughout the chamber. In the other four, exactly one slot per endpoint is old, those slots mirror, and the \(W\) rows are negatives. Thus the two old entries must be equal and the full four lists reverse. Three noncollinear anchors determine a point from their squared distances, so the endpoints are reflected about the short-arc bisector.

In every independent case the two \(W\) rows and the two chosen radial rows together have rank three at **every** geometric phase. The verifier checks all \(612\cdot4^2=9{,}792\) coefficient types (each radius is any old or one of three novel labels). The two three-row determinants obtained by augmenting the \(W\) rows with either radial row are linear in \(\mu\). Their common polynomial factors are among
\[
 \lambda,\lambda\pm1,\mu,\lambda\pm\mu,\lambda-\mu+2,\lambda+\mu-2,
 2\lambda\mu-\lambda-\mu,\quad 2\lambda\mu-\lambda+\mu.
\]
All are positive physically. The two nontrivial inequalities follow from \(\sin(c+d)>\sin(2d)\) and \(\sin(2c)>\sin(c+d)\), respectively, after multiplication by \(\sin d\cos d>0\); the latter also gives the final shifted inequality. Divide out the common factors, take the resultant in \(\mu\), and check its roots in \(1<\lambda<3\) by exact specialization of the two linear conditions. A vertical common-root locus is not ignored. Of 544 resultant-root occurrences, 276 give joint roots in the coarse \(\lambda,\mu\) box and none pass the two strict geometric inequalities.

For reflected profiles take \(P\) on the lower side. Its ordinary vertical coordinate is \(-1/2\), since separation from its reflected \(Q\) is one. Add \(f_3-f_0=2\lambda\sqrt H\). With the \(W\) row and the chosen radial row, the determinant on three novel labels in all sixteen reflected coefficient types is \(\pm2\lambda\) or \(\pm2\lambda\mu\). Thus the crossing support for fixed angles and a full label profile is unique in this branch too.

## 2. Uniform degree bound for nonreflected profiles

Fix any \(\lambda\in(1,3)\). At least one radial-row minor is a nonzero polynomial in \(\mu\); choose it, with determinant \(\Delta\) of degree at most one. At most one phase is excluded from this chart, and the full rank assertion still gives its unique reconstruction. Cramer's rule expresses every novel label with denominator \(D\Delta\) and numerator degree at most three: the two arc row right sides have numerator degree at most two over \(D\); the third multiplies old labels at most by a linear polynomial. Reuse this denominator and degree bound for all assigned arc and radial labels.

Impose the unused radial-row consistency, both radius norms and the crossing norm. The scaled metric is \(X^2/(1-H)+Y^2/H\). Clearing denominators yields one consistency polynomial of degree at most four and three metric polynomials of degree at most ten. In detail \(X\) has denominator \(D\Delta(1-\mu)\), and \(Y\) denominator \(D\Delta\) up to nonzero constants, each numerator of degree at most three. The squared coordinates are then multiplied by \(D/(\lambda^2-1)\) and \(D/(1-\mu^2)\) in the metric. A common clearing factor up to a nonzero constant is \((D\Delta)^2(1-\mu)^2(1-\mu^2)\).

At least one necessary polynomial is nonzero for **every fixed** \(\lambda\). Otherwise let \(\mu\to1\) in the chart and the chamber. All anchors converge to \((1,0)\) and the real reconstructed points meet the original metric equations throughout this limit, though no inequality is needed. If each endpoint has a short old arc incidence, both tend to \((1,0)\), contradicting separation one. An endpoint without a short old label has only the unit old label and all three novel labels. If both lacked short old labels, the pattern would be reflected (the contact slots mirror). If just one lacks a short old label, it shares a novel with the other endpoint, but its arc distances all tend to one, while the other's all tend to zero. Hence there are at most ten phases in the chart and at most one additional at the zero of \(\Delta\).

## 3. Degree ten for reflected profiles

Write \(P=(x,-1/2)\) and \(X=x\cos d\), let \(s=\sqrt H\), and express \(\sin\gamma_i=\alpha_i s,\ \cos\gamma_i=\beta_i\cos d\) at the four slot angles. Thus \(\alpha=(-\lambda,-1,1,\lambda)\), \(\beta=(\mu,1,1,\mu)\). Write \(L=n_i/D\) for the old arc value. The old incidence equation is \(2\beta_iX=1+\rho+\alpha_i s-L\), and the norm requires \(X^2=(\rho-1/4)(1-H)\).

If the radial label is old, put \(\rho=n_r/D\). The numerator of the norm condition then is
\[
 (D+n_r-n_i+\alpha_i D s)^2-\beta_i^2(4n_r-D)(\lambda^2-1).
\]
If the radial label is novel at slot \(j\), use \(2\beta_j X=1+\alpha_j s\) from that equality, and then \(\rho=L-1+2\beta_iX-\alpha_i s\). Multiplying the norm by \(4\beta_j^2D^2\) yields
\[
 D^2(1+\alpha_j s)^2-(\lambda^2-1)
 \big(4\beta_j^2n_i-5\beta_j^2D+4\beta_i\beta_j D+
              4D(\beta_i\beta_j\alpha_j-\beta_j^2\alpha_i)s\big).
\]
Replace \(s^2=H\): both expressions have the form \(A(\mu)+B(\mu)s\), with degrees at most four for fixed \(\lambda\). This expression cannot vanish identically. In the limit \(\mu\to1\), a short old arc hit would force \(P\to(1,0)\), impossible with height \(-1/2\). Otherwise its unit old hit forces all arc distances to tend to one. An old nonunit radial hit forces \(\rho\to0\), impossible as \(\rho\ge1/4\). A novel radial hit instead forces \(\rho\to1\); subtracting that radial norm from the unit arc norm then forces \(x\to1/2\), also impossible since \(\rho=x^2+1/4\). Now \(H\) is not a square in \(\mathbb R(\mu)\) for fixed \(\lambda>1\) (its zero at \(\mu=1\) is simple), so the univariate necessary polynomial \(D A^2-(1-\mu^2) B^2\) is nonzero of degree at most ten.

## 4. Scope and replay

The verifier enumerates 17,269 directed arc label profiles, including 17 compatible reflected assignments. Each endpoint has seven possible radial labels. For any recovered support all eight squared labels are explicit. Each additional point is determined by three squared incidences to any fixed noncollinear support triple, giving at most 512 assignments to test for extension. This theorem supplies exact finite fibers for every \(\lambda\); it does not eliminate the continuous remaining parameter or decide extensions throughout it. Two-novel and one-novel crossings are out of scope.

Replay the paired Python 3 / SymPy 1.14 verifier and compare its stdout with the paired receipt.
