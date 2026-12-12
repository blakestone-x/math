# The pointwise coefficient asymptotic of OEIS A045761

For $H_0=0$ and $D_1=x$, set $H_k=H_{k-1}+D_k$ and $D_{k+1}=H_kD_k$. These are paired stages of the alternating polynomial recursion in [OEIS A045761](https://oeis.org/A045761). Write $H=\sum_{j\ge1}D_j=\sum_{n\ge1}a_n x^n$, and let $\lambda$ be the positive critical parameter [A268107](https://oeis.org/A268107).

**Theorem.** With the conventional OEIS indexing,
$$
\lambda^n a_n=Cn^{-3/2}+O(n^{-2}),\qquad
C=\sqrt{\frac{\lambda}{2\pi}\left(1+\sum_{j\ge1}D_j(\lambda)D'_j(\lambda)\right)}.
$$
The series for $C$ converges. The accompanying directed-integer certificate gives $0.39952466709<\lambda<0.39952466711$ and $0.34042335<C<0.34043470$.

## 1. The critical orbit and a finite identity

The coefficients of every $D_j,H_j$ are nonnegative, and the valuation of $D_j$ is $j$, so the formal limit is well defined. For real positive $x$, $H_j(x)$ increases. If $H_k>1$, all subsequent increments grow at least geometrically. If some $s<1$ satisfies
$H_k+D_{k+1}/(1-s)<s$, induction gives a geometric majorant for the tail. Both conditions are open. The latter holds at $x=1/10$ with $k=1,s=1/2$; the former holds at $x=1$ by $k=2$. The set where all $H_k\le1$ is therefore a closed interval with right endpoint $0<\lambda<1$. At $\lambda$, $H_k$ tends to 1: otherwise $D_j\to0$ and a strict trapping condition would persist past $\lambda$. Positivity gives $H(x)<1$ for $0\le x<\lambda$ (the coefficient of $x$ is positive). For $x>\lambda$ the orbit escapes. This identifies the radius with $\lambda$ by the monotone exchange of the coefficient sum and positive evaluation, and is also the usual boundary definition of the Somos iteration threshold.

The finite identity
$$
(1-H_k)^2-2D_{k+1}=1-2x-\sum_{j=1}^k D_j^2
$$
holds at $k=0$, and its left-hand side changes by $-D_k^2$ between $k-1$ and $k$, using $D_{k+1}=H_kD_k$. Thus $(1-H)^2=1-2x-Q(x)$, where $Q=\sum_{j\ge1}D_j^2$. If $t_k=1-H_k(\lambda)$, positivity and $D_{j+1}(\lambda)\le D_j(\lambda)$ give
$$
0\le t_k^2-2D_{k+1}(\lambda)=\sum_{j>k}D_j(\lambda)^2
 \le D_{k+1}(\lambda)t_k .
$$
In particular $t_k^2/(2+t_k)\le D_{k+1}(\lambda)\le t_k^2/2$.
Since $t_k-t_{k+1}=D_{k+1}(\lambda)$ and $0<t_k\le1$, we have
$1/t_{k+1}-1/t_k\ge1/3$, and this increment tends to $1/2$. Hence $t_k\sim2/k$ and $D_k(\lambda)\sim2/k^2$.

## 2. Derivative bounds at the critical point

On the positive interval $0<x\le\lambda$, put $S_k=1+\sum_{j\le k}D_jD'_j$.
The finite identity gives
$$
(1-H_k)H'_k+D'_{k+1}=S_k.
$$
All terms on the left are nonnegative; hence $D'_k\le S_{k-1}$ and
$S_k\le(1+D_k)S_{k-1}\le\exp(H_k)\le e$. In particular
$D'_j(\lambda)\le e$ and $Q'(\lambda)=2\sum_jD_j(\lambda)D'_j(\lambda)<\infty$.
Positivity and these sums give uniform absolute convergence of $H,Q,Q'$ on the closed radius-$\lambda$ disk, with termwise differentiation inside.

We also need individual second derivative bounds on that disk. Evaluate at $\lambda$, let
$T_k=\sum_{j\le k}((D'_j)^2+D_jD''_j)$, and differentiate the last finite identity once more to obtain $0\le D''_{k+1}\le T_k+(H'_k)^2$. The crude bound $H'_k\le ek$ and $D_j=O(j^{-2})$ show
$$
T_k\le K k+\sum_{j\le k}D_jT_{j-1}
$$
for a constant $K$. Iterating, $T_k\le Kk\prod_{j\le k}(1+D_j)\le e Kk$, since for fixed final $k$ one may use the same bound $Kk$ at all earlier indices. Consequently $D''_j(\lambda)=O(j^2)$. One more derivative of the finite identity gives, at $\lambda$,
$$
0\le D'''_{k+1}
 \le \sum_{j\le k}\bigl(3D'_j D''_j+D_j D'''_j\bigr)
       +3H'_k H''_k .
$$
Write $V_k=\sum_{j\le k}(3D'_j D''_j+D_jD'''_j)$. The preceding bounds give $H'_k=O(k)$ and $H''_k=O(k^3)$. Since $D_j=O(j^{-2})$, it follows that $V_k\le K_1 k^3+\sum_{j\le k}D_j V_{j-1}$. The same product bound yields $V_k=O(k^3)$ and $D'''_j=O(j^4)$. Coefficient positivity extends the individual bounds to the corresponding moduli on the full closed disk, for $D_j,D'_j,D''_j,D'''_j$.

## 3. Uniform control at the complex boundary

Normalize $F(z)=H(\lambda z)$ and $R(z)=2\lambda z+Q(\lambda z)$. Then $R(1)=1$, $\mu=R'(1)=\lambda(2+Q'(\lambda))>0$, and $F=1-\sqrt{1-R}$ with the root positive at zero. Nonnegative coefficients and the positive linear and quadratic terms imply $|R(z)|<1$ on $|z|\le1,\ z\ne1$. Integrate $R'$ along the segment joining $z$ to 1. Its continuity on the closed disk gives uniformly
$1-R(z)=\mu(1-z)+o(|1-z|)$.

We now strengthen this to a quantitative bound that includes tangential approaches. For $z$ near 1 in the closed disk, $z\ne1$, put $\epsilon=\sqrt{|1-z|}$, $x=\lambda z$.
Here $1-z$ has nonnegative real part. The chosen square root of $\mu(1-z)$ has real part at least $\sqrt{\mu/2}\epsilon$; the uniform expansion transfers this to the chosen square root of $1-R(z)$ with a smaller positive constant. Since the squared modulus of the root is $O(\epsilon^2)$, it follows that $|H(x)|\le1-c\epsilon$. Also $|H(x)-H_j(x)|\le t_j=O(1/j)$.

Choose $J=\lceil A/\epsilon\rceil$ with $A$ a sufficiently large fixed constant. For $j\ge J$, $|H_j(x)|\le s=1-b\epsilon$ with fixed $b>0$, and the recurrence gives
$$
v_j:=|D_j(x)|\le C_0J^{-2}s^{j-J},\qquad
\frac{\sum_{j\ge J}v_j}{1-s}\le \frac{C_0}{b^2 A^2}<\frac12 .
$$
To bound the differentiated recursions, set $u_j=|D'_j(x)|$, $w_j=|D''_j(x)|$, $U_j=\sum_{i\le j}u_i$, and $W_j=\sum_{i\le j}w_i$.
For $j\ge J$,
$$
u_{j+1}\le s u_j+v_jU_j,\qquad
w_{j+1}\le s w_j+2u_jU_j+v_jW_j .
$$
For any $L\ge J$, summing the first inequality from $J$ up to $L-1$ yields
$$
U_L\le U_{J-1}+\frac{u_J+(\sum_{j\ge J}v_j)U_L}{1-s}.
$$
Since $U_{J-1}=O(J)$, $u_J\le e$, and the coefficient of $U_L$ on the right is less than $1/2$, $U_L=O(\epsilon^{-1})$ uniformly in $L$. Similarly,
$$
W_L\le W_{J-1}+\frac{w_J+2U_L^2+(\sum_{j\ge J}v_j)W_L}{1-s}.
$$
The initial bounds $W_{J-1}=O(J^3)$, $w_J=O(J^2)$ give $W_L=O(\epsilon^{-3})$, again uniformly. Therefore
$$
\sum_j u_j^2=O(\epsilon^{-1}),\qquad
\sum_j v_jw_j=O(J)+O(J^{-2}\epsilon^{-3})=O(\epsilon^{-1}).
$$
The last estimate splits at $J$: before $J$, $v_j=O(j^{-2})$ and $w_j=O(j^2)$; in the tail, $v_j=O(J^{-2})$ and we use the bound on $W_L$. Thus $R''(z)=O(\epsilon^{-1})$ near 1 inside the disk.

For the third derivative, let $y_j=|D'''_j(x)|$ and $Y_j=\sum_{i\le j}y_i$. The product recurrence gives
$$
y_{j+1}\le s y_j+3w_j U_j+3u_jW_j+v_jY_j
$$
for $j\ge J$. Sum from $J$ to $L-1$ as before. The two cross sums together are $O(U_LW_L)=O(\epsilon^{-4})$, and the $Y_L$ term is absorbed with the same coefficient less than $1/2$. The initial bounds $Y_{J-1}=O(J^5)$ and $y_J=O(J^4)$ then yield $Y_L=O(\epsilon^{-5})$. In the third derivative of $Q$, the sum of the $D'_jD''_j$ terms is $O(W_L)$ by $u_j\le e$. The $D_jD'''_j$ terms contribute $O(J^3)$ before $J$ and $O(J^{-2}\epsilon^{-5})$ in the tail. This gives $R'''(z)=O(\epsilon^{-3})$. Integrating the $R''$ bound along the segment to 1 also gives
$$
R'(z)=\mu+O(|1-z|^{1/2}),\qquad
1-R(z)=\mu(1-z)+O(|1-z|^{3/2}).
$$

For completeness $H(\lambda z)$ and $Q(\lambda z)$ extend holomorphically across each unit-circle point other than 1. At each such point $|H(\lambda z)|<1$, using $a_1=a_2=1$, nonnegative coefficients and $H(\lambda)=1$. Choose $s$ strictly between that modulus and 1. At a sufficiently large $k$, $|H_k(\lambda z)|+|D_{k+1}(\lambda z)|/(1-s)<s$. The inequality persists in a neighborhood. The geometric induction now uses absolute values and gives locally uniform convergence there of both $H$ and $Q$.

## 4. Pointwise extraction

In the disk,
$$
F'''=\frac{R'''}{2\sqrt{1-R}}
     +\frac{3R'R''}{4(1-R)^{3/2}}
     +\frac{3(R')^3}{8(1-R)^{5/2}}
     =\frac{3\sqrt{\mu}}{8(1-z)^{5/2}}+O(|1-z|^{-2})
$$
near 1, uniformly with the analytic branches above. Away from that point the difference is bounded up to the circle by holomorphic continuation. For $r=\exp(-1/n)$, the angular integral of $|1-r e^{i\theta}|^{-2}$ is $2\pi/(1-r^2)=O(n)$. Cauchy's formula on this circle, with $r^{-(n-3)}=O(1)$, bounds the $n-3$ coefficient error for $F'''$ by $O(n)$. The binomial coefficients give
$[z^{n-3}](1-z)^{-5/2}=4n^{3/2}/(3\sqrt{\pi})\,(1+O(1/n))$.
Divide by $n(n-1)(n-2)$ to get the stated pointwise theorem and its error, since $C=\sqrt{\mu}/(2\sqrt\pi)$.

## Scope and verification

[Kotěšovec's 2016 OEIS entry](https://oeis.org/A045761) reported the coefficient law and numerical constants. The radius identity was already established; the [merged Lean proof #59516](https://github.com/lefttosolve2/open-math-agents/commit/a601b089286e64da0ae86d7bf50c0180ce5dc9f9) and [its statement](https://github.com/lefttosolve2/open-math-agents/blob/65c9682e8d8591dbfc1d1c270af4b5c521048f32/reductions/oeis-a045761.R1.lean) concern the subcritical/supercritical threshold, not this coefficient extraction. [McLachlan and Ryland, §4](https://arxiv.org/pdf/math-ph/0210030), used this iteration under $x=t^2$ and gave numerical observations on its square-root behavior. [Baril, Kirgizov and Petrossian, Theorem 1](https://jl.baril.u-bourgogne.fr/decreasing.pdf), give the related strict-height Dyck path model, with semilength $n-1$ for $a_n$. This is a classical proof, not Lean. It neither claims a world first nor resolves the separate [A402125](https://oeis.org/A402125) deck-density conjecture.

Run `python3 verify.py`. Directed integer rounding certifies upper trapping/lower escape, brackets the first 50,000 terms of the constant, and bounds the remaining positive tail using $D'_j(\lambda)\le e<3$. The verifier also independently evaluates the polynomial recurrence and the finite identity through coefficient 96 at 96 depths. It does not certify all of Kotěšovec's displayed digits.
