# Simultaneously sharp determinant order and inverse-linear delay

We adapt the [phase method for clustered windows](../2026-12-19-clustered/closure.md) by treating the narrow four-row errors in a scaled Sobolev norm. A second run of the projection tracks the two-row errors in their changing blocks.

For $L\to\infty$ put
$$
 a=e^{-L},\qquad b=e^{-L/2}/L.
$$
The eight angular transition centers stay in disjoint fixed-radius collars, including when their energy coordinates move by at most $e^{-L/3}$. A **full** transition is either of the two changes between $HB+AC$ and $HC$, affecting four rows. The six **single** transitions toggle one swap in a two-row principal block. Use $a$ as the full core scale and $b$ as the single core scale.

The family constructed below is continuous in those centers and consists of symmetric rational inner matrices with
$$
 d\le (7/(2\pi^2)+o(1))L^2,\qquad
 \sup_\theta\|S'(\theta)\|\le C e^L .
$$
At fixed state the two exact probe balances and hot heat equality can be restored with power loss at most $C'e^{-L}$. In particular $L=\log(1/\varepsilon)+O(1)$ gives delay $O(1/\varepsilon)$ and the sharp leading determinant coefficient. The constants can be large.

## 1. Analytic target and real-axis interpolation

Map $x$ to the circle by $(x-i)/(x+i)$. Fix a sufficiently large $s$ before taking $L$ large. The analytic symmetric matrix $F$ has entries given by scalar outer functions. An active entry on an arc has attenuation zero there, meaning its modulus is one and its phase the harmonic conjugate of minus the prescribed attenuation. Use the zero function for an entry never active.

On an inactive side incident to a transition changing the entry, use the following attenuations at angular distance $r$:
$$
 \begin{array}{ll}
 \text{full:}&s+\tfrac12\log(1+r/a)+2\log(1+\log(1+r/a)),\\
 \text{single:}&\sqrt L+\log(1+r/b).
 \end{array} \tag{1}
$$
At scale $h=a,b$ respectively, cut this smoothly to zero on $r\le h/2$, attaining the displayed value for $r\ge h$. Keep (1) up to one third of the fixed collar radius, then blend to the plateau $L/2+2\sqrt L$ by two thirds of the radius. The plateau is at least either formula for large $L$. Elsewhere on inactive arcs use the plateau. Fixed smooth rescaled cutoffs suffice.

Take $U$ equal to the active phased permutation outside the cores $r\le2h$. Inside each core interpolate symmetrically and unitarily on the changing block alone. On the left half of the path turn the phases to zero and join the old permutation $M$ to identity through $\exp(i\pi t(I-M)/2)$ with $t$ decreasing from one to zero. Then reverse the construction for the new permutation. Use a diagonal half-phase on either side of each permutation factor, continuing outer phases into the core and turning them off with smooth flat cutoffs. Smooth flat cutoffs separate these steps. Leave an unchanged complementary block exactly in place.

### Phase estimates

In the variable $(\theta-p)/h$ on each fixed multiple of a core, each fixed positive derivative of any outer phase is bounded by $C_k(1+s)$ at a full transition, and $C_k L$ at a single transition. Indeed the local Hilbert transform has these bounds by cancellation after rescaling, using one more derivative. For the far part the kernel derivative costs $C_k r^{-1-k}$. At a full transition of the entry the rescaled contribution is bounded by a constant times
$$
 \int_1^\infty [s+1+\log(1+u)]u^{-k-1}\,du+O_k(a^k L).
$$
Here $u=r/a$ and the outer fixed-radius blend and plateau are covered by the last term. At a single transition the crude bound $O(L)$ suffices. If the attenuation is constant throughout a collar, subtract this constant globally in the Hilbert transform and use the separated kernel. For phase lifts inside the interpolation, subtract a multiple of $2\pi$ at the nominal center to put the value in a bounded interval, then continue as the centers move. The local contribution at the moving center has fixed translated attenuation. Other collars and the far kernel contribute changes $O(L e^{-L/3})$ by separation and the $O(L)$ total variation of each attenuation. Consequently the rescaled core derivatives of order $k$ of $F,U$ are bounded by $C_k(1+s)^k$ or $C_k L^k$ respectively.

For each attenuation $B$, direct integration of (1) and its cutoffs gives
$$
 \sqrt a\,\|B'\|_2+a^{3/2}\|B''\|_2\le C(1+s).
$$
Indeed a full collar costs $O(1+s)$, a single collar costs $O(L\sqrt{a/b})$, and fixed-scale cutoffs cost $O(\sqrt a L)$. Hilbert conjugation preserves these derivative bounds in $L^2$. The first derivative in sup norm multiplied by $a$ is bounded by the same right side by one-dimensional Sobolev embedding.

Multiply both $F,U$ by a common scalar Blaschke product with $m_f=\lceil s^2\rceil$ zeros at $(1-a)e^{ip}$ per full center and $m_s=\lceil L^{3/2}\rceil$ zeros at $(1-b)e^{ip}$ per single center. Call the results $F_0,U_0$. The phase derivative of each factor is the Poisson kernel. Its contribution with multiplicity $m$ and scale $h$ to the scaled seminorm above is $O(m\sqrt{a/h})$. Thus the product phase costs $O(1+s^2)$ for large $L$. By the chain rule and the core estimates,
$$
 \|U_0\|_X+\|F_0\|_X\le C(1+s)^4,\quad
 \|V\|_X=\|V\|_\infty+\sqrt a\,\|V'\|_2+a^{3/2}\|V''\|_2. \tag{2}
$$
When factoring off the fast power at one core, all other powers have bounded phase derivatives of every fixed positive order in that rescaled coordinate, by separation.

### Degree budget

On an active arc the outer phase derivative is the integral of $B(u)\csc^2((\theta-u)/2)/(4\pi)$ over the inactive set. Extending the integration to the endpoints of the active arc gives an upper bound. Opposite sides of a seam contribute $B(r)dr/(2\pi^2 r)$ to winding up to lower-order errors since the leading kernel $4/(r+v)^2$ integrates to $4/r+O(1)$ on an active arc of fixed length. The cores add $O(L+s)$ winding before the common Blaschke product. The full attenuation integral against $dr/r$ is $L^2/4+O_s(L\log L)$, and the single attenuation integral is $L^2/8+O(L^{3/2})$. The common factors add $4(2m_f+6m_s)=o(L^2)$. Four entries change at a single transition and eight at a full transition, so
$$
 \operatorname{wind}\det U_0\le
 \frac{6\cdot4/8+2\cdot8/4}{2\pi^2}L^2+o(L^2).
$$

## 2. Two spaces of errors

Norms can be taken entrywise with fixed dimensional constants. Let $P_-$ be strictly negative Fourier projection. Put
$$
 \begin{aligned}
 \|V\|_{\mathcal F}&=a^{-1/2}\|V\|_2+\sqrt a\,\|V'\|_2+a^{3/2}\|V''\|_2,\\
 W_{ij}(\theta)&=b+\sum_{p}\frac{b}{b+r_p(\theta)},\\
 \|V\|_{\mathcal S}&=\max_{ij}\sup_\theta |V_{ij}|/W_{ij}
 +\sqrt a\,\|V'\|_2+a^{3/2}\|V''\|_2 .
 \end{aligned}
$$
Only single centers with both indices in the changing block appear in $W_{ij}$. Here $r_p$ is angular distance from $p$. The full error space $\mathcal F$ has no localization requirement. The single error space $\mathcal S$ requires errors in other blocks to be $O(b)$.

1. Both spaces embed in $X$, and $a\|V'\|_\infty\le C\|V\|_X$. These follow from one-dimensional Sobolev embedding on arcs of length $a$ rescaled to unit length. The product rule shows $X$ is an algebra, with $\|VF\|_{\mathcal F},\|FV\|_{\mathcal F}\le C\|V\|_X\|F\|_{\mathcal F}$. In the second derivative cross term use one scaled first derivative in sup norm.
2. The weight inequality $W_{ik}W_{kj}\le C W_{ij}$ follows by separation. Thus $\mathcal S$ is an algebra. Multiplication on either side by $U_0,U_0^*$ is bounded on $\mathcal S$ with norm polynomial in $1+s$. Indeed in a single collar $U_0$ is block diagonal relative to the changing block. Outside these collars every weight is comparable to $b$. Derivative seminorms follow from (2). Adjoints preserve both error norms.
3. Projection is contractive in $\mathcal F$ by Parseval, and $\|P_-V\|_{\mathcal S}\le C L^2\|V\|_{\mathcal S}$. The derivative seminorms again follow from Parseval. For the latter sup estimate normalize the input norm to one. Within distance $a^3$ of the test point use cancellation and $\|V'\|_\infty\le C/a$, costing $O(a^2)\le O(b)$. For the constant part of the weight use the truncated kernel's $O(L)$ absolute integral. For $b/(b+r_p)$ the weight is bounded by twice its test value within distance $(b+r_p)/2$. Farther away the kernel costs at most $C/(b+r_p)$ and that weight has integral $O(b L)$. The mean term obeys the same bound. This proves the estimate, even with one fewer factor of $L$.

### Initial splitting

Extract from $U_0-F_0$ the full pieces by smooth cutoffs equal to one through three quarters of each full collar and zero by its outer boundary. Let $h_0$ denote their negative projection, and $k_0$ the negative projection of the remainder. For any sufficiently large fixed integer $N$,
$$
 \|h_0\|_{\mathcal F}\le C_N(1+s)^{5-N}+C(1+s)^C e^{-s},
 \qquad \|k_0\|_{\mathcal S}\le C_N L^{-100}. \tag{3}
$$
The power in the second term on the left is absolute.

For each full piece localize the core once more with a smooth cutoff equal to one through $2a$ and zero by $3a$. The remainder consists of inactive entries bounded by a constant times
$$
 e^{-s}(1+r/a)^{-1/2}(1+\log(1+r/a))^{-2}.
$$
Its $L^2$ norm is $O(e^{-s}\sqrt a)$ because the logarithmic factor makes the squared envelope integrable after rescaling. Its derivative seminorms are $O((1+s)^C e^{-s})$ by the phase and attenuation estimates, the chain rule and the cutoff bounds. Projection is contractive in $\mathcal F$.

For a localized core piece, with scale $h$ and multiplicity $m$, the negative Fourier coefficient at $k<0$ has bound
$$
 C_N h\left(\frac{A_*}{m+h|k|}\right)^N,
 \qquad A_*=1+s\text{ for full},\quad A_*=L\text{ for single}.
$$
In the scaled coordinate the phase of the central factor plus the Fourier exponential has derivative at least $c(m+h|k|)$ and higher derivatives $O_j(m)$. Absorb other factors into the amplitude. The bound follows by $N$ integrations by parts. For full pieces, sum the coefficient squares against $a^{-1}(1+(a k)^4)$ and take square roots. This costs $O_N(m_f^{5/2}((1+s)/m_f)^N)$, as in (3).

For single pieces first localize the changing block only, now at scale $b$. The remainder has weighted sup norm $O(e^{-\sqrt L})$ by (1) and the plateau, including all unchanged entries and the remaining parts of full collars. Its derivative seminorms are at most a fixed polynomial in $1+s,L$ times the same exponential, using (2) and the chain rule on inactive entries. Projection still makes it negligible in $\mathcal S$. The localized single core contribution has exponentially small scaled derivative seminorms since its support length is $O(b)$ and local derivatives of order $j$ are $O_j((m_s/b)^j)$ before projection. Its projected sup norm in $r_p\le6b$ is bounded by summing the displayed coefficients, giving $O_N(m_s(L/m_s)^N)$. At $r_p>6b$ integrate the negative projection's Cauchy kernel against that core piece. Each fixed derivative of the kernel in the scaled source coordinate is bounded by $C_j/r_p$ there. Integration by parts against the central Blaschke phase gives $O_N((b/r_p)(L/m_s)^N)$. Thus the weighted estimate holds with $N\ge220$.

## 3. A convergent analytic projection with two error estimates

For symmetric unitary $U$ and small symmetric $K$, put
$$
 A=U-K,\quad F=A+A K^* A,\quad
 C(U,K)=\operatorname{polar}(F)-U,\quad
 G(U,K)=\operatorname{polar}(F)-F.
$$
The star is the boundary adjoint. The polar factor is $F(F^*F)^{-1/2}$, symmetric by uniqueness under transposition. Use the updates
$$
 U_{j+1}=U_j+C(U_j,K_j),\qquad K_{j+1}=P_-G(U_j,K_j)
$$
starting from $K_0=k_0+h_0=P_-U_0$ since $F_0$ is analytic. Inductively $K_j=P_-U_j$ since $A$ and $K_j^*$, hence $F$, are analytic. Run the same algebraic update with initial data $V_0=U_0,k_0$ to obtain $V_j,k_j$. For this auxiliary sequence $k_j=P_-V_j$ need not hold. Its purpose is to retain the small single-transition weights. Put
$$
 E_j=U_j-V_j,\quad h_j=K_j-k_j,\quad
 x_j=\|h_j\|_{\mathcal F},\quad y_j=\|k_j\|_{\mathcal S}.
$$

For the following inequalities $C_s$ can be chosen polynomial in $1+s$, independent of $L$. Assume temporarily that $\|V_j-U_0\|_{\mathcal S},\|E_j\|_{\mathcal F}\le1$ and that $x_j+y_j$ is smaller than a sufficiently small inverse polynomial in $1+s$. Then
$$
 \begin{aligned}
 \|V_{j+1}-V_j\|_{\mathcal S}&\le C_s y_j,&
 y_{j+1}&\le C_s L^2 y_j^2,\\
 \|E_{j+1}-E_j\|_{\mathcal F}&\le C_s(x_j+y_j),&
 x_{j+1}&\le C_s(x_j+y_j)^2 .
 \end{aligned} \tag{4}
$$

Here are details of the nonlinear estimates. The expansion $F=U-K+UK^*U+O(K^2)$ has tangent linear term, so $F^*F-I$ is a polynomial every monomial of which has at least two $K$ or $K^*$ factors. Expand $(I+(F^*F-I))^{-1/2}$ by its convergent power series. In $C$ every monomial has at least one such factor and in $G$ at least two. At degree $n$ in $K,K^*$ the combined absolute coefficient sum is at most exponential in $n$ and the total number of $U,U^*$ factors is $O(n+1)$, directly from the binomial series and finite polynomial. In the auxiliary update these last factors act as multipliers on $\mathcal S$ with norm polynomial in $1+s$, by (2) and the bootstrap. This gives the first line of (4), using the $\mathcal S$ projection bound only for $y_{j+1}$. For the second line subtract the two monomial evaluations by telescoping. One factor becomes $E_j$ or $h_j$ or an adjoint. Estimate that factor in $\mathcal F$ and all others in $X$. When the difference is $E_j$, its norm is at most one and every small factor remains. When it is $h_j$, its norm is at most $x_j$. Thus the powers of $x_j+y_j$ are at least one for the difference of $C$ and at least two for the difference of $G$. Projection on this difference costs nothing in $\mathcal F$. All series converge geometrically under the smallness assumption, proving (4). In particular all matrices being polarized are nonsingular.

Set $z_j=x_j+L^2 y_j$. Then $z_{j+1}\le 2 C_s z_j^2$. Choose $N$ large enough in (3) to beat the fixed polynomial losses, then choose $s$ sufficiently large, then $L$ sufficiently large. We can make $z_0$ smaller than any required fixed inverse polynomial in $1+s$. Consequently $z_j$ decreases at least geometrically and the summed changes of $E_j$ and $V_j$ stay below the bootstrap bounds, as small as needed. The resulting symmetric unitary $U_\infty$ satisfies
$$
 P_-U_\infty=0,\quad
 U_\infty-U_0=E_\infty+(V_\infty-U_0),\quad
 \|E_\infty\|_{\mathcal F}+\|V_\infty-U_0\|_{\mathcal S}\le C .
$$
Indeed convergence holds in $X$ for each fixed $L$, hence in $C^1$, and $K_j$ tends to zero. The constants are uniform over moving positions. At fixed $L$ all norms here are equivalent to the periodic Sobolev $W^{2,2}(\mathbb T)$ norm with constants allowed to depend on $L$, uniformly in positions. Continuity of finite iterates in positions and uniform convergence therefore give continuous dependence of the limit.

By (2) and the embedding, $\sup\|U_\infty'\|\le C_s/a$. The summed changes are uniformly small enough to preserve winding. The limit extends analytically into the disk and is contractive there. Its determinant is a finite Blaschke product because the boundary values are continuous and unimodular. Continuation by reflected inverse adjoint gives a meromorphic matrix on the sphere, hence rational. The determinant degree is its winding. In real energy $|d\theta/dx|=2/(1+x^2)$, so the proper delays are bounded by $2 C_s/a$.

## 4. Recovering moments and power

Outside the cores, $U_0$ is a phased permutation. In each row, every incorrect amplitude is bounded by the corresponding errors from $E_\infty$ and $V_\infty-U_0$. Its probability is at most twice the sum of their squared moduli. The correct probability error is bounded by summing over incorrect entries by row normalization. The full error $E_\infty$ therefore costs $O(a)$ in total probability error by its $L^2$ bound, with any bounded weights. The same estimate holds for the full cores themselves by their length.

Inside a single collar the changing block consists of one pair of terminals. Every entry outside that block has single error $O(b)$, and the unchanged rows of $U_0$ are phased permutations even inside the core. Thus the integrated probability cost outside the changing block is $O(a+b^2)=O(a)$. For the changing probability use the trivial bound one on the single core and the squared envelope off it, plus the integrated $O(a)$ full error as above. Since
$$
 \int_0^1\left(\frac b{b+r}\right)^2dr=O(b),\qquad
 \int_0^1 r\left(\frac b{b+r}\right)^2dr=O(b^2\log(1/b))=o(a),
$$
its unweighted error is $O(b)$ and its error with weight $r$ is $O(a)$. Outside all collars the single errors are $O(b)$ in amplitude. All needed thermal weights times the coordinate Jacobian are bounded on the circle because of exponential occupation tails.

At the fixed optimal state use the five movable jump coordinates of [the moment certificate](balance.md). The moment defect relative to the displaced ideal is uniformly $O(b)$, so Brouwer gives exact probe balance and heat equality with displacements $O(b)$ lying inside the allowed $e^{-L/3}$ range. The ideal priced loss is $O(b^2)$ by equality of adjoining rewards at the original jump energies. At each single collar the changing gain is $O(r+b)$ by its original zero. The additional integrated priced loss is therefore $O(a+b^2)=O(a)$. With exact balance and heat this is the power loss. This completes the simultaneous bound.
