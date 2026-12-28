# Six pieces, the same measured heat flow and an 11.48% difference in peak temperature

**Follow-up · 27 December 2026.** [Two materials, steady heating and separate meters](switching/README.md) give a different ambiguity with sharp growth rates and repeated reversals. For time-dependent heating with a summed meter, see the six-piece experiment below.

**27 December 2026 · Research draft with exact algebraic checks.** The experiment uses a common temperature on the two end faces, spatially uniform heat generation, and one meter measuring their **sum** of outward heat currents. The side faces are insulated. The samples have unit volumetric heat capacity, perfect interfaces, zero initial temperature and temperature-independent scalar conductivities. All units below are dimensionless.

[Four pieces if the ends change](four.md) · [Two-material uniqueness](binary.md) · [Resistive contacts](contacts.md) · [Layer and temperature figure](Layers.pdf)

## 1. A finite example

Take a slab of thickness one. A piece labeled $p$ has thickness $p/S$ and conductivity $p^2$, where $S$ is the sum of all labels. Construct the two samples by rearranging exactly the same six pieces, keeping the first and last in place. Identical adjacent pieces can be merged.

| Example | Labels from left to right | Layer thicknesses in units of 1/50 | Maximum at unit generation |
|---|---|---|---|
| Hotter | $5/3,1,3,1,5,5$ | $5,3,9,3,15,15$ | $0.016776$ |
| Cooler | $5/3,5,1,1,3,5$ | $5,15,3,3,9,15$ | $0.015048$ |

The two **entire linear response functions agree**. Arbitrary changes in the common end temperature or the uniform source strength cannot distinguish them through the summed current. At steady unit generation with the ends held at zero, the peak ratio is exactly $233/209$, an increase of $11.48325\ldots\%$. The spatially averaged temperatures agree at every time. The conductivity ratio is 25, and every piece occupies at least 6% of the thickness. The two actual conductivity profiles each have five constant regions after merging.

A second example needs just three homogeneous materials. With labels $(2,1,2,1,4,4)$ and $(2,4,1,1,2,4)$ the conductivity values are $1,4,16$, the minimal thickness is $1/14$, and the peak ratio is $191/176$, an $8.5227\ldots\%$ increase.

**A way to tell the first two apart.** Read the left current by itself at steady state. Its share of all generated heat is exactly 26.8% for the hotter sample and 41.2% for the cooler. There is no need to resolve a high-frequency decay. The ambiguity depends on which controls and observations are available.

**Finite tolerances.** Section 6 gives an example error budget. With independent log-errors of at most 0.0025 in each thickness and 0.005 in conductivity, the first peak ratio remains above 1.092. At every frequency the summed responses differ by less than 2.2% relative to either response for a common drive. These are conditional mathematical estimates. No experimental tolerances are assumed to have been achieved.

## 2. Why the response is identical

The slab reduces by symmetry to one spatial variable $X\in(0,1)$. For a positive real Laplace variable $s$ let $U$ solve $(kU')'=sU$ with both end values one. Define

$$
 Y(s)=k(1)U'(1)-k(0)U'(0).
$$

This is the inward admittance for a common temperature applied to the two ends. For a common temperature $y(t)$ and source $f(t)$ the Laplace transform of the **outward** sum per area is

$$
 Y(s)\left(\frac{\widehat f(s)}s-\widehat y(s)\right).
$$

Indeed the transformed field is $\widehat f/s+(\widehat y-\widehat f/s)U$. Hence one identity for $Y$ proves agreement for all admissible time histories. Conservation gives equality of total stored heat.

Each piece has the same diffusion length in the coordinate $dx=dX/\sqrt k$, namely $\tau=1/S$. The transfer of $(U,kU'/\sqrt s)$ from left to right in a piece is

$$
 M_p=\begin{pmatrix} c & h/p\\p h & c\end{pmatrix},
 \qquad c=\cosh(\tau\sqrt s),\quad h=\sinh(\tau\sqrt s).
$$

Write $M=M_{p_N}\cdots M_{p_1}$. Solving for the left derivative from $U(1)=U(0)=1$ and using $\det M=1$ gives

$$
 Y(s)=\sqrt s\,\frac{\operatorname{tr}M-2}{M_{12}} .
$$

The denominator does not vanish for positive $s$. The profile and its reversal always give the same trace and upper-right entry, since swapping the diagonal entries of a two-by-two matrix reverses products and fixes each factor. Our examples are distinct even after allowing reversal.

## 3. The exact rearrangement identity

Let $r,d>0$ be arbitrary, $e=d+r+1$ and $a=de/r$. Take

$$
 P=(a,1,r,d,e,ar),\qquad Q=(a,e,d,1,r,ar).
$$

For a word $W$ of labels let $L_W$ denote its transfer product as above, with each factor replaced by $\bigl(\begin{smallmatrix}1&t/p\\ pt&1\end{smallmatrix}\bigr)$. The transfer matrix is $c^6 L_W$ at $t=h/c$. Multiplication gives

$$
 L_P-L_Q=\begin{pmatrix}D&0\\ E&-D\end{pmatrix},
$$

$$
 D=\frac{t^2(r+1)(t^2-1)(2d+r+1)(de+rt^2)}{dre},
 \qquad
 E=\frac{t^3(d+1)(d+r)(r^2-1)(t^2-1)(2d+r+1)}{r^2}.
$$

For a direct check, start from the identity and at each label $p$ replace the rows $R_1,R_2$ simultaneously by $R_1+(t/p)R_2$ and $R_2+ptR_1$. Subtract the two final matrices and collect powers of $t$. The attached script checks the two-variable polynomial identity, with indeterminate $t$, after clearing the denominators. Thus both the trace and the upper-right entry are identical. This proves exact indistinguishability. It also gives the same entire Dirichlet characteristic function, a stronger requirement than equality of one observation.

The identity survives a common internal profile in all pieces. In each use local coordinate $\xi\in[0,1]$ across the piece and replace $p^2$ by $p^2 K(\xi)$ for one common positive bounded, uniformly elliptic function $K$ symmetric about $1/2$. The equation in $\xi$ becomes $(K U_\xi)_\xi=s U/S^2$. The local matrix transferring $(U,S K U_\xi/\sqrt{s})$ has determinant one by flux conservation for the Wronskian, and equal diagonals by reflection symmetry. Passing to the physical flux multiplies its second state by $p$. Hence each transfer is of the form $\bigl(\begin{smallmatrix}A&B/p\\ C p&A\end{smallmatrix}\bigr)$ with common $A,B,C>0$ at $s>0$. One common diagonal conjugation makes the off-diagonal factors $\sqrt{BC}/p$ and $p\sqrt{BC}$. The displayed identity applies at $t=\sqrt{BC}/A$. The stated peak values use $K=1$.

## 4. Peak calculation

Work in the optical coordinate measured in units of $\tau$, so every piece has coordinate length one. Divide the steady solution by $\tau^2$. With $J$ the starting flux in these variables and $A_i=\sum_{j<i}p_j$, the slope at the left of piece $i$ and the temperature within it are

$$
 b_i=\frac{J-A_i}{p_i},\qquad
 V_i(z)=\sum_{j<i}(b_j-1/2)+b_i z-z^2/2,\quad 0\le z\le1.
$$

Indeed $-V_i''=1$ and $p_i V_i'$ matches across interfaces. The right end condition determines

$$
 J=\frac{N/2+\sum_i A_i/p_i}{\sum_i 1/p_i}.
$$

The physical maximum occurs at $X=J/S$, which is also the left current at unit generation. Equivalently, physical flux starts at $J/S$ and decreases at rate one. Each local maximum is obtained by clamping $b_i$ to $[0,1]$.

For $d=1,\ 1\le r\le3$, the maximum is in the third piece of each sample. Its local coordinate is $(r+3)/(3r+1)$ for $P$, and $(-r^2+3r+2)/(3r+1)$ for $Q$. Both are in $[0,1]$. Substituting in $V_3$ gives the ratio

$$
 \frac{M_P}{M_Q}=
 \frac{12r^4+89r^3+120r^2+61r+22}
 {r^5+8r^4+69r^3+130r^2+80r+16}.
$$

The numerator less the denominator equals $(r-1)(r+1)(r+3)(7r-r^2-2)$, strictly positive on $1<r\le3$. The examples use $r=3$ and $r=2$.

### The same effect in a spherical shell

Use the same six labels on $1<R<2$ with unit volumetric capacity. Put $X=(R^3-1)/7$ and write $B=7/3$. Use the same subintervals in $X$, now with radial conductivity

$$
 k_{\rm shell}(R)=B^2 p_i^2/R^4.
$$

Because $dX/dR=R^2/B$, the radial diffusion operator becomes $\partial_X(p_i^2\partial_X)$ exactly, with interface flux matching. Each wall current divided by $4\pi B$ equals the corresponding slab current per area. Thus the shell realizes the same ratios and exact time responses. Its layers are graded and may jump at interfaces. The slab uses homogeneous pieces. Neither version assumes the reference response of a uniform shell or visibility of every mode. In fact $s=-(2\pi S)^2$ makes every factor the identity, giving a Dirichlet mode with cancelling end currents.

## 5. Why six pieces matter

**Minimality within the specified rearrangement problem.** Among stacks of at most five homogeneous equal-optical-length pieces, using a fixed multiset of positive labels and preserving the end labels, the full summed response determines their order up to reversal. Six is the first number permitting a different peak. This counts the optical pieces, including adjacent identical ones. There is no lower bound here on the number of different material species or on the number of regions with arbitrary optical lengths.

For $N\le3$ there is no nontrivial interior rearrangement. Write $T_W=\operatorname{tr} L_W$, $B_W=(L_W)_{12}$ and $t=\tanh(\tau\sqrt s)$. Equality implies

$$
 T_P B_Q-T_Q B_P=2(1-t^2)^{N/2}(B_Q-B_P),\qquad 0<t<1.
$$

For $N=4$ compare $(a,b,c,d)$ and $(a,c,b,d)$. The left side minus the right side is

$$
 \frac{t^5(1-t^2)(a-d)(b-c)(b+c)^2(abc+abd+acd+bcd)}
 {a^2b^2c^2d^2}.
$$

It can vanish identically only for identical or reversed stacks.

For $N=5$ rationality forces $B_Q=B_P$. Otherwise $(1-t^2)^{5/2}$ would be rational, impossible since the square of a rational function has even order at $t=1$. For $(a,b,c,d,e)$ the coefficient of $t^5$ in $B_P$ is $bd/(ace)=(bd)^2/(abcde)$. With the multiset and ends fixed this determines $bd$ and thus $c$. Only the interchange of $b,d$ remains. In this case

$$
 B_P-B_Q=-\frac{t^3(a-e)(b+c)(b-d)(c+d)}{abcde}.
$$

Again only equality or reversal is possible.

## 6. Finite tolerances in the slab

Each piece may stretch independently by a factor $L_i$ with $|\log L_i|\le\eta$. Its actual conductivity relative to nominal may vary measurably along it between $e^{-\zeta}$ and $e^{\zeta}$. Keep volumetric capacity one, ideal interfaces and unit generation per actual volume. The two stacks may have different errors. If total thickness is fixed, impose $\sum_i L_i p_i=S$ in each stack. The bounds apply with or without that constraint.

Pull the actual slab back to the nominal interval by the piecewise affine stretch. In this coordinate the form coefficients are $a=k_{\rm actual}/L_i$ and $m=L_i$ for diffusion and storage, respectively. Uniform heating also gets the factor $m$. Relative to nominal the log-errors of $a,m$ are bounded by $\eta+\zeta$ and $\eta$.

**Peak.** At fixed positive source density $m$, the steady peak is nonincreasing in the diffusion coefficient $a$ in one dimension. Indeed put $F(x)=\int_0^x m$, and let $j$ be the initial flux. The peak is the common value of

$$
 \int_0^1 (j-F)_+\,a^{-1}dx,\qquad
 \int_0^1 (F-j)_+\,a^{-1}dx.
$$

One increases and the other decreases in $j$, so this common value is the minimum over $j$ of their maximum. Both terms decrease with $a$. Increasing $m$ increases the solution at fixed $a$ by the comparison principle. Scaling the two coefficients therefore gives

$$
 e^{-(2\eta+\zeta)}M\le \widetilde M\le e^{2\eta+\zeta}M.
$$

With $\eta=0.0025,\ \zeta=0.005$, the perturbed peak ratio for the first example is at least $(233/209)e^{-0.02}>1.092$. For the three-material version it exceeds $1.063$.

**Admittance.** For any nonzero complex $s$ with $\operatorname{Re}s\ge0$ use the bilinear form

$$
 A_s(u,v)=\int_0^1 (a u'v'+s m u v).
$$

The solution $U$ with unit end values satisfies $A_s(U,v)=0$ for tests of zero trace and $Y=A_s(U,\bar U)$. The latter implies $\int a|U'|^2+|s|\int m|U|^2\le\sqrt2|Y|$ by the angle between the two terms. Standard complex energy coercivity follows by rotating by half the negative argument of $s$. Denote the other sample here by a tilde, meaning one perturbed stack compared with its own nominal stack. The identity

$$
 \widetilde Y-Y=(\widetilde A_s-A_s)(\widetilde U,U)
$$

follows by symmetry and the shared end values. Both coefficient differences are at most $2\sinh((\eta+\zeta)/2)$ times their respective geometric means. Cauchy–Schwarz gives

$$
 |\widetilde Y-Y|\le d_0 \sqrt{|\widetilde Y|\,|Y|},
 \qquad d_0=2\sqrt2\sinh((\eta+\zeta)/2).
$$

Write $R_0=(d_0+\sqrt{4+d_0^2})/2$. The reverse triangle inequality gives $R_0^{-1}\le\sqrt{|\widetilde Y|/|Y|}\le R_0$. The two perturbed samples share one nominal $Y$. Using the triangle inequality and the preceding bounds gives

$$
 \frac{|\widetilde Y_P-\widetilde Y_Q|}
 {\min(|\widetilde Y_P|,|\widetilde Y_Q|)}
 \le 2 d_0 R_0^3<0.022
$$

for the errors above. This is a frequency-by-frequency gain bound, including phase through the complex difference. It is not a pointwise bound on ratios of transient currents as they cross zero. No finite resistance or heat capacity at the interfaces, unmodeled lateral heat losses, sensor noise, or unequal end temperatures are included.

## 7. Checking the result

Run **python3 -B verify.py** with SymPy. The script checks the exact transfer identities, short-stack obstructions, peak formulas, current shares and rational bounds for the tolerance example. The thermal transfer-matrix method is classical. See [thermal quadrupoles for layered media](https://doi.org/10.1007/s11666-022-01344-w). The candidate results here concern the rearrangement identity, peak separation, minimality in the stated class and sensitivity estimates. The work has no external peer review or priority certification.

The [two-material obstruction](binary.md) excludes a broad class of binary rearrangements at every piece count. Equal surface materials and the exceptional algebraic ratios in that proof remain open here. The [contact supplement](contacts.md) extends the example to a specified face coating and bounds independent errors at the joins.
