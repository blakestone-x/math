# Eventual Pólya frequency of assembly rows, with nested cycles as an application

For a nonnegative series $Q(z)=\sum_{j\ge1}q_j z^j$, put
$$
a_{n,k}^{(\delta)}=(k!)^{-\delta}[z^n]Q(z)^k,\qquad \delta\in\{0,1\}.
$$
For $n>0$ extend by zero outside $1\le k\le n$. The ordered model is $\delta=0$, the unordered model $\delta=1$. A row $a_k$ is $PF_R$ when **all** minors of orders at most $R$ of $(a_{i-j})_{i,j\in\mathbb Z}$ are nonnegative.

**Theorem.** Assume $q_1,q_2>0$ and $q_j\sim Cj^{\alpha-1}$ with $C,\alpha>0$. For each **fixed** positive integer $R$, all sufficiently large rows of the unordered model are $PF_R$. The same conclusion holds for the ordered model when $\alpha$ is a positive integer. In these cases the contiguous minors of every order $r\le R$ with diagonal index $1\le k\le n$ are strictly positive. No simultaneous threshold independent of $R$, real-rootedness, or strict positivity of arbitrary minors is asserted. Rescaling $q_j$ by $b^j$ with $b>0$ has no effect on the result.

For Marko Riedel's [A392471](https://oeis.org/A392471),
$$
Q(z)=\prod_{m\ge1}(1+z^m/m)-1,\qquad T(n,k)=n!a_{n,k}^{(1)}.
$$
The component sequence [A007838](https://oeis.org/A007838) divided by $j!$ gives $q_j\to e^{-\gamma}$ (see the [elementary proof in batch 1025](../nested-cycle-square-root-1025/proof.md)). Thus **both $T(n,k)$ and $k!T(n,k)$** have this eventual property. Already at order two, for every sufficiently large $n$ and $2\le k<n$,
$$
kT(n,k)^2>(k+1)T(n,k-1)T(n,k+1).
$$
The input weights are not even log-concave: $q_2^2=1/4<5/6=q_1q_3$. See [the companion](asymptotics.md) for the location of the mode and explicit cumulants.

## 1. The interior includes both moving edges

Fix $r$. Write $D_r(k)=\det(a_{n,k+i-j}^{(\delta)})_{0\le i,j<r}$, $p=r(r-1)/2$. Let $k$ and $n-k$ both tend to infinity, at arbitrary rates. Choose $x\in(0,1)$ so the random variable
$$
\Pr(J=j)=q_j x^j/Q(x)
$$
has mean $\mu=n/k$. This is unique: $x\,d\mu/dx=V=\operatorname{Var}J>0$ and the endpoint means are $1,\infty$. Put
$$
\phi(\theta)=\mathbb E e^{i\theta J},\qquad
L=\sqrt{kV},\qquad h^2=\mu^2/(kV)+\delta/k.
$$
We will prove
$$
D_r(k)\sim (a_{n,k}^{(\delta)})^r h^{2p} c_r,\qquad
c_r=\frac1{r!}\mathbb E\prod_{a<b}(G_b-G_a)^2>0,                       \tag{1}
$$
for independent standard normal $G_a$. In particular, there is no need to subtract almost equal saddle-point equivalents.

Here are the necessary analytic bounds. They are stated along subsequences on which $x$ has a limit in $[0,1]$; this suffices since every sequence admits such a subsequence.

* If $x\to0$, $\mu-1\sim V\sim(q_2/q_1)x$, so $L^2\sim n-k\to\infty$. The third centered absolute moment is $O(x)$ by summation of the power series. On compact subintervals of $(0,1)$ all these moments are bounded and $V$ stays positive. In both cases
$|\phi(\theta)|\le\exp(-c V\theta^2)$ for $|\theta|\le\pi$, by keeping the atoms $1,2$ in $1-|\phi|^2=\mathbb E(1-\cos((J-J')\theta))$ with an independent copy $J'$.
* If $x=e^{-t}\to1$, Riemann sums give
$\sum j^m q_j e^{-tj}\sim C\Gamma(\alpha+m)t^{-\alpha-m}$ for each fixed integer $m\ge0$. Indeed one can first discard a fixed initial segment, use the two-sided relative bounds on $q_j$, then truncate away from zero and infinity, with tails bounded by power sums and exponential decay. Thus $\mu\sim\alpha/t$, $V\sim\alpha/t^2$, and the third absolute centered moment is $O(t^{-3})$. For $|\theta|\le\eta t$ with sufficiently small constant $\eta>0$, the same Gaussian bound follows by Taylor expansion of $|\phi|^2$ with third-moment remainder. For $\eta t\le |\theta|\le\pi$ we have $|\phi|\le\rho<1$ uniformly. Indeed every integer in $[1/t,2/t]$ has mass at least $c t$, so a fixed positive fraction of the distribution is uniform on that block of $N\sim1/t$ integers. Its modulus is $|\sin(N\theta/2)/(N\sin(\theta/2))|$, bounded away from one by the sinc limit on compact ranges of $|\theta|/t$ bounded away from zero, and by $\pi/(N|\theta|)$ for large ratios.
* A mere $\rho^k$ bound is **not** enough when $t$ can be arbitrarily small. Choose an integer $m$ with $2m\alpha>1$. Then
$$
\int_{-\pi}^{\pi}|\phi|^{2m}\,d\theta=O(t).
$$
Indeed $[z^j]Q^m=O(j^{m\alpha-1})$ by induction, splitting the convolution at $j/2$ and bounding power sums; now use Parseval and $Q(e^{-t})\asymp t^{-\alpha}$. In particular the outer integral of $|\phi|^{k-r+1}$ on the scale $L\,d\theta$ is $O(\sqrt k\,\rho^{k-r+1-2m})$.

In all cases $h\to0$, $h^{-1}=O(\sqrt{k})$, $L\to\infty$, and
$$
\phi(y/L)^k e^{-iny/L}\to e^{-y^2/2}
$$
for fixed real $y$, by the displayed third-moment estimates ($k\mathbb E|J-\mu|^3/L^3\to0$).

## 2. A determinant integral

Use the Cauchy integral for $Q^k$ on $|z|=x$. For $\delta=1$ also use $1/k!=[w^k]\exp(w)$ on $|w|=k$. In the second integral put
$$
B(\psi)=\exp(k(e^{i\psi}-1-i\psi)),\qquad |B(\psi)|\le e^{-2k\psi^2/\pi^2}
\quad(|\psi|\le\pi).
$$
Write $W=\phi(\theta)e^{-i\delta\psi}$; omit the $\psi$ variable and its factors entirely for $\delta=0$. Up to the common positive factor $A=Q(x)^k x^{-n}(e^k/k^k)^\delta$, and the geometric factor $(Q(x)/k^\delta)^{i-j}$ which cancels in the determinant, the $(i,j)$ entry is the integral of $W^{i-j}$ against the complex weight
$$
d\nu=\phi(\theta)^k e^{-in\theta}\frac{d\theta}{2\pi}
\left(B(\psi)\frac{d\psi}{2\pi}\right)^\delta
$$
on the angle intervals $[-\pi,\pi]$. Expanding two determinants and permuting integration variables (Andréief's identity) gives
$$
\frac{D_r(k)}{A^r}
=\frac1{r!}\int\prod_{a<b}\frac{-(W_b-W_a)^2}{W_aW_b}\prod_a d\nu_a. \tag{2}
$$
For $k\ge r$ all apparent divisions by zero are removed by the powers in the weights.

Scale $y=L\theta$, $v=\sqrt k\psi$. On bounded boxes
$$
W=1+i h (b y-d v)+O(h^2(y^2+v^2)),\quad b=\mu/(Lh),\quad d=\delta/(\sqrt k h),\quad b^2+d^2=1.
$$
Indeed $\mathbb E J^2=O(\mu^2)$ throughout by the endpoint estimates. Take a further subsequence so $b,d$ converge. After division by $h^{2p}$ the product in (2) tends to the squared Vandermonde of the projected coordinates $b y-d v$ with limiting coefficients. The scaled weights converge to Gaussian weights. This passes under the integral: $|W-1|\le\mu|\theta|+\delta|\psi|$, so the scaled numerator is polynomially bounded in the scaled coordinates. The denominators leave $|\phi|^{k-r+1}$ per variable, with integrable Gaussian bounds on the local ranges. In the case $x\to1$ and any $|\theta_a|>\eta t$, instead bound the whole scaled numerator by $4^p h^{-2p}=O(k^p)$ and use the outer Parseval estimate for that variable, with uniformly bounded other scaled integrals. This gives a vanishing contribution even for very slow growth of $k$.

Taking $r=1$ gives $a_{n,k}^{(\delta)}\sim A/(\sqrt{2\pi}L(\sqrt{2\pi k})^\delta)$. Dividing the general limit by this scalar limit to the $r$th power proves (1), since every unit projection of a standard Gaussian vector is standard Gaussian.

## 3. The two fixed edges

If $n-k=\ell\ge0$ is fixed, writing $b=q_2/q_1$, for fixed $s$ we have
$$
a_{n,k+s}^{(\delta)}\sim
\frac{q_1^{k+s}}{(k!)^\delta} k^{-\delta s}
\frac{(k b)^{\ell-s}}{(\ell-s)!}\qquad(s\le\ell),
$$
and zero otherwise. This follows by taking the linear term of $Q(z)/(q_1 z)$ in $\ell-s$ distinct factors; all other choices are of smaller polynomial degree. Removing common and geometric factors gives the limiting determinant of $(1/(\ell-i+j)!)$, with negative factorial reciprocals zero. It is positive: multiply column $j$ by $(\ell+j)!$ to obtain the monic falling-factorial Vandermonde evaluated at $\ell+j$.

If $k\ge1$ is fixed, for each fixed $m\ge1$,
$$
[z^n]Q^m\sim \frac{(C\Gamma(\alpha))^m}{\Gamma(m\alpha)}n^{m\alpha-1}.
$$
This follows by induction from the beta integral, with both tails bounded by the same power sums as above. The limiting determinant after removal of positive common and geometric factors is that of $(f_{k-1+i-j})$, with $f_l=0$ for $l<0$ and
$$
f_l=\frac{1}{\Gamma(\alpha(l+1))((l+1)!)^\delta}\quad(l\ge0).
$$

Here is a direct positivity proof. The series $F(z)=\sum_{l\ge0}(f_l/f_0)z^l$ is a coefficientwise limit of polynomials with constant one and all roots negative. Start with $(1+z/N)^N\to e^z$ and apply positive dilations and operators $1+c z\,d/dz$, $c>0$. Each operator preserves this root property: at simple negative roots its values alternate in sign and there is one new root between the largest root and zero, with multiplicities handled by limits. For $\delta=1$ the multiplier needed on $1/l!$ is
$$
\frac{\Gamma(\alpha)}{(l+1)\Gamma(\alpha+\alpha l)}
=\lim_{M\to\infty}M^{-\alpha l}\prod_{j=1}^{M-1}\left(1+\frac{\alpha l}{\alpha+j}\right)
$$
by the gamma ratio limit (the missing $j=0$ cancels $l+1$). For $\delta=0$, $\alpha=d$ a positive integer, the multiplier is
$$
\frac{l!\,\Gamma(d)}{\Gamma(d(l+1))}
=d^{-dl}\prod_{j=1}^{d-1}\frac{1}{(1+j/d)_l},
$$
where $(c)_l$ is the rising factorial. Each reciprocal rising factorial is the limit $M^{-l}\prod_{j=0}^{M-1}(1+l/(c+j))$. These limits may be taken with $M=N$.

For clarity, the limiting determinants are **strictly** positive. Factor the approximants as $\prod_j(1+\lambda_{N,j}z)$ with decreasing nonnegative parameters padded by zeros. Their sums converge to $S=f_1/f_0$. Pass to a diagonal subsequence with each parameter converging to $\lambda_j$. Then
$$
F(z)=e^{\beta z}\prod_j(1+\lambda_j z),\qquad \beta=S-\sum_j\lambda_j\ge0.
$$
Indeed in the logarithm the linear term tends to $S$ and the power sums of every order $m\ge2$ converge by the uniform bound $\lambda_{N,j}\le O(1)/j$. The series is not a polynomial, so either $\beta>0$ or there are infinitely many positive factors. The Toeplitz matrices of the linear factors are nonnegative bidiagonal with nonnegative minors; products preserve nonnegative minors by Cauchy–Binet, and exponential factors are limits of such products. For a contiguous minor at offset $k-1$ choose $k-1$ positive factors, shifting all indices by one at each and using diagonal minors elsewhere. This gives a strictly positive summand. Alternatively if $\beta>0$ use the positive factorial Vandermonde minor of $e^{\beta z}$ for the whole shift. All products can be taken on a finite interval containing the row and column indices, since the matrices are lower triangular. This proves strict positivity at the left edge.

## 4. From the edges to every minor

An infinite sequence of failing contiguous minors with $n\to\infty$ and diagonal indices in $[1,n]$ would admit a subsequence with fixed order $r\le R$ and either a fixed edge distance or both edge distances diverging. All three possibilities have been excluded. This is the uniform threshold in the statement, not a collection of unrelated fixed-$k$ limits.

For any fixed sufficiently large $n$, restrict the Toeplitz matrix to a finite square interval. Replace each entry at offset $m\notin[1,n]$ by $\epsilon^{\operatorname{dist}(m,[1,n])^2}$. Contiguous minors of orders $\le R$ with diagonal offset in the support stay positive by continuity. Outside the support the diagonal product is the unique term of smallest exponent: every permutation has the same average offset, and the convex squared-distance function lies strictly above its tangent there at every other offset. Thus these minors too are positive for small enough $\epsilon$. By [Fallat, Johnson and Sokal, Lemma 2.4](https://arxiv.org/abs/1612.02210) positivity of all contiguous minors up to order $R$ implies positivity of every minor up to that order (truncate $R$ to the matrix size). Letting $\epsilon\downarrow0$ gives the claimed **nonnegativity**. This argument does not use their corrected Hankel assertion.

## Provenance and scope

Riedel's [January 2026 note](https://combinatorialsums.risc.jku.at/papers/ncp-comp2.pdf), pp. 1–3, asks about the **mean**, not this Toeplitz property. The latter is a theorem extension, not a newly identified OEIS conjecture. Panagiotou and Ramzews, [*Cluster Statistics in Expansive Combinatorial Structures*](https://arxiv.org/abs/2208.00925), already treat limiting cluster statistics in expansive sets. Determinantal integration and Gaussian Vandermonde asymptotics are classical techniques. No priority or machine-formalization claim is made.

## 5. Why the fixed-order quantifier is essential

For nested cycles, **neither model is $PF_\infty$ for any $n\ge3$**. Indeed $q_1=1$, $q_2=1/2$, $q_3=5/6$, so the last three ordered coefficients before the common $n!$ factor, in descending order, are
$$
1,\qquad (n-1)/2,\qquad (n-2)(3n+11)/24.
$$
Thus the ordered ratio $a_{n,n-1}^2/(a_{n,n}a_{n,n-2})$ is
$6(n-1)^2/((n-2)(3n+11))$, and the unordered ratio multiplies this by $n/(n-1)$. Both are strictly below $2(n-1)/(n-2)$. If the row polynomial divided by $z$ had only real roots, those roots would all be negative. For a degree $d=n-1$ polynomial with such roots, the top ratio is at least $2d/(d-1)$: the sum of squares of root magnitudes is at least the square of their sum divided by $d$. This is a contradiction. The finite [Aissen–Schoenberg–Whitney characterization](https://doi.org/10.1073/pnas.37.5.303) of Pólya frequency sequences now rules out $PF_\infty$.

**Replay.** Run `python3 verify.py` offline, optionally passing the downloaded [Alois P. Heinz b-file](https://oeis.org/A392471/b392471.txt) as first argument. The script checks all 11,476 entries through row 150 against a canonicalized digest, enumerates permutations and groups their cycles literally through eight nodes, and checks contiguous minors up to order six. The last observed nonpositive order-six minors through row 150 occur at rows 50 and 53 in the unordered and ordered models respectively. These finite observations do **not** certify the eventual thresholds.
