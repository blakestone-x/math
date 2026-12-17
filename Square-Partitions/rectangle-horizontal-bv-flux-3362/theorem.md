# Removing the graph hypothesis for the horizontal two-exception profile

In \(R=(0,W)\times(0,1)\), consider a labeled finite-perimeter partition \((L,R_o,A,B)\), with free walls and each internal interface counted once. The two ordinary labels \(L,R_o\) have prescribed areas \(A_L,A_R\ge1\) and occupy positive-width pure collars at the left and right ends, respectively. The exceptional regions have area \(a>0\) each, so \(W=A_L+A_R+2a\). Suppose that for some \(h\in(0,1)\), \(A\) is supported below \(y=h\) and \(B\) above \(y=h\), up to null sets. No graph or connectedness assumption is made.

Write \(\Gamma_{LR_o}=\partial^*L\cap\partial^*R_o\cap R\), and let \(E\) denote the internal length. For \(0<\lambda\le1/2\) set
\[
p(y)=
\begin{cases}
\lambda y/h,& y<h,\\
-\lambda(1-y)/(1-h),& y>h,
\end{cases}
\qquad c(y)=\sqrt{1-p(y)^2},\qquad
C_\lambda=\sqrt{1-\lambda^2}+\arcsin(\lambda)/\lambda.
\]
Then every such partition satisfies the defect bound
\[
E\ge C_\lambda+4\lambda a+
  \lambda a\frac{(2h-1)^2}{h(1-h)}
  -\int_{\Gamma_{LR_o}}(2c-1)\,d\mathcal H^1.                     \tag{1}
\]

In particular, within the class with \(\mathcal H^1(\Gamma_{LR_o})=0\), the exact minimum is \(C_\lambda+4\lambda a\) with the following choice of \(\lambda\). Define
\[
a_\lambda=\frac{\arcsin\lambda-\lambda\sqrt{1-\lambda^2}}{4\lambda^2},\qquad
a_*=a_{1/2}.
\]
Take \(\lambda=1/2\) if \(a>a_*\), and otherwise take the unique \(\lambda\in(0,1/2]\) with \(a_\lambda=a\). The minimizing partition is unique up to null sets for the indicated label assignments. It has \(h=1/2\) and the side boundaries of [3361][G], with a positive middle segment for \(a>a_*\) and a closed-up point, not a segment, for \(0<a\le a_*\). The closed-up limit that violates the strict graph hypothesis of [3361] is admissible and attains the minimum here.

## 1. Flux and the exact defect

Let \(X_L=(c,0)\), \(X_{R_o}=(-c,0)\). For the exceptional fields use the Lipschitz extensions
\[
X_A=(0,\lambda\min(y/h,1)),\qquad
X_B=(0,-\lambda\min((1-y)/(1-h),1)).
\]
The function \(c\) is Lipschitz and continuous across \(h\). The divergence integrals sum to \(\lambda a(1/h+1/(1-h))\): the ordinary fields have zero divergence, and both exceptional fields have constant divergence on the regions on which they are used. The exterior outward flux on the short ends sums to \(-2\int_0^1 c\,dy=-C_\lambda\) by the pure collars. The long-wall flux is zero: the ordinary fields have no vertical component, and on each long wall either the relevant exceptional field is zero or that label has zero trace there by its support.

Gauss–Green for the finite partition therefore gives the sum of internal pair fluxes as \(C_\lambda+\lambda a(1/h+1/(1-h))\). On an ordinary–exception interface, orient the flux by the ordinary label's outward normal. The corresponding field difference is \((c,-p)\) for \(L\), or \((-c,-p)\) for \(R_o\), and has norm one. These identities also hold on \(y=h\), taking \(p\) from the half occupied by the exceptional label. The \(A/B\) interface is contained in the split line up to \(\mathcal H^1\)-null sets, and its \(A\) outward normal there is upward; its flux density is \(2\lambda\le1\). On the ordinary–ordinary interface the flux is \(2c\nu_{L,x}\), bounded above by \(2c\). These comparisons are applied on reduced pair boundaries; the finite-partition pair decomposition accounts for the whole internal length. Subtracting the pair fluxes from the corresponding lengths gives (1), and when \(\Gamma_{LR_o}\) is null all individual deficits are nonnegative.

## 2. Equality without graphs assumed

Use the stated \(\lambda\), whose existence and uniqueness when needed follow from the area integration in [3361][G]. With ordinary–ordinary interface null, equality in the lower bound \(C_\lambda+4\lambda a\) forces \(h=1/2\). It also forces unit-vector equality on each ordinary–exception boundary, so \(\nu_L=(c,-p)\) and \(\nu_{R_o}=(-c,-p)\) there. An ordinary–exception shared boundary on the split line has vertical normal almost everywhere on that line, hence contributes positive deficit wherever present, as \(c>0\); its length must be zero.

Thus \(D_x1_L\le0\) and \(D_x1_{R_o}\ge0\) as measures in the open rectangle. By coordinate slicing and the pure collars, almost every horizontal slice of \(L\) is an interval \((0,f(y))\) and that of \(R_o\) is \((g(y),W)\), for \(f\le g\). Equivalently \(f(y)=\int_0^W1_L(x,y)\,dx\) and \(g(y)=W-\int_0^W1_{R_o}(x,y)\,dx\). On all their internal boundaries the derivative measures satisfy
\[
D_y1_L=-\frac{p}{c}D_x1_L,\qquad D_y1_{R_o}=\frac{p}{c}D_x1_{R_o}.
\]
The projections onto \(y\) of \(D_x1_L\) and \(D_x1_{R_o}\) are respectively \(-dy\) and \(dy\), since each slice runs between the two specified traces. The projections of the \(y\)-derivatives give \(Df\) and \(-Dg\): test against functions of \(y\), cutting off in \(x\) within the pure collars and taking the cutoffs to one. Therefore \(Df=(p/c)\,dy\) and \(Dg=-(p/c)\,dy\). In particular these profiles are absolutely continuous, with no singular part on the split. The remaining band belongs to \(A\) below and \(B\) above by their support restrictions.

Integrating the slopes at \(h=1/2\) gives the formula of [3361][G]:
\[
q_\lambda(y)=
\frac{\sqrt{1-(2\lambda\min(y,1-y))^2}-\sqrt{1-\lambda^2}}{2\lambda},
\qquad f=A_L+a_\lambda-q_\lambda,\quad g=A_L+a_\lambda+\ell+q_\lambda,
\qquad \ell=2(a-a_\lambda).
\]
Here \(2\int_0^{1/2}q_\lambda\,dy=a_\lambda\). For the chosen \(\lambda\), \(\ell\ge0\), and the side clearances are positive using \(q_\lambda\le1-\sqrt3/2<1\). The displayed partition is admissible: the band has positive width off the split, and the two ordinary regions never share positive interface, even at \(\ell=0\) when they can meet at only a point. The usual length formula for the two AC side graphs and middle segment applies also at this isolated point (which carries no perimeter). Alternatively the pair flux deficits vanish: the side normals calibrate and the exceptional interface has zero length unless \(\ell>0\), when \(2\lambda=1\). This attains the lower bound and the necessary equality conditions give uniqueness.

The result does not by itself prove that unrestricted minimizers have a horizontal split or zero ordinary–ordinary interface. Formula (1) identifies the cost of that latter obstruction; no numerical claim of sharpness of its defect coefficient in an unrestricted problem is made.

[G]: https://github.com/blakestone-x/math/blob/a768745d1c9eb2a7a632a063b91f0383a9eff125/Square-Partitions/rectangle-horizontal-graph-profile-3361/theorem.md
