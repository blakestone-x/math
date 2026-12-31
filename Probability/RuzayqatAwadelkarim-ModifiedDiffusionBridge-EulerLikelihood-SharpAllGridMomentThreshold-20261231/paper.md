# A sharp all-grid moment threshold for modified diffusion bridge Euler likelihoods

**Abstract.** The modified diffusion bridge is a common importance proposal for likelihood computations with discretely observed diffusions. Its finite-grid importance weights can have infinite variance despite uniformly elliptic smooth noise and apparently stable simulations. We study the quotient of Euler transition densities by the modified-bridge proposal density, not a continuous-time bridge Radon--Nikodym derivative. In every dimension, for covariance equal to a positive scalar function times a fixed positive-definite matrix, we prove an exact threshold for finiteness on all uniform grids: the $r$th moment, $r>1$, is finite on every finite grid if the contrast (maximum divided by minimum of the covariance multiplier) is at most $r/(r-1)$. If the multiplier is continuous and periodic and the contrast exceeds that value, the moment is infinite for every sufficiently fine grid, for every fixed time horizon and endpoints. In particular the sharp all-grid variance threshold is two. We also give an exact strict-sign finite-grid matrix criterion for general periodic uniformly elliptic covariances, and a sufficient all-grid bound for arbitrary matrices. The proof is a weighted discrete bridge-energy identity and a positive/negative variation argument. It further yields an explicit broad class of divergence rays and a linear-time exact arithmetic algorithm in the scalar case.

## 1. Source, model and statement

Ruzayqat and Awadelkarim, *Stochastic differential equations with coupled boundary conditions: solution paths, conditioned laws and their simulation*, [arXiv:2612.48303v1](https://arxiv.org/abs/2612.48303v1), §5.4, Proposition 5.6 and the paragraphs following it establish an obstruction to moments of the continuous-time endpoint-pulling proposal and discuss infinite variance of the modified diffusion bridge (MDB) on a time grid. In particular they give a one-dimensional periodic covariance sufficient contrast condition $(3+\sqrt{13})/2$ for grid variance failure, and §5.5 discusses quotients of Euler densities as importance weights and the difficulty of proving their finite variance. The continuous-time obstruction is antecedent; our theorem concerns only the explicit discrete Euler-density quotient below. The MDB itself is Durham--Gallant, *Numerical techniques for maximum likelihood estimation of continuous-time diffusion processes*, J. Bus. Econom. Stat. 20 (2002), 297--338, and is standard. The formulas are also derived in Whitaker, Golightly, Boys and Sherlock, *Improved bridge constructs for stochastic differential equations*, Statistics and Computing 27 (2017), 885--900, DOI [10.1007/s11222-016-9660-3](https://doi.org/10.1007/s11222-016-9660-3), §2.2. We do not claim a new proposal.

Let $d\ge1$, endpoints $x,y\in\mathbb R^d$, horizon $T>0$, and integer $n\ge1$ with uniform step $\delta=T/n$. A bounded measurable drift $b:\mathbb R^d\to\mathbb R^d$ and measurable symmetric positive-definite covariance $\Sigma(z)$ satisfy common bounds
$$0<\underline s I\preceq\Sigma(z)\preceq\overline s I<\infty.$$
The Euler transition density $p_\delta(v\mid z)$ is that of $N(z+\delta b(z),\delta\Sigma(z))$. Write $z_0=x$, $z_n=y$ and let the Euler bridge unnormalized target density on interior points be
$$P_n(z_1,\ldots,z_{n-1})=\prod_{j=0}^{n-1}p_\delta(z_{j+1}\mid z_j).$$
The MDB proposal density $Q_n$ is the product of Gaussian transitions for $0\le j\le n-2$ with mean
$$ z_j+\frac{y-z_j}{n-j}$$
and covariance
$$\delta\frac{n-j-1}{n-j}\Sigma(z_j).$$
Both conditional densities are everywhere strictly positive. With no interior points ($n=1$), set $Q_1=1$. The importance weight is $W_n=P_n/Q_n$ under the proposal. The target normalization is finite and positive: each transition integrates to one in its destination and the final density is bounded by $(2\pi\delta\underline s)^{-d/2}$. Normalizing the target makes no difference to moment finiteness.

**Theorem 1 (sharp all-grid threshold).** Suppose $\Sigma(z)=s(z)A$ for a fixed positive-definite matrix $A$ and $0<s_-\le s(z)\le s_+<\infty$. For $r>1$, if
$$\frac{s_+}{s_-}\le \frac{r}{r-1},\tag{1}$$
then $\mathbb E_{Q_n}[W_n^r]<\infty$ for every $n\ge1$, every $x,y,T$ and bounded $b$, including equality in (1).

Conversely, suppose $s$ is continuous and periodic under a full-rank lattice, with actual attained minimum $s_-$ and maximum $s_+$. If $s_+/s_->r/(r-1)$, there is $n_0$ depending only on $r$ and the contrast such that $\mathbb E_{Q_n}[W_n^r]=\infty$ for every $n\ge n_0$, every fixed $x,y,T$, and every bounded $b$. Thus, in this periodic class, (1) is necessary and sufficient for finiteness on all finite uniform grids. The statement is pointwise in each grid; it does not assert uniform bounds in $n$. No continuous-time moment finiteness follows from it.

**Theorem 2 (matrix sufficient condition and finite-grid strict test).** The sufficient part of Theorem 1 holds for arbitrary covariance if some fixed positive-definite $A$ satisfies
$$s_- A\preceq\Sigma(z)\preceq s_+ A,\qquad s_+/s_-\le r/(r-1).$$
For a continuous covariance periodic under a full-rank lattice, let $\mathcal C$ be the compact image of $C(z)=\Sigma(z)^{-1}$. Put $u_0=u_n=0$, $u_1,\ldots,u_{n-1}\in\mathbb R^d$, and $F_k=u_k u_k^\top/k$ for $1\le k\le n$, $F_0=0$. At a fixed starting endpoint $x$, set $C_n=C(x)$ and permit $C_1,\ldots,C_{n-1}\in\mathcal C$ independently. Define the quadratic form
$$
\mathcal E_C(u)=\sum_{k=1}^n\operatorname{Tr}C_k
 \left((u_k-u_{k-1})(u_k-u_{k-1})^\top+(r-1)(F_k-F_{k-1})\right).\tag{2}
$$
For $n\ge2$, let
$$
h_n(x)=\min_{\sum_{k=1}^{n-1}|u_k|^2=1}\ \min_{C_1,\ldots,C_{n-1}\in\mathcal C}\mathcal E_C(u).
$$
If $h_n(x)>0$, the moment is finite; if $h_n(x)<0$, the moment is infinite. This leaves the general singular boundary $h_n(x)=0$ open. For scalar covariance after a fixed linear transform, the test reduces to the smallest eigenvalues of finitely many $(n-1)\times(n-1)$ real symmetric matrices: each interior inverse covariance need only take its maximum or minimum. Moreover the sign test admits a linear-time arithmetic recurrence (Section 6), including its singular boundary. For zero drift and equal endpoints, if both scalar extrema occur on nonempty open sets, the case $h_n(x)=0$ also gives infinite moment, so the strict positive test is then exact on each grid.

## 2. Exact leading action for the Euler density quotient

The $r$th moment is
$$\int_{\mathbb R^{d(n-1)}}P_n(z)^r Q_n(z)^{1-r}\,dz.\tag{3}$$
Reverse the centered space coordinates: $v_k=z_{n-k}-y$, so $v_0=0$, $v_n=x-y$ and the $v_1,\ldots,v_{n-1}$ are integration variables. Write $C_k=C(y+v_k)$. The $k$th Euler exponent involves $v_{k-1}-v_k-\delta b(y+v_k)$ with covariance inverse $\delta^{-1}C_k$. For $k\ge2$, the MDB exponent involves $v_{k-1}-(k-1)v_k/k$ with covariance inverse $k C_k/((k-1)\delta)$. The Gaussian normalization factors in (3) have a positive lower and finite upper bound depending on $n,T,r$ and the ellipticity constants but not on the path. The drift contribution to the combined exponents is bounded in absolute value by $K(1+|v|)$ for a fixed constant $K$, where $|v|^2=\sum_{k=1}^{n-1}|v_k|^2$.

For any symmetric $C$, direct expansion gives the exact identity
$$
\frac{k}{k-1}\left|v_{k-1}-\frac{k-1}{k}v_k\right|_C^2
=|v_k-v_{k-1}|_C^2-\frac{|v_k|_C^2}{k}+\frac{|v_{k-1}|_C^2}{k-1},\tag{4}
$$
where $|a|_C^2=a^\top C a$. Combining $r$ times the Euler squared losses with $-(r-1)$ times the proposal losses, and using the final Euler step at $k=1$ (without a Gaussian proposal), gives precisely (2) with $u$ replaced by $v$, even at $k=1$ because $v_0=0$ and $F_1=v_1v_1^\top$. Here $v_n=x-y$ is fixed, whereas for the homogeneous quadratic form we use $u_n=0$ and $u_k=v_k$ at the interior coordinates. Replacing $v_n$ by zero introduces only terms of order $O(1+|v|)$, since $C_n=C(x)$ is fixed. Thus the integrand in (3) is bounded above and below by
$$c_\pm\exp\left[-\frac{\mathcal E_{C(v)}(u)}{2\delta}\ \pm K(1+|u|)\right],\tag{5}$$
with positive constants for each fixed grid. The lower bound has minus and the upper bound plus. No stochastic-continuous limit is used in this calculation.

## 3. Uniform contrast implies coercivity on every finite grid

A fixed linear change of coordinates reduces the matrix bounds in Theorem 2 to
$$a I\preceq C_k\preceq b I,\qquad b/a=s_+/s_-. $$
Indeed, transform space by $A^{-1/2}$, which transforms the drift to another bounded drift and all Gaussian densities by constant Jacobians. Let
$$D_k=(u_k-u_{k-1})(u_k-u_{k-1})^\top,\quad \Delta F_k=F_k-F_{k-1},\quad E=\sum_k\operatorname{Tr}D_k.$$
For $k=1$, $D_1=\Delta F_1$. For $k\ge2$, the identity
$$
D_k-\Delta F_k=\frac{k-1}{k}\left(u_k-\frac{k}{k-1}u_{k-1}\right)
\left(u_k-\frac{k}{k-1}u_{k-1}\right)^\top\succeq0\tag{6}
$$
follows by expansion.

For a symmetric matrix $B$, write $B=B_+-B_-$ for its positive and negative parts. By testing the inequality $D_k\succeq\Delta F_k$ against the spectral projection onto the positive eigenvalues of $\Delta F_k$,
$$\operatorname{Tr}(\Delta F_k)_+\le \operatorname{Tr} D_k.$$
The sum is strictly smaller than $E$ for every nonzero interior path: take the last nonzero $u_j$, so that $u_{j+1}=0$, $\Delta F_{j+1}=-u_j u_j^\top/j$ is negative semidefinite, and $\operatorname{Tr}D_{j+1}=|u_j|^2>0$. Since $F_0=F_n=0$, telescoping also gives
$$\sum_k\operatorname{Tr}(\Delta F_k)_-=\sum_k\operatorname{Tr}(\Delta F_k)_+<E.$$
For $B_k=D_k+(r-1)\Delta F_k$, testing against the negative spectral projection of $B_k$ gives
$$\operatorname{Tr}(B_k)_-\le(r-1)\operatorname{Tr}(\Delta F_k)_-.$$
Moreover $\sum\operatorname{Tr}B_k=E$. Splitting $C_k$ as $aI+(C_k-aI)$ and using $0\preceq C_k-aI\preceq (b-a)I$, we obtain
$$
\begin{aligned}
\mathcal E_C(u)&\ge a E-(b-a)\sum_k\operatorname{Tr}(B_k)_-\\
&>a E-(b-a)(r-1)E
\end{aligned}\tag{7}
$$
when $b>a$ and $u\ne0$. If $b=a$, the action is $aE$. Under $b/a\le r/(r-1)$, the right-hand lower bound is nonnegative, and the strict inequality ensures positivity even at the threshold. For each fixed $n$, compactness of the unit sphere in the interior variables and of the closed set of permitted matrix tuples upgrades this to $\mathcal E_C(u)\ge \kappa_n|u|^2$ for some $\kappa_n>0$. This is a coercive Gaussian bound in (5), proving finiteness of (3). The dependence on $n$ is intentional; no uniform coercivity as $n\to\infty$ is needed or claimed.

## 4. Periodic scalar covariance: negative rays beyond the contrast threshold

Assume first $A=I$ after transforming coordinates; the transformed full-rank period lattice remains full-rank. Set $a=1/s_+$, $b=1/s_-$, so $b/a>r/(r-1)$. Fix a unit vector $e\in\mathbb R^d$ and an integer $m\ge2$. For $n>m$ define a unit-amplitude path along one line by
$$
u_0=0,\quad u_k=e\ (1\le k\le m),\qquad
u_k=\frac{n-k}{n-m}e\ (m<k\le n).
$$
Its discrete energy is $E=1+1/(n-m)$. In the plateau indices $2\le k\le m$, $D_k=0$ and $\Delta F_k=(1/k-1/(k-1))ee^\top\preceq0$. Choose $C_k=bI$ on these indices, and $C_k=aI$ elsewhere except $C_n=C(x)=c_xI$ is fixed by the initial endpoint. The action (2) is exactly
$$
\begin{aligned}
\mathcal E_C(u)
={}&a\left(1+\frac1{n-m}\right)
 -(b-a)(r-1)\left(1-\frac1m\right)\\
 &+\frac{c_x-a}{(n-m)^2}\left(1-\frac{r-1}{n-1}\right).
\end{aligned}\tag{8}
$$
The correction is uniformly $O((n-m)^{-2})$ over all initial endpoints. Since $(b-a)(r-1)>a$, first choose $m$ large enough that $(b-a)(r-1)(1-1/m)>a$, and then choose $n_0>m$ so that (8) is strictly negative for every $n\ge n_0$, with a negative gap uniform in $c_x\in[a,b]$. The choice of $n_0$ depends only on $r$ and the contrast, because one can divide (8) by $a$.

We now prove that a negative homogeneous action with a tuple of coefficients in the compact periodic image yields true divergence, not just a formal direction. This also proves the negative direction of Theorem 2. Fix the chosen $u\ne0$ and matrices $C_k^*$ for $k<n$ with negative action, and choose phases $p_k$ such that $C(p_k)=C_k^*$. Periodicity under a full-rank lattice $\Lambda$ permits choosing, for every large $R$, points
$$z_{n-k}^{(R)}=p_k+\lambda_k^{(R)},\quad \lambda_k^{(R)}\in\Lambda,\quad
|z_{n-k}^{(R)}-y-Ru_k|\le C_0,\quad 1\le k<n,$$
where a bounded lattice fundamental domain gives a uniform $C_0$. The phases are independently chosen for each interior point. By continuity and periodicity there is a fixed $\eta>0$ for which each ball of radius $\eta$ about these points has its covariance inverse close enough to $C_k^*$ that the homogeneous action is at most $-\kappa R^2$ on their product, for some $\kappa>0$ and all sufficiently large $R$. To see this formally, divide the interior variables by $R$: they converge uniformly on the product to $u_k$, while coefficients remain in a prescribed compact neighborhood of $C_k^*$; continuity of the finite quadratic polynomial in (2) and its strict negative gap allow the claimed uniform bound. Because at least one $u_k\ne0$, choose an unbounded sequence of $R$ with the corresponding product balls pairwise disjoint (their centers in that coordinate move by order $R$). The lower bound in (5) on each product ball is $\exp(cR^2-O(R))$ times a positive constant, and the ball volumes are fixed positive numbers. Summing the integrals proves divergence. The bounded drift and fixed endpoint terms cannot alter this conclusion. This proves Theorem 1.

## 5. Exact strict finite-grid test and the plateau singular case

For the general continuous periodic matrix case, all interior inverse covariance values lie in the compact set $\mathcal C$. If $h_n(x)>0$, its definition gives coercivity independent of any actual path. The positive direction of Theorem 2 follows from (5). If $h_n(x)<0$, the compact minimum supplies the negative tuple and ray of Section 4. This proves both strict directions without needing to solve any stochastic boundary equation.

After transforming a scalar covariance to $\Sigma(z)=s(z)I$, the action separates over coordinate directions with the same scalar tridiagonal matrix. For any fixed path, the coefficients enter affinely, and minimization over $c_k\in[a,b]$ can be achieved by choosing each independently in $\{a,b\}$ (minimum and maximum are attained). Thus $h_n(x)$ is precisely the least eigenvalue among the $2^{n-1}$ symmetric tridiagonal matrices given by (2) with those choices and fixed $c_n=c_x$. This is a finite exact test in the strict cases. If $a,b,c_x,r$ are rational, their signs can be decided with rational positive-definiteness and semidefiniteness tests, without numerical eigenvalue approximations.

For the additional boundary statement assume $x=y$, $b(z)\equiv0$ (drift), and both extreme precision values $a,b$ are attained on open phase sets. There is no conflict in notation here: the letters $a,b$ in the precision interval refer to scalar extrema in this paragraph, not the drift function. If $h_n(x)=0$, select an extreme-value tuple attaining it and a unit null vector $u$. The associated real symmetric quadratic form is positive semidefinite because the minimum among all tuples equals zero. Hence its matrix annihilates $u$. In the construction of product balls from Section 4, choose the phases inside the open plateaus. A uniform sufficiently small radius ensures all covariance inverses are exactly the chosen extreme values throughout the balls. Their interior variables have the form $Ru+w$ with uniformly bounded $w$, so the homogeneous quadratic form equals $\mathcal E_C(w)$, independently of $R$, by the null vector property. With equal endpoints and zero drift there are no linear correction terms in (5), and the normalization factors are bounded below. Consequently each disjoint product ball has integral bounded below by the same positive constant. Infinitely many of them prove divergence at $h_n(x)=0$. For isolated extrema or nonzero drift and endpoints on the singular boundary, this special argument need not apply, and no classification is claimed.

## 6. A linear-time exact scalar grid sign algorithm

The scalar extreme-point test does not require enumerating its $2^{n-1}$ matrices. For $n\ge2$, fix precision bounds $a=1/s_+$ and $b=1/s_-$ after transforming to the scalar covariance shape, and initial precision $c_x\in[a,b]$. Put $s_1=ra$. For $k=2,\ldots,n-1$, compute, for both $c=a,b$,
$$
d_c=s_{k-1}+c\left(1-\frac{r-1}{k-1}\right).
$$
If some $d_c\le0$, return negative. Otherwise set
$$
s_k=\min_{c\in\{a,b\}}
\left[c\left(1+\frac{r-1}{k}\right)-\frac{c^2}{d_c}\right].\tag{9}
$$
At the final step return the sign of
$$
s_{n-1}+c_x\left(1-\frac{r-1}{n-1}\right).\tag{10}
$$
This is the sign of $h_n(x)$, with the understanding that after the spatial linear transformation the numerical value of $h_n(x)$ can change by a norm factor, but its sign cannot. The recurrence takes $O(n)$ arithmetic operations and comparisons over the reals; for rational parameters all operations can be exact rational arithmetic. This arithmetic count does not assert bounded rational bit-length.

Here is a direct proof. It suffices to take one-dimensional scalar coordinates, since the full scalar-shape form is a sum of copies of the same real form with common choices of precisions. Consider a prefix of length $k$ with endpoint $u_k$ fixed and $u_0=0$, where all $c_j$, $1\le j\le k$, can be chosen independently in $\{a,b\}$. At $k=1$ the minimum is $ra\,u_1^2$. Suppose the preceding prefix minimum is $s_{k-1}u_{k-1}^2$, attained for every fixed $u_{k-1}$, and all previously eliminated denominators have been strictly positive. Adding the $k$th term of (2) gives the optimization
$$
\min_{c\in\{a,b\},\,v\in\mathbb R}
\left\{\left[s_{k-1}+c\left(1-\frac{r-1}{k-1}\right)\right]v^2
-2cv\,u_k+c\left(1+\frac{r-1}{k}\right)u_k^2\right\},
$$
where $v=u_{k-1}$. When both denominators are positive, minimizing the quadratic in $v$ gives exactly (9). The minimum is attained (including when $u_k=0$) by one of the two choices and the earlier minimizing prefix from the induction hypothesis. Thus the induction continues.

If a denominator is negative, take $u_k=0$ and $v\ne0$, realize the previous minimum, and set all later $u_j=0$: the complete form is negative. If a denominator is zero at an interior index $k\le n-1$, take $u_k=1$, realize the previous prefix minimum, and let $v$ tend to positive infinity; the term $-2cv$ makes the form arbitrarily negative while the remaining terms (with subsequent coordinates zero) are fixed. Thus the negative return is correct, even though the prefix optimization itself might be unbounded.

If all interior denominators have been positive, add the final term at $u_n=0$ with fixed $c_n=c_x$. The complete minimum at fixed $u_{n-1}$ is (10) times $u_{n-1}^2$. A negative coefficient gives a negative ray; zero gives a nonzero null ray and no negative ray. If the coefficient is positive, every full form is strictly positive on every nonzero path: a nonzero $u_{n-1}$ is covered by that coefficient, while if $u_{n-1}=0$ any earlier nonzero coordinate has strictly positive cost by the strictly positive denominators when performing the completed squares for that tuple. To justify the latter statement uniformly over tuples, each actual prefix coefficient before an elimination is at least the minimizing prefix coefficient $s_{k-1}$; hence every corresponding actual denominator is at least $d_c>0$. The first prefix also has strictly positive coefficient $rc_1$. This proves the exact sign statement, including the singular case. Since the matrix set is finite, strict positivity on each nonzero vector agrees with a strict positive smallest eigenvalue.

In the singular case the finiteness of the integral itself still depends on the hypotheses in Section 5. The recurrence decides the sign of the homogeneous action; it does not claim to resolve all singular-weight integrability questions.

## 7. Implications and limitations

For the ordinary variance take $r=2$. A smooth uniformly elliptic periodic scalar covariance with contrast exactly two has finite variance on each uniform grid, while any contrast greater than two yields infinite variance on every sufficiently fine uniform grid. For instance a one-dimensional coefficient $\sigma(z)=1+\theta\sin z$ with $0<\theta<1$ has covariance contrast $((1+\theta)/(1-\theta))^2$, so the exact all-grid variance threshold is
$$\theta\le \frac{\sqrt2-1}{\sqrt2+1}=3-2\sqrt2.$$
Above this threshold, regardless of the fixed endpoints and horizon, increasing the number of Euler steps eventually forces infinite variance for the specified importance-weight quotient. The threshold is independent of the magnitude of bounded drift. It does not say that a particular finite-grid simulation detects the rare divergence rays, that the weights converge to a continuous Radon--Nikodym derivative, or that the continuous-time moment threshold coincides with (1). The true transition density in each Euler factor is not substituted. Alternative proposals, including the bounded left-point kernel weights and defensive mixtures of Ruzayqat--Awadelkarim, are unaffected. The broad matrix condition is sufficient but is not asserted necessary for arbitrary covariance shapes.

The exact source obstacle and classical MDB definition are credited above. The new claim is the sharp all-grid/every-sufficiently-fine-grid contrast criterion for the explicit Euler likelihood quotient, with equality included and a strict fixed-grid test, not the first example of infinite variance for diffusion-bridge methods.
