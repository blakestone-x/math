# Structure of the zero-pressure necklace

This proves [Theorem A](theorem.md) directly from the specified stationary network. Write $J$ for counterclockwise rotation through $\pi/2$. For an oriented edge let $\tau$ be the unit tangent and $n=-J\tau$ the right normal, so $n'=\kappa\tau$. Areas are geometric unless explicitly signed.

## 1. Positive petal pressures and a reflection obstruction

Orient both outer and central cycles counterclockwise about their respective interiors. Index the petals in this cyclic order, writing $v_j^+$ and $v_j^-$ for the two vertices on the spoke between petals $j$ and $j+1$, outer and inner respectively. The two orders agree because disjoint matching arcs in the annulus preserve cyclic order. At an outer corner the filled interior angle is $240^\circ$ and the turning jump is $-\pi/3$. On the central cycle the angle is $120^\circ$, giving a jump $+\pi/3$.

A petal with minimum pressure cannot have pressure $\le0$: all four curvatures with the petal on the left would then be nonpositive, whereas the smooth turns must add to $2\pi/3$ after four positive corner jumps of $\pi/3$. Hence all petal pressures $p_j$ are positive. Set $R_j=1/p_j$.

Because both outside and center pressures are zero, the outer and inner arc of petal $j$ have radius $R_j$. Let their centers be $z_j^+$ and $z_j^-$, not yet assumed equal. Their unsigned turning angles $\theta_j^\pm$ are in $(0,2\pi)$ by embeddedness. The outer arcs turn positively on our full-cycle traversal, whereas the central arcs turn negatively. Consequently
$$
 \sum_j\theta_j^+=2\pi+n\pi/3,\qquad
 \sum_j\theta_j^-=n\pi/3-2\pi. \tag{1}
$$
In particular $n\ge7$.

The normal out of petal $j$ on its two circular arcs is $p_j(x-z_j^\pm)$. Orient its spoke with petal $j$ left and $j+1$ right, from $v_j^+$ to $v_j^-$. At **both** ends the right normal there equals
$$
 p_j(v_j^\pm-z_j^\pm)-p_{j+1}(v_j^\pm-z_{j+1}^\pm).
$$
Indeed the three outgoing tangents at a triple point sum to zero; rotation by $-\pi/2$ gives this relation at the outer end, and reversing all three orientations gives it at the inner end. On the whole spoke the normal minus $(p_j-p_{j+1})x$ is constant by differentiation. Comparing its two endpoint values shows
$$
 z_j^-=z_j^++R_j h \qquad\text{for one common vector } h. \tag{2}
$$

We claim $h=0$. Write $D^\pm=z_{j+1}^\pm-z_j^\pm$. The two radial unit normals to the petals at either end make angle $\pi/3$, since their difference is a unit vector. Hence
$$
 |D^\pm|^2=R_j^2+R_{j+1}^2-R_jR_{j+1}>0.
$$
If $R_j\ne R_{j+1}$ and $h\ne0$, expanding $|D^-|^2=|D^+|^2$ in (2) gives
$$
 D^-=D^+-2\frac{D^+\cdot h}{|h|^2}\,h .
$$
If $R_j=R_{j+1}$, the spoke is straight and each endpoint lies on the perpendicular bisector of the corresponding pair of centers. These bisectors agree: the spoke normal is $D^\pm/R_j$ and the line contains both endpoints. Thus $D^+\cdot h=0$, and the reflection formula holds here too.

A nonzero $h$ would therefore make the entire inner center sequence an orientation-reversing isometric image of the outer one (reflect orthogonally to $h$ and translate). Each pair of adjacent circles has two transverse intersections. At $v_j^+$ the radial normals from $j,j+1$ have signed angle $-\pi/3$; the outer tangents are $J$ times those normals. At $v_j^-$ the signed angle is $+\pi/3$, since the central tangents are $-J$ times those normals. The reflection must therefore send $v_j^+$ to $v_j^-$. It sends the counterclockwise outer arc between two successive vertices to the clockwise inner arc in the same index order. An oriented simple arc between distinct points on a circle is unique once its direction is fixed, including when its turn is greater than $\pi$. We would have $\theta_j^+=\theta_j^-$ for every $j$, contradicting (1). Thus the common centers $z_j=z_j^+=z_j^-$ exist without a rank assumption or division by a zero pressure jump.

## 2. A cap loss that increases strictly with the neighboring radius

Normalize one petal's center to $(0,0)$ and radius to 1. For one adjacent petal take center $(d,0)$ and radius $r>0$, with $d=\sqrt{1-r+r^2}$. The endpoints of the common spoke are the two circle intersections
$$
 (\cos\theta,\pm\sin\theta),\qquad
 \cos\theta=\frac{1-r/2}{d},\quad
 \sin\theta=\frac{\sqrt3\,r}{2d}.
$$
Thus $0<\theta<2\pi/3$ and $\theta$ increases strictly with $r$: it is the argument of $1-r/2+i\sqrt3\,r/2$, with derivative $\sqrt3/(2d^2)$.

Traverse the unit petal counterclockwise. Its common spoke runs from the lower to the upper intersection. In fact the outward normal at the lower endpoint is the difference of the two circle normals, namely
$$
 \big(\cos(\theta-\pi/3),-\sin(\theta-\pi/3)\big).
$$
At the upper endpoint the sign on its second coordinate is reversed. The two possibilities for starting the traversal are resolved by the following orientation check. If the neighbor is the next petal, the signed outer angle from the unit-petal normal to its neighbor is $-\pi/3$, so the lower vertex is outer and the spoke runs inward. For the previous petal the lower vertex is inner and one runs outward. Both cases give the same orientation in these coordinates.

Put $v=\theta-\pi/3\in(-\pi/3,\pi/3)$. The signed curvature is $1-1/r=\sin v/\sin\theta$. The signed turn of the spoke is therefore $2v$: it is congruent to $2v$ modulo $2\pi$, has the same sign, and has absolute value less than $2\pi$ by simplicity. For $v=0$ the spoke is a line. These checks select the correct arc without a minor-arc assumption.

The outer and inner arcs of the unit petal are disjoint counterclockwise arcs on its common circle. In cyclic order they leave two gaps, each from the end of one arc to the beginning of the other. Those are precisely the counterclockwise circular arcs from the lower to the upper endpoint in the respective neighbor coordinates. Thus replacing both spokes by these circle gaps completes the unit circle once. The gap in the above coordinates has turn $2\theta$, possibly major. By the signed circular-segment formula, the area lost relative to the disk at that neighbor is
$$
 f(\theta)=\theta-\sin\theta\cos\theta-\sin^2\theta\,H(v),
 \qquad H(v)=\frac{v-\sin v\cos v}{\sin^2 v},\quad H(0)=0. \tag{3}
$$
The second segment area is signed: a negative spoke turn decreases the original area further. This computation uses the boundary integral of signed area, so it does not require the auxiliary segments at different neighbors to be disjoint.

For $v\ne0$, $H'(v)=2-2\cot(v)H(v)$, whence
$$
 f'(\theta)=\frac{\sqrt3\sin\theta}{\sin v}\,H(v)>0.
$$
The last inequality follows from $v-\sin v\cos v=\int_0^v2\sin^2 s\,ds$. At zero $H(v)/\sin v\to2/3$. In particular $f$ is strictly increasing through the straight-spoke case.

For a petal of largest radius $R_{\max}$ both neighboring ratios are at most one, hence both losses after normalization are at most $f(\pi/3)=\pi/3-\sqrt3/4$. For a petal of smallest radius the inequalities reverse. Since all areas are $A$, this yields
$$
 a R_{\max}^2\le A\le a R_{\min}^2,\qquad
 a=\pi-2f(\pi/3)=\pi/3+\sqrt3/2.
$$
Every radius is therefore $R=\sqrt{A/a}$. The spokes are straight by zero curvature.

## 3. Central area and the sharp geometric endpoint

Scale to $R=1$. The vectors $e_j=z_{j+1}-z_j$ have unit length. By the signed angles already determined,
$$
 v_j^\pm=z_j+\tfrac12e_j\mp\tfrac{\sqrt3}{2}J e_j .
$$
Each spoke has length $\sqrt3$. Thus (1) gives total length $2n\pi/3+n\sqrt3=2na$.

Write $u\times v=(Ju)\cdot v$ and let $S=\tfrac12\sum_j z_j\times z_{j+1}$ be the signed area of the center polygon. On the clockwise unit arc from $v_{j-1}^-$ to $v_j^-$ about $z_j$, the integral of $x\times dx$ is $z_j\times(v_j^--v_{j-1}^-)-\theta_j^-$. Summing around the center,
$$
 2T=-\sum_j e_j\times v_j^--\sum_j\theta_j^-
 =2S-n\sqrt3/2+2\pi-n\pi/3.
$$
In particular $T=S+\pi-na/2$ in these units.

The inequality $S\le n\cot(\pi/n)/4$ needs no convexity assumption. Identify the plane with $\mathbb C$, write $z_j=\sum_{k=0}^{n-1}c_k e^{2\pi i kj/n}$ and use orthogonality:
$$
 S=\frac n2\sum_k |c_k|^2\sin(2\pi k/n),\qquad
 n=\sum_j |e_j|^2=4n\sum_k |c_k|^2\sin^2(\pi k/n).
$$
The ratio of the coefficients for $k\ne0$ is $\tfrac14\cot(\pi k/n)$, uniquely largest for $k=1$. Equality requires the regular positively oriented center polygon. Its vertices determine the two cycles and spokes by the displayed endpoint equations and the oriented arcs. Restoring scale proves Theorem A.
