# The ball strictly dominates the relative perimeter of every right circular cylinder

17 December 2026. For every finite right circular cylinder C in Euclidean three-space, of any positive radius and height, and its equal-volume ball B, one has I_C(c)<I_B(c) for every 0<c<1. Here I_K(c) is the minimum perimeter relative to the open host among subsets of volume fraction c. We do not identify a minimizing fence in the cylinder. A finite exact checker uses only rational polynomial guards.

Rescale the cylinder's radius to 1, let its height be H>0, and use c≤1/2 by complements. Volume is πH. Four competitors suffice: a horizontal disk, a lifted cut in the base disk, a spherical cut centered on the bounding rim, and the small-share limit of the last cut.

## 1. A trigonometric estimate and trial volumes

For 0≤t≤5/4,
\[
t+t^3/24\le 2\arcsin(t/2)\le t+t^3/16.
\]
Indeed the derivative is (1−t²/4)^(−1/2). The tangent at zero of (1−x)^(−1/2) gives ≥1+x/2. On [0,25/64] its convex chord is bounded by 1+3x/4, since 8/√39<331/256 by squaring. Integrate these derivative bounds. Thus the available angular measure at horizontal polar radius t centered at (1,0) in the unit disk is 2 arccos(t/2)=π−2 arcsin(t/2) on the radii used below.

For a base-disk cut by the circle of radius s≤5/4 centered at (1,0), its filled area fraction is at least
\[
D(s)=s^2/2-s^3/(3\pi)-s^5/(80\pi),
\]
and its relative length divided by π is at most
\[
L(s)=s-s^2/\pi-s^4/(24\pi).
\]
This is polar integration of t times the available angle for the area, and s times the available angle for the length. Both displayed polynomial bounds are increasing up to 5/4: the area derivative is s[1-s/π-s^3/(16π)] and the length derivative is 1−2s/π−s^3/(6π), both positive for 0<s≤5/4. In particular, if D(s)≥c, intersection with a smaller concentric circle supplies exact area cπ at length at most πL(s). Lifting this cut through the full height gives relative perimeter at most πHL(s); alternatively an ordinary vertical chord gives πH(2/π) or less at any share.

For a sphere of radius r≤min(H,5/4) centered at (1,0,0) on the lower rim, take its intersection with the cylinder. The lower base contributes no relative perimeter; the upper base is not crossed. Spherical polar coordinates, with horizontal polar radius r sinθ, give the following bounds on volume and relative area divided by π:
\[
V(r)=r^3/3-r^4/16-r^6/512,\qquad
P(r)=r^2-r^3/4-r^5/128.
\]
Here V is a lower bound and P an upper bound. For volume, integrate vertical columns of height r cosθ with horizontal area element r² sinθ cosθ dθ times the available angle, so the three needed integrals are ∫sinθ cos²θ=1/3, ∫sin²θ cos²θ=π/16, ∫sin⁴θ cos²θ=π/32, over [0,π/2]. For sphere area, use r² sinθ dθ times the same angle, with ∫sinθ=1, ∫sin²θ=π/4, ∫sin⁴θ=3π/16. Both polynomials strictly increase on the used positive range by differentiating and bounding r≤5/4. If V(r)≥Hc, a smaller or equal sphere yields exactly share c at area at most πP(r). The horizontal disk cut always gives relative perimeter π.

As r→0 the exact rim-sphere volume is πr³/3+O(r⁴), and its exact interface area is πr²+O(r³), directly from the angle formula. Therefore limsup as c↓0 of I_C(c)^3/[π³H²c²] is at most 9. By concavity of the convex-host profile power I_C^(3/2) and its zero value at zero, the slope bound propagates: I_C(c)^3≤9π³H²c². See [Ritoré–Vernadakis, Corollary 4.2](https://arxiv.org/abs/1302.4588). This does not assume a rim sphere of every radius fits.

## 2. Exact ball comparator and compact reduction

The classical orthogonal spherical cap classification in a Euclidean ball is [Bokowski–Sperner, Satz 1](https://doi.org/10.1515/CRLL.1979.311-312.80), also explained in [Ros, Theorem 1.5](https://www.claymath.org/wp-content/uploads/2022/03/cmip02.pdf#page=188). Use q∈(0,1), x=(1−q²)/(1+q²), z=2q/(1+q²), R=z/x, T(u)=(1−u)²(2+u). The lower-half share and the cube of the strict comparison target in the ball of volume πH are
\[
 c(q)=[T(x)+R^3 T(z)]/4,\qquad
 I_B(c(q))^3=\pi^3H^2K(q),\quad K(q)=(9/2)R^6(1-z)^3.
\]
In the radius-one host, the share comes from the two spherical tip volumes divided by 4π/3, and the spherical fence has area 2πR²(1−z). Scaling by (3H/4)^(1/3) gives the target factor. The trial balls are nested: their center separation as R grows is the difference of sqrt(1+R²), smaller than the radius increase. Thus shares increase to one half as q→1. The ball profile is nondecreasing on the lower half by concavity of its profile power and complement symmetry, so K is nondecreasing.

The checker verifies 9 c(3/8)^2<K(3/8). For every c below this share, concavity of I_B^(3/2) and the native linear bound for I_C^(3/2) from §1 preserve strict inequality. For q≥7/10 use just the plane and vertical chord: with L_0=2/π, compare min(1,HL_0)^3 to H²K(q). The maximum of min(1,HL_0)^3/H² in H occurs at H=1/L_0 and equals L_0². The checker verifies K(7/10)>(2/π_lower)^2. In the remaining q∈[3/8,7/10] band, the checker verifies that heights H≤1/4 are covered by the vertical chord (compare H(2/π_lower)^3<K(3/8)) and H≥4 by the plane (compare 1<H²K(3/8)).

## 3. Exact cells

For q∈[3/8,7/10] subdivide by thousandths, and for H∈[1/4,4] with step 1/200. In each cell take c_U=c(q_right), K_L=K(q_left) and height endpoints h_0,h_1. The program [verify-cylinder.js](verify-cylinder.js) checks one of the following sufficient conditions:
- horizontal disk: 1<h_0²K_L;
- lifted base disk: h_1 L_U³<K_L, with L_U an upper bound at all shares through c_U from §1 or the chord;
- rim sphere: for rational r≤min(h_0,5/4), V(r)≥h_1 c_U and P(r)^3<h_0²K_L.

Only in the disk bound does π remain in the polynomials. The volume lower bound takes π_lower in both subtracted terms to stay below the true D(s); the length upper bound takes π_upper to stay above L(s), and the chord bound uses π_lower. The program checks these rational brackets by Machin's identity. The monotone polynomial bisections on radius multiples of 1/2000 merely choose witness radii; the later guards check their actual volume sufficiency and area. Pure integer cross-products verify strictness over the entire cells, including boundaries. All 243,750 cells are checked: 118,059 plane, 86,977 lifted disk, 38,714 rim sphere. No floating-point decision is used. Complements give the upper half and finish.

**Context.** [Bogoşel–Oudet](https://ems.press/content/serial-article-files/36673) discuss the broader ball-versus-convex-body comparison. [Ritoré–Vernadakis on convex cylinders](https://www.ugr.es/~ritore/preprints/cylindrical-7.pdf) study different, unbounded cylinders; this compact finite-height comparison does not assert a new unbounded-cylinder minimizer classification. No priority claim.
