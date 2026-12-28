# A planar counterexample to the logarithmic trace-norm lower bound

For every $h\ge 1$ there is a set $E_h$ of $2^h$ distinct points of the plane such that for the coordinate multiplication matrices $X_a$, every real or complex $1$-Lipschitz function $f$ on the set and every skew-adjoint $K$ satisfy
\[
 \|[M_f,K]\|_1 \le C h^{5/6} \max_{a=1,2}\|[X_a,K]\|_1.
\]
The estimate is uniform in any multiplicities attached to the leaves. Restricting to any subset by zero extension of $K$ gives examples for every cardinality. For real $f$ use a McShane extension, or work directly with the proof on the occupied leaves. This refutes a uniform logarithmic lower estimate. The power is sharp for this family by the collinear subset at the end. The smallest growth among all planar sets remains undetermined.

## A matrix variation estimate

Index a Hilbert space by leaves of a complete binary tree of height $h$, allowing an arbitrary finite-dimensional summand at each leaf. Write $E_i$ for pinching to the prefix blocks of length $i$. Thus $E_0$ is the identity and $E_h$ is pinching to the leaves. Apply pinching componentwise to any column of matrices. Such a map contracts the rectangular trace norm by averaging simultaneous diagonal sign changes on the domain and range. Set $D_i=E_{i-1}-E_i$ for $1\le i\le h$. Its support consists of pairs first differing at bit $i$.

Let $m=\lceil h^{1/6}\rceil$ and $u_i=(\cos(\pi i/m),\sin(\pi i/m))$. Suppose $B_i=B_i^*$ and $D_i B_i=B_i$. Form the column
\[
 C_{\rm all}=\sum_{i=1}^h u_i\otimes B_i.
\]
We prove
\[
 \sum_i\|B_i\|_1\le C h^{5/6}\|C_{\rm all}\|_1. \tag{1}
\]
Normalize the column norm to one. If it vanishes all increments vanish by applying $D_i$.

Divide the indices into consecutive windows $(a,b]$ of length at most $m$. For one window let $C=E_a C_{\rm all}$, $C_0=E_b C$, $R=|C|$, $\epsilon=\|C\|_1-\|C_0\|_1\ge0$. Extend the polar factor of $C_0$ blockwise over the prefix blocks of length $b$ to a column isometry $V=(V_1,V_2)^{\mathsf T}$ so that $C_0=V|C_0|$. This is possible since each range block has twice the dimension of the corresponding domain block. The polar isometry $U$ of $C$ can also be extended. Put $F=VR-C$. By Hilbert–Schmidt Cauchy–Schwarz,
\[
 \|F\|_1=\|V R-C\|_1
 \le \|(V-U)R^{1/2}\|_2\|R^{1/2}\|_2\le\sqrt{2\epsilon}.
\]
Indeed $\operatorname{Tr}V^* C=\operatorname{Tr}V^* C_0=\|C_0\|_1$ by block diagonality. For $a<i\le b$, with $H_i=D_i R$ selfadjoint,
\[
 V H_i-u_i\otimes B_i=D_i F.
\]
For the unit perpendicular $v_i=(-u_{i,2},u_{i,1})$ define
\[
 W_i=u_i\cdot V,\quad Z_i=v_i\cdot V,\quad
 L_i=W_i H_i-B_i=u_i\cdot D_i F,\quad
 M_i=Z_i H_i=v_i\cdot D_i F.
\]
Thus $W_i^*W_i+Z_i^*Z_i=I$ and $W_i H_i-H_i W_i^*=L_i-L_i^*$.

### Separating the directions by powers

For integer $j\ge0$ we have
\[
 \big\|\sum_{a<i\le b}(W_i^j)^*W_i^j\big\|
 \le C\big(1+m/\sqrt{j+1}\big)=:s_j . \tag{2}
\]
For $j=0$ this is immediate. For $j\ge1$ the column $V^{[j]}$ of all words of length $j$ in $V_1,V_2$ is an isometry by induction. The row contraction $((u_i^{\otimes j})^{\mathsf T}\otimes I)V^{[j]}$ equals $W_i^j$. Thus the left side is bounded by the norm of the Gram matrix of the $u_i^{\otimes j}$. Its absolute row sums are at most
\[
 1+2\sum_{r\ge1}\exp(-j\pi^2r^2/(2m^2))\le 1+C m/\sqrt j
\]
by the spacing of the directions modulo $\pi$, the inequality $\cos t\le e^{-t^2/2}$ for $0\le t\le\pi/2$, and comparison to the Gaussian integral.

For every matrix $T$, factoring its polar decomposition into two Hilbert–Schmidt factors gives
\[
 \sum_{a<i\le b}\|W_i^j T\|_1\le\sqrt{m s_j}\|T\|_1. \tag{3}
\]
Indeed write $T=PQ$ with $\|P\|_2\|Q\|_2=\|T\|_1$ and use $\sum_i\|W_i^j P\|_2^2\le s_j\|P\|_2^2$. Because $W_i$ belongs to the initial block algebra for every $i$, $W_i^j D_i T=D_i(W_i^j T)$. Applying (3) to each of the two fixed scalar components of $F$ and their adjoints gives
\[
 \sum_i e_{ij}\le C\sqrt{m s_j}\sqrt\epsilon,\quad
 e_{ij}:=\|W_i^j L_i\|_1+\|W_i^j L_i^*\|_1+\|W_i^j M_i^*\|_1. \tag{4}
\]
Here and below sums inside a window range over its indices. The coefficients of $u_i,v_i$ have absolute value at most one and $\|D_i\|_{1\to1}\le2$.

### Recovering the increments after compression

Fix $i$, omitting its subscript. Right multiplication by $[W^*,Z^*]$ preserves trace norm. Therefore
\[
 \|W^j H\|_1
 \le \|W^j H W^*\|_1+\|W^j H Z^*\|_1
 \le\|W^{j+1}H\|_1+e_{ij}.
\]
By summing up to $2k-1$ and then telescoping the commutator $WH-HW^*=L-L^*$,
\[
 \begin{split}
 \|H\|_1 &\le\|W^{2k}H\|_1+\sum_{j<2k} e_{ij}\\
 &\le\|W^k H(W^*)^k\|_1+2\sum_{j<2k}e_{ij}.
 \end{split}
\]
Indeed $W^{2k}H-W^k H(W^*)^k$ is the sum of $W^{2k-1-r}(WH-HW^*)(W^*)^r$ for $0\le r<k$. Also $\|B_i\|_1\le\|H_i\|_1+\|L_i\|_1$. Since $H_i=E_{i-1}R-E_i R$ is a difference of positive matrices, the triangle inequality and block diagonality give
\[
 \sum_i\|W_i^k H_i (W_i^*)^k\|_1
 \le 2\sum_i\operatorname{Tr} (W_i^k)^* W_i^k R
 \le 2 s_k .
\]
Take $k=m^2$. By (2)–(4) the window contributes at most
\[
 2s_k+C\sqrt{\epsilon}\sum_{0\le j<2k}\sqrt{m s_j}
 \le C(1+m^{5/2}\sqrt\epsilon).
\]
This uses $\sqrt{m s_j}\lesssim \sqrt m+m(j+1)^{-1/4}$. There are $q=\lceil h/m\rceil$ windows, and their $\epsilon$ sum to at most one by telescoping. This proves (1) since
\[
 q+m^{5/2}\sqrt q\lesssim h^{5/6}.
\]

## Realizing the column by coordinate commutators

Let $\rho=1/(100h)$, $r_i=\rho^{i-1}$ and take points
\[
 x_\omega=\sum_{i=1}^h r_i\omega_i u_i,\qquad \omega\in\{0,1\}^h.
\]
The first differing term dominates the tail, hence the points are distinct. Set $J_i$ to be multiplication by the bit $\omega_i$ and $B_i=r_i[J_i,D_i K]$. These matrices are selfadjoint, supported as required, and $\|B_i\|_1=r_i\|D_i K\|_1$ because on this support the signed multiplier is left multiplication by $2J_i-I$. Write $T=([X_1,K],[X_2,K])^{\mathsf T}$. Each coordinate contribution at level $i$ differs from $u_{i,a} B_i$ by the commutator of $D_iK$ with the tail coordinate, whose uniform norm is at most $r_i\rho/(1-\rho)$. Thus
\[
 \|T-C_{\rm all}\|_1\le \frac{4\rho}{1-\rho}\sum_i\|B_i\|_1
 \le \frac{8h\rho}{1-\rho}\|C_{\rm all}\|_1,
\]
where $\|B_i\|_1=\|D_i C_{\rm all}\|_1\le2\|C_{\rm all}\|_1$. So $\|C_{\rm all}\|_1\le2\|T\|_1$.

Finally, on each prefix of length $i-1$, subtract from $f$ its value at one leaf. The resulting diagonal function has norm at most $r_i/(1-\rho)$ there, and subtraction has no effect on the level-$i$ commutator. Therefore
\[
 \|[M_f,K]\|_1\le \frac2{1-\rho}\sum_i\|B_i\|_1.
\]
Use (1) and $\|T\|_1\le\sum_a\|[X_a,K]\|_1$ to finish. All arguments allow a zero-dimensional summand at an empty leaf, with empty prefixes ignored.

## Matching lower bound for these particular examples

The growth on the full sets constructed here is in fact of order $h^{5/6}$. This does not settle the smallest possible growth among all planar sets. Keep only bits at indices $jm$ for $1\le j\le d=\lfloor h/m\rfloor$, setting the other bits to zero. The resulting $N=2^d$ points are collinear, of first coordinates $t_\omega=\sum_{j=1}^d(-1)^j r_{jm}\omega_{jm}$. Put $f_\omega=\tfrac12\sum_{j=1}^d r_{jm}\omega_{jm}$ and $K_{\omega\tau}=1/(N(t_\omega-t_\tau))$ off the diagonal, zero on the diagonal. At the first differing active bit $j$ the secant slope differs from $\tfrac12(-1)^j$ by at most $\rho/(1-2\rho)<1/50$ by the geometric tail estimate. Thus $f$ is $1$-Lipschitz and admits a real $1$-Lipschitz extension to all the leaves. Extend $K$ by zero. The coordinate commutators on the selected points are $(\mathbf1\mathbf1^*-I)/N$ and zero, with maximum trace norm at most two.

On the selected leaves take a normalized Haar vector $g_v$ at each active node $v$ splitting at active bit $j$. Its entries on its two children are $\pm |v|^{-1/2}$ and vanish off the node. For the ideal output matrix with entries $(-1)^\ell/(2N)$ at first differing active bit $\ell$ and diagonal zero, the diagonal entry on $g_v$ is
\[
 \frac{|v|}{2N}\left(-\frac{(-1)^j}2+
 \sum_{s=1}^{d-j}\frac{(-1)^{j+s}}{2^{s+1}}\right).
\]
The alternating sum has the sign of $-(-1)^j$ or is zero, so the magnitude is at least $|v|/(4N)$. The entrywise error in the actual output changes this Rayleigh quotient by at most $|v|/(50N)$. The Haar vectors are orthonormal and the trace norm dominates the sum of the absolute values of the diagonal entries in this basis. Summing over nodes gives $\|[M_f,K]\|_1\ge d/5$, as $\sum_v |v|=dN$.

## Consequences and further variants

For $1\le p\le 1+1/h$ and multiplicity one, trace and Schatten $p$ norms differ by at most $(2^h)^{1-1/p}\le2$. The same two-sided order therefore holds for these near-endpoint exponents too. In particular no lower bound by a fixed positive constant times $\min\{p',\log n\}$ is uniform over $1<p<2$ and prescribed finite planar sets.

The upper bound also extends to arbitrary matrices by passing to the skew-adjoint dilation with off-diagonal blocks $K,-K^*$ and doubling the multiplicities. For each coordinate the resulting commutator has trace norm twice the old one, while the output dominates its original upper-right block.

For fixed dimension $d\ge3$, replace the $m$ planar directions by $m$ directions in a small spherical patch separated at angular scale $m^{-1/(d-1)}$, repeated every $m$ levels. Such directions result by normalizing $(1,y)$ for points $y$ of a regular grid in a fixed small cube of $\mathbb R^{d-1}$ of side independent of $m$ and grid size $\lceil m^{1/(d-1)}\rceil$ per axis. Take any $m$ grid points. Normalization is bi-Lipschitz on that patch. In (2), setting $r=d-1$, the bound becomes $s_j=C_d(1+m/(j+1)^{r/2})$. Indeed, for $j\ge1$ each absolute Gram row sum is dominated by $\sum_{z\in\mathbb Z^r}\exp(-c_d j |z|^2/m^{2/r})\lesssim_d(1+m^{1/r}/\sqrt j)^r$ by comparison to the product Gaussian integral. Use $d-1$ perpendicular components $Z$ and $M$ in place of one, changing constants only, and $\rho=1/(100dh)$. With $k=\lceil m^{2/r}\rceil$ the window bound is at most $C_d(1+\alpha_m\sqrt\epsilon)$ with
\[
 \alpha_m=\begin{cases}
 m^{1/2+2/r}&r<4,\\
 m\log(2m)&r=4,\\
 m&r>4.
 \end{cases}
\]
Indeed $\sum_{j<2k}\sqrt{m s_j}\lesssim_d k\sqrt m+m\sum_{j<2k}(j+1)^{-r/4}$. Balance $h/m$ and $\alpha_m\sqrt{h/m}$ to get powers $h^{3/4}$ for $d=3$, $h^{7/10}$ for $d=4$, $h^{2/3}(\log(2h))^{2/3}$ for $d=5$, and $h^{2/3}$ for $d\ge6$. For a lower bound on these examples, vary only bits at multiples of $m$, where the direction is constant, and put alternating signs in the scalar witness instead.
