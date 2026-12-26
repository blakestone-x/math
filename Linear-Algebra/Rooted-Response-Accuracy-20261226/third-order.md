# Two fixed loads through the third accuracy threshold

**Proposed proof, 26 December 2026.** Supplement to [How accurate must local measurements be?](paper.pdf). It removes the row condition at order three. An independent internal review tested the argument. The algebra in (1) is partly formalized, and the limits remain outside Lean. [Evidence and scope](verification.md).

We use a sequence indexed by $n\to\infty$, suppressing this index. All vectors and matrices are real. A tilde (or prime) denotes the second model, and $\Delta$ is first minus second. The nonnegative scalar loads are $t_0<t_1$, fixed. Write $F_t(S)=g_S^\top(H_{SS}+tI)^{-1}g_S$. Spectra are in a fixed $[a,b]\subset(0,\infty)$ and $\|g\|_2=\|g'\|_2=1$.

## Statement

Suppose $3\le k\le n$, $q=k/n\to0$, and for every $|S|\le k$ the absolute discrepancies at the two fixed loads are at most $\epsilon=o(q^3)$, or the discrepancies are at most $\epsilon\max(F_t(S),F'_t(S))$ with $\epsilon=o(q^2)$. Then

$$
 g^\top H^j g-g'^\top H'^j g'\longrightarrow0\qquad(0\le j\le2).
$$

Consequently the diameter for continuous $\phi$ is at most $2E_2(\phi)+o(1)$ by the spectral theorem, where $E_2$ is the best uniform quadratic error on $[a,b]$. Equality holds in the limit when also $k=3$ eventually or $\epsilon/q^{4-\alpha}\to\infty$, with $\alpha=0$ absolutely and $\alpha=1$ relatively. The clustered lower construction in Section 7 of the main paper works for arbitrary loads. More generally the proof needs only cut convergence of the order 1, 2, 3 mixed differences at each load, as defined below. The $r=2$ version follows already from the active pair calculation and truncating its input and output to the active coordinates in Section 2.

## 1. Cut estimates and multipliers

For each order $h$ define a symmetric tensor $M_h$ on ordered distinct indices by

$$
 M_h(i_1,\dots,i_h)=\sum_{T\subseteq\{i_1,\dots,i_h\}}(-1)^{h-|T|} F_t(T),
$$

zero on repeated indices. A tensor is cut-null if its sums against all products of independent real one-index masks of sup norm $\le1$ are $o(1)$ uniformly. Cut-bounded means $O(1)$. The same definitions with complex-valued masks cost a constant factor at fixed order. Coordinate restrictions are free, as is summation in any index against an arbitrary bounded mask. Adding another index with a growing range requires an estimate of its own.

Here is a direct reduction to cut estimates. The squarefree mask expectation of $F_t(S)$ when coordinates are independently included with probabilities $p z_i$, $0\le z_i,p\le1$, has coefficient of $p^h$ equal to $1/h!$ times the contraction of $M_h$ against $z^{\otimes h}$. Let $C=I-H/b$, $\rho=1-a/b<1$ and $y=b/(b+t)$. The resolvent expansion uses local moments $G_j(S)=g_S^\top C_{SS}^j g_S$ with coefficient $y^{j+1}/b$. The mask expectation of $G_j$ has degree at most $j+1$ and sup norm at most $\rho^j$ on $[0,1]$. Repeated Markov bounds its $h$th coefficient by $\rho^j(2(j+1)^2)^h/h!$. Thus each fixed order $M_h$ is cut-bounded by polarization, uniformly over models. Explicitly take signed sums of diagonal contractions at $h^{-1}\sum_{r\in R}z^{(r)}$ over $R\subseteq[h]$ to retain all $h!$ mixed permutations, then use positive and negative parts.

First selecting a uniformly random $k$-subset and then thinning by probabilities $p z_i$ multiplies coefficient $h$ by $\lambda_h=(k)_h/(n)_h$ (falling factorials), at most $q^h$. The expected discrepancy is bounded by $\epsilon$ or $2q\epsilon/a$. Through any fixed $r\le k$ the tail beyond order $r$ is uniformly $O(q^{r+1})$. Indeed truncate $j$ at $J=\lceil c\log(1/q)\rceil$ with $c$ large enough so both the actual geometric tail and the fixed first $r$ coefficient tails are $O(q^{r+1})$, by the preceding bounds. For $j\le J$, $2q(j+1)^2\le1$ eventually, hence the coefficient tail is $O_r(q^{r+1}(j+1)^{2r+2}\rho^j)$, summable. Interpolate at $r+1$ distinct fixed $p$ values on $[0,1]$. Since $\lambda_h\ge c_r q^h$ for $h\le r$, polarization shows $\Delta M_h$ cut-null for $h\le r$ if $\epsilon=o(q^{r-\alpha})$ under discrepancy convention $\alpha\in\{0,1\}$. This also works when $k=r$.

Perturbations of $H$ in operator norm and $g$ in Euclidean norm by $o(1)$ preserve these cut conclusions. In the preceding independent-mask calculation each fixed moment changes uniformly by $o(1)$ by telescoping, so each fixed coefficient changes by $o(1)$ by Markov. The summable coefficient bound for the tail still applies, enlarging the spectral interval if necessary.

Use the projective sup norm $\pi$ on arrays, the infimum sum of products of sup norms in decompositions into sums of products of single-coordinate functions. Pointwise multiplication by any uniformly $\pi$-bounded array on available labels preserves cut-nullity and cut-boundedness. Norms are submultiplicative under pointwise multiplication. A two-index matrix with row (or column) Euclidean norms bounded by $K$ has $\pi\le C K$, by [the real Grothendieck inequality, Pisier, Theorem 1.1](https://arxiv.org/abs/1101.4195) applied to inner products of these row vectors with the coordinate vectors and finite-dimensional duality. Real and imaginary parts handle complex matrices. This applies to every operator-bounded matrix, restrictions, and equality masks. Products of such arrays may have overlapping indices.

We repeatedly use smooth functions of finitely many real one-index variables uniformly bounded and matrices (on any pair of labels) with row or column Euclidean norms bounded. If the tuple values lie in a fixed compact set on which the function is smooth on a neighborhood, the entrywise function is uniformly $\pi$-bounded. Use a smooth compactly supported extension and Fourier inversion. For a matrix $U$ as above the multiplier $\exp(i s U_{ij})-1$ has column or row norm $\le |s|K$, so the Fourier integrand has at most polynomial growth in $\pi$. In particular division by a smooth denominator bounded away from zero is permitted. Smooth functions of two log labels only through their difference, with a Schwartz profile on the line, are also allowed by Fourier inversion with one-index complex phases. All uses of $\pi$ below are uniform on the indicated restricted domains.

## 2. Aligning the active coordinates

Switch signs so both source vectors are nonnegative. Singleton cut convergence is $\ell^1$ convergence of their differences in $F$. The two-load map $p/(d+t_\ell)$ recovers $p=g_i^2$ stably and $d=H_{ii}$ stably weighted by $p$. Precisely,

$$
 |p-p'|+(p+p')|d-d'|
 \le C\sum_{\ell=0}^1 |p/(d+t_\ell)-p'/(d'+t_\ell)|.
$$

Clear denominators and subtract to bound $|p-p'|$, then substitute back. Thus we may take both sources to have entries $g_i=\sqrt{p_i}$ with $p_i$ the average of the two original squares, by the perturbation fact. Discard coordinates of zero $p_i$ or with diagonal discrepancy above a threshold tending sufficiently slowly to zero. They have total $p$-mass $o(1)$. Make the diagonals exactly equal on the other coordinates by an $o(1)$ perturbation. Keep an enlarged common positive spectral interval and denote its endpoints by $a,b$ from here on. The discarded coordinates remain available as *hidden* coordinates later.

Write $h_{ij}=H_{ij}$ off the diagonal, with zero diagonal. On the retained coordinates, set $A_i=d_i+t$, $D=A_iA_j-h_{ij}^2$, $f_i=F_t(i)$, $f_{ij}=F_t(ij)$, and $m_{ij}=f_{ij}-f_i-f_j$ for $i\ne j$. Pair tensors below are zero on the diagonal. Direct expansion gives

$$
 D\Delta m_{ij}= f'_{ij}\Delta(h_{ij}^2)-2g_i g_j\Delta h_{ij}.
$$

The left side is cut-null at both loads. Subtracting yields cut-nullity of $(f'_{ij}(t_0)-f'_{ij}(t_1))\Delta(h_{ij}^2)$. The coefficient is between positive constants times $p_i+p_j$, by spectral calculus. For cut-null $X_{ij}$, $\sum_j(\sum_i X_{ij}^2)^{1/2}=o(1)$ by taking random signs on the first input, optimizing the second, then applying Khintchine. This mixed norm controls any entrywise domination. Applying this observation first to the subtracted equations then back to one equation gives

$$
 \sum_j g_j\left(\sum_i p_i|\Delta h_{ij}|^2\right)^{1/2}=o(1).
$$

Thus, discarding a further $o(1)$ in $p$-mass we may arrange

$$
 \max_j\frac{\sum_i p_i|\Delta h_{ij}|^2}{p_j}=o(1) \tag{A}
$$

on the retained indices, both sums and maxima restricted to them. In particular $\sum_{ij} p_i|\Delta(h_{ij}^2)|=o(1)$ there by Cauchy–Schwarz and the operator bounds. Substitution into the pair equation gives cut-nullity of $g_i g_j\Delta h_{ij}$ on these indices. This proves first-moment convergence, since the omitted source vector has norm $o(1)$. In the case $r=2$ one may stop here.

## 3. Separating regular and hidden coordinates

Set $P_{ij}=h_{ij}^2+(h'_{ij})^2$ and
$$
 \mu=Pp+P^2p+|Hg|^2+|H'g|^2,
$$
where the last two squares are entrywise. This nonnegative vector has uniformly bounded total mass. We enlarge the discarded set to a set $X$ such that $p(X)=o(1)$ and on its complement $R$ the high-density $\mu$ tails vanish in the sense
$$
 \lim_{K\to\infty}\limsup_n \sum_{i\in R:\mu_i>Kp_i}\mu_i=0. \tag{B}
$$
For a subsequential proof first pass to a subsequence on which $\sum_{i:\mu_i>Kp_i}\mu_i$ converges for every positive integer $K$, with limiting values decreasing to $L$. Take integers $K_n\to\infty$ sufficiently slowly that the sum at $K_n$ tends to $L$. Add all $i$ with $\mu_i>K_n p_i$ to $X$. Their $p$ mass is $O(1/K_n)$ and (B) follows by subtraction. The proof applies on a further subsequence of every subsequence, which suffices for convergence.

The difference between the squared output norms restricted to $R$ tends to zero. Indeed $\sum_{i\in R}g_i |((H-H')g)_i|=o(1)$ by pair cut convergence and omission of $X$ as input. At $\mu_i\le Kp_i$ the sum of the two absolute output values is at most $2\sqrt K g_i$. Use (B) for the rest.

It remains to compare the squared output norms on $X$. Set the source on $X$ to zero, an $o(1)$ perturbation. For fixed $K$ use only inputs in
$$
 I=\{i\in R:\mu_i\le Kp_i\}.
$$
The omitted inputs have norm $O(1/\sqrt K)+o(1)$, which affects the squared output norms by at most $O(1/\sqrt K)+o(1)$ with constants independent of $K$. All following arguments use only panels from $I\cup X$ and constants may depend on fixed $K$. No gain approximation with error $O(1/\sqrt K)$ is used in those arguments.

Write $z_{ix}=H_{ix}$ for $i\in I,x\in X$, and similarly $z'$. Define
$$
 \nu_x=\sum_{i\in I}p_i(z_{ix}^2+z_{ix}'{}^2).
$$
Ignore indices with $\nu_x=0$. We have
$$
 \sum_i p_i(h_{ij}^2+h'_{ij}{}^2)\le Kp_j,\qquad
 \sum_x\nu_x(z_{jx}^2+z_{jx}'{}^2)\le Kp_j,\qquad \sum_x\nu_x=O(1). \tag{C}
$$
Indeed these follow from $Pp,P^2p$. Consequently the arrays $U_{ij}=h_{ij}g_i/g_j$ and $U'$ have bounded column norms, as do $g_i z_{ix}/\sqrt{\nu_x}$ and its primed version. The arrays $\sqrt{\nu_x}z_{ix}/g_i$ and its primed version have bounded row norms. By (A), $\pi(U-U')=o(1)$. Also $\pi(h-h')=o(1)$. To see this, on the part $g_i\ge g_j$ the difference $h-h'$ is dominated in absolute value by $U-U'$ and has uniformly small column norms. On $g_i<g_j$ use the transposed row bound. Apply the projective comparison separately to the two pieces. In particular $h_{ij}^2=U_{ij}U_{ji}$ gives $\pi(\Delta D)=o(1)$ for the pair determinant. No claim that an arbitrary triangular mask is a bounded multiplier is needed.

For either load define $B_x=d_x+t$, $v_{ix}=z_{ix}/\sqrt{B_x}$, using the corresponding primed values for the other model. For fixed $x$ abbreviate $v_{ix}$ to $v_i$. The pair increment is
$$
 \delta_{ix}=f_{ix}-f_i=\frac{p_i v_i^2}{A_i(A_i-v_i^2)}.
$$
By cut convergence of the increment and multiplication by $(A_i-v_i^2)(A_i-v_i'{}^2)$,
$$
 p_i\Delta(v_{ix}^2)\text{ is cut-null}. \tag{D}
$$
Summing over $i$ at both loads and using the scalar singleton estimate gives
$$
 \sum_x\nu_x|d_x-d_x'|=o(1),\qquad
 p_i\Delta(z_{ix}^2)\text{ is cut-null}. \tag{E}
$$
The second statement follows by scaling (D) and absorbing the term from $d_x-d'_x$ in absolute sum.


## 4. Triple algebra and the normalized operator estimate

Fix distinct $i,j\in I$, $x\in X$, and abbreviate $h=h_{ij}$, $F=f_{ijx}$,
$$
 n_{ijx}=F-f_{ij}-\delta_i-\delta_j,\qquad
 R_{ijx}=F-f_{ix}-f_j=m+n+\delta_j.
$$
Here $n$ as a tensor is unrelated to sample size. Its difference is cut-null. Eliminating $x$ leaves a two-by-two matrix with diagonals $A_i-v_i^2,A_j-v_j^2$ and off-diagonal $h-v_i v_j$. Its determinant is
$$
 D_*=D-A_jv_i^2-A_i v_j^2+2h v_i v_j\ge a^2,
$$
since the Schur complement has eigenvalues at least $a$. The inverse formula gives
$$
 F D_*=f_{ij}D-p_i v_j^2-p_j v_i^2+2g_i g_j v_i v_j .
$$
Consequently
$$
 2(g_i g_j-hF)v_i v_j =
 D n-h^2(\delta_i+\delta_j)
 -A_j R_{ijx}v_i^2-A_i R_{jix}v_j^2. \tag{1}
$$
Equivalently, moving all terms containing $n$ to one side,
$$
 D_* n = 2[g_i g_j-h(f_{ij}+\delta_i+\delta_j)]v_i v_j
     +h^2(\delta_i+\delta_j)+ A_j(m+\delta_j)v_i^2+A_i(m+\delta_i)v_j^2. \tag{2}
$$
Every use of a smooth multiplier below is justified by Section 1 with variables $h,z_i,z_j,U_{ij},U_{ji}$ and diagonals, or by the displayed bounds (C). In particular, both $h f_{ij}/(g_i g_j)$ and $hF/(g_i g_j)$ are bounded in $\pi$. For the latter use the exact expression
$$
 \frac{hF}{g_i g_j}=
 \frac{(A_j-v_j^2)U_{ij}+(A_i-v_i^2)U_{ji}-2h(h-v_i v_j)}{D_*}.
$$

**Uniform normalized operator bound.** For any $|c_x|\le1$ the matrix with off-diagonal entries $\sum_x c_x n_{ijx}/(g_i g_j)$ and zero diagonal has operator norm $O_K(1)$, also in the primed system. This remains true after multiplying the tensor by any uniformly $\pi$-bounded multiplier: expand in products of masks, retaining arbitrary $c$ and multiplying the matrix on both sides by diagonal contractions.

To prove it use (2), omitting smooth multipliers such as $1/D_*$. The first term reduces to $v_i v_j$ and its sum is $V\operatorname{diag}(c)V^\top$ for the operator-bounded matrix $V=(v_{ix})$. Zeroing diagonals costs a factor at most two. The remaining terms fall into two classes.

* $h^2g_i/g_j$ has bounded operator norm. For test vectors $u,w$ use Cauchy–Schwarz on $|u_i h_{ij}|$ and $|w_j U_{ij}|$ summed over $i,j$, applying (C). Its transpose obeys the same bound. Thus $T_{ij}=m_{ij}/(g_i g_j)$ has bounded operator norm, since $Dm=(p_i/A_i+p_j/A_j)h^2-2g_i g_j h$ and $1/D$ is a bounded Schur multiplier. The terms $h^2\delta_i/(g_i g_j)$ and $T_{ij}v_i^2$ now sum to bounded matrices since $\sup_i\sum_x v_{ix}^2=O(1)$.
* The remaining terms reduce to $g_i v_i^2 v_j^2/g_j$ and the transpose. The nonnegative sum $Y_{ij}=\sum_x g_i v_{ix}^2 v_{jx}^2/g_j$ satisfies $Yg_I\le C g_I$ and $Y^\top g_I\le C_Kg_I$ by the row and column bounds on $V$ and (C). Weighted Schur testing gives bounded operator norm, hence so does any entrywise dominated matrix.

**Approximation on light inputs.** For $\lambda>0$ let $L_x=\{i\in I:p_i\le\lambda\nu_x\}$. On $L_x$, $|v_i|,|v'_i|\le C_K\sqrt\lambda$ by (C). For each fixed $x$ the following approximation holds in operator norm on $L_x\times L_x$ with diagonals deleted.
$$
 \frac{n_{ijx}(t)}{g_i g_j}=
 \beta_{ij}(t)v_i v_j+E_{ijx}(t),\qquad
 \beta_{ij}(t)=\frac{2(1-h f_{ij}/(g_i g_j))}{D},
 \quad\|E_{\cdot\cdot x}(t)\|_{\rm op}\le C_K\lambda. \tag{3}
$$
Indeed the change of the coefficient of $v_i v_j$ between (2) divided by $D_*g_i g_j$ and (3) is pointwise $O_K(\lambda)$, hence its error has Hilbert–Schmidt norm $O_K(\lambda)$ by $\sum_i v_i^2=O(1)$. The terms in the first bullet containing an extra $v_i^2$ have operator norm $O_K(\lambda)$ by the same bounded multipliers, now at fixed $x$. For the second bullet use
$$
 \|g_i v_i^2\|_{\ell^2(L_x)}\le C_K\lambda\sqrt{\nu_x},
 \qquad \|v_i^2/g_i\|_{\ell^2(L_x)}\le C_K/\sqrt{\nu_x}.
$$
For the first inequality use $p_i\le\lambda\nu_x$ and $\sum_{L_x}v_i^4\le C_K\lambda$. For the second use $\nu_x v_i^2/p_i\le C_K$ and $\sum_i v_i^2=O(1)$. This proves (3).

At the two loads $|\beta_{ij}(t_0)|+|\beta_{ij}(t_1)|$ is uniformly bounded below. In fact, if $c=g_i g_j>0$ and $f_\ell$ is either pair or triple gain at load $t_\ell$, the ratio $f_1/f_0$ is at most a constant $\rho_0<1$ by spectral calculus and the common upper bound on eigenvalues. Thus
$$
 \max_\ell|1-h f_\ell/c|\ \ge\ (1-\rho_0)/2
$$
by subtracting $(f_1/f_0)(1-h f_0/c)$ from $1-h f_1/c$. The factors $D$ are bounded. Hence the functions
$\beta_{ij}(t_\ell)/(\beta_{ij}(t_0)^2+\beta_{ij}(t_1)^2)$
are bounded smooth multipliers. Also $\sup|\beta-\beta'|=o(1)$ by (A), using the common $A_i$.

## 5. Recovering hidden-weighted squares

The crucial assertion is
$$
          \nu_x\Delta(v_{jx}^2)\text{ is cut-null}. \tag{F}
$$
The distinction between weighting by $p_j$ and weighting by $\nu_x$ matters when the source is very uneven.

**Adaptive tests.** If arrays $s_{ix},w_{jx}$ satisfy $\sum_x|s_{ix}|^2\le C p_i$, $\sum_x|w_{jx}|^2\le C p_j$ and $|c_x|\le1$, then for either load and every bounded $\pi$ multiplier $P_{ijx}$,
$$
 \sum_{i\ne j,x} c_x s_{ix}w_{jx}P_{ijx}\frac{\Delta n_{ijx}}{g_i g_j}=o(1). \tag{4}
$$
Take two independent Rademacher families $\xi_x,\eta_x$ and use masks
$$
 a_i=\sum_x s_{ix}\xi_x/g_i,\qquad
 b_j=\sum_x w_{jx}\eta_x/g_j,\qquad c_x\xi_x\eta_x.
$$
Taking expectation selects the sum in (4). Clipping $a,b$ at a fixed level $M$ gives $o(1)$ by cut-nullity for fixed $M$. The clipping error is $O_K(1/M)$ uniformly, using Section 4's normalized operator bound and Cauchy–Schwarz. Indeed $\mathbb E\sum p_i a_i^2\le C$ and $\mathbb E\sum p_i a_i^2 1_{|a_i|>M}\le C'/M^2$ by the fourth-moment bound for Rademacher sums. The same holds for $b$. Let $M\to\infty$. This proves (4), uniformly over the displayed bounds.

For each $x$, write $z_L$ and $z'_L$ for the restrictions of the two columns to $L_x$, padded with zeros. Take
$$
 s_{ix}=\sqrt{\nu_x}(z_L)_i,\qquad w_{jx}=\sqrt{\nu_x}(z_L)_j
$$
or use $z'_L$ in both, satisfying the bounds by (C). Multiply (4) separately at the two loads by
$$
 P_{ijx}(t_\ell)=B_x(t_\ell)\beta_{ij}(t_\ell)\big/(\beta_{ij}(t_0)^2+\beta_{ij}(t_1)^2)
$$
and add. By (3), the errors cost $O_K(\lambda)$ after summing. Multiplication by $P$ is uniformly Schur bounded for each $x$, and $\sum_x\nu_x\|z_L\|_2^2=O(1)$ for either model. The leading unprimed term is exactly $z_i z_j$ off the diagonal. In the primed term the mismatch of $\beta$ and $B_x$ costs $o(1)$ by uniform closeness of $\beta,\beta'$ and (E), using the Hilbert–Schmidt bound on an entrywise perturbation of $z'_L z'_L{}^\top$. Reinstating diagonals costs $O_K(\lambda)$ since their operator norms are that small. Thus for $W_x=z_L z_L^\top-z'_L z'_L{}^\top$,
$$
 \left|\sum_x\nu_x z_L^\top W_x z_L\right|
 +\left|\sum_x\nu_x z'_L{}^\top W_x z'_L\right|
 \le O_K(\lambda)+o(1).
$$
Subtract the quadratic forms to obtain $\sum_x\nu_x\operatorname{tr}(W_x^2)\le O_K(\lambda)+o(1)$. Since the rank is at most two, the sum of absolute diagonal entries is at most the trace norm and hence $\le\sqrt 2\|W_x\|_F$. Cauchy–Schwarz gives
$$
 \sum_x\nu_x\sum_{j\in L_x}|\Delta(z_{jx}^2)|
 \le O_K(\sqrt\lambda)+o(1).
$$

For the other coordinates use a smooth cutoff $\chi$ of $p_j/\nu_x$ equal to zero below $\lambda/2$, one above $\lambda$, valued in $[0,1]$. For fixed $\lambda$ the multiplier $(\nu_x/p_j)\chi(p_j/\nu_x)$ is bounded in $\pi$, since it is a Schwartz function of $\log p_j-\log\nu_x$. Apply it to (E). The part with $1-\chi$ is controlled by the light estimate. Let $n\to\infty$ then $\lambda\downarrow0$ to obtain cut-nullity of $\nu_x\Delta(z_{jx}^2)$. The first part of (E) and the column bounds imply (F).


## 6. Closing the mixed response equation

All following estimates concern cut on $i,j\in I,\ x\in X$, at either fixed load. Terms are zero for $i=j$. One may insert the inequality mask as a bounded multiplier without further mention.

First,
$$
             R_{ijx}\Delta(v_i^2)\text{ is cut-null}. \tag{5}
$$
Indeed set $a_i=A_i-v_i^2$, $a_j=A_j-v_j^2$, $c=h-v_i v_j$. Then
$$
 R_{ijx}=\frac{(g_j-g_i c/a_i)^2}{a_j-c^2/a_i}-\frac{p_j}{A_j}.
$$
The scalar denominators are bounded below by the spectral assumptions. Expanding shows this is a sum of bounded smooth multipliers times these kernels.
$$
 p_j v_j^2,\quad p_i h^2,\quad p_j h^2,\quad
 p_i v_i^2 v_j^2,\quad p_j v_i^2 v_j^2,\quad
 g_i g_j h,\quad g_i g_j v_i v_j .
$$
For $c^2$ use the two terms $h^2$ and $v_i^2v_j^2$ and also the cross term $h v_i v_j$. The latter, after multiplication by $p_i$ or $p_j$, is $g_i g_j v_i v_j$ times $U_{ij}$ or $U_{ji}$, hence already covered. It suffices to check each kernel before multiplying by smooth factors.

Sum over $j$ against any bounded mask. The first term is $\nu_x$ times a bounded function of $x$, so (F) applies. The second and third are $p_i$ times bounded functions of $i$ by (C), so (D) applies. The fourth gives $p_i v_i^2$ times a bounded function of $x$, and the fifth gives $\nu_x v_i^2$ times such a function, using (D) or (F) with multiplier $v_i^2$.

In the sixth term summing over $j$ gives $g_i w_i$ where $\sum w_i^2\le C$ by the operator bound on $h$. When $|w_i|\le M g_i$, use (D) with bounded multiplier $w_i/g_i$. The absolute tail is $O(1/M)$ since $\sum_x|\Delta(v_i^2)|\le C$ and $\sum_{|w_i|>Mg_i} g_i|w_i|\le\|w\|_2^2/M$. In the last term the sum gives $g_i v_i w_x$ with $\sum w_x^2\le C$ by the operator bound on $V$. When $|w_x|\le M\sqrt{\nu_x}$, use (F) with multiplier $g_i v_i/\sqrt{\nu_x}$ (bounded column Euclidean norms) times $w_x/\sqrt{\nu_x}$. The absolute tail is $O(1/M)$ because $\sum_i |g_i v_i\Delta(v_i^2)|\le C\sqrt{\nu_x}$ by Cauchy–Schwarz and the column bounds on $V,V'$. These arguments are uniform in the original masks, proving (5).

Now the difference of the right side of (1) is cut-null. For $Dn$ use $\Delta n$ and $\pi(\Delta D)=o(1)$ from (A), with cut-boundedness of $n'$. For $h^2\delta_i$ use cut-nullity of $\Delta\delta_i$ after summing $h^2$ over $j$ against the mask, and bound the residual $\Delta(h^2)\delta'_i$ in absolute sum by $C\sum_{ij}p_i|\Delta(h^2)|=o(1)$. The same applies to the other orientation. For $R_{ijx}v_i^2$ use (5), plus cut-nullity of $(\Delta R_{ijx})v_i'{}^2$. Indeed $\Delta R=\Delta m+\Delta n+\Delta\delta_j$. For $\Delta m$ sum $v_i'{}^2$ over $x$ first, for $\Delta n$ use a bounded multiplier, and for $\Delta\delta_j$ sum $v_i'{}^2$ over $i$ first. The transposed expression follows likewise.

On the left of (1) we may replace the primed coefficient by the unprimed one, with error cut-null after multiplication by $v_i' v_j'$. First $(h-h')F'v_i'v_j'$ is cut-null because $(h-h')F'/(g_i g_j)$ is $\pi$-small by (A) and the inverse formula, and $g_i g_j v_i'v_j'$ is cut-bounded by the operator bound on $V'$. Next $h\Delta F v_i' v_j'$ is cut-null by decomposing $\Delta F=\Delta m+\Delta n+\Delta\delta_i+\Delta\delta_j$. For $\Delta n$ the multiplier is bounded. For $\Delta m$, summing over $x$ gives the bounded multiplier $V'\operatorname{diag}(w)V'{}^\top$ times $h$, with $w$ the hidden mask. For $\Delta\delta_i$, summing over $j$ gives an entry of $h\operatorname{diag}(u)V'$ times $v_i'$, again a bounded multiplier for any mask $u$. Similarly for $\Delta\delta_j$.

We have proved cut-nullity of
$$
 (1-hF/(g_i g_j)) g_i g_j\Delta(v_i v_j).
$$
Multiply by $B_x$. Replacing $B_x$ by $B'_x$ in the primed part requires care because $\nu_x$ controls **incoherent** mass, while a coherent output $(\sum_i g_i z_{ix})^2$ can be large on a set of tiny $\nu$-mass. There is no reason to discard the diagonal mismatch by (E) alone.

## 7. Separating coherent outputs from diagonal uncertainty

At this point we have the two identities
$$
 (1-hF_{ijx}(t)/(g_i g_j))g_i g_j
 \left(\frac{z_{ix} z_{jx}}{d_x+t}-\frac{z'_{ix} z'_{jx}}{d'_x+t}\right)
 \quad\text{cut-null at }t=t_0,t_1 .
$$
To remove the load-specific coefficient, one cannot assume $d'_x=d_x$ on the coherent outputs. However the factor $hF_{ijx}/(g_i g_j)$ itself makes a negligible contribution on sets of vanishing incoherent mass after multiplication by $g_i g_j z_{ix}z_{jx}$. To see this, write $hF$ using the inverse formula as a linear combination with bounded $\pi$ multipliers of $h p_i$, $h p_j$, and $h g_i g_j$. For $h g_i g_j z_{ix}z_{jx}$ summing over $i,j$ with masks costs $\le C\nu_x$ by the operator norm of $h$. For $h p_i z_{ix} z_{jx}$, an operator norm bound on $U_{ij}$ would suffice, but only a column $\ell^2$ bound is known. We therefore handle this term via the bounded vector $\sum_j h_{ij} z_{jx} w_j=(h\operatorname{diag}(w)Z)_{ix}$ instead. For either choice of column matrix $Z$ and any bounded scalar sequence $u_x$, Cauchy–Schwarz gives

$$
 \sum_{i,x} p_i |u_x z_{ix}|\,|(h\operatorname{diag}(w)Z)_{ix}|
 \le \left(\sum_x u_x^2\nu_x\right)^{1/2}
       \|h\|_{\rm op}\|Z\|_{\rm op}.
$$

Indeed each row of the product has Euclidean norm at most the product of the operator norms, and $\sum_i p_i\le1$. For the $h g_i g_j$ term one gets a bound $C\sum_x |u_x|\nu_x$. These estimates hold uniformly under the original masks and survive bounded projective multipliers by linear expansion. Take $u_x=\Delta d_x$ to see that $hF\,z'_{ix}z'_{jx}\Delta d_x$ is cut-null by (E). Taking $u_x=1_J$ will control any set with $\nu(J)=o(1)$.

Consequently, after multiplying the two equations by $B_x$, they read, with $P_\ell=1-hF(t_\ell)/(g_i g_j)$, $T=g_i g_j z_{ix}z_{jx}$ and $T'=g_i g_j z'_{ix}z'_{jx}$,
$$
 P_\ell (T-T')-\frac{d_x-d'_x}{d'_x+t_\ell}T' \quad\text{cut-null}.
$$
To conclude, choose numbers $\tau_n\downarrow0$ sufficiently slowly that $J=\{x:|d_x-d'_x|>\tau_n\}$ has $\nu(J)=o(1)$ by (E). On $X\setminus J$ the second term is cut-null by cut-boundedness of $T'$, and the earlier uniform lower bound on $|P_0|+|P_1|$ gives cut-nullity of $T-T'$ by multiplication by $P_\ell/(P_0^2+P_1^2)$ and summation. On $J$, the row bound just proved removes $1-P_\ell$ against both $T,T'$. Thus $T-B_x(t_\ell)T'/B'_x(t_\ell)$ is cut-null for both $\ell$. Subtracting these two identities and multiplying by the bounded function $(d'_x+t_0)(d'_x+t_1)/(t_1-t_0)$ shows $(d_x-d'_x)T'$ cut-null, hence $T-T'$ cut-null there too.

This covers distinct $i,j$. The diagonal contribution is cut-null by (E). Summing $T-T'$ over all labels proves the hidden output norm assertion for every fixed $K$. Sending $K\to\infty$ as in Section 3 completes the proof.


## 8. Why the last step matters

Take $N$ direct inputs, let $u$ be their unit constant vector and add one hidden label. For $c=2,3$ use

$$
 g=\binom{u}{0},\qquad
 H_c=\begin{pmatrix}3I+uu^\top&cu\\cu^\top&c^2\end{pmatrix}.
$$

On $\operatorname{span}((u,0),e_x)$ the matrix is $\left(\begin{smallmatrix}4&c\\c&c^2\end{smallmatrix}\right)$ and the remaining eigenvalues are 3. Both spectra lie in $[1,12]$ by checking the two endpoint determinants. Here $\nu_x=13/N$ and $\nu_x|\Delta d_x|=65/N$, yet the squared output at the hidden label is $c^2$. The second moments are 20 and 25.

Without the hidden label the two models coincide. With it and $s$ inputs the gain at load $t$ is

$$
 f_c(s,t)=\frac{s/N}{3+t+(s/N)t/(c^2+t)}.
$$

This follows by eliminating the hidden diagonal and inverting the rank-one update. The first setting $t=0$ gives exactly the same number for every panel. For $t=1$ write $D_s=f_2(s,1)-f_3(s,1)$. Then

$$
 D_s=\frac{-(s/N)^2/10}{(4+s/(5N))(4+s/(10N))},\qquad
 ND_1\to0,\qquad N(N-1)(D_2-2D_1)\to-1/80 .
$$

These last two expressions sum the pair differences and the triple differences, respectively, with the hidden label held fixed and the two input positions ordered. Thus a shortcut using only the weighted diagonal estimate would miss a fixed discrepancy. The extra triple term is detectable. This family does not satisfy the small-error hypothesis of the theorem. [Exact checks](triple.py) include these formulas and separate tests of (1), (2) and (4).
