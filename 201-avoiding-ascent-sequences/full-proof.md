# Proof of the recurrence for 201-avoiding ascent sequences

Let $u_n$ count ascent sequences of length $n$ avoiding the pattern 201, including the empty sequence. We prove equation (23) of [Guttmann and Kotěšovec, §3](https://arxiv.org/html/2109.09928#S3), for every length. This manuscript gives the classical argument and an exact polynomial certificate for the final scalar recurrence. See the [separate Lean formalization](formal-proof-complete.md) for the machine-checked theorem.

## 1. Counting kernel and an invariant of the diagonal boundary

We use the [exact counting tree](README.md) and the [kernel identities and order-seven proof](kernel-group-and-decoupling.md). Here (z) marks length, (t=1-z), (F(x,y)) counts nonempty avoiders with tree coordinates (a,s) marked by (x,y), (B(x)=F(x,x)), and (A(y)=F(1,y)). Its kernel is
$$
K(x,y)=z^2xy^2+(1-tx)(t-zx)y-tx(1-tx).
$$
The exact boundary equation on (K=0) reads
$$
(1-tx)B(x)+zxy=zyA(y)+(zy/t)(1-zy).
$$
The rational decomposition (xy=f(x)+g(y)) on the kernel curve was proved in the preceding note; explicitly
$$
f(x)=-\frac{t}{z}x^2+\frac{x}{z^2}
      +\frac{t^2+t-1}{z^2t(x-1)}-\frac{1}{zt(x-1)^2}.
$$
Consequently
$$
D(x)=(1-tx)B(x)+zf(x)+t/z
$$
is unchanged by exchanging the two (x)-roots at a fixed (y). This holds both as an identity of formal series with (y) indeterminate (the roots lift (y) and (1)) and analytically near ((1,1)) for fixed sufficiently small nonzero (z).

Here is a convergence justification for that last use. Choose (1<\alpha<\beta). In the counting tree, the total weight (\alpha^a\beta^s) of the children divided by the parent's weight is bounded uniformly: the three types contribute at most (\alpha/(\alpha-1)), (\beta), and (\alpha\beta/(\beta-\alpha)), respectively. Thus (F) is analytic for small (|z|) and for (x,y) in a fixed polydisk containing ((1,1)); so is (B) on a fixed disk containing (x=1). The boundary relation is valid there wherever its rational terms are defined.

We will use
$$
D(0)=D'(0)=D(1/t)=0,qquad
D(x)=\frac{x^2}{z(x-1)}+O(1)quad(z\to0, x\text{ generic}).
$$
The first equality follows from (B(0)=0) and (zf(0)=-t/z). For the derivative, the tree has (a+s=1) precisely on the all-zero word at each nonempty length: (a=0) persists exactly until the first positive child, and a child of any state with (a>0) has (a>0). Hence (B'(0)=z/t); direct differentiation gives (zf'(0)=-z/t). Finally (zf(1/t)=-t/z) by substitution, and the leading Laurent coefficient in (z) follows from the displayed formula for (f).

## 2. A rational invariant of degree seven

Write (c=4z^2/t), and use the kernel curve's monic Weierstrass coordinates
$$
U=\frac{c}{1-tx},qquad
V=\frac{c(2z^2xy+(1-tx)(t-zx))}{(1-tx)^2},qquad
V^2=W(U),
$$
where
$$
W(U)=U^3-2cU^2+c^2U+\frac{((t^2-z)U+cz)^2}{t^2}.
$$
The origin is the point (x=1/t, y=0); exchanging the two (y)-roots is negation. The order-seven translation of the preceding note has a subgroup whose three nonzero pairs of opposite points have (U)-coordinates (q=0,c,c/z) (their (x)-coordinates are (∞,0,1)). Define
$$
J(x)=U+\sum_{q\in\{0,c,c/z\}}
\left(\frac{2W'(q)}{U-q}+\frac{4W(q)}{(U-q)^2}\right).
$$
By the chord addition law the summand is (U(P+Q)+U(P-Q)-2U(Q)), where (U(Q)=q); expand the two squared slopes to check the formula. Thus the expression is a sum over a translation orbit minus a constant and is invariant under the order-seven translation. It is also invariant under negation, hence under the (x)-root exchange.

The pole data below follow by substitution in the displayed rational function, and can also be checked by partial fractions:
$$
\begin{array}{c|c}
x & J(x)\\ \hline
0 & 4/x^2+O(x^{-1})\\
1 & \dfrac{4z^2}{t^2(x-1)^2}-\dfrac{4z(z^2-3z+1)}{t^2(x-1)}+0+O(x-1)\\
1/t & \text{simple pole}\\
\infty & \text{double pole.}
\end{array}
$$
In particular (J(x)|_{z=0}=4(1-x)/x^2) as a rational function after cancellation. The degree-seven map in (x) has no finite critical values except possibly (C_1,C_2,C_3), the (J)-coordinates of the three nonzero 2-torsion points on the quotient elliptic curve. To see this, the quotient of the elliptic curve by the translations is unramified, since each nonidentity translation is fixed-point-free. The function (J) descends and has only a double pole at the quotient origin. It is therefore the quotient's degree-two coordinate, branched exactly at the four fixed points of negation. In the diagram with source coordinate (U) and target coordinate (J), any critical point of the induced rational map must map to a branch value of the target coordinate, by multiplying local degrees. The isogeny has odd degree, so the three source nonzero 2-torsion points map bijectively to the three target ones.

We also need their sum. On the quotient the function (V_*=V(dJ/dU)) is well-defined: (dJ) and the elliptic invariant differential (dU/(2V)) are translation-invariant. It is odd under negation. Its square is a polynomial in (J) with a pole only at the origin, of order six there. As (U\to\infty), (J=U+O(U^{-1})) and (dJ/dU=1+O(U^{-2})). Thus
$$
V_*^2=J^3+a_2J^2+O(J),qquad a_2=-2c+(t^2-z)^2/t^2.
$$
This monic cubic has roots (C_1,C_2,C_3) (the three distinct finite branch values), so their sum is (-a_2).

## 3. Quadratic boundary identity and branch selection

Put (a=-c). The two polar coefficients of (J) and (aD) at (x=1) agree, by the explicit (f) and pole table. Let (b) be the regular value ((J-aD)(1)). In fact (J-aD-b=O((x-1)^2)) at (x=1). For fixed small (z\ne0), the local (y)-coordinate on the kernel satisfies (y-1=-(t/z)(x-1)^2+O((x-1)^3)), because (K(x,1)=t(1-x)^2) and (K_y(1,1)=z). The local (x)-root exchange sends (x-1) to (-(x-1)+O((x-1)^2)). The regular function (J-aD) is invariant under this exchange, so its linear coefficient vanishes.

The expression (L(x)=D(x)(J(x)-aD(x)-b)) has polynomial coefficients as a Laurent series in (z) with a finite principal part. Here are details of the cancellation. Before cancellation, a common (x)-denominator is (x^2(x-1)^4(1-tx)). The zeros (D(0)=D'(0)=D(1/t)=0) remove the factors (x^2) and (1-tx), with coefficientwise polynomial division (evaluation at (1/t) is (z)-adically defined). At (x=1), the just-proved order-two cancellation offsets the double pole of (D), so the remaining numerator and its first three (x)-derivatives vanish there. These identities, valid for every sufficiently small nonzero (z), are also identities of its convergent Laurent series in (z) at zero. Division by ((x-1)^4) is therefore coefficientwise polynomial as well.

Now (L) takes equal values at the formal kernel roots (x_0=y+O(z)), (x_1=1+O(z)) in $\mathbb Q(y)((z))$, because both (J) and (D) do. A Laurent series with polynomial coefficients having this property must be constant in (x): otherwise its earliest nonconstant coefficient (p(x)) would satisfy (p(y)=p(1)). Therefore (L=d), a scalar Laurent series, and
$$
(J-b-2aD)^2=(J-b)^2-4ad.
$$
The table gives (d=4[x^2]D=-4/z+O(1)). Since (J) has zero regular part at 1, the definition of (b) gives
$$
 b=cigl(zB(1)-t+(1+t)/zigr)=O(z).
$$
For real small (z>0), the two distinct zeros $\eta_\pm=b\pm 2\sqrt{ad}$ of the right side as a polynomial in (J) both tend to zero ((ad=16z+O(z^2))).

Both $\eta_\pm$ must be critical values of (J). Indeed, in a small fixed disk about (x=1), the numerator of $J(x)-\eta_\pm$ after multiplying by (x^2(x-1)^2(1-tx)) converges uniformly to (4(x-1)^4) as (z\to0^+). Rouché's theorem yields four roots in the disk, counted with multiplicity. No root is at a pole of (J) (the principal pole coefficients at 1 and (1/t) are nonzero). The left side of the squared identity is analytic near every such root, since (B) is analytic on the disk. If $\eta_\pm$ were regular values, each root would give a simple zero of the right side, impossible for a square. This proves the claim.

Identify the exceptional finite critical value (C_1) as follows. The source 2-torsion other than the origin has (x)-coordinates satisfying
$$
(1-tx)(t-zx)^2+4z^2t x^2=0.
$$
For (w=tzx) this becomes the monic cubic
$$
P(w)=w^3-(2+z-2z^2)w^2+t^2(1+z^2)w-t^4z.
$$
Its unique formal root (w(0)=0) begins (z+4z^3+O(z^4)), by substitution and the simple-root condition. At that point (U=c/(1-w/z)\to-1). As (z\to0), all three torsion coordinates (q) tend to zero and (W'(q),W(q)\to0). Thus (C_1=J(w/(tz))\to-1). The other two finite critical values must be precisely $\eta_\pm$, since those are distinct and tend to zero. It follows that
$$
 b=\frac{C_2+C_3}{2}=\frac{-a_2-J(w/(tz))}{2}.
$$
This equality for small positive (z) is also an equality of convergent Laurent series. The genuine counting series, including the empty word, is now determined:
$$
G(z)=1+B(1)=1+\frac t z-\frac{1+t}{z^2}+\frac{b}{cz}.
$$

## 4. Scalar recurrence certificate

Run `python verify_recurrence.py` (requires SymPy). The [companion script](verify_recurrence.py) works in the cubic quotient $\mathbb Q(z)[w]/(P(w))$ by exact rational polynomial arithmetic. It checks that the expression for (G) above is the regular algebraic branch associated to the paper, checks its first five coefficients (1,1,2,5,15), and checks the recurrence directly. The sign used for the rational summand is the one that cancels the pole: equation (25) as printed has a negative leading term, so it must be **added** to the (y_2(0)=1) branch, not subtracted. The recurrence check does not rely on the printed sign.

For clarity, the finite identity checked is
$$
\sum_{j=0}^5 z^{5-j}p_j(\theta-j)
\left(G(z)-\sum_{i<j}u_i z^i\right)=0,
qquad \theta=z\,d/dz,
$$
where (p_j) are the six quadratic coefficient polynomials in the conjecture. In the cubic quotient differentiation uses (w'=-P_z/P_w). Taking the coefficient of (z^{n+5}) gives equation (23) for every (n\ge0). Since Sections 1–3 identify the branch with the counting series, this proves the full recurrence, not merely its validity for the algebraic candidate or for a finite range of lengths.
