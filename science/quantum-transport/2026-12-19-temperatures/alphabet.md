# Mode cost for prescribed sets of inverse temperatures

Use the model, target powers, heat conditions and conventions of [the narrow-temperature mode theorem](spread.md). Let $\mathcal B_\delta$ be **any** set of allowed probe inverse temperatures contained in $[\beta-\delta/2,\beta+\delta/2]$ and containing both endpoints, with $1/2\le\beta\le1$. Define
$$
 \gamma=\sup_{b\in\mathcal B_\delta}
       \min\{b-(\beta-\delta/2),\,(\beta+\delta/2)-b\},
 \qquad \rho=\max\{\delta^2,\gamma\}.
$$
Thus $\gamma$ is the largest distance to the nearer endpoint, interpreted as a supremum.

**Proposed theorem.** The minimum total number of internal modes satisfies
$$
 \boxed{\displaystyle M_{\mathcal B_\delta}(p,\delta)
             \asymp \frac{1}{\delta^2\rho^2}.}
$$
The constants are uniform in the allowed set. The upper bound uses at most three distinct inverse temperatures and allows distinct one-mode probes with symmetric rational inner scattering. The lower bound allows arbitrary reciprocal probabilities. The fixed-bias version from the narrow-temperature mode theorem carries over.

For instance, one additional value at distance $\delta^\alpha$ from an endpoint, $1<\alpha<2$, gives the intermediate order $\delta^{-2-2\alpha}$. Even arbitrarily many additional choices do not improve the two-value order $\delta^{-6}$ if they all stay within $O(\delta^2)$ of an endpoint. A single choice at distance comparable to the full spread from both ends gives order $\delta^{-4}$.

## 1. Lower bound

Use the two-value affine prices and monotone auxiliary function of Sections 1–2 of the narrow-temperature mode proof. At $b=\delta|x|/(2t)\le1$, the expansion there uses $h_i^2$ in place of $b^2$ for general temperatures. The additional discrepancy obeys
$$
 0\le b^2-h_i^2
 =\left(\delta^2/4-(\beta_i-\beta)^2\right)x^2/t^2
 \le\delta\gamma x^2/t^2.
$$
The same clipped running maximum therefore gives
$$
 |p_i-\widetilde p_i|
 \le C_t\min\{\delta|x|,\ \delta\rho(|x|^2+|x|^3)\}.
$$
This holds also at $b>1$ by the linear bound and $\rho\ge\delta^2$. The error support is unchanged. The entropy estimate now gives
$$
 P\le v\log(1+e^{-v})+2vt/\beta+
 C'_t(\delta\Sigma+\delta\rho\sqrt{M\Sigma}),
$$
using the integrability of $(|x|^2+|x|^3)^2e^{-|x|/8}$. The same fixed choice of $t$ proves the claimed lower bound.

## 2. Three rows, two almost coincident

If $\gamma\le\delta^2$, the two-value construction already gives the upper bound. Otherwise choose an allowed interior value at distance $\gamma'\ge\gamma/2$ from the nearer end. Use that end in row 1, the interior value in row 2, and the far end in row 3. For normalized row heights $D_l=(\beta-\beta_l)/\delta$ write
$$
 \lambda=|D_1-D_2|=\gamma'/\delta\in(0,1/2],\qquad
 1/2\le |D_l-D_3|\le1\quad(l=1,2).
$$
Use the array of Sections 3–4 of the narrow-temperature mode proof with these heights. Keep only edges between rows 1 and 3 and between rows 2 and 3, always with column differences at most two. The graph stays connected, the degree stays bounded, and the slope difference on each edge has magnitude between $\delta/2$ and $\delta$. The small separation between rows 1 and 2 never appears in a crossing denominator.

On **three** consecutive columns use normalized coordinates $Y=(a,D_l)$ with horizontal coordinates in row $l$ given by $s_l,1+s_l,2+s_l$, where $0\le s_l\le1/10$. Let $L$ be the divergence operator on this group for scalar coefficients of unit edge directions perpendicular to differences of $Y$. The only constraints on a load $F$ in its range are
$$
 \sum_i F_i=0,\qquad \sum_i Y_i\cdot F_i=0.
$$
A right inverse on this subspace has norm $O(1/\lambda)$, uniformly over shifts and heights.

Here is a quantitative proof. Let a vector field $(U,V)$ at the nine nodes satisfy $\|L^{\mathsf T}(U,V)\|_\infty\le\epsilon$. On all edges from row $l=1,2$ to row 3 we have
$$
 (D_l-D_3)(U_l(a)-U_3(c))
       =(a-c)(V_l(a)-V_3(c))+O(\epsilon).
$$
This uses the uniform upper bound on normalized edge lengths. Mixed horizontal differences over $a,a'$ and $c,c'$ show that each divided difference of $V_l$ is the negative of each divided difference of $V_3$ up to $O(\epsilon)$. The divisors have magnitude at least one. Consequently
$$
 V_3(c)=d_3+q c+O(\epsilon),\qquad
 V_l(a)=d_l-q a+O(\epsilon).
$$
Substitute into the edge equation. With $b_l=(d_l-d_3)/(D_l-D_3)$, both $U_l$ and $U_3$ agree on their respective arguments up to $O(\epsilon)$ with a single quadratic
$$
 k_l+b_l x-\frac{q}{D_l-D_3}x^2 .
$$
Indeed their differences after subtracting the displayed linear and quadratic terms are $O(\epsilon)$ across every edge between these two rows. On row 3 the two quadratics thus agree to $O(\epsilon)$ at three uniformly separated bounded points. Their coefficients agree to $O(\epsilon)$ by interpolation. In particular
$$
 |q|\frac{|D_1-D_2|}{|(D_1-D_3)(D_2-D_3)|}=O(\epsilon).
$$
It follows that $|q|=O(\epsilon/\lambda)$ and that $(U,V)$ differs from the field
$$
 (k_1,d_3-b_1D_3)+b_1Y
$$
by $O(\epsilon/\lambda)$ at every node. Translations and $Y$ span a three-dimensional space in the kernel of $L^{\mathsf T}$. The estimate proves equality with that kernel and gives a lower bound $c\lambda$ on the smallest positive singular value by restricting to its orthogonal complement. This proves the range and inverse claims.

## 3. Completion and mode count

Use the three-row construction of Section 6 of the narrow-temperature mode proof with equal positive edge weights. The normalized constraint matrix for placing loads on **two** adjacent columns still has a uniformly bounded right inverse. Its rows are the two translations and the coordinate field $Y$, which remain independent even at $\lambda=0$ by horizontal separation. Thus the prefix loads $H_j$ have size $O(\delta^{-1})$ as before. Solve every local load on **three** consecutive columns, adjoining a zero-load column to the first or last group when needed. Each edge is still used only a bounded number of times. The preceding inverse estimate gives currents
$$
 \sum_j c_{ij}=b_i,\qquad
 (y_i-y_j)\cdot c_{ij}\asymp\delta,\qquad
 |c_{ij}|\lesssim \frac{1}{\delta\lambda}
             =\frac{1}{\gamma'}\lesssim\frac{1}{\rho}.
$$
All comparisons are uniform in the allowed set. The finite contact preparation still uses only perturbations of size $O(\delta)$, and its uniform margins are unchanged.

Apply Sections 7–8 with $1/\rho\le K<2/\rho$ a power of two and replace the crossing width parameter $\delta^r$ by $\rho$. In detail, after averaging the row shifts each pair of endpoint variants requires its conditional mean current divided by $K^2$. For the conditional mean $c$, the crossing $x_*$ stays bounded, $|q|=|c_2-x_*c_1|\asymp1$, and $|c_1/q|\lesssim1/\rho$. On the two bands $\eta\rho\le\pm(x-x_*)\le2\eta\rho$ the occupation gap has magnitude comparable to $\delta\rho$. The two integrated particle columns have magnitudes comparable to $\delta\rho^2$, and their moments about the crossing have magnitudes comparable to $\delta\rho^3$. A sufficiently small fixed $\eta$ strictly brackets the required ratio. As each moment about the crossing has the sign of $q$, the positive transmission coefficients are
$$
 O\left(\frac{1}{K^2\delta\rho^3}\right)
         =O\left(\frac{1}{\delta\rho}\right).
$$
Partner crossings are separated by at least $1/(10K)\ge\rho/20$, so the same channels can serve all partners on each original edge. There are $O(1/(\delta\rho))$ variants and $O(1/(\delta\rho))$ channels per variant. The same connected splitting and continuous corrections work with **intercept perturbations only**, thus retaining all prescribed temperatures. This proves the asserted upper bound.
