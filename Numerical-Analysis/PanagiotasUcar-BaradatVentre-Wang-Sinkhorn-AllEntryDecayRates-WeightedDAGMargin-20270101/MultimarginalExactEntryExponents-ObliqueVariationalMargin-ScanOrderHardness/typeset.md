# Exact entry exponents and first-order coefficients for multi-marginal Sinkhorn scaling: an oblique variational inequality

Blake Stone — January 1, 2027

## Abstract

We identify the complete entrywise logarithmic exponents and inverse-time coefficients of cyclic multi-marginal Sinkhorn scaling on any fixed feasible finite tensor, including cases where the limiting coupling has smaller support than the original tensor. The slow directions are governed by a strongly monotone variational inequality on the separating-margin polyhedron; its metric is an oblique block Gauss–Seidel compression, generally non-symmetric for three or more marginals. The exact leading masses minimize relative entropy on the multiplier face of this variational inequality, even when some tight entries have zero inverse-time coefficient. We also reconstruct the first-order error of all retained entries at every intermediate normalization and obtain an $o(1/k)$ extrapolation of the whole tensor. The proof uses a relative-entropy Lyapunov function on the rescaled disappearing masses, whose dissipation remains nonnegative even under the non-symmetric preconditioner. A four-axis fixture proves genuine order dependence of entry exponents, and optimizing the total inverse-time coefficient over cyclic orders is NP-hard, with both threshold decision versions NP-complete on an explicit sparse tensor class, via Hamiltonian-cycle reductions. It strengthens the preceding sharp $1/k$ boundary-rate theorem and answers more than the fixed-instance multi-marginal rate question raised by Wang.

## 1. Preceding theorem and notation

Let $E\subset\prod_{a=1}^d[n_a]$ be a nonempty finite support and $A_s>0$ on $E$. Let $r^{(a)}$ be positive probability vectors, with a feasible joint coupling supported on $E$. As in [B], let $\pi^*$ be the unique minimizer of $\sum_s\pi_s\log(\pi_s/A_s)$ over feasible couplings, with support $S$. Start cyclic Sinkhorn scaling from $A$, or any fixed positive multiplicative scaling of it, and perform marginal updates in order $1,\ldots,d$. Take $k$ to index full sweeps, with $\pi_k$ just before sweep $k$, and ignore any initial sweep before all tensors have unit total mass.

Concatenate the target marginal vectors to form $r\in\mathbb R^q$, $q=\sum_a n_a$. Each index $s$ has incidence vector $b_s\in\mathbb R^q$ with a single 1 in each block in position $s_a$. The actual arrays admit log potentials
\[
\pi_s(x)=A_s e^{b_s^Tx},\qquad
g(x)=\sum_{s\in E}\pi_s(x)b_s-r .
\tag{1}
\]
Each update adds $-\log(p^{(a)}/r^{(a)})$ to block $a$ of $x$ where $p^{(a)}$ is the immediately pre-update marginal. Let $x_k$ be the potentials at the start of sweep $k$ and $\delta_k=x_{k+1}-x_k$ their concatenated changes.

The preceding sharp boundary-rate theorem [B] established $\pi_k\to\pi^*$ for every such input, exponential convergence if $S=E$, and in the boundary case $S\ne E$ all full-tensor errors, summed marginal errors, reverse relative entropy and cross-support mass $\mu_k=\sum_{s\notin S}\pi_k(s)$ are of order $1/k$. It also established the following exact structural identities and asymptotic bounds, which we recall explicitly to fix notation.

Put $U=\operatorname{span}\{b_s:s\in S\}$, $K=U^\perp$, with orthogonal projections $P_U,P_K$. Let
\[
 e_k=P_Ux_k-x_U^*,\qquad
 \pi_s^*=A_s e^{b_s^T x_U^*}\quad(s\in S),\qquad
 H=\sum_{s\in S}\pi_s^* b_s b_s^T.
\]
The unique $x_U^*\in U$ is the limiting active log potential, $\ker H=K$, and $H$ is positive definite on $U$. Each diagonal axis block $H_{aa}$ is $D_a=\operatorname{diag}(r^{(a)})$. Let $D=\operatorname{diag}(D_a)$ and
\[
 B=D+H_{\rm strictly\ lower\ block\ part},\qquad
 C=P_KB|_K .
\tag{2}
\]
Then $B+B^T=H+D$ and $C+C^T=P_KD|_K\succ0$. In particular $B,C$ are invertible on their respective spaces. The oblique slow variable is
\[
 u_k=C^{-1}P_K B(x_k-x_U^*)
   =P_Kx_k+C^{-1}P_KBe_k .
\tag{3}
\]
For each off-support index $s\notin S$ write $v_s=-P_Kb_s\in K$ and $g_{\rm off,k}=\sum_{s\notin S}\pi_k(s)b_s$. There is a common strict separator, that is some $\xi\in K$ with $v_s^T\xi\ge1$ for all such $s$: the active potentials converge and every off-support exponential vanishes, so $v_s^TP_Kx_k\to+\infty$ and one can take a large projected iterate. The full sweep expansion [B, §3] is
\[
 B\delta_k=-H e_k-g_{\rm off,k}+\epsilon_k,\qquad
 \|\epsilon_k\|=O((\|e_k\|+\mu_k)^2).
\tag{4}
\]
The bounds from [B, §§4–5] are $\mu_k=O(1/k)$, $\|e_k\|=O(1/k)$, and all the intermediate changes of log blocks are $O(1/k)$. Its quadratic Gauss–Seidel analysis further shows
\[
 \mathcal A=P_U(I-B^{-1}H)|_U
 \text{ is a strict contraction in the } H\text{-norm}.
\tag{5}
\]
Indeed each linear block update minimizes $y^THy/2$ on the current block and all diagonal blocks are positive definite. Equality over the entire sweep implies every block change is zero and hence $Hy=0$; on the nonzero unit sphere in $U$ compactness gives the strict uniform factor.

We now go beyond the order bounds to all exponents and leading coefficients. Throughout assume $S\ne E$; the already proved exponential case needs no further analysis and has identically zero inverse-time coefficients.

## 2. The generalized margin problem and its multipliers

Let $V$ be the linear map whose columns, indexed by the off-support set $E\setminus S$, are the vectors $v_s$ in $K$. Write $\mathcal F$ for the nonempty polyhedron
\[
 \mathcal F=\{z\in K: v_s^T z\ge1\text{ for every }s\notin S\}.
\tag{6}
\]
The appropriate generalized margin vector is not assumed to minimize a symmetric quadratic. Define $\widehat z$ by the variational inequality
\[
 \widehat z\in\mathcal F,\qquad
 \langle C\widehat z,z-\widehat z\rangle\ge0
 \quad\text{for every }z\in\mathcal F .
\tag{7}
\]
This is a finite-dimensional strongly monotone variational inequality: there is $c>0$ such that $\langle Cw,w\rangle\ge c\|w\|^2$. For completeness, choose $t>0$ small enough that $I-tC$ is a strict contraction; indeed its squared norm on $w$ is at most $(1-2tc+t^2\|C\|^2)\|w\|^2$. The orthogonal projection onto the nonempty closed convex set $\mathcal F$ is nonexpansive. Thus the map $\operatorname{proj}_{\mathcal F}(I-tC)$ on $\mathcal F$ has a unique fixed point by Banach's theorem, and the projection characterization is exactly (7). This proves existence and uniqueness without any compactness assumption on $\mathcal F$.

The polyhedral normal-cone characterization of (7) gives nonnegative multipliers $\lambda$ such that
\[
 C\widehat z=V\lambda,\qquad
 \lambda_s(v_s^T\widehat z-1)=0.
\tag{8}
\]
For example this follows directly by the finite-dimensional polyhedral normal cone formula at $\widehat z$: the normal cone is generated by the outward normals $-v_s$ on the tight inequalities, and $-C\widehat z$ lies in this cone. Conversely (8) implies (7) by an inner product with every feasible difference. Denote the tight index set by $\mathcal T=\{s:v_s^T\widehat z=1\}$ and put
\[
 \Lambda=\{\lambda\ge0: V\lambda=C\widehat z,\ \lambda_s=0\text{ off }\mathcal T\}.
\tag{9}
\]
Every $\lambda\in\Lambda$ satisfies
\[
\sum_s\lambda_s=\widehat z^TC\widehat z
=\tfrac12\widehat z^T D\widehat z>0,
\tag{10}
\]
using (8), $\widehat z\in K$, and $C+C^T=P_KD|_K$. Hence $\Lambda$ is nonempty and compact.

To define the entropy weights, put
\[
 a_s=A_s e^{b_s^T x_U^*}>0\qquad(s\notin S),
 \qquad
 \mathcal E(\lambda)=\sum_{s\notin S}
 [\lambda_s\log(\lambda_s/a_s)-\lambda_s+a_s].
\tag{11}
\]
There is a unique minimizer $\lambda^*$ of $\mathcal E$ over (9) by strict convexity and compactness. It uses precisely the feasible support of that multiplier face, a fact also established in the proof below.

**Theorem 1.** For every off-support index $s$, at full sweeps and every fixed intermediate normalization,
\[
 \frac{-\log\pi_k(s)}{\log k}\longrightarrow v_s^T\widehat z,\qquad
 k\,\pi_k(s)\longrightarrow\lambda_s^*.
\tag{12}
\]
In fact at sweep starts
\[
 u_k=\widehat z\log k+O(\sqrt{\log k}),
 \qquad
 x_k=x_U^*+\widehat z\log k+O(\sqrt{\log k}).
\tag{13}
\]
The $K$-part of the second error is understood in the ambient Euclidean space and its $U$-part is already $O(1/k)$. Every exponent is at least one. Positive leading coefficient is equivalent to membership in the support of some vector in (9), not merely tightness of the exponent inequality. The exact coefficient of the total disappearing mass is $\tfrac12\widehat z^TD\widehat z$. This holds for arbitrary fixed cyclic order with the corresponding triangular $B$ from (2).

## 3. Rescaled dissipative dynamics

Project (4) obliquely as in (3) and use $P_KHe_k=0$ and $P_Kg_{\rm off,k}=-\sum_s\pi_k(s)v_s$. This gives
\[
 u_{k+1}-u_k=C^{-1}\sum_s\pi_k(s)v_s+O(k^{-2})
\tag{14}
\]
because $\epsilon_k=O(k^{-2})$. Here and below sums on $s$ in this slow-variable analysis run over $E\setminus S$. On that set, (1), (3), and $e_k=O(1/k)$ give
\[
 \pi_k(s)=a_s(k)e^{-v_s^T u_k},\qquad
 a_s(k)=a_s(1+O(k^{-1})),
\tag{15}
\]
since the differences $P_Ux_k-x_U^*$ and $P_Kx_k-u_k$ are both $O(1/k)$. All constants are uniform over this finite index set.

For $k\ge1$ define the positive rescaled vector
\[
 X_s(k)=k a_s e^{-v_s^Tu_k}.
\tag{16}
\]
It is bounded because $k\mu_k=O(1)$ and (15). Define the finite, generally nonsymmetric matrix
\[
 \mathsf A=V^TC^{-1}V .
\]
Although $\mathsf A$ need not be symmetric, for some $c_1>0$ it satisfies
\[
 w^T\mathsf A w\ge c_1\|Vw\|^2\quad\text{for all real }w.
\tag{17}
\]
Indeed the symmetric part of $C^{-1}$ is positive definite: for $v=Cz$ the quadratic form $v^TC^{-1}v$ equals $z^TCz>0$ for nonzero $z$. This verifies (17).

By (14), (15), and (16),
\[
 \log X(k+1)-\log X(k)
   =\frac{\mathbf 1-\mathsf A X(k)}{k}+O(k^{-2})
\tag{18}
\]
coordinatewise. To see the error bound, note that $\pi_k(s)=X_s(k)/k+O(k^{-2})$ by boundedness and (15), and $\log(1+1/k)=1/k+O(k^{-2})$. The bounded vectors in the numerator of (18) give log increments $O(1/k)$, so exponentiation yields
\[
 X_s(k+1)-X_s(k)
 =\frac{X_s(k)(1-(\mathsf A X(k))_s)}{k}+O(k^{-2})
\tag{19}
\]
uniformly. Neither step assumes $X_s$ bounded away from zero.

Fix any $\lambda\in\Lambda$. Relative entropy of $\lambda$ against the positive vector $X$ is
\[
 \Psi_\lambda(X)=\sum_s[\lambda_s\log(\lambda_s/X_s)-\lambda_s+X_s]\ge0.
\tag{20}
\]
If $\lambda_s=0$, its contribution is defined as $X_s$, and its logarithmic term has coefficient zero. This function is well defined for all iterates, even as some components tend to zero. The exact difference is the sum of (19) minus $\lambda^T$ times (18), so
\[
 \begin{split}
 \Psi_\lambda(X(k+1))-\Psi_\lambda(X(k))
 &=\frac{(X(k)-\lambda)^T(\mathbf1-\mathsf A X(k))}{k}+O(k^{-2})\\
 &=-\frac{(X(k)-\lambda)^T\mathsf A(X(k)-\lambda)}{k}\\
 &\quad-\frac{\sum_s X_s(k)(v_s^T\widehat z-1)}{k}+O(k^{-2}).
 \end{split}
\tag{21}
\]
The last line uses $\mathsf A\lambda=V^T\widehat z$ from (8), and $\lambda_s(v_s^T\widehat z-1)=0$. This is the decisive dissipation identity; all terms subtracted in it are nonnegative by (17) and feasibility. Telescoping and $\Psi_\lambda\ge0$ prove
\[
\sum_k\frac{\|VX(k)-C\widehat z\|^2}{k}<\infty,\qquad
\sum_k\frac{\sum_s X_s(k)(v_s^T\widehat z-1)}{k}<\infty .
\tag{22}
\]
By (19) each bounded sequence $X(k)$ changes by $O(1/k)$. The nonnegative quantities $\|VX(k)-C\widehat z\|$ and $\sum_s X_s(k)(v_s^T\widehat z-1)$ likewise have $O(1/k)$ consecutive changes. If either failed to approach zero, infinitely many fixed positive spikes would persist above half their height on subsequent intervals of fixed positive harmonic length, by summing the $O(1/k)$ change bounds. Infinitely many disjoint such intervals can be chosen, contradicting the corresponding sum in (22), with the square of the height for the first quantity. Thus
\[
 VX(k)\to C\widehat z,\qquad
 X_s(k)\to0\quad(v_s^T\widehat z>1).
\tag{23}
\]
In particular every cluster vector belongs to (9).

## 4. Exact entropy selection and logarithmic exponents

Let $\lambda$ be any cluster point of $X(k)$. For any $y\in\Lambda$, definition (16) gives the exact identity
\[
 \sum_s (y_s-\lambda_s)\log(X_s(k)/a_s)
 =\log k\sum_s(y_s-\lambda_s)-u_k^TV(y-\lambda)=0
\tag{24}
\]
since both vectors have the same total (10) and the same $V$-image. Along the subsequence defining $\lambda$, every log with $\lambda_s>0$ converges to a finite value. If $\lambda_s=0$ and $y_s>0$, the corresponding term tends to $-\infty$, and all other zero-limit terms have nonnegative multipliers, so no positive divergence can cancel it. This contradicts (24). Therefore the support of $\lambda$ contains the support of every feasible multiplier vector $y$. On the common feasible support, take limits in (24) to get the first-order stationarity identity
\[
 \sum_s(y_s-\lambda_s)\log(\lambda_s/a_s)=0 .
\]
By convexity of (11), $\lambda$ is the minimizer there; strict convexity gives $\lambda=\lambda^*$. Every cluster point has this value, so the bounded sequence $X(k)$ converges to $\lambda^*$. Then (15) proves the coefficient part of (12), including the support statement. Equation (10) yields the exact total coefficient.

For the potential estimate, (14) and (15) give
\[
 u_{k+1}-u_k
 =\frac{\widehat z}{k}
 +\frac{C^{-1}(VX(k)-C\widehat z)}{k}+O(k^{-2}).
\]
The middle term sums to $O(\sqrt{\log k})$ by Cauchy–Schwarz and the first bound in (22):
\[
 \sum_{j\le k}\frac{\|VX(j)-C\widehat z\|}{j}
 \le\left(\sum_{j\le k}\frac{\|VX(j)-C\widehat z\|^2}{j}\right)^{1/2}
     \left(\sum_{j\le k}\frac1j\right)^{1/2}.
\]
The first factor is uniformly bounded and the second is $O(\sqrt{\log k})$. Summing the other terms proves the first estimate of (13). The second follows from (3) and $e_k=O(1/k)$. Finally (15) shows $\log\pi_k(s)=-v_s^T\widehat z\log k+O(\sqrt{\log k})$, proving the exponent part of (12). The intermediate block changes are $O(1/k)$, so each entry is multiplied by a factor $\exp(O(1/k))$ along one sweep. Both assertions (12) hold at every intermediate stage. This proves Theorem 1.

## 5. Exact first-order error of every retained entry

For each off-support $s$, let $\lambda_s^*$ be the coefficient from Theorem 1, and define
\[
 g^1_{\rm off}=\sum_{s\notin S}\lambda_s^* b_s.
\]
Theorem 1 gives $g_{\rm off,k}=g^1_{\rm off}/k+o(1/k)$. Project (4) onto $U$ after multiplying by $B^{-1}$, using (5):
\[
 e_{k+1}=\mathcal A e_k-\frac{P_UB^{-1}g^1_{\rm off}}{k}
              +o(1/k).
\tag{25}
\]
The sequence $k e_k$ is bounded since [B] gives $e_k=O(1/k)$. Multiply (25) by $k+1$ to see that this sequence obeys a strict contraction plus a constant and a vanishing error. Iterating, or taking limsup of the difference from its unique fixed point in the $H$-norm, yields
\[
 w=\lim k e_k=-(I-\mathcal A)^{-1}P_UB^{-1}g^1_{\rm off}\in U.
\tag{26}
\]
Here the inverse is on $U$. Define the leading log change
\[
 \Delta=-B^{-1}(Hw+g^1_{\rm off}).
\tag{27}
\]
Equation (4) implies $k\delta_k\to\Delta$. Writing $\Delta^{(\le a)}$ for the vector with the first $a$ blocks of $\Delta$ and zeros elsewhere (including $\Delta^{(\le0)}=0$), the potential before the first block and after block $a$ is $x_k+\delta_k^{(\le a)}$, exactly, because each block is updated only once per sweep.

Consequently, for each stage $a=0,\ldots,d$, define the first-order tensor $G^{[a]}$ on the support $E$ by
\[
 G_s^{[a]}=\begin{cases}
 \pi_s^* b_s^T(w+\Delta^{(\le a)})&s\in S,\\
 \lambda_s^*&s\in E\setminus S .
 \end{cases}
\tag{28}
\]
It is zero on the original structural zeros outside $E$. If $\pi_k^{[a]}$ is the stage-$a$ tensor within sweep $k$, then
\[
 \pi_k^{[a]}=\pi^*+G^{[a]}/k+o(1/k)
\tag{29}
\]
in every fixed finite-dimensional norm. Indeed on the active support use the exact exponential relation $\pi_s^* \exp(b_s^T(e_k+\delta_k^{(\le a)}))$ and Taylor expansion; on the off-support use Theorem 1 and its intermediate-stage invariance. As a consistency check, stage $d$ is the start of sweep $k+1$, and (26), (27) give $P_U\Delta=0$, so the active coefficients agree at these two stages. All stage tensors are probability tensors, and the most recently normalized marginal is exact, consistent with the corresponding linear constraints on (28).

The reverse relative entropy likewise has the exact rescaled limit 
\[
 kD(\pi^*\|\pi_k^{[a]})\longrightarrow
 \sum_s\lambda_s^*=\tfrac12\widehat z^T D\widehat z,
\]
by the established expansion from [B] or by Taylor expansion of the positive active terms and the total-mass identity.

Finally for every fixed $a$,
\[
 2\pi_{2k}^{[a]}-\pi_k^{[a]}=\pi^*+o(1/k).
\tag{30}
\]
This extrapolation cancels the first-order error on the whole tensor. It is signed in general; probability feasibility and a uniform finite iteration threshold are not asserted. The theorem remains valid when some tight off-support entries have zero coefficient or some spectral directions of $H$ are redundant. It requires only feasibility and fixed input, not pairwise support graph structure.

## 6. A concrete check

For the three-binary-axis support $\{000,111,001\}$ with all target marginals $(1/2,1/2)$, the only feasible coupling places mass $1/2$ on $000,111$. At the end of each sweep, writing $t_k$ for the mass of $001$, the exact normalization recursion is $t_{k+1}=t_k/(1+4t_k)$ (see [B, §6]). Thus its exponent is one and its exact mass coefficient is $1/4$.

Here is the oblique prediction independently. The two active incidence vectors have disjoint supports, each with three ones. The off-support incidence vector is $b_{001}=(1,0,1,0,0,1)$ in axis order, so its projection onto $U$ has coefficients $2/3$ on $b_{000}$ and $1/3$ on $b_{111}$. The remaining projection determines $v=-P_Kb_{001}$. For a single off-support index the solution of (8) is $\widehat z=C^{-1}v/(v^TC^{-1}v)$ and the unique multiplier is $1/(v^TC^{-1}v)$. To check the scalar, note that $C=P_KB|_K$, and the variational equation for $z'=C^{-1}v$ is $P_KBz'=-P_Kb_{001}$, or $Bz'+b_{001}\in U$. In each of the two coordinate groups (the 0-indices and 1-indices across the three axes), $K$ consists of three-vectors of sum zero and $B$ restricts to the triangular matrix with $1/2$ on and below the diagonal. In the zero group $b_{001}$ has coordinates $(1,1,0)$. Solving $Bz'_0+(1,1,0)=h_0(1,1,1)$ with $\sum z'_0=0$ gives $h_0=0$, $z'_0=(-2,0,2)$. In the one group $b_{001}=(0,0,1)$, which similarly gives $h_1=1$, $z'_1=(2,0,-2)$. Hence $z'\in K$ and $v^Tz'=-b_{001}^Tz'=4$, proving the predicted coefficient $1/4$ and exact agreement with the direct recursion. The resulting VI vector is $z'/4$, not a symmetric Euclidean minimum-norm separating direction in general.


### 6.2 Scan order can change the actual exponent

Consider the binary four-axis support consisting of $0000$, $1111$, and
\[
 s_1=1000,\qquad s_2=0100,\qquad s_3=1010.
\]
Take all four prescribed marginals $(1/2,1/2)$ and all support weights one. Since the fourth axis is zero in all three off-diagonal indices, its category 1 fixes the mass at $1111$ to $1/2$. The other three axis marginals then force all the listed off-diagonal masses to zero, since each has some coordinate 1. Hence the unique feasible tensor has mass $1/2$ at each diagonal index.

A convenient exact computation applies more generally to a binary diagonal component with two active constant indices of common mass $w>0$, for any number $d$ of axes. Reindex the axes by their scan order, cyclically. In each group of coordinate labels (0 or 1), $B$ equals the lower triangular matrix with entry $w$ on and below its diagonal, while $K$ consists of vectors of sum zero in each group. If $t$ is an off-support binary index and $b_{t,i}^{(g)}$ is its indicator of category $g$ in axis $i$, solving $Cz'=v_t$ means
\[
 \sum_i z_i^{\prime(g)}=0,\qquad
 w\sum_{j\le i}z_j^{\prime(g)}+b_{t,i}^{(g)}=
 h_g\quad(1\le i\le d)
\]
for a constant $h_g$ in each label group. The last equation gives $h_g=b_{t,d}^{(g)}$. Consecutive differences therefore yield
\[
 z_i^{\prime(g)}=(b_{t,i-1}^{(g)}-b_{t,i}^{(g)})/w,
 \tag{31}
\]
with cyclic predecessor $i-1$ (so index 0 means $d$). This vector solves the exact projected equation for $C^{-1}v_t$. Taking the inner product with $v_s=-P_Kb_s$ and using $z'\in K$, the two complementary category groups give
\[
 (V^TC^{-1}V)_{st}
   =\frac2w\sum_{i=1}^d s_i(t_i-t_{i-1}),
 \tag{32}
\]
where $s_i,t_i\in\{0,1\}$ in this scan order. In particular the diagonal value for $t$ is $2r(t)/w$, where $r(t)$ is the number of cyclic runs of ones in the nonconstant binary string $t$.

For the four-axis fixture, $w=1/2$ and (32) gives, respectively for forward and reverse cyclic order,
\[
 \mathsf A_{\rm forward}=
 \begin{pmatrix}4&0&4\\-4&4&-4\\4&-4&8\end{pmatrix},\qquad
 \mathsf A_{\rm reverse}=
 \begin{pmatrix}4&-4&4\\0&4&-4\\4&-4&8\end{pmatrix}.
\]
The multiplier vectors
\[
 \lambda_{\rm forward}=(0,3/4,1/2)^T,\qquad
 \lambda_{\rm reverse}=(1/2,1/4,0)^T
\]
are nonnegative and give
\[
 \mathsf A_{\rm forward}\lambda_{\rm forward}=(2,1,1)^T,\qquad
 \mathsf A_{\rm reverse}\lambda_{\rm reverse}=(1,1,1)^T.
\]
These are feasible KKT multipliers since every component of the indicated margin vector is at least one, and positive multipliers occur only at margin one. The columns of $V$ are linearly independent: in the group of 1-labels the centered versions of the vectors $e_1,e_2,e_1+e_3$ are independent modulo constant vectors in four dimensions (a linear combination in their span supported in the first three coordinates cannot be a nonzero constant vector). Thus each multiplier vector is unique and is necessarily the entropy minimizer. Theorem 1 proves that the actual entry $1000$ has logarithmic decay exponent two in the forward order and one in the reverse order, with positive inverse-time coefficient $1/2$ in the latter. The entry $1010$ has exponent one in both orders but a vanishing inverse-time coefficient in reverse order. The total disappearing-mass coefficients are $5/4$ and $3/4$, respectively. This example shows scan-order effects on observable entry powers and coefficients, not merely a change of gauge or slow coordinates. The exact KKT calculation is decisive; the accompanying finite numerical diagnostic is only an additional check.

## 7. Optimizing the leading coefficient over scan orders is NP-complete

The preceding result makes a natural performance objective computable on individual examples: the coefficient of total disappearing mass, which is also the leading coefficient of reverse relative entropy. Optimizing this objective can nevertheless be computationally hard as the number of axes varies. We show an exact equivalence to cyclic graph-edge optimization on a sparse feasible tensor family.

**Theorem 2.** Consider feasible finite tensor scaling given by a list of nonzero entries, with all prescribed marginals uniform and all nonzero input entries equal to one, and allow the number $d$ of axes to vary. There is an explicit subclass with only three support entries per block such that deciding whether some cyclic scan order has total inverse-time disappearing-mass coefficient at most a prescribed rational threshold is NP-complete on that subclass. The corresponding decision problem for coefficient at least a prescribed threshold is also NP-complete there. In particular the unrestricted sparse-input optimization is NP-hard, even though every instance in this subclass has a unique feasible tensor. No claim of NP membership for arbitrary tensors or hardness for explicitly dense tensor encoding is needed or made.

**Construction.** Let $G$ be a simple graph on $d\ge4$ vertices with $m\ge1$ edges. Associate one tensor axis to every graph vertex. Give each axis the same $2m$ distinct category labels $(f,0),(f,1)$ indexed by the graph edges $f$. Every prescribed category mass is $w=1/(2m)$. For each edge $f=\{u,v\}$ include exactly the following three support entries, all with weight one:
1. every axis uses label $(f,0)$;
2. every axis uses label $(f,1)$;
3. axis $i$ uses label $(f,t_i)$, where $t_i=1$ precisely when $i=u$ or $i=v$.

There are no other support entries. The sparse description has $3m$ indices of length $d$ with labels from a set of size $2m$, and $d$ uniform rational marginals, all representable in polynomial size in the graph input. We may regard the family as graph-encoded, or use the sparse tensor and reconstruct the graph from the given category labels and third index in each block.

Each edge block has the unique feasible limit consisting of mass $w$ on each of its two constant entries and zero on the third. Indeed any axis where $t_i=0$ forces the second constant entry to mass $w$ because it alone uses category $(f,1)$ on that axis. Any axis where $t_i=1$ forces the first constant entry to mass $w$. The remaining marginal condition forces the third entry to zero. Both types of axis exist since $d\ge4$. Different edge blocks use disjoint labels at every axis, so all constraints and the entire scaling iteration separate by edge block. In particular the active incidence vectors, $K$, $H$, $B$, and $C$ are direct sums over blocks after grouping their coordinates.

For a single edge block there is exactly one off-support vector $v_t$. Formula (32) gives $v_t^TC^{-1}v_t=2r(t)/w$, where $r(t)$ is the number of cyclic runs of ones in the scan order. Its only multiplier is $w/(2r(t))$ by the one-constraint KKT equation; this is its exact inverse-time coefficient by Theorem 1. If the two endpoints of $f$ occur adjacently in the cyclic scan order (including the last-to-first adjacency), then $r(t)=1$; otherwise $r(t)=2$. Thus the block contributes $1/(4m)$ in the first case and $1/(8m)$ in the second.

Let $a_G(\sigma)$ denote the number of graph edges that are consecutive pairs in the cyclic permutation $\sigma$ of the axes. Summing the exact coefficients over the disjoint blocks gives the formula
\[
 \boxed{\ \lim_{k\to\infty} k\sum_{s\notin S}\pi_k^\sigma(s)
       =\frac18+\frac{a_G(\sigma)}{8m}.\ }
 \tag{33}
\]
The same formula holds for the rescaled reverse relative entropy. This is an equality for each scan order, not an upper or lower surrogate on its convergence.

**Minimization.** The coefficient can reach $1/8$ if and only if some cyclic order has no adjacent pair belonging to $G$, or equivalently its complement graph has a Hamiltonian cycle. Starting from the standard undirected Hamiltonian-cycle decision problem on a graph $Q$, take $G=\overline Q$. The restriction $d\ge4,m\ge1$ loses no hardness: instances on fewer vertices are directly decidable, and if $m=0$ then $Q$ is complete and its answer is yes. Such finitely small or complete cases can be mapped to fixed yes/no instances of the restricted problem, e.g. a complement of a cycle and a complete forbidden graph on four vertices respectively. The polynomial construction therefore gives a many-one reduction at threshold $1/8$.

**Maximization.** The coefficient can reach $1/8+d/(8m)$ if and only if all $d$ adjacencies of the cyclic permutation belong to $G$, i.e. if $G$ itself has a Hamiltonian cycle. This gives a direct many-one reduction from undirected Hamiltonian cycle for $d\ge4,m\ge1$. The omitted edgeless and small graph cases are directly decidable and can again be mapped to fixed yes/no instances. The threshold is rational with polynomial bit length. If $m<d$ the graph cannot be Hamiltonian and the threshold simply exceeds the possible objective, correctly giving a no instance.

**NP membership on the subclass.** A cyclic permutation is a polynomial-size certificate. Counting its adjacencies belonging to $G$ and evaluating the exact rational expression (33) is polynomial time. Thus both decision versions are NP-complete on this explicit graph-indexed sparse tensor subclass under the stated thresholds (and NP-hard also for arbitrary rational thresholds).

In fact there is no fully polynomial-time approximation scheme returning an approximately optimal scan order on this subclass unless P=NP, for either minimum or maximum. The objective values lie in $[1/8,1/4]$ since $a_G\le m$, and distinct values differ by at least $1/(8m)$. Choosing approximation parameter, for example, $\epsilon=1/(4m)$ makes the standard multiplicative guarantee's allowed absolute error at most $\epsilon/4=1/(16m)$, below the spacing, and must therefore achieve the exact optimum. Its polynomial dependence on $1/\epsilon=4m$ would solve the NP-complete decision problem in polynomial time.

The construction concerns a fixed cyclic scan permutation and the asymptotic coefficient, not adaptive orders, nor the finite tolerance iteration count, nor the complexity of computing the optimum coupling itself. On this family the coupling is trivial but the asymptotic scan-order objective encodes a Hamiltonian cycle. Classical Hamiltonian-cycle/TSP hardness supplies the computational antecedent; the new reduction is the exact Sinkhorn coefficient representation (33).


## 8. Scope and prior work

Wang [W, Conclusion §4] explicitly leaves multi-marginal sharp Sinkhorn rates open. Carlier [C] proves linear convergence for the bounded-cost multimarginal setting, while [B] derives fixed-input inverse-linear convergence at a shrinking support. The two-marginal coefficient theorem [F] identifies the tight-edge entropy flow when the slow gradient in component coordinates is symmetric; its graph formulation also covers infeasible row/column margins. The present paper instead assumes feasibility but covers arbitrary number of marginals and a genuinely non-symmetric oblique compression. The rescaled equation (19) is a diminishing-step generalized Lotka–Volterra system, and its continuous-time counterpart has the classical logarithmic entropy Lyapunov function of Goh [Goh]. We use that mechanism in the discrete perturbed dynamics, with a possibly singular interaction matrix, then use the additional exact log identities from tensor scaling to select one multiplier vector. Thus the new result is the Sinkhorn application and exact coefficient selection, not the classical Lotka–Volterra Lyapunov function. The dissipation argument (21) simultaneously yields the direction, the entropy selection, and the full tensor's first-order coefficients. Earlier implicit-bias results on exponential losses [Sou, JT] and standard variational-inequality/entropy methods are antecedents; no novelty is claimed for those generic ingredients. We do not extend these conclusions to infeasible multi-marginal tensors, unbalanced penalties, or uniform complexity over varying inputs.

## References

[B] Blake Stone, *Sharp support-boundary rates for cyclic multi-marginal Sinkhorn scaling*, January 1, 2027 (preceding theorem, Sections 2–5). https://github.com/blakestone-x/math/blob/0da363b9897ade926dd5b58210261f406c0d0762/Numerical-Analysis/PanagiotasUcar-BaradatVentre-Wang-Sinkhorn-AllEntryDecayRates-WeightedDAGMargin-20270101/MultimarginalSharpBoundaryRate-DAGFreeObliqueGaussSeidel/paper.md

[F] Blake Stone, *Exact inverse-time coefficients and first-order error cancellation for arbitrary Sinkhorn matrix scaling*, January 1, 2027 (two-marginal companion). https://github.com/blakestone-x/math/blob/749f0f04776f7cbd099e915d91fdad256bf2b7a2/Numerical-Analysis/PanagiotasUcar-BaradatVentre-Wang-Sinkhorn-AllEntryDecayRates-WeightedDAGMargin-20270101/ExactFirstOrderCoefficients-TightMarginEntropyFlow/paper.md

[W] Guillaume Wang, *Sharp O(1/k) convergence rate for the Sinkhorn algorithm via a local analysis*, arXiv:2606.28973v1, §4. https://arxiv.org/html/2606.28973v1

[C] Guillaume Carlier, *On the Linear Convergence of the Multimarginal Sinkhorn Algorithm*, SIAM J. Optim. 32 (2022), DOI 10.1137/21M1410634. https://www.ceremade.dauphine.fr/~carlier/linear-sinkhorn.pdf

[Sou] Daniel Soudry, Elad Hoffer, Mor Shpigel Nacson, Suriya Gunasekar, Nathan Srebro, *The Implicit Bias of Gradient Descent on Separable Data*, JMLR 19 (2018), https://www.jmlr.org/papers/v19/18-188.html

[JT] Ziwei Ji, Matus Telgarsky, *Characterizing the implicit bias via a primal-dual analysis*, ALT 2021, PMLR 132, 772–804, https://proceedings.mlr.press/v132/ji21a.html


[Goh] B. S. Goh, *Global Stability in Many-Species Systems*, The American Naturalist 111 (1977), 135–143, DOI 10.1086/283144. https://www.journals.uchicago.edu/doi/abs/10.1086/283144
