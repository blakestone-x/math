# Finite asymptotic expansions do not restore uniqueness

This corollary uses the reference metric, the auxiliary radius $R_0$ and the estimates of [the common-end and unspecified-end results](further.md). The data are ideal test-field scattering measurements. The construction is a statement about static Einstein metrics and their effective stress tensors.

**Corollary.** For each finite integer $N\ge1$ there is a continuum of distinct smooth exteriors satisfying the full dominant energy condition with the following common data.

* The ADM mass, horizon area and surface gravity agree.
* All complex Maxwell scattering data and the complex scalar monopole transmission agree at every positive frequency.
* In each metric's own areal radius $R$, the normalized metric coefficients $g_{tt}$ and $g_{RR}$ have identical expansions in $1/R$ through order $N$.

The families can depend on $N$. The statement does not construct a pair agreeing to infinite order or one with a prescribed list of coefficients.

## Construction

Fix an odd integer $K>N+1$. Replace the two steps in Result 2 of the linked note by $K$ steps with positive distinct parameters $t_i=1/b_i$ of sum $\delta$. Fix $K$ before choosing $\delta$ small. The same estimates apply uniformly to every order of the steps. Start the weighted norm proof with $K+4$ derivatives in place of five. Each step spends at most one derivative, its size is $O_K(\delta)$, and the final constant shift still vanishes because $\sum_i t_i=\delta$. The energy estimates, transmission invariance and ADM mass therefore persist.

We justify the dependence of the asymptotic coefficients on the list of steps.

### Finite smoothness at compactified infinity

Set $z=1/r$ and $P=e^\Phi f$ as in the linked note. In the new variable $P$ is analytic on $[0,1]$ and $\partial_x=-z^2P\partial_z$. The backward flow on this interval solves $z_t=z^2P(z)$ and fixes both endpoints. Its derivatives through any fixed order $m$ grow at most exponentially in time, by differentiating the flow and induction. Thus the convolution $K_b$ of the linked note has norm $O_m(1/b)$ also on $C^m([0,1])$. For sufficiently large $b$, the fixed point on the unit ball in this space gives the same $d$ as before by uniqueness in the supremum norm.

Initially $C(z)=R_0-1/z=\delta(1-z)$ and $V_0$ are smooth through zero. If $V=O(z^3)$ the Riccati equation and Taylor expansion imply $d=O(z^3)$, since the constant term is the small root at zero and the linear and quadratic coefficients then vanish. The transformed radius difference $\widehat C$ and potential $\widehat V$ involve only the first derivatives and $d/z$, losing at most one derivative, and $\widehat V=O(z^3)$. Taking $m$ initially larger than $K+N+4$, then $\delta$ sufficiently small, ensures all the finite Taylor expansions below exist with uniform differentiable remainders.

### Degree bound

Treat $\delta$ in the common seed as fixed when counting polynomial degrees. Write $[z^j]$ for a Taylor coefficient. We claim after every step that

$$
 \deg [z^j]C\le j+1\quad(j\ge0),\qquad
 \deg [z^j]V\le j-3\quad(j\ge3)
$$

in the parameters $t_i$ used so far, to the finite orders retained. The initial claim is immediate. In a new step with $t=1/b$ the identities are

$$
\begin{aligned}
 d&=\tfrac{t}{2}\big(V-d^2+z^2P d_z\big),\\
 \widehat V&=V+2z^2P d_z,\\
 \widehat C&=C-tP+t z^2P C_z+t d(z^{-1}+C).
\end{aligned}
$$

Since $d$ starts at degree three in $z$, solving successively for $[z^j]d$ gives total parameter degree at most $j-2$. In the first identity, the other $d$ coefficients used at order $j$ have strictly lower $z$ index. In the second identity $[z^j]$ uses derivatives of coefficients up to index $j-1$. In the third the only raised index is $[z^{j+1}]d$ multiplied by $t$. These observations give the claimed bounds inductively.

### Symmetry of the coefficients

The transformed radius and potential are unchanged by interchanging adjacent distinct steps. To see this, use the two left seeds $p_i,p_j$ for the potential just before the two steps. Write $A_j=\partial_x-p_j'/p_j$. The normalized left seed for parameter $b_i$ after step $j$ is

$$
 p_{i|j}=\frac{A_jp_i}{b_i-b_j}.
$$

It solves the transformed equation and has the required left asymptotic $e^{b_i x}$. Uniqueness follows from the Wronskian of two left-decaying solutions or reduction of order. Existence of a positive seed from the contraction argument shows this transformed seed has no zero. In particular the Wronskian of $p_i,p_j$ never vanishes. The monic second-order operators $A_{i|j}A_j$ and $A_{j|i}A_i$ both annihilate $p_i,p_j$. Their difference has order at most one and must vanish because this Wronskian is nonzero. Thus the transformed radii agree, since the common normalization factor is $1/(b_i b_j)$. The final potentials agree as well by the radius equation and positivity. This proves symmetry.

The commutation works on an open set of sufficiently small distinct positive $t_i$ before imposing the fixed sum. Therefore the coefficients are symmetric polynomials. By the fundamental theorem of symmetric polynomials, those of degree below $K$ depend only on the first $K-1$ elementary symmetric functions.

### Varying one coefficient

Pick distinct positive $t_i^0$ of sum $\delta$ and put

$$
 Q_\eta(T)=\prod_{i=1}^K(T-t_i^0)+\eta .
$$

For $\eta$ in an open interval around zero the roots $t_i(\eta)$ are real, distinct and positive by the implicit function theorem. Their first $K-1$ elementary symmetric functions are unchanged, so their sum is $\delta$. The radius coefficients $[z^j]C$ agree through $j=N$, since $N+1<K$. In comparing two members one has $R_1-R_2=O(r^{-N-1})$ with one derivative costing an extra $1/r$. Consequently their coefficients

$$
 g_{tt}=-(R/r)^2 e^{2\Phi}f,\qquad
 g_{RR}=\frac{(R/r)^2}{f(\partial_rR)^2}
$$

agree through order $N$ in the reference variable $1/r$. Passing to each member's own radius preserves this conclusion. Indeed the inverse radii differ by $O(R^{-N-1})$ because $\partial_rR\to1$, and the two displayed coefficients have $r$ derivatives $O(r^{-2})$.

At the horizon $\sigma=P_r(1)>0$ and

$$
 \partial_r R(1)=(1+\delta)\prod_i
     \frac{2-\sigma t_i}{2+\sigma t_i}
   =-(1+\delta)\frac{Q_\eta(2/\sigma)}{Q_\eta(-2/\sigma)} .
$$

Here $K$ is odd, $Q_\eta(2/\sigma)>0$ and $Q_\eta(-2/\sigma)<0$ for the small parameters under consideration. The last ratio is strictly monotone in $\eta$, since the two evaluations vary by the same additive constant but have different values. As in the linked construction, the horizon derivative of the normalized squared lapse with respect to invariant areal radius distinguishes every member. This proves the corollary.
