# Arbitrary correlations at squarefree split primes

**28 December 2026 · Proposed proof for independent review**

[Grid guide](README.md) · [Local scores](scores.md) · [Unequal widths](unequal-widths.md) · [Checks](check_drift.py) · [Output](drift-results.txt)

## 1. Statement

Fix $0<\epsilon,\delta<1$. Let $1\le Q\le m^{1-\epsilon}$, and assume
$$
                 v_p(Q)\le1 \qquad(p\equiv1\bmod4).
$$
Take **any nonempty** $S\subseteq\mathbb Z[i]/Q\mathbb Z[i]$. Let $P$ consist of $n\ge2$ Gaussian integers of relative density at least $\delta$ in the sites of $[0,m)^2$ reducing into $S$.

**Claim.** Writing $D_x(P)$ for the number of distinct positive distances from $x$ into $P$,
$$
                  \sum_{x\in P}D_x(P)
                     \gg_{\epsilon,\delta}n^2/\sqrt{\log(2n)} .              \tag{1}
$$
There is no condition on transition probabilities or support sizes. The nonsplit part, including 2, may have arbitrary exponents. The size condition on $Q$ and density in the allowed sites remain essential hypotheses of this argument. The general [Erdős problem 604](https://www.erdosproblems.com/604) remains open here.

We use [Free points](free-points.md) (FP), [Intermediate widths](intermediate.md) (IW), [Unequal widths](unequal-widths.md) (UW) and their dependencies, all internal proof candidates. The new local ingredient is [Regularizing the information in a finite law](scores.md) (S). Use its equation numbers with prefix S.

In UW we knew the width of each side before drawing the next symbol. Here we learn the two scores **after** observing that symbol. A single rare value need not have high score. This distinction permits pruning agreements. To count rotations we will use a signed difference of scores in an exponential average, and orient arms using its even part. In particular we never have to pay a fixed factor at each of many tiny differences.

## 2. Scores, kernels and selection

Use the notation of IW §2, with $M=\lceil m/Q\rceil$, $X=M^\theta$ for small fixed $\theta>0$, and $\mathcal P$ all split divisors of $Q$ through $X$. Use $\mu$ uniform on $S$, revealing the joint nonsplit residue first, then the split primes in any fixed order. Write $x$ also for a site's label. Work at large $m$, with $n\asymp_\delta M^2|S|$ and the labels $T_0$ having at least $\delta M^2/4$ sites of $P$, so $\mu(T_0)\gg_\delta1$.

At $p\in\mathcal P$ use S §1 separately for the two conditional marginal laws of the next symbol given the actual past of $x$. Let $t_x=(t_{x1},t_{x2})$ be their scores evaluated at the actual symbol, suppressing $p$. Put $\ell_p=\log p$. By S (1), $0\le t_{xi}\le\ell_p+1$. Use
$$
 \begin{aligned}
     \psi(r)&=\min(r^2,r),\qquad r_p(x,y)=\|t_x-t_y\|_\infty,\\
     \rho_p(x,y)&=\psi(r_p(x,y)),\qquad R_*(x,y)=\sum_{p\in\mathcal P}\rho_p(x,y),\\
     \Phi(s)&=\log((2+e^{s_1}+e^{s_2})/4),\qquad
     \Psi(s)=(\Phi(s)+\Phi(-s))/2.
 \end{aligned}                                                             \tag{2}
$$
The square root of $R_*$ is a pseudometric by concavity of $\sqrt\psi$ and Minkowski. Also $\Psi(s)\asymp\psi(\|s\|_\infty)$. Near zero this follows from the positive definite covariance of the random vector taking $0,e_1,e_2$ with probabilities $1/2,1/4,1/4$. Away from zero use strict convexity and
$$
              \max(0,s_1,s_2)-\log4\le\Phi(s)\le\max(0,s_1,s_2).
$$

Choose small $\lambda>0$, $A$ sufficiently large for S (5) with $\tau=\lambda^6$, $A_0=(A+1)\lambda^{-6}$ and finally a sufficiently large fixed dyadic $H$, in particular $\log H\ge A_0/\lambda^4$. The threshold for $H$ can be increased at fixed $\lambda,A$.

### Tests

At split divisors $p>H$ use the definitions of flat, concentrated, eligible and core from S §2. Call an eligible history near, and a history with concentrated first marginal small. Its core in the small case means the first digit takes its dominant value. Call all remaining histories far. A far history has at least one marginal at counting $\ell^1$ distance greater than $p^{-1/10}$ from uniform and every point mass.

Use the tests at split $Y<p\le X$, where $H\le Y<X$ will be chosen below.

* At $p\mid Q$ with both histories near and both symbols in their cores, require the first digits on side one to differ, with pass weight the two clipping factors of S §2.
* Otherwise use test 2 of IW. On the first side of order at least $k=v_p(Q)$ require order exactly $k$, with weight one on a pass. If neither side qualifies use constant weight $1-1/p$.

Let $W$ be the product weight with failures of weight zero. Write $\Omega=\prod(1-1/p)\asymp\sqrt{\log Y/\log(2n)}$ over the test primes and $\mathcal K$ for the product of the normalized kernels $K_p$ of S §2 at tested divisors of $Q$, one elsewhere. Write $d\Lambda=\mathcal K\,d\mu^2$. Conditional row and column masses are at most one. With norms and compositions under $\mu$,
$$
     \|\mathcal K-1\|_{2\to2}\ll Y^{-1/30},
                 \qquad\sup_x\|\mathcal K^2(x,\cdot)\|_8\ll1.              \tag{3}
$$

Indeed first reveal the two core flags with kernel one. Conditional on them test 1 has digit error $O(p^{-1/25})$, maximum atom $O(1/p)$ and mean after normalization $1-O(p^{-1-1/25})$ by S §2. The telescoping estimate in [Adaptive axes §2](adaptive-axes.md) as used in FP (2) costs $O(Y^{-1/2})$ after normalizing the means to one, and restoring them costs $O(Y^{-1/25})$. For the eighth moment use FP (2) again. Two tests against the same intermediate label use the same digit, and the cost $1+O(1/p)$ for coincident exclusions occurs with conditional probability $O(1/p)$, after revealing the flags. This gives factor $1+O(1/p^2)$ in the moment. Test 2 on a class pair is either constant or one affine exclusion on free digits. Thus the FP §2 bounds per class pair remain $O(\Omega M^4\mathcal K)$ on full boxes and $\gg_\delta\Omega M^4\mathcal K$ on dense classes, before removing zero arms.

### The two cases

For each dyadic $U\ge H$ use balls of $R_*$ radius $U^{0.04}$ and threshold $\eta_U=U^{-0.04}$. A prime of $\mathcal P$ in $[U,2U)$ is exceptional for a ball if, under $\mu$ restricted to the ball intersected with $T_0$,

* the far histories have mass at least $\eta_U$, or
* some first-side residue and its complement both have mass at least $\eta_U$.

Use the largest dyadic $R$ with at least $R^{0.8}$ exceptions for one ball, if it exists.

**Interval case.** If $R$ exists set $Y=\exp(R^{0.24})$, $\eta=R^{-0.04}$. We have $2R<Y<X$ at large $H$ by $\log Q\ge R^{0.8}\log R$. Keep one kind with at least $R^{0.8}/2$ exceptions. On the witnessing ball intersected with $T_0$ use the success fractions of IW §3. Success requires the pin far in the first kind, or the pin missing and endpoint hitting the residue in the second. Each success rectangle has $\Lambda$-mass at least $\eta^2/2$ by (3). On arms with success fraction at least $a_0=c_0\eta^2$ for small fixed $c_0$, the sum of $W$ times success fraction is $\gg\eta^2\Omega n^2$ as in IW. Also $R_*(x,y)\le4R^{0.04}$.

**Fixed case.** Otherwise $Y=H$ and $\eta=1$. Choose a reference label $w$ by the six-cycle argument of FP (4) and orient so that
$$
 \begin{gathered}
       R_*(x,w),R_*(y,w)\le9R_*(x,y),\\
       \sum_{p\in\mathcal P}\Phi(t_x-t_y)\ge
                    \sum_{p\in\mathcal P}\Psi(t_x-t_y)=:D_y .              \tag{4}
 \end{gathered}
$$
Here $D_y$ without argument denotes this sum only, comparable to $R_*(x,y)$. Apply the cycle argument with $\sqrt{R_*}$ and (3). Reversing an edge negates the difference between the two sides in the second line, so at least half the symmetric mass survives orientation. This yields $\Lambda$-mass $\gg1$ on $T_0^2$.

For $s=x,y,z$ put $j_s(p)=\rho_p(s,w)$ and $J_y(p)=j_x(p)+j_y(p)$, so $\sum_p J_y(p)\ll D_y$. Write $I_{pi}$ for $x_i=y_i\bmod p$, $b_{pi}=\max(t_{xi},t_{yi})$, $L_{pi}=1_{I_{pi}}\min(b_{pi},J_y(p))$. Prune each arm by requiring
$$
             \sum_{p,i} L_{pi}1_{L_{pi}\ge A}
                        \le\lambda^6\sum_p J_y(p)+O_\lambda(1).            \tag{5}
$$
This loses arbitrarily little $\Lambda$-mass by S (5) with reference $t_w$ and exponential Markov. Indeed normalize each $K_p$ conditionally as a probability against the two independent draws and retain the removed masses of at most one inside the integral. The reference is fixed and the one-step estimate holds on every past. Thus we still start with weight $\gg\Omega n^2$ by the dense-class lower bound.

## 3. Rotation bounds

Use IW §4 with FP §4 and their dependencies. Delete zero arms, use the exterior cutoff on split primes outside $Q$ through $Y$, group by pin, positive length and both split orders above $X$, and use the two-rotation deletion in originally large groups (at least four arms). These steps use the tests and class bounds above, with the same cutoff $O(\eta^{-2}\log Y)$ and the same $m^{o(1)}$ count of possible rotations as in IW. They leave the stated order of starting weight in either case, counting success fractions in the interval case. There are boundedly many groups per pin and length.

For distinct arms in an originally large group,
$$
    z=x+u(y-x),\qquad u=\alpha/\beta\ne1,\qquad
          q=N\beta=N\alpha\le M^{1/2}
$$
for a reduced Gaussian rotation, with $N$ the Gaussian norm. At $p^r\Vert q$ (a change), on one side $i$ the rotation expands by $p^r$ and on the other $i'$ contracts by that factor. Hence $x_i=y_i$, $x_{i'}=z_{i'}$ modulo $p$. There are no changes above $X$. Both tests force first-side order at most $k$ at tested primes. Consequently every change above $Y$ belongs to $\mathcal P$ and has $r=1$.

Use the IW §4 integral upper bound in units of $\Omega n^2$ for the sum of $W(x,y)W(x,z)$. Use independent input labels with Haar lifts, requiring integral allowed output. Retain the input kernel $\mathcal K$ or reverse the comparison. At changes we can drop a normalized test at bounded cost per prime. As in FP §4, with both input labels fixed, retain $\mathcal K$ on the labels and drop only a possible free-digit condition at a change, paying for its normalization. We keep restrictions on bins and specifications as indicators on paths. The original input laws are never conditioned on membership in a bin or on success of a specification. A nonnegative local integrand with conditional integral at most $B$ may be divided by $B$ to give a kernel of mass at most one. Thus a path factor may be extracted by inserting its reciprocal in the integrand and bounding the resulting conditional integral. This works for factors depending on the current symbol and lifts as well as the past.

### At a change

Outside $Q$ integrality costs $p^{-r}$. At $p\in\mathcal P$ fix the two input symbols and the preceding history, including preceding lifts. On agreement on $i$, integrality on this side costs $p^{-(r-1)}$ and then the output digit is uniform. This holds even fixing one of the two lifts, since $u_i$ and $1-u_i$ both have order $-r$. Each prescribed output value thus costs $p^{-r}$.

For any $B\ge1$ write $[s]_B=\min(s,\ell_p)1_{s\ge B}$ locally. At such a change put
$$
             g_{p,z}=[t_{zi}-t_{xi}]_B,\qquad
             g_{p,y}=[t_{yi'}-t_{xi'}]_B .
$$
In the forward direction, including $e^{-g_{p,z}}$ in the lift integral gives an upper bound
$$
                  C_B p^{-r} 1_{I_{pi}} e^{t_{xi}} .                       \tag{6}
$$
Indeed $e^{-g_{p,z}}\le e^{B+1}e^{t_{xi}}e^{-t_{zi}}$, and summing $e^{-t_{zi}}$ on the output digit costs at most one, by S (1) on its known past. This last sum uses the output **marginal**, with the other digit already determined by contraction.

* Fixing $y$, integrate $x$. Agreement specifies one input value of mass at most $6e^{-t_{xi}}$, so the modified integral costs $O_B(p^{-r})$. Fixing $x$ instead, also insert $\exp(-(t_{xi}-t_{yi})_+)$ and use S (1) on $y$.
* Fixing both labels, sum (6) over signed powers. With the input $\Lambda$ retained, the resulting Euler product for changes through $2U$ has second moment at most $(\log(2U))^{O_B(1)}$ up to a constant. The increments inside $Q$ are bounded by $O_B(1)\sum_i 1_{I_{pi}}e^{t_{xi}}/p$. They are bounded and have conditional expectation $O_B(1/p)$ against the two-symbol law with $K_p\le2$, by fixing $y$ and using S (1) as above. Outside $Q$ sum the geometric series. Signed powers determine the rotation up to four units.

### Small total variation

Put $V=R_*(x,y)+R_*(x,z)$. For $V\le V_0$ take $B=1$ in (6). The two path factors in the one-label bounds cost together at most $\exp(V_0+O(\omega(q)))$ by (2), where $\omega$ counts distinct primes. Unchanged primes use the row bounds. Thus with any one label fixed, reversing for $z$, the integral costs at most
$$
                         O(1)e^{V_0} C^{\omega(q)}/q.                      \tag{7}
$$
With both input labels subject to an event $\mathcal E$, suppose a specified change $p_0>Y$ expands on side one, with small output history and output in its core. Use $1/p_0$ directly there since the output value is prescribed on its past. Sum over the other powers through $2U$ as above and use Cauchy–Schwarz. This gives
$$
              \ll e^{V_0}(\log(2U))^{O(1)}p_0^{-1}
                                         \Lambda(\mathcal E)^{1/2}.        \tag{8}
$$
These estimates are uniform in $H$, including any untested powers.

Suppose the largest changed prime $p_0$ exceeds $Y$ and is in $[U,2U)$, $U$ dyadic. Take $V_0=0.001\log(2U)$. In the interval case $V\le8R^{0.04}\le V_0$ at large $H$. In the fixed case treat here only $V\le V_0$. All labels are in one predetermined ball at this scale intersected with $T_0$ by (4) or the interval selection. There are fewer than $U^{0.8}$ exceptions for it.

Use (7) and IW (8), which sum with the specified prime to $\ll e^{V_0}(\log(2U))^{O(1)}/p_0$. This suffices on exceptions. Else fix any far label for another factor $\eta_U$, or any small or near label outside its core for $O(p_0^{-1/25})$ by S §2. In the cores small and near cannot coexist. Their first scores are respectively $O(1)$ and $\ell_{p_0}+O(1)$ by S (1), (3), contradicting $V\le V_0$. Three near core labels force both first orders zero, precluding a change.

For three small core labels the first orders are zero and one. If some first residue has mass at least $\eta_U$ in the ball intersected with $T_0$, one of the three must lie in its complement there, of mass below $\eta_U$. Use (7) fixing this label. Otherwise orient the arm with first order one as input. It lies in $\mathcal E=\bigcup_j A_j\times A_j$ for the first residue classes there. As in IW §5, Cauchy–Schwarz and (3) give
$$
                \Lambda(\mathcal E)\ll\left(\sum_j\mu(A_j)^{15/8}\right)^{1/2}
                                  \le\eta_U^{7/16}.
$$
Use (8). Summing over $p_0$ gives
$$
      \ll(2U)^{0.001}(\log(2U))^{O(1)}
                 (U^{-0.2}+\eta_U^{7/32})\ll U^{-0.006}.
$$
The dyadic sum is bounded and in the interval case $o(\eta^2)$ as $H$ grows.

### Completing the interval case

With changes through $Y$ use (7), $V_0=8R^{0.04}$ and IW (8) to remove $\log q>R^{0.36}$ at cost $o(\eta^2)$. The Rankin exponent $1/\log(2Y)$ gives this since $0.36-0.24>0.04$.

For the cut kind join arms sharing successes at a fraction at least $a_0^2/2$ of the selected primes. An independent set has sum of success fractions at most two by FP §6. A joined pair requires $\log(4q)\ge\log N(\beta-\alpha)\gg R^{0.8-0.16}\log R$ since the endpoints agree where the pin differs at each shared cut. This is impossible at the remaining denominators.

For the far kind join all distinct arms in each originally large group. The symmetric integral of FP §6 uses $(fgh)^{2/3}$ in place of $fg$ for the symbol probabilities of pin, input and output. Full products agree by uniformity on $S$. At each selected far prime where $u,1-u$ are units on both sides, the stability estimate cited there gives deficit $\gg p^{-0.2}$ from conditional mass one, since every uniform additive coset projects on each side to uniform or a point. There are $\gg R^{0.8-0.08}$ far levels for each retained pin, of which at most $O(1+\log q)$ fail the unit conditions.

At tested levels with these units only test 1 needs checking. A deficit at least $1/p$ pays for the normalization. Otherwise, if both input histories are eligible, the approximating matched cosets of FP §6, within $O(p^{-1/2})$ in counting $\ell^1$, project uniformly on side one. Under the input coset laws the fractions outside the cores are $O(p^{-1/25})$ by S §2.
The forbidden first agreement on the matched cosets has probability $1/p$ even conditional on any one symbol. Thus removing those fractions and trimming all three cosets to relative probability error $p^{-1/8}$, as in FP, leaves excluded tilted mass at least $(1-O(p^{-1/25}))/p$. This gives normalized cost at most $1+O(p^{-1-1/25})$. Test 2 alone gives no increase. The determinant bound there covers changed, singular and joint levels. Thus the cost is $O(q^{O(1)})\exp(-cR^{0.52})$ per rotation and $o(\eta^2)$ in total at the remaining denominators, including nonidentity units.

Retain arms independently with probability $W$ and remove one per surviving joined edge as needed. The expected remaining sum of success fractions is $\gg\eta^2\Omega n^2$ and each group contributes at most three. This gives (1) since $\eta^2\sqrt{\log Y}=R^{0.04}$.

## 4. Large variation in the fixed case

Use dyadic $[U,2U)$ for the largest prime of $q$, taking $U\le H$ as one range with upper bound $2H$. Units cost $O(1)$ directly in the fixed case. It remains to treat
$$
                D=D_y+D_z\asymp V,\qquad
                V\ge0.001\log(2U)\quad\text{or}\quad U\le H.
$$
In this section and below use $B=A_0$ in (6) and count only $p>H$ in $g$ and other local quantities unless indicated. Changes at smaller primes cost $O_H(1)$ times their inverse powers, even with both labels fixed by the lift calculation. Use $G_s=\sum_{p\mid q,\ p>H}g_{p,s}$, $s=y,z$.

### Positive fraction of comparisons

On $p\in\mathcal P$ above $H$ define
$$
       v_{p,y}=[\max_i(t_{yi}-t_{xi})]_{A_0},\qquad
       d_{p,y}=[\max_i(t_{xi}-t_{yi})]_{A_0},\qquad
       V_y^+=\sum_p v_{p,y}
$$
and likewise for $z$. Color a positive $v_{p,y}$ by the maximizing side, breaking ties in favor of the first. By (2)
$$
                 V_y^++\sum_p d_{p,y}\le 2D_y+O(D_y/A_0).                 \tag{9}
$$
Indeed at primes with either term positive we lose at most $2\log4$ each, and each contributes $\gg A_0$ to $D_y$.

In each group count only comparisons satisfying
$$
         \sum_{p:\ \text{opposite colors}}\sqrt{v_{p,y}v_{p,z}}
                         \le \tfrac35\sqrt{V_y^+V_z^+}.                    \tag{10}
$$
This keeps at least $1/6$ of the full squared group weight, including the diagonal. As in UW (7), draw two arms independently in proportion to weight. At each prime split $\sqrt{v_{p,y}/V_y^+}$ by color, using zero if the denominator vanishes. For the means $a,b$ of these two variables, the expected opposite contribution after normalization is $2ab\le(a+b)^2/2\le\mathbb E(v_{p,y}/V_y^+)/2$. Sum and use Markov.

### Convention on exponents

Follow UW §3. Bin a fixed finite collection of scalar totals in unit intervals. For the same restricted comparisons of a bin we derive several upper bounds of the form
$$
                 O_\lambda((1+\log(2\max(U,H)))^{O_\lambda(1)})
                               \exp(E).                                   \tag{11}
$$
No bin for $\log q$ is needed. We will prove uniform exponential decay in $D$ for some fixed choice of parameters. Otherwise we can take $\lambda\to0$, the thresholds chosen successively as above, and bins with $D$ arbitrarily large in terms of those parameters, such that all exponents are at least $-o(D)$. Indeed failure with rate $\lambda$ for each such choice suffices. Constants depending only on the parameters and rounding errors are harmless. Below $o(D)$ is along this sequence. We specify the totals and the use of errors further in §7.

### Fix both input labels

At a change $p>H$ mark the input arm if $b_{pi}\le\lambda^4 J_y(p)$ on the expanding side $i$, and put
$$
       c_{p,y}=1_{\rm marked}\min((1-\lambda^2)\ell_p,4J_y(p)),
                          \qquad C_y=\sum_{p\mid q,\ p>H} c_{p,y}.
$$
Use $i'$ and the other arm for $c_{p,z},C_z$. Each total is $O(D)$. The two-label estimates give exponents
$$
                         G_z-C_y+o(D),\qquad G_y-C_z+o(D).                  \tag{12}
$$

Indeed extract $\exp(G_z-C_y)$ using (6), inserting $e^{c_{p,y}}$ in the sum over signed powers. Without insertion we have the Euler product of §3. On a mark use $J_y\le2(\ell_p+1)$ and $e^c-1\le c e^c$. The extra increment at $p$ is bounded pointwise on the two labels by
$$
             O_{A_0}(1) J_y(p)p^{3\lambda^4-\lambda^2}
                                  \le\lambda^3 J_y(p)
$$
for large $H$. This costs $\exp(O(\lambda^3D))$ on the restricted label pairs by (4), giving (12).

On unmarked changes with $J_y(p)\ge A_0/4$, agreement on $i$ gives $L_{pi}\ge\lambda^4J_y(p)\ge A$. By (5)
$$
     \sum_{\substack{\rm unmarked\\J_y(p)\ge A_0/4}}J_y(p)
                           \ll\lambda^2 D+O_\lambda(1)=o(D).
$$
Whenever $r_p(x,y)\ge4$ we have $r_p(x,y)\le2J_y(p)$ by the triangle inequality for the scores. Thus every nonzero $g_{p,y}$ has $J_y(p)\ge A_0/2$ and on marks $c_{p,y}\ge(1-\lambda^2)g_{p,y}$. The sum of $(g_{p,y}-c_{p,y})_+$ is $o(D)$, and similarly for $z$. Since both exponents (12) are at least $-o(D)$,
$$
       \sum_{p\mid q,\ p>H}|c_{p,s}-g_{p,s}|=o(D)\quad(s=y,z),\qquad
                            G_y=G_z+o(D).                                 \tag{13}
$$

Let $\mathcal Y$ be the marked changes on the input arm with $g_{p,y}\ge\ell_p/2$ and $\mathcal Z$ its reverse. Then, summing over changes above $H$,
$$
      \sum_{p\in\mathcal Y}(\ell_p-g_{p,y})
       +\sum_{\substack{p\notin\mathcal Y\\ J_y(p)\ge A_0/4}}
                                     J_y(p)=o(D).                          \tag{14}
$$
For unmarked primes this was just proved. On marks with $c_{p,y}=4J_y(p)$ we have $g_{p,y}\le c_{p,y}/2$, so use (13). For $c_{p,y}=(1-\lambda^2)\ell_p$ use (13) with $\sum_{\mathcal Y}\ell_p\le2G_y$ and $J_y(p)\le 2(\ell_p+1)$ off $\mathcal Y$. This proves (14) and the reverse estimate.

Write $h,a,b$ for the log weights (sum of $\ell_p$) of $\mathcal Y\cap\mathcal Z$, $\mathcal Y\setminus\mathcal Z$ and $\mathcal Z\setminus\mathcal Y$. We have
$$
 \begin{gathered}
      G_y=h+a+o(D),\qquad G_z=h+b+o(D),\qquad a=b+o(D),\\
      \sum_{p\mid q,\ p>H} (d_{p,y}+d_{p,z})=o(D),\qquad
                       h\le\tfrac35\sqrt{V_y^+V_z^+}+o(D).                \tag{15}
 \end{gathered}
$$

Indeed every positive $d_{p,y}$ also has $J_y(p)\ge A_0/2$. On $\mathcal Y$ the only possible decrease is on $i$, of size at most $\lambda^4J_y(p)$ by the mark. The increase on $i'$ is at least $\ell_p/2$, forcing the color $i'$ since $b_{pi}\le2\lambda^4(\ell_p+1)$. Use (14) and its reverse. On the intersection the colors are opposite and the sum of $\sqrt{v_{p,y}v_{p,z}}$ is at least $h-o(D)$ by (14), proving (15) by (10).

## 5. Congruences and spacing

Call an unchanged $p\in\mathcal P$ above $H$ singular if $p\mid N(\beta-\alpha)$. This means $u=1\bmod p$ on both sides by inversion. Write
$$
  T_y=\sum_{p\ {\rm singular}} d_{p,y},\qquad
  T_z=\sum_{p\ {\rm singular}} d_{p,z},\qquad
  P_0=\max(h+a+b,2T_y,2T_z).
$$
Since $N(\beta-\alpha)\le4q$ and the $d$'s are capped at $\ell_p$,
$$
       \log q\ge P_0-\log4,\qquad
       T_s+V_s^+\le2D_s+o(D)\quad(s=y,z)                                  \tag{16}
$$
by (9). We do not need $T_s\le D_s$.

For each fixed label $s=x,y,z$ list the primes $p>H$ of $\mathcal P$ where $j_s(p)\ge\lambda^{-2}$. Each list has size $O(\lambda^2 D)$ by (4) on the bins in question. Specifying a subset and at each chosen prime a signed denominator prime or a congruence to one costs $\exp(o(D))$ choices. The two lists for $x,y$ cover $\mathcal Y$ and every prime contributing to $T_y$, since in either case $J_y(p)\ge A_0/2$. Likewise for $x,z$.

Use the spacing fact of UW §6. With denominator norm at most $e^P$, prescribed signed powers of total log weight $E$ and congruence to one on both sides of a coprime modulus of log size $F$, there are $O(1+e^{P-E-F})$ rotations. Indeed in the quotient of two the common signed powers cancel, giving denominator norm at most $e^{2(P-E)}$. The numerator minus denominator for distinct rotations has norm at least $e^{2F}$. This gives spacing at least $e^{E+F-P}$ on the unit circle.

### Two fixed labels

Given $x,y$ prescribe the signed primes of $\mathcal Y$ and the congruences for $T_y$ from their two lists. For now, also fix **all** signed powers outside $\mathcal Y\cup\mathcal Z$, including through $H$. The missing weight is $b$ up to unit rounding. Thus spacing gives $O(1+\exp(b-T_y))$ rotations per specification. Partition lifted paths by these specifications. Even if $\mathcal Z$ depends on lifts, the remaining powers are forced once the specification and rotation are given.

At primes in $\mathcal Y$ use (6). On these marks $\sum t_{xi}\le\lambda^4\sum J_y(p)=o(D)$, and $\sum_{\mathcal Y}g_{p,z}\le h+o(D)$ by (14) in reverse. Hence the cost is $\exp(-a+o(D))$, since the constants $O(e^{A_0+1})$ per prime contribute $\exp(o(D))$ by $|\mathcal Y\cup\mathcal Z|\ll D/\log H$. On missing powers use the bound one for lifts and bounded test normalization, again at cost $\exp(o(D))$.

Outside the union $\sum g_{p,z}=o(D)$. Extract that factor and sum the still fixed outside powers by the original Euler product of §3, integrated against $\Lambda$ after summing. This works because (6) depends only on the two fixed labels and the specified signed power, after the output weight has been inserted. We may drop restrictions on the outside powers at this stage. The resulting two exponents in (11) are
$$
                    -a+(b-T_y)_++o(D),\qquad -b+(a-T_z)_++o(D).            \tag{17}
$$

### One fixed label

Let $B_s$ be the log weight of $\mathcal Y\cup\mathcal Z$ on the list for $s$. Put $F_s$ equal to the sum of $\max(d_{p,y},d_{p,z})$ at singular primes on that list. We have
$$
 \begin{aligned}
       B_y+B_z&\ge h+a+b-o(D),\qquad B_x+B_y+B_z\ge 2h-o(D),\\
       F_x+F_y&\ge T_y,\qquad F_x+F_z\ge T_z .                              \tag{18}
 \end{aligned}
$$

On $\mathcal Y\setminus\mathcal Z$ if $y$ omits the prime then $j_x(p)\ge\ell_p/4-\lambda^{-2}\ge\ell_p/5$. The weight of such omissions is $o(D)$ by (14) for $J_z\ge j_x$, and similarly in reverse. On the intersection $x$ differs from each endpoint in scores by at least $\ell_p/2$. Also $t_{yi'}\ge\ell_p/2$ and $t_{zi'}\le2\lambda^4(\ell_p+1)$ by the reverse mark. Thus all three pairs differ by at least $\ell_p/3$, so at least two labels list the prime. This proves the first line. The second follows from the two-list coverage of the singular contributions.

For a fixed $s$ specify the primes and signs for $B_s$ and the congruences for $F_s$ on its list. The actual log size of the congruence modulus is at least $F_s$. For every fixed $C\ge1$ allowed to depend on the parameters, the sum per specification of
$$
                          C^{\omega(q)+\omega(N(\beta-\alpha))}/q
$$
over nonidentity rotations with denominator primes through $2\max(U,H)$ and $\log q\ge P_0-\log4$ is bounded as in (11) with exponent
$$
                            -\min(P_0,B_s+F_s)+o(D).                       \tag{19}
$$

To see this put $v=1/\log(2\max(U,H))$, $v'=\lambda v/(1-\lambda)$. For $q^{-1-v'}$ alone, summing the spacing bound in unit intervals of $\log q$ gives
$$
             O(e^{-P_0}+(1+1/v')e^{-B_s-F_s}).
$$
Interpolate by Hölder with proportions $1-\lambda,\lambda$ against the unrestricted sum on the same prime range with weight $C^{(\omega(q)+\omega(N(\beta-\alpha)))/\lambda}q^{-1+v}$. This latter sum is at most a power of $1/v$ up to constants. Indeed split it by Cauchy–Schwarz into the two sums with weights
$$
         C^{2\omega(q)/\lambda}q^{-1+3v},\qquad
         C^{2\omega(N(\beta-\alpha))/\lambda}q^{-1-v}.
$$
The first uses IW (8) with $p^{3v}\le e^3$ and $H$ large. For the second drop even the prime range. Write $\beta=a+ib$, so $\alpha$ is a unit times $\bar\beta$. Then $N(\beta-\alpha)$ is 2 or 4 times the square of a nonzero form $a,b,a+b,a-b$. For $q\le Z$ each form value has $O(\sqrt Z)$ preimages and size at most $2\sqrt Z$. Use
$$
           \sum_{j\le L} C'^{\omega(j)}\ll_{C'} L(\log(2L))^{O_{C'}(1)}
$$
for fixed $C'\ge1$ by expanding in squarefree divisors. Dyadic summation gives the required bound. Since $P_0=O(D)$, interpolation costs $o(D)$ in (19), as do the list choices.

## 6. Using the signed score difference

Fix $y$, including its lifts, and integrate $x$. At every unchanged nonsingular $p\in\mathcal P$ above $H$, each $z_i=(1-u_i)x_i+u_i y_i$ is an affine permutation of $x_i$. Thus S (4) gives
$$
             \mathbb E_x K_p(x,y)\exp(\Phi(t_x-t_z))
                                   \le1+O(p^{-1-1/100}).                    \tag{20}
$$
Indeed the exponential is a half constant and two quarter ratios of feasible weights, with the two competitors determined by the output history. We can extend to the whole current input law for this upper bound, computing the score on every possible output even if it will not be accepted.

On the paths counted, (4) gives total signed sum at least $D_z$. The part through $H$ costs $O_H(1)$. At changes and singular primes each term is bounded above by $d_{p,z}+A_0+1$ by (2) and the cap. Thus on the nonsingular levels of (20) the sum is at least
$$
              D_z-T_z-o(D)-O_H(1)
                        -(A_0+1)(\omega(q)+\omega(N(\beta-\alpha)))
$$
by (15). Insert the exponential on those levels, apply (20) conditionally and extract the saving from this lower bound. Alternatively omit it. The factor per changed or singular prime is allowed by (19). Changes use (6) with total cost $G_z$ in the exponent, apart from those factors and $q^{-1}$. With $x$ fixed instead of $y$ we use no (20). The extra cost from $(t_{xi}-t_{yi})_+$ at changes is bounded by the sum of $d_{p,y}$ there plus $(A_0+1)\omega(q)$, hence covered by (15) and the same weights.

These estimates are uniform in the fixed label and lifts. Use (19) before averaging it, reversing the comparison for fixed $z$. Our three exponents are therefore
$$
 \begin{aligned}
            &\max(G_y,G_z)-\min(P_0,B_x+F_x)+o(D),\\
            &G_z-(D_z-T_z)_+-\min(P_0,B_y+F_y)+o(D),\\
            &G_y-(D_y-T_y)_+-\min(P_0,B_z+F_z)+o(D).                        \tag{21}
 \end{aligned}
$$

## 7. Incompatibility and summation

Divide by $D$ and pass to limits along the sequence from §4, keeping the same letters. All totals in (15)–(18), (21) are bounded after division. We have $D_y+D_z=1$, $a=b$, $G_y=G_z=h+a$, and
$$
             h\le\tfrac35\sqrt{V_y^+ V_z^+}
                          \le\tfrac35(1-(T_y+T_z)/2).
$$
All exponents in (17), (21) must be nonnegative.

If $a>0$, (17) forces $T_y=T_z=0$. Since $B_s\le P_0$, the last two exponents of (21) sum to at most $2(h+a)-1-(h+a+b)=h-1<0$ by (18). Thus $a=b=0$.

Now the last two exponents sum to at most $h-1+T_y+T_z$, so $T_y+T_z\ge1-h$. It follows that $h\le3(1+h)/10$, or $h\le3/7<1/2$. Therefore $P_0\ge T_y+T_z>h$. No minimum in (21) can be $P_0$. The sum of all three exponents is at most
$$
       h-1+\min(T_y,D_y)+\min(T_z,D_z)-\max(T_y,T_z)
               \le h-1+\min(D_y,D_z)\le h-1/2<0
$$
by (18), a contradiction.

For precision in (11), one may bin $D,D_s,V,V_s^+,G_s,C_s,T_s,h,a,b,B_s,F_s$ and the sums of $g_{p,s},d_{p,s}$ over each of the three parts of the union and over all other changes above $H$. All are $O(D)$ by (2), (4), (9) and the definitions. In (17), before simplification, the first exponent uses
$$
      -h-a+\sum_{\mathcal Y}g_{p,z}
          +\sum_{p\notin\mathcal Y\cup\mathcal Z}g_{p,z}+(b-T_y)_+
$$
up to the mark, list and normalization errors, and similarly in reverse. In (21) one may add both sums of $d$ at changes before invoking (15). Thus each upper estimate on a bin is available before any conclusions about near equality. There is no enumeration of full histories or of all small score differences.

Fix parameters giving exponential decay. A polynomial in $1+D$ counts the bins per unit interval of $D$. The decay absorbs it, and the sum over $D,U$ converges by $D\gg\log(2U)$ for $U>H$ and dyadic summation in $U$. Bounded $D,U$ cost a constant by (7) and IW (8). Diagonal terms and originally small groups cost at most three times the total arm weight, itself $O(\Omega n^2)$ by (3) and the upper sieve. By (10) the full squared group weight thus sums to $O(\Omega n^2)$. With starting weight $\gg\Omega n^2$, Cauchy–Schwarz and boundedly many groups per pin and length give (1).

## 8. Scope and checks

The result would give the usual almost-all-pins and fixed tree consequences within this family by applying (1) to positive fractions, as in IW. Even an arbitrarily biased mixture at a split prime is allowed. For example one can concatenate pairs of split primes $p<r$ and on each pair allow a selector $j\in\mathbb F_p$ on the first side of $p$, with all $r$ first-side values at $r$ if $j=0$ and just zero otherwise, fixing the other sides. In the order $p,r$ the selector has full support but maximum probability $r/(r+p-1)>1/2$. There is no need to find a favorable reveal order.

The squarefree hypothesis does real work. A changed prime above $Y$ has just one free output digit to count, and an unchanged prime with $1-u$ noninvertible on the labels requires the full congruence to one modulo the split factor. At higher powers there are intermediate cases on both sides. UW still handles some of those with regularity hypotheses. Neither argument treats an arbitrary planar set.

Run [the diagnostic](check_drift.py) and compare with [the saved output](drift-results.txt). It checks rational forms of the score comparisons, rotation arithmetic and spacing, and exact infeasibility certificates for all 32 branches of a relaxed limiting system including (17), (21). See also [the score checks](check_scores.py). These are finite checks. The sieve, stability, conditional integrals and limiting arguments require mathematical review.
