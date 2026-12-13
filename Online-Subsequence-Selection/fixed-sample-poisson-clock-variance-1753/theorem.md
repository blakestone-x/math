# The variance correction for optimal online increasing subsequences at a fixed sample size

## 1. Result

Observe $n$ independent uniform marks in $(0,1)$ in their arrival order. Select an increasing subsequence online, maximizing **expected** length. At each observation the decision is immediate and irrevocable, with no knowledge of future observations. Let $B_n(x)$ be the variance of the optimal selected length when the previous mark is $1-x$, $0\le x\le1$. The initial state is $x=1$. Let $b(\sqrt t)$ denote the variance for an initial interval of length one when the marks arrive according to a rate-one Poisson process of known duration $t$, with arrival times observed but final count not announced. By thinning, $b(\sqrt{tx})$ applies at residual state $x$. In neither model do we optimize the variance itself.

**Theorem.** Uniformly for $0<x\le1$ as $nx\to\infty$,
$$
 B_n(x)-b(\sqrt{nx})
   =-\frac{x}{2}-\frac{\sqrt2}{48}\sqrt{\frac{x}{n}}\log(nx)
      +O\left(\sqrt{\frac{x}{n}}\right).                         \tag{1}
$$
Consequently
$$
 B_n(1)=\frac{\sqrt{2n}}3+\frac{\log n}{72}+c_2-\frac12
       -\frac{\sqrt2}{48}\frac{\log n}{\sqrt n}+O(n^{-1/2}),      \tag{2}
$$
where $c_2$ is the **Poisson** variance constant
$\lim_{z\to\infty}(b(z)-\sqrt2 z/3-(\log z)/36)$.
All logarithms are natural.

[Arlotto, Nguyen and Steele, Theorem 1](https://arxiv.org/pdf/1408.6750#page=2) give the fixed-sample central limit theorem and variance bounds differing at logarithmic order. [Gnedin and Seksenbayev, *Bernoulli* 27 (2021), 1851–1869](https://doi.org/10.3150/20-BEJ1294) derived the Poisson expansion through the variance constant; see [arXiv:1904.11213v2, §8 and Theorem 6(a)](https://arxiv.org/pdf/1904.11213v2#page=16). [Seksenbayev, *Acta Applicandae Mathematicae* 174, article 6 (2021), §4, p. 24](https://link.springer.com/content/pdf/10.1007/s10440-021-00424-3.pdf#page=24) proposes a refined variance expansion and asks for a direct connection between the fixed-sample and Poisson problems. Equations (1)–(2) address those questions for the variance. The comparison is between two genuinely different optimal policies; it is not conditioning a Poisson policy on its final count.

We use the [mean comparison](../fixed-sample-poisson-clock-mean-1741/theorem.md), referred to as **Mean**, SHA-256 aa687c4bfac77e50d61d958acc070692609ee7b5a9b3f5d2d8386f12378685b2. Its main value estimate alone does not control the variance: moving an acceptance endpoint changes the continuation variance even at a tie in expected values. Sections 3–5 obtain the needed derivative estimates; §6 exhibits a cancellation of the leading endpoint and gain perturbations.

## 2. Equations and the Poisson reference

In the notation of Mean, $V_n(x)$ and $v(t)$ are the respective optimal means. Put
$$
 r=\sqrt{x},\quad z=\sqrt n\,r,\quad F_n(r)=V_n(r^2),\quad
 u(z)=v(z^2),\quad W_n(r)=u(\sqrt n\,r).
$$
For a width $0\le d\le r$ define
$$
 p_d=2rd-d^2,\qquad K_d f(r)=(1-p_d)f(r)+\int_{r-d}^r2s f(s)\,ds .
$$
With $n$ observations in continuation, one step chooses the maximizing width $h$ for $p_d+K_d F_n$. Its endpoint solves $F_n(r)-F_n(r-h)=1$ with $h=r$ when the entire interval is acceptable. Similarly let $\ell$ maximize the step on $W_n$; then $H(z)=\sqrt n\,\ell$ satisfies $u(z)-u(z-H)=1$ or $H=z$ under the same cap. Use
$$
 g(z,y)=1+u(z-y)-u(z),\qquad
 G(f;r)=\int_0^r2s(1+f(s)-f(r))_+^2\,ds,\qquad
 a_n(r)=F_{n+1}(r)-F_n(r).
$$
The Bellman rule in Mean is optimal among all adapted policies; ties have probability zero since the means are strictly increasing on positive residual states for positive continuation horizons, and at zero horizon all eligible marks have positive gain. For the discrete assertion use Mean (5) on $x\le1$, and for the Poisson one use Mean (4). To see optimality in continuous time, follow the Bellman choice for up to $j$ eligible arrivals, updating the eligible interval after each choice. Iterating the first-eligible-arrival equation leaves at most $\mathbb E(N_t-j)_+$ in expected continuation reward, where $N_t$ is the total Poisson count (condition at the $j$th eligible arrival). The same iteration bounds arbitrary strategies from above, since ineligible observations convey no information about future arrivals and at most allow randomization. Thus the Bellman rule attains the supremum; choosing a strictly inferior action with positive probability would lose positive expected value. In particular the variances are unambiguous.

Conditioning on the next observation gives, with $\mathcal B_n(r)=B_n(r^2)$,
$$
 \mathcal B_{n+1}=K_h\mathcal B_n+G(F_n;r)-a_n(r)^2,\qquad
 \mathcal B_0=0 .                                                 \tag{3}
$$
Indeed the conditional mean differs from $F_n(r)$ by the nonnegative accepted gain, of expectation $a_n(r)$. The continuous-time analogue is
$$
 b'(z)=4\int_0^{H(z)}
   \big[b(z-y)-b(z)+g(z,y)^2\big](1-y/z)\,dy,\qquad b(0)=0 .       \tag{4}
$$
For detail, the Poisson raw second moment $m(t)=b(\sqrt t)+v(t)^2$ is locally bounded by $\mathbb E N_t^2$. First-arrival conditioning expresses it as the convolution from 0 to $t$ of $e^{-(t-s)}$ with
$$
 m(s)+\int_0^1 {\bf1}_{1+v(sq)>v(s)}
          [m(sq)-m(s)+1+2v(sq)]\,dq.
$$
This first gives continuity, then differentiability by continuity of the integrand after integration in $q$ (the tie set is null). Subtract the derivative of $v(t)^2$ using Mean (4), and set $t=z^2$, $q=(1-y/z)^2$, to obtain (4). In particular for $b_n^0(r)=b(\sqrt n\,r)$, extending the index to positive real values,
$$
 \partial_n b_n^0=K_\ell b_n^0-b_n^0+G(W_n;r).                  \tag{5}
$$

We record the needed Poisson estimates, including an error smaller than the fixed-sample logarithmic correction. Write $A=\sqrt2$, $H_0=1/A$. Mean (13)–(14) give
$$
 u'=A-\frac1{6z}+O(z^{-2}),\qquad u''=\frac1{6z^2}+O(z^{-3}),
 \qquad H=H_0+\frac1{12z}+O(z^{-2}).                            \tag{6}
$$
The endpoint expansion follows by integrating $u'$ over the bounded width. Also
$$
 H'=O(z^{-2}),\quad H''=O(z^{-2}),\qquad
 u'''=O(z^{-3}),\quad u''''=O(z^{-3}) .                         \tag{7}
$$
Indeed $H'=1-u'(z)/u'(z-H)$ and the bounds on $H',H''$ follow from (6). In Mean (14) the integrand divided by 4 is
$g_z(1-y/z)+g\,y/z^2$, using $g_z=u'(z-y)-u'(z)$. On bounded $y$, $g_z=O(z^{-2})$ and $g_{zz}=O(z^{-3})$ by (6). Differentiating the integral once gives $u'''=O(z^{-3})$ since the endpoint contribution is $O(z^{-4})$. Now $g_{zzz}=O(z^{-3})$ as well. Differentiating again gives the stated fourth-derivative bound: the first integrand and its $y$-derivative are $O(z^{-2})$, so all boundary terms are $O(z^{-4})$ or smaller. These differentiations are valid successively for sufficiently large $z$ since $z-H(z)\to\infty$.

For the variance use $b_0(z)=Az/3+(\log z)/36$ as a trial at large $z$ (not the zero-time value). Then
$$
 b(z)=b_0(z)+c_2+O(z^{-1}),\quad b'(z)=b_0'(z)+O(z^{-2}),
 \qquad b''(z)=O(z^{-2}).                                       \tag{8}
$$
To check the first two statements, substitute $b_0$ into (4) and set $g_0=1-Ay$.
The constant and $1/z$ coefficients of the right hand side are
$$
 4\int_0^{H_0}(-Ay/3+g_0^2)\,dy=A/3,\qquad
 4\int_0^{H_0}
 \left[-y/36+yg_0/3-y(-Ay/3+g_0^2)\right]dy
       -\frac{4}{3\cdot12}=\frac1{36}.
$$
The boundary correction uses (6) and the value $-1/3$ of the leading integrand at $H_0$; the remaining error is $O(z^{-2})$ by uniform expansions on bounded $y$. Subtracting the trial equation from (4), Mean's bounded-delay estimate (11) with exponent 2 applies to $b-b_0$: the kernel is $4(1-y/z){\bf1}_{y<H(z)}$ on a fixed bounded interval. This gives the constant and first-derivative estimates in (8). Differentiation of (4) now gives the last estimate since $b'(z-y)-b'(z)=O(z^{-2})$, $g_z=O(z^{-2})$ and $H'=O(z^{-2})$.

## 3. Compact states, including the switch of regimes

We will bound
$$
 D_n=F_n',\qquad R_n=W_n'=\sqrt n\,u'(z),\qquad
 Q_n=F_n'',\qquad J_n=W_n''=n u''(z)
$$
in radial coordinates. First derivatives at endpoints are one-sided; discrete second derivatives and their bounds are understood almost everywhere. In fact $V_n$ is continuously differentiable on $[0,1]$ with Lipschitz derivative. For a nonzero continuation $V_n$, its acceptance width in the cost coordinate $x$ equals $x$ if $V_n(x)\le1$ and otherwise
$x-V_n^{-1}(V_n(x)-1)$. Since $V_n$ is concave and strictly increasing with derivative at least 1 for $n\ge1$ by Mean (5), the width is continuous and has derivative in $[0,1]$ on either side of the switch. This establishes the regularity claim inductively by Mean (5), starting from $V_0=0$ with the full width. Also $v$ is twice continuously differentiable on compact intervals: differentiate Mean (4) using the null tie set and continuity of $v'$.

For each fixed $T$, uniformly for $nr^2\le T$,
$$
 |D_n-R_n|=O_T(n^{-1/2}),\qquad
 |Q_n-J_n|=O_T(1),\qquad
 |\mathcal B_n-b_n^0|=O_T(1/n).                                \tag{9}
$$
Here and below all estimates need only hold for positive $n$. We give the argument because controlling the second derivative by merely differentiating an approximation of the values would be invalid.

Take a large integer $N\ge 2T$, $0\le s\le T$, $0\le j\le N$, $a_j=j/N$. Use
$$
 w_j(s)=V_j(s/N),\quad p_j(s)=\partial_s w_j(s),\quad
 w(a,s)=v(as),\quad p(a,s)=\partial_s w(a,s).
$$
Mean (6) gives $\|w_j-w(a_j,\cdot)\|_\infty=O_T(1/N)$. Denote by $\delta(p;s)$ the width $d$ for which $\int_{s-d}^s p=1$, or $s$ when the full integral is at most 1. Write $\delta_j,\delta(a)$ for these widths on the two trajectories, suppressing $s$. From Mean (5) and the corresponding derivative of $\partial_a w=\mathcal L w$ in Mean §2,
$$
 p_{j+1}=p_j+N^{-1}(1-\delta_j p_j),\qquad
 \partial_a p=1-\delta(a)p,                                    \tag{10}
$$
with zero initial data. In both cases
$c_T a\le p\le a$ at time $a$ for some $c_T>0$: in the discrete case use
$(1-T/N)^N\ge e^{-2T}$, and in continuous time use $\delta\le T$.

Widths are Lipschitz in the uniform distance of any two profiles in (10), with constant depending only on $T$. If both widths are full this is immediate. Otherwise take the shorter width; the corresponding profile integrates to one there, so its time is at least $1/T$, and its minimum on $[0,T]$ is at least $c_T/T$. The other profile integrates to at most one on its own longer interval. Subtracting the integrals there bounds the excess length by $T^2/c_T$ times the uniform profile difference. In particular $\delta(a)$ is uniformly Lipschitz in $a$ by (10). Comparing each step of (10) with the integrated differential equation gives an error recurrence
$e_{j+1}\le(1+C_T/N)e_j+C_T/N^2$ in sup norm. Thus
$$
 \|p_j-p(a_j,\cdot)\|_\infty=O_T(1/N),\qquad
 |\delta_j-\delta(a_j)|=O_T(1/N).                              \tag{11}
$$

For $q=\partial_s p$, differentiate (10). The updates for $q$ have right hand side
$-\delta q-\delta_s p$ in place of $1-\delta p$, where
$$
 \delta_s=
 \begin{cases}
 1,& w<1,\\
 1-p(s)/p(s-\delta),&w>1.
 \end{cases}                                                    \tag{12}
$$
The same formula uses $w_j,p_j$ for the iterates. It follows by differentiating the width identity, and $0\le\delta_s\le1$ by concavity. At the single possible equality in $s$ for a discrete step we need no derivative. For each fixed $s$, equality in continuous time occurs at most once in $a$; the differentiated continuous equation holds in integral form by dominated differentiation of (10) integrated in $a$ (widths are 1-Lipschitz in $s$ and $p_s$ is bounded). Thus $q(a,s)$ is uniformly Lipschitz in $a$.

When the two profiles are on the same side of the switch at $a_j$, their width derivatives differ by $O_T(1/N)$: this follows from (11) in the interior, where the denominator is bounded below by $c_T/T$ and the continuous profile is Lipschitz in $s$. Along the continuous trajectory (12) is uniformly Lipschitz in $a$ on each side. For each fixed $s$ there are at most $O_T(1)$ indices at which the regimes can differ, including steps containing a continuous switch. Indeed then $|v(a_j s)-1|\le C_T/N$ by Mean (6) and the bound on $v'$. This requires $s\ge1/2$ for large $N$ and the time derivative $s v'(as)$ is bounded below by a positive constant there. Consequently the absolute errors of the $q$ iterates at that $s$ obey the same recurrence as for $p$ except that $O_T(1)$ steps may have additive error $O_T(1/N)$ instead of $O_T(1/N^2)$. The bound remains $O_T(1/N)$, uniformly outside the finitely many discrete switch points. With $j=N$ and $s=Nr^2$, multiplication by $2Nr$ gives the first assertion of (9), and the combination $2N p+4N^2r^2 q$ gives the second.

Finally in these variables $\beta(a,s)=b(\sqrt{as})$ satisfies
$$
 \partial_a\beta(a,s)=\int_{s-\delta(a)}^s
  [\beta(a,y)-\beta(a,s)+(1+w(a,y)-w(a,s))^2]\,dy,
$$
by (4), also at $a=0$ by continuity. The right hand side is uniformly bounded on this compact set and then Lipschitz in $a$, by (10)–(11) and boundedness of the Poisson moments. For $B_j(s/N)$, (3) gives exactly the forward Euler step with $w_j,\delta_j$ in place of $w,\delta(a_j)$, apart from subtracting a squared gain expectation at most $T^2/N^2$. The width and value errors are $O_T(1/N)$; the integral is $2T$-Lipschitz in its variance profile. The same sup-error iteration proves the last assertion of (9).

## 4. A positive comparison for the radial derivative

All remaining estimates are uniform as $z=\sqrt n\,r$ tends to infinity with $0<r\le1$; thus $z^2\le n$. Use $L=1+\log z$ and $\kappa=A/8$. We show
$$
 D_n-R_n=\frac{1}{\sqrt n}\left(\kappa\log z+O(1)\right).
                                                               \tag{13}
$$
Mean (8)–(9) give $D_n,R_n\sim A\sqrt n$ and $h,\ell=H_0 n^{-1/2}(1+O(z^{-1/8}))$. All these widths are interior. The exact recursions, using Mean (5) and the continuous version of (10), are
$$
 D_{n+1}=2r+(1-p_h)D_n,\qquad
 R_n+\partial_n R_n=2r+(1-p_\ell)R_n .
$$
Put $\epsilon_n=D_n-R_n$ and let $\overline R$ be the average of $R_n$ between $r-h$ and $r-\ell$ (the point value if equal). Subtract the width equations to get
$$
 (\ell-h)\overline R=\int_{r-h}^r\epsilon_n(s)\,ds.
$$
It follows that
$$
 \epsilon_{n+1}=\mathcal D_n\epsilon_n+S_n,\qquad
 \mathcal D_n f=(1-p_h)f(r)+c_n\int_{r-h}^r f(s)\,ds,\qquad
 c_n=(2r-h-\ell)R_n(r)/\overline R,                            \tag{14}
$$
where $S_n=R_n+\partial_n R_n-R_{n+1}$. This kernel is positive. By (6)–(7),
$$
 \partial_n^2 R_n=\frac{-u'(z)+zu''(z)+z^2u'''(z)}{4 n^{3/2}},
 \qquad S_n=n^{-3/2}\big(\kappa+O(1/z)\big).
$$
The second estimate follows by integrating $-\partial_n^2 R_n$ over a unit step with triangular weight, as in Mean (16).

Since $R_n(r)/\overline R=1+O(z^{-2})$ by (6), the total mass and first displacement moment of $\mathcal D_n$ are
$$
 1-h\ell+O(1/(nz))=1-\frac{1+O(z^{-1/8})}{2n},
 \qquad c_n h^2/2=\frac r{2n}(1+O(z^{-1/8})).
$$
For $M_n^f=n^{-1/2} f(z)$ with $f=\kappa\log z$ or $1-z^{-1/16}$, Taylor expansion gives
$$
 M_{n+1}^f-\mathcal D_n M_n^f
   =n^{-3/2}\big[z f'(z)+O(L z^{-1/8})\big].                    \tag{15}
$$
In fact the time increment has leading term $(zf'-f)/(2n^{3/2})$ with error $O(L n^{-5/2})$. The lost mass contributes $f/(2n^{3/2})$ up to the displayed error, and the first displacement contributes $zf'/(2n^{3/2})$ since $\partial_r M_n^f=f'(z)$. The second spatial derivative is $O(\sqrt n L/z^2)$, multiplied by $O(rh^3)$, which also suffices.

For the logarithmic test the drift (15) matches $S_n$ up to $O(n^{-3/2}L z^{-1/8})$. For the second test it is at least $z^{-1/16}/(32 n^{3/2})$ for large $z$. Thus the first test plus and minus a fixed multiple of the second bounds $\epsilon_n$ from above and below. Explicitly choose $Z>4$ so these drift comparisons hold on $z\ge Z$ and $\sqrt n\,h,\sqrt n\,\ell\le2$ there. Match the bounds on $Z\le z\le2Z$ by (9), increasing the fixed multiple to cover any finitely many small $n$ as well. Induct in $n$ using the positive kernel in (14): for $\sqrt{n+1}\,r>2Z$ the preceding interval has $\sqrt n\,s\ge Z$. This proves (13). In particular
$$
 |h-\ell|=O(L n^{-3/2}),\qquad
 \sqrt n\,h=H_0+1/(12z)+O(z^{-2}+L/n) .                       \tag{16}
$$

## 5. Local oscillation of the derivative error

We claim the stronger regularity bound
$$
 |Q_n-J_n|=O(L^2/z)\quad\text{almost everywhere}.               \tag{17}
$$
In particular (13) can be used locally to better precision than its unknown bounded term: for $0\le y\le2$,
$$
 \epsilon_n(r-y/\sqrt n)=\epsilon_n(r)+O(L^2/(\sqrt n\, z)).        \tag{18}
$$
This follows from (17) by absolute continuity.

To prove (17), put $q_h=D_n(r)/D_n(r-h)$, $q_\ell=R_n(r)/R_n(r-\ell)$, distinguishing the two by the continuation used even if the widths coincide. Define
$$
 \mathcal Q_{d,q} f=(1-p_d)f(r)+
    2\int_{r-d}^r\big[(r-d)q-(s-r+d)\big]f(s)\,ds .
$$
Differentiating the discrete recursion and the continuous one-step expression above (14) gives
$$
 Q_{n+1}=\mathcal Q_{h,q_h} Q_n,\qquad
 J_n+\partial_n J_n=\mathcal Q_{\ell,q_\ell} J_n.                 \tag{19}
$$
Indeed the derivative of $r-h$ is $q_h$, and
$hD_n(r)-1=\int_{r-h}^r(s-r+h)Q_n(s)\,ds$ by integration by parts. The remaining contribution after the term $(1-p_h)Q_n$ is
$2-2hD_n(r)+2(r-h)q_h(D_n(r)-D_n(r-h))$, giving (19). The continuous equation follows identically.

By (6), (13), (16) and the derivative bound for $R_n$ on the short interval,
$$
 q_\ell=1+O(z^{-2}),\qquad
 q_h-q_\ell=O(L/n),\qquad q_h=1+O(L/z^2).                       \tag{20}
$$
For example $|R_n(r-h)-R_n(r-\ell)|=O((n/z^2)|h-\ell|)$, and the denominators have size comparable to $\sqrt n$. Since $h/r=O(1/z)$, $\mathcal Q_n=\mathcal Q_{h,q_h}$ is positive for large $z$.

When applied to $J_n=O(n/z^2)$ the two kernels in (19) differ by $O(L/(nz))$. To see this, their coefficients differ in total variation by
$O(r|h-\ell|+rh|q_h-q_\ell|)=O(zL/n^2)$: use the bound $O(r)$ on the density over the interval mismatch, the expression for $p_d$ at the atom, and the linear integrand on the common interval. Also
$$
 \partial_n^2 J_n=(3z u'''(z)+z^2u''''(z))/(4n)=O(1/(nz))
$$
by (7). Consequently $(Q_{n+1}-J_{n+1})-\mathcal Q_n(Q_n-J_n)=O(L/(nz))$.

The kernel $\mathcal Q_n$ has mass
$1-2h^2+2(r-h)h(q_h-1)=1-1/n+O(L/(nz))$ by (16), (20). Its first displacement moment is
$(r-h)q_h h^2-h^3/3=(r/(2n))(1+O(1/z))$.
For the test $T_n=f(z)/z$, $f(z)=L^2$, we obtain
$$
 T_{n+1}-\mathcal Q_n T_n
     =\frac1{nz}\big[zf'(z)+O(L^3/z)\big]\ge\frac L{nz}
                                                               \tag{21}
$$
for $z$ sufficiently large. Indeed the time increment and first displacement each give $(zf'-f)/(2nz)$ up to the stated error, while the mass deficit gives $f/(nz)$. The time Taylor error is $O(L^2/(n^2 z))$, and the spatial one is $O(rh^3 nL^2/z^3)$ from the second derivative. Since $zf'=2L$, the inequality follows. The induction after (15), now with $\pm C T_n$ and (9), proves (17). The atomic term of the kernel evaluates at the same $r$; in the almost-everywhere induction we may discard the countable union of the exceptional null sets. Integration of the derivative bound in (18) is therefore justified.

## 6. The variance bridge

Set
$$
 Y_n(r)=\mathcal B_n(r)-b_n^0(r)+r^2/2 .
$$
Equations (3) and (5) give
$$
 \begin{aligned}
 Y_{n+1}-K_h Y_n
   &=b_n^0+\partial_n b_n^0-b_{n+1}^0
       +p_h^2/4-a_n^2\\
   &\quad +(K_h-K_\ell)b_n^0+G(F_n;r)-G(W_n;r).                 \tag{22}
 \end{aligned}
$$
The term $p_h^2/4$ comes from $(I-K_h)(r^2/2)$ by integrating the cost drop. The two terms on the second line each contain a policy-discrepancy term of order $z\log z/n^2$; **these cancel**.

For detail put $e=\sqrt n\,\epsilon_n(r)=O(L)$, $a=\sqrt n\,h$ and
$\widetilde g(y)=1+F_n(r-y/\sqrt n)-F_n(r)$ for $0\le y\le2$. Equation (18) gives
$$
 \widetilde g(y)=g(z,y)-\frac{e y}{n}
                     +O\left(\frac{L^2}{nz}\right).
$$
Since $\widetilde g(a)=g(z,H)=0$, $\partial_y g=-A+O(1/z)$, and $a=H_0+O(1/z)$ by (16),
$$
 a-H=-\frac e{2n}+O\left(\frac{L^2}{nz}\right).
$$
Use the directed integral from $H$ to $a$ and (8):
$$
 \begin{aligned}
 (K_h-K_\ell)b_n^0
  &=\frac2n\int_H^a(z-y)\big[b(z-y)-b(z)\big]\,dy\\
  &=\frac{ze}{3n^2}+O(L^2/n^2).
 \end{aligned}
$$
Here $b(z-y)-b(z)=-1/3+O(1/z)$ between those endpoints. For the squared gain use that $t\mapsto t_+^2$ has Lipschitz derivative $2t_+$, and $g(z,y)=1-Ay+O(1/z)$ on this fixed interval. Both positive parts vanish outside it, so
$$
 \begin{aligned}
 G(F_n;r)-G(W_n;r)
 &=\frac2n\int_0^2(z-y)(\widetilde g(y)_+^2-g(z,y)_+^2)\,dy\\
 &=-\frac{4ze}{n^2}\int_0^{H_0}y(1-Ay)\,dy +O(L^2/n^2)\\
 &=-\frac{ze}{3n^2}+O(L^2/n^2).
 \end{aligned}
$$
The quadratic error $O(z e^2/n^3)$ is included since $n\ge z^2$.

The first line of (22) has a nonzero contribution. From (8),
$$
 \partial_n^2 b_n^0=(z^2b''(z)-zb'(z))/(4n^2)
                    =(-Az/3+O(1))/(4n^2),
$$
so the forward-step defect $b_n^0+\partial_n b_n^0-b_{n+1}^0$ equals $Az/(24n^2)+O(n^{-2})$. Moreover
$$
 n p_h=2za-a^2=Az-\frac13+O(L/z),\qquad
 n a_n=\frac{z u'(z)}{2}+O(zL/n)=\frac{Az}2-\frac1{12}+O(L/z).
$$
The first identity uses (16); the second compares the positive gains for $F_n$ and $W_n$, using $|\widetilde g-g|=O(L/n)$ over the bounded interval and the Poisson mean equation. Thus
$p_h^2/4-a_n^2=(-Az/12+O(L))/n^2$. Combining in (22) gives
$$
 Y_{n+1}-K_hY_n
    =\frac z{n^2}\left[-\frac{A}{24}+O(L^2/z)\right].            \tag{23}
$$

For the last step use the two mean barriers in Mean (17):
$L_n^f=(r/\sqrt n)f(z)$ for $f=-(A/24)\log z$ and $f=1-z^{-1/16}$. The first has drift $L_{n+1}^f-K_h L_n^f=(z/n^2)(-A/24+O(Lz^{-1/8}))$ by linearity, and the second has drift at least $z^{1-1/16}/(32 n^2)$ for large $z$. Hence the latter controls the discrepancy in (23). On each fixed band $Z\le z\le2Z$, (9) gives $Y_n=O_Z(1/n)$ including $r^2/2$, so the same positive-kernel induction used for (15) applies. It yields
$$
 Y_n=\frac r{\sqrt n}\left(-\frac A{24}\log z+O(1)\right).
$$
This proves (1), and (8) at $z=\sqrt n$ yields (2).


## 7. Exact checks and scope

Run **python3 -IB verify.py** with Python 3.10 or later and compare **replay.txt**. The checker derives the two Poisson variance slopes in $\mathbb Q(\sqrt2)$, checks the gain and endpoint cancellation and the coefficient in (1), and tests both moment identities for the kernel (19). These algebraic checks do not prove the comparison estimates.

It also encloses $B_n(1)$ at finite horizons using only integer operations. In more detail, divide the residual-budget interval $[0,1]$ into $M=16384$ equal cells. Use the left and right sums of Mean §6 to bound $V_n$ at all endpoints, rounding respectively down and up to multiples of $2^{-48}$. The gain is nondecreasing as a function of the post-choice budget and the two discrete Bellman updates preserve order. Variance bounds are maintained for **entire cells**, without assuming the variance is monotone.

For the state $x$ in cell $i=[i/M,(i+1)/M]$ and post-choice budget $y$ in cell $j$, bound $1+V_n(y)-V_n(x)$ below using the lower endpoint bound for $j$ and the upper endpoint bound for $i$, and above by reversing those choices. For lower integrals use cells $j<i$ with strictly positive lower gain, for upper integrals use $j\le i$ with positive upper gain. These give bounds for $p_h$, the integrated gain $a_n$, and $G(F_n;r)$ by summing respectively the cell lengths, gains and squared gains with their integration weights. All cells in the lower list are affordable and accepted up to null boundaries. For the continuation variance in (3) sum the lower variance bounds over the lower list and add the current lower variance bound times one minus the upper acceptance probability. Use the upper list and upper bounds with one minus the lower acceptance probability for the opposite direction. In subtracting the squared mean gain reverse the two bounds again. Outward rounding and truncating the lower variance bound at zero preserve the enclosure. A separate direct sum checks the prefix-sum implementation on a small grid. These intervals pertain to the mean-optimal policy on the continuous state space, not to the variance of a grid-optimal policy.

The comparison concerns residual intervals with $nx$ large and the optimal policy at each horizon. It does not assert a variance expansion for arbitrary near-optimal policies or a coupling of their output paths. A 13 December 2026 literature check covered fixed-horizon variance, the Poisson variance and control, and the proposed connection in Seksenbayev's §4. No priority claim is made.
