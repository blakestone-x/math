# Radial lines, conditional rotation lists and Mahler measure

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Rotation lists](chord-lists.md) · [Consecutive chords](arcs.md) · [Angle cells](angle-cells.md) · [Checks](check_radial_lists.py) · [Output](radial-lists-results.txt)

## 1. Unrestricted planar bounds

Write $P\subset\mathbb C$ for $n\ge3$ distinct sites, $D_x$ for the number of positive distances from $x$ into $P$, and
$$
                    \rho=\frac1{n^2}\sum_{x\in P}D_x,\qquad N=1/\rho.
$$
Choose a uniform ordered pair of distinct sites $x,y$. On the circle at $x$ through $y$ take $z$ uniformly among the sites of $P$ there. Alternatively take the next target counterclockwise. More generally, in a **window** with integer $1\le j\le N$, use only circles with at least $2j$ targets and take the $d$-th successor for a uniform step $j\le d<2j$. Count unused draws and $z=y$ as misses. The window with $j=1$ gives the next-target experiment.

For each pin $x$ and line $\ell$ through it allow any list of at most $m\ge1$ rotations. The list can depend on all the sites. A hit means that
$$
                  u=\frac{z-x}{y-x}
         \quad\text{is on the list at }(x,\ell),\qquad
                         \ell=\operatorname{bis}(y,z).
$$
We propose the following bounds with absolute constants.
$$
 \boxed{\begin{aligned}
       \Pr_{\rm uniform}(\mathrm{hit})&\ll (m\rho^3)^{1/7},\\
       \Pr_{\rm window}(\mathrm{hit})&\ll (mj\rho^4)^{1/8}.
 \end{aligned}}                                                          \tag{1}
$$
Thus fixed positive success requires $m\gg N^3$ for the uniform target and $m\gg N^4$ for the next target. The previous thresholds in [Rotation lists §1](chord-lists.md) (CL) were $N^2$ and $N^3$. The old bounds can still be preferable for very short lists.

In particular on any failure of the sharp sum bound for [Erdős 604](https://www.erdosproblems.com/604), even lists of size $O(\log^{3/2}(2n))$ in the uniform experiment or $O(\log^2(2n))$ in the next-target experiment have vanishing success. This includes a single global list. There are no algebraicity assumptions here. The key point is that a sampled arm usually lies on a line with few sites, even when the bisector of its two targets has many sites.

### Individual degree and height

Use $e(u)=[\mathbb Q(u):\mathbb Q]$ and Mahler measure $M(u)$, both infinite for transcendental $u$. For an integer $d\ge1$ and real $H\ge1$ put $b_d=d\log(2d)$. For the event
$$
                          e(u)\le d,\qquad M(u)\le H
$$
we obtain, using [Angle cells](angle-cells.md) (AC) as an internal proof candidate,
$$
 \boxed{\begin{aligned}
   \Pr_{\rm uniform}&\ll (d\rho)^{4/5}+(b_d H\rho^3)^{1/7},\\
   \Pr_{\rm window}&\ll (d^2 j\rho^2)^{1/4}+(b_d H j^2\rho^5)^{1/9}.
 \end{aligned}}                                                          \tag{2}
$$
Here and throughout we omit unused draws and the diagonal from the event. One need not specify a containing number field. For example, for $d=N^{o(1)}$ and any fixed $\epsilon>0$, the Mahler cutoffs $N^{3-\epsilon}$ and $N^{5-\epsilon}$ give vanishing success for the uniform and next targets respectively.

For $u\in\mathbb Q(i)$, write $i(1+u)/(1-u)=p/q$ in lowest terms with $q>0$. In this case the half-angle parameter height $\max(|p|,q)$ must exceed $N^{3/2-\epsilon}$ in the uniform experiment and $N^{5/2-\epsilon}/j$ in a window, apart from an event of vanishing probability. Indeed
$$
                  (p^2+q^2)u^2-2(p^2-q^2)u+(p^2+q^2)=0
$$
so $M(u)\le p^2+q^2$. The two roots have modulus one and a reducible case has $u=-1$. The same half-angle cutoffs follow directly from (1) and the short chord estimate in §3, without AC. The exponents improve $4/3$ and $7/3$ in the first row of [Triples of fractions](fraction-triples.md).

## 2. Counting with two different lines

For a real line $L$ put $h_L=|P\cap L|$. We use the Szemerédi–Trotter bounds of CL (6),
$$
     \sum_{h_L\ge T} h_L\ll n^2/T^2+n,\qquad
     \sum_{T\le h_L\le B} h_L^2\ll n^2/T+nB\qquad(T\ge2).
$$
We have $\max_L h_L\le 2\rho n+1$ by looking at the circles of a pin with $D_x\le\rho n$. Also $N^2\ll n$, by choosing two pins with $D_x\le2\rho n$ and intersecting their circle families as in CL §3. Thus the line $L(x,y)$ through the **arm** satisfies
$$
                   \Pr(h_{L(x,y)}>R)\ll 1/R+\rho \qquad(R\ge1).            \tag{3}
$$
Indeed the numerator of this probability is a sum of $h_L(h_L-1)$.

Discard these arms. For fixed $x$, **bisector** $\ell$ through $x$, and $u$ on its list, at most $R$ ordered pairs $y,z$ remain. To see this, write $\omega$ for a unit direction along $\ell$. Reflection in $\ell$ gives
$$
                  u(y-x)=z-x=\omega^2\overline{y-x}.
$$
Consequently $(y-x)/\overline{y-x}=\omega^2/u$, fixing the whole unoriented line $L(x,y)$. The choice of $y$ then determines $z$. Hence there are at most $mR$ hits per incidence $(x,\ell)$.

**Uniform target.** Bisectors with $h_\ell<T$ give at most $n^2 T$ comparisons by counting ordered chords first. The rest give at most $O(mR(n^2/T^2+n))$ hits after (3). Each triple on a circle of size $s$ has mass $1/(n(n-1)s)$. The sum of squared masses including the diagonal is $\rho n^2/(n(n-1))^2$, since each circle gives $s^2$ triples. By Cauchy–Schwarz the probability of a hit is bounded by
$$
             O\left(1/R+\rho+\sqrt{\rho(T+mR/T^2+mR/n)}\right).
$$
In the nontrivial range $m\rho^3\le1$ set $R=(m\rho^3)^{-1/7}$ and $T=\max(2,(mR)^{1/3})$. Then $T\ll N\ll\sqrt n$ and the bound gives (1).

**Window.** First discard bisectors with $h_\ell>\sqrt n$ at probability cost $O(\sqrt\rho)$ by CL (9). Indeed if $g_x$ counts these lines through $x$, then $\sum g_x\ll n$. At most two arcs per pin, radius, step and line occur, by nesting on each open semicircle. Thus the normalized cost is
$$
      \ll n^{-2}\sum_x\min(n,2D_xg_x)
          \ll n^{-2}\sqrt{n\sum_x D_x\sum_x g_x}.
$$
For $T\ge2$ the low bisectors $h_\ell<T$ use each ordered chord at most $T$ times. The crossing bound [Consecutive chords (3)](arcs.md) gives cost $O(T/n+(Tj\rho^2)^{1/3})$ in probability. For $T\le h_\ell\le\sqrt n$ the incidence count above gives cost $O(mR/(jT^2))$, since each triple has probability $1/(n(n-1)j)$.

Write $a=(mj\rho^4)^{1/8}$ and assume $a\le1$. Take $R=1/a$ and $T_*=a^3/(j\rho^2)$. For $T_*\ge2$ put $T=T_*$. Then $T/n\ll Tj\rho^2=a^3$, and $(Tj\rho^2)^{1/3}=mR/(jT^2)=a$. If $T_*<2$, take $T=2$ and count the bisectors with $h_\ell=1$ directly at cost $O(1/j)$. Here $mR/j=aT_*^2\le4a$ and $mR\ge1$. Finally $\sqrt\rho\le a$, proving (1) throughout.

### Conditional entropy

For the uniform and next-target rules use $z=y$ on a singleton, and define $\ell$ to be a special symbol on every diagonal draw. With natural logarithms we have
$$
       H(u\mid x,\ell)\ge
       \begin{cases}
               3\log N-O(1)&\text{uniform},\\
               4\log N-O(1)&\text{next target}.
       \end{cases}                                                       \tag{4}
$$
Indeed let $p$ be the conditional probability of the realized $u$ at the observed $x,\ell$. Write $b=3$ or $4$ respectively. For $0\le t\le b\log N$, at each incidence there are at most $N^b e^{-t}$ values of conditional probability at least $e^t N^{-b}$. Their total probability by (1) is $O(e^{-t/8}+\rho)$ including diagonals, which alone cost $O(\rho)$. Integration bounds the expected positive part of $b\log N+\log p$ by an absolute constant. This proves (4).

## 3. Counting rotations of bounded relative height in an arc

For a number field $K\subset\mathbb C$ of degree $D$ put $\mathcal H_K(u)=\exp(Dh(u))$, with $h$ the absolute logarithmic Weil height. Thus $\mathcal H_K(u)=M(u)^{D/e(u)}$ on $K$. For an arc $I$ of the unit circle of length $s$ and $H\ge1$,
$$
       |\{u\in K\cap I:\mathcal H_K(u)\le H\}|
                      \ll D\log(2D)(1+sH).                               \tag{5}
$$
More generally the same bound holds for any family of unit complex numbers in $I$ whose **pairwise quotients** all lie in $K$ and have $\mathcal H_K$ at most $H^2$. Multiplication of the family by a common unit complex number allows us to assume it lies in $K$. The first claim follows by submultiplicativity. The factor in $D$ is useful even when $D$ grows with $N$.

If $K\subset\mathbb R$, the family after multiplication has size at most two. Otherwise take $r\ge2$ distinct members $u_1,\ldots,u_r$ in an arc of diameter $\delta_0$. Use the product formula on the Vandermonde product $\prod_{i<j}(u_i-u_j)$. At any place $v$ divide the absolute value of each factor by $\max(|u_i|_v,|u_j|_v)$. Use the usual absolute values extending those on $\mathbb Q$ with local degrees as weights. Across all places the product of the divisors for that factor is $\mathcal H_K(u_i/u_j)$ by the product formula for $u_j$. Hence the resulting product is at least $H^{-r(r-1)}$.

Each finite place contributes at most one. The given complex embedding together with its conjugate contributes at most $\delta_0^{r(r-1)}$. At every other embedding the normalized product is at most $r!$ by expanding the determinant. Indeed, after sorting the moduli in increasing order $a_1\le\cdots\le a_r$, each term is at most $\prod_i a_i^{i-1}$, precisely the product of the divisors. We have proved
$$
            H^{-r(r-1)}\le \delta_0^{r(r-1)} (r!)^{D-2}.                  \tag{6}
$$
Take $r=\lceil 10D\log(2D)\rceil$. Since $D\log r/(r-1)$ is bounded, every such cluster has diameter at least $c/H$ for an absolute $c>0$. Covering $I$ by $O(1+sH)$ shorter arcs proves (5).

For a window we can usually use a short arc. For any $R\ge1$,
$$
                    \Pr_{\rm window}(|1-u|>R j\rho)\ll 1/R .               \tag{7}
$$
The sum of the traversed angles at step $d$ on a circle is $2\pi d$, and $|1-u|$ is at most the angle traversed. Sum over steps and all $\rho n^2$ circles, then divide by $n(n-1)j$. This proves (7). In particular for the Gaussian assertion of §1 with cutoff $B=N^{5/2-\epsilon}/j$, we may restrict to $|1-u|\le Rj\rho$ at this loss. Since $|1-u|=2q/\sqrt{p^2+q^2}$, the number of possible parameters is $O(Rj\rho B^2)$ when $B\ge1$, by counting numerators and positive denominators. Use (1) and let $R$ grow after $N$. The uniform case uses just $O(B^2)$ choices with $B=N^{3/2-\epsilon}$.

### A pairwise test with local choices of fields

Suppose at each $(x,\ell)$ we take an arbitrary family of rotations and a number field $K$ of degree at most $d$, both allowed to vary with the incidence. Require for every pair $u,v$ in that family that
$$
                u/v\in K,\qquad \mathcal H_K(u/v)\le H^2 .
$$
We do not assume algebraicity of a single member. For fixed positive success probability, the necessary bounds are
$$
     b_d H\gg N^3\quad\text{in the uniform experiment},\qquad
     b_d(1+Hj/N)\gg N^4/j\quad\text{in a window},
$$
with constants depending on the success probability. Indeed (5) gives a list at each incidence to which (1) applies. In a window first use (7) with a sufficiently large fixed $R$ and restrict the lists to the corresponding arc of length $O_R(j/N)$. For example, for $d=N^{o(1)}$ the pairwise height ceiling $H^2$ must be at least $N^{6-o(1)}$ or $N^{10-o(1)}/j^4$, respectively. The pairwise requirement differs from a bound on just some fraction of the quotients.

## 4. Removing the choice of field in the height test

It suffices to take $\rho$ sufficiently small. Set $B=\{x:D_x\le n/10\}$. For distinct $p,q\in B$ define
$$
    w_a=(a-p)/(q-p),\qquad K_B=\mathbb Q(w_a,\overline{w_a}:a\in B),
                            \qquad D=[K_B:\mathbb Q].
$$
Here $D$ may be infinite. The probability of a triple with any site outside $B$ is $O(\rho)$ by uniformity of the three marginals. For a window, on unused draws one may set $z=y$ when verifying this uniformity. On triples inside $B$ we have $u\in K_B$.

**Degree.** When $D>d$ we have
$$
     \Pr(e(u)\le d)\ll
       \begin{cases}
          (d\rho)^{4/5}&\text{uniform},\\
          (d^2 j\rho^2)^{1/4}&\text{window}.
       \end{cases}                                                       \tag{8}
$$
The first bound is AC (1). We give the extension of the last argument in AC §4 to windows. It only needs the line argument of AC and [Sampled rotations §5](sampled-rotations.md).

At each embedding $\nu:K_B\to\mathbb C$ distinct from the identity take
$$
                v_a=(w_a,\nu(w_a),\overline{\nu(\overline{w_a})}).
$$
For a triple in $B$, $\nu(u)=u$ implies that $v_x,v_y,v_z$ lie on one complex line, since $\bar u=1/u$. Each such line contains at most $8\rho n+2$ sites by AC (4). By complex Szemerédi–Trotter after generic projection, the number of ordered pairs on lines of population above $T\ge2$ is $O(n^2/T+\rho n^2)$, just as in AC §4.

As in AC, for any $u\in K_B$ of degree $e\le d$ the probability of $\nu(u)=u$ is at least $1/(2d)$ under a common choice of random embedding. For finite $D$ choose it uniformly among nonidentity embeddings, giving $(D/e-1)/(D-1)$ by separability. For infinite $D$ take a nontrivial embedding fixing the relative algebraic subfield by moving one transcendence basis element and extending into $\mathbb C$.

On the relevant triples first consider those for which agreement on a line of population above $T$ has probability at least $1/(4d)$. They cost $O(d/T+d\rho)$ by averaging the ordered pair bound for $x,y$. For all others agreement on a line of population at most $T$ has probability at least $1/(4d)$. For fixed $y,z$ at most $T$ pins can give this latter event for a single embedding, using the line through $v_y,v_z$. Thus at most $4dT$ such triples share an ordered chord. By the crossing estimate used in §2 they cost
$$
                       O\big(dT/n+(dTj\rho^2)^{1/3}\big).
$$
Take $T=(d^2/(j\rho^2))^{1/4}$, at least two for sufficiently small $\rho$. In the nontrivial range $d^2j\rho^2\le1$ we have $T^2\le N^2\ll n$. Substitution proves (8).

**Mahler measure.** If $D\le d$, apply (8) with $D-1$ in place of $d$ when $D>1$. Thus except at the probability cost in (8) and that of leaving $B$, we may take $\mathbb Q(u)=K_B$, also for $D=1$. Consequently
$$
                         M(u)=\mathcal H_{K_B}(u).
$$
Use (5) on the whole circle in the uniform experiment. Formula (1) with $m\ll b_d H$ yields the first line of (2). For the window apply (7) and (5) on the arc $|1-u|\le Rj\rho$ of length $O(Rj\rho)$. Beyond the first term of (2) the resulting cost is
$$
       \ll 1/R+(b_d j\rho^4)^{1/8}+(b_d H R j^2\rho^5)^{1/8}.
$$
The middle term is absorbed by $(d^2j\rho^2)^{1/4}$ since $b_d\ll d^4$. Taking $R=(b_d H j^2\rho^5)^{-1/9}$ whenever this is at least one proves the second line.

## 5. Two rotations and the height of their quotient

The argument using (5) concerned lists with **all** pairwise quotients small. Here we rule out even a positive density of such pairs for the following experiments. We use (1) and positivity of kernels at the places of a number field.

Take independent copies $u,v$ of the rotation in the same sampling rule of §1. Alternatively, first draw the incidence $(x,\ell)$ with its actual law, and then draw $u,v$ independently with the conditional law at this incidence. Use a single dummy symbol for unused and diagonal outcomes and count the pair as a miss if either draw is dummy. Fix $0<\epsilon<1$. For **any** number field $K\subset\mathbb C$ of degree $D=N^{o(1)}$, as $N\to\infty$ we have
$$
     \Pr\left(u/v\in K,\ \mathcal H_K(u/v)\le M_*\right)=o(1),\qquad
     M_*=\begin{cases}
              N^{6-\epsilon}&\text{uniform},\\
              N^{10-\epsilon}/j^4&\text{window}.
          \end{cases}                                                     \tag{9}
$$
In the conditional experiment $K$ may even depend on $(x,\ell)$, with the degree bound uniform. Neither $u$ nor $v$ individually has to lie in a number field.

For **independent uniform-circle draws** we also obtain
$$
         \Pr\big(e(u/v)\le d,\ M(u/v)\le N^{6-\epsilon}\big)=o(1)
                         \quad(d=N^{o(1)}).                              \tag{10}
$$
Here neither a field nor individual degree bounds on $u,v$ are required. In (9) for the other experiments we use the height in the stated field, potentially larger than the Mahler measure.

### A local estimate in a short arc

On unit complex numbers use the kernel
$$
       L_t(u,v)=1_{\{u/v\in K\}}\mathcal H_K(u/v)^{-t},\qquad t>0 ,
$$
interpreted as zero outside the indicated relation. It is positive semidefinite on any finite set. Indeed the matrix splits into blocks by the equivalence relation $u/v\in K$. In a block rotate everything into $K$ by dividing by one representative. Put $a(u,v)=\log\mathcal H_K(u/v)$ within the block. The product formula gives
$$
     a(u,v)=\tfrac12\sum_w d_w
                 \big|\log|u|_w-\log|v|_w\big|,
$$
where $d_w$ are the local degrees, and for this finite set only finitely many places contribute. The kernel $e^{-b|s-s'|}$ for real numbers and $b>0$ is positive semidefinite. It is the inner product of the functions $\sqrt{2b}\,e^{-b(s-y)}1_{y\le s}$ of $y$ in $L^2(\mathbb R)$. Multiply these kernels using the Schur product theorem to get $L_t$ on a block.

For any probability law $p$ on a single block within an arc of diameter at most $0<l<1$, let $Z=\mathbb E L_t(u,v)$ under two independent draws from $p$, $T=\sum p(u)^2$, and $A=2\log(1/l)$. We claim
$$
             Z\le e^{1+t}l^{2t}+ t\big(A+D\log(D+1)\big) T .               \tag{11}
$$
We only need the range $A\ge 2$. If $K\subset\mathbb R$ the arc has just one member in a given nonempty block, and (11) follows from $e^{1-t(A-1)}+tA\ge1$.

Otherwise, for distinct $u,v$ in the rotated block write the product formula for $u-v$ with the divisors of §3. At finite places the normalized distances are at most one. At the physical embedding and its conjugate they are at most $l$. For each other embedding $\sigma$ put
$$
  s_u=\log|\sigma(u)|,\quad \phi_u=\arg\sigma(u),\quad
  z_{uv}=\exp(-|s_u-s_v|+i(\phi_u-\phi_v)).
$$
The normalized distance is $|1-z_{uv}|$. Put $r=D/(D+1)$. Since
$|1-rz|^2\ge r|1-z|^2$ for $|z|\le1$, we get
$$
    a(u,v)\ge A-1+\sum_\sigma \Psi_\sigma(u,v),
    \qquad \Psi_\sigma(u,v)=-\log|1-rz_{uv}| ,
$$
summing over the other embeddings with both members of each remaining complex pair counted. The total loss is at most $-(D/2)\log r\le1$. Each kernel $\Psi_\sigma$, now including its diagonal, is positive semidefinite by the expansion
$$
       \Psi_\sigma(u,v)=\sum_{k\ge1}\frac{r^k}{k}
          e^{-k|s_u-s_v|}\cos(k(\phi_u-\phi_v)).
$$
Indeed the cosine is a real inner product, and the series converges absolutely. Its diagonal is $\log(D+1)$.

Multiply by $L_t$ and average. The products $L_t\Psi_\sigma$ are positive semidefinite, so the only possible loss from them comes from removing the diagonal. Thus
$$
        (A-1)Z-\big(A+D\log(D+1)\big)T
           \le \mathbb E L_t a
           =t^{-1}\mathbb E[-L_t\log L_t]
           \le t^{-1} Z\log(1/Z)
$$
by concavity. If $Z>e^{1-t(A-1)}$, rearrangement gives $Z\le t(A+D\log(D+1))T$. This proves (11).

### Averaging over bins and incidences

Put $\gamma=\epsilon/8$, $t=\gamma/256$. In the window restrict both rotations to $|1-u|\le N^\gamma j/N$ and the same condition on $v$, losing $O(N^{-\gamma})$ by (7) and the marginals. In the uniform case use the whole circle. Partition the relevant arc into intervals of lengths at most
$$
       l=\begin{cases}
              N^{-3+\gamma}&\text{uniform},\\
              j^2 N^{-5+2\gamma}&\text{window}.
          \end{cases}
$$
We need at most $O(N^{3-\gamma})$ or $O(N^{4-\gamma}/j)$ intervals respectively. Keep the restricted law as a subprobability, dropping dummy outcomes as well.

At a fixed incidence let $p$ be the subprobability obtained by restricting its conditional law in this way. Write $p_c$ for the total mass on block $c$ and $p_{cI}$ for the mass on this block in interval $I$. Since $L_t$ is positive semidefinite, the quadratic form of a convex mixture is at most the same mixture of quadratic forms. Applying this inside each nonempty block to the distribution over intervals, we obtain
$$
              \sum_{u,v}p(u)p(v)L_t(u,v)\le\sum_{c,I}p_c p_{cI} Z_{cI},
$$
where $Z_{cI}$ uses the normalized conditional law in the cell, and empty cells are omitted. The coefficients sum to at most one. For the diagonal term of (11) we have
$$
         \sum_{c,I}p_c p_{cI} T_{cI}
          \le\sum_{c,I}p_c\max_{u\in c\cap I}p(u)
          \le\sum_I\max_{u\in I}p(u)
$$
with empty maxima taken as zero. Averaged over the actual incidences, the last expression is $O(N^{-\gamma/8})$ by (1), listing one maximizing rotation in each interval. This application uses the permission to vary the list with the incidence. For globally independent draws and one common $K$, apply convexity of the same quadratic form once more to the mixture over incidences.

Using (11) and $A=O(\log N)$, the probability in (9) is therefore at most
$$
 O\left(N^{-\gamma}+M_*^t
       \big(l^{2t}+(\log N+D\log(2D))N^{-\gamma/8}\big)\right).
$$
Use the maximum allowed degree in this bound if the fields vary. Here $M_* l^2\le N^{-\epsilon+4\gamma}$ and $M_*^t\le N^{10\gamma/256}$. This tends to zero, proving (9).

### Generating the field in the independent uniform experiment

Use $K_B,D$ from §4. For a fixed nonidentity embedding $\nu$ of $K_B$, take the subprobability on $u$ from uniform-circle draws with all sites in $B$, temporarily including diagonals. The largest atom of $\nu(u)/u$ under this measure is at most its mass at one. Indeed fix the pin in $B$ and the radius. Conditional on this information, $y,z$ are independent and uniform on that circle. Restrict both to $B$, and on a nonempty restricted circle choose a reference target $b$. Then $u$ is a quotient of two independent copies of $(a-x)/(b-x)$ for the uniform restricted target $a$. The same quotient structure holds after applying $w\mapsto\nu(w)/w$. The mass of a quotient of independent identically distributed nonzero variables at any value is bounded by its mass at one, by Cauchy–Schwarz on the atom probabilities. The bound persists after mixing, with the weights for the restriction included.

By AC (8) with thresholds $H=1$ and $L=\rho^{-1/4}$, this mass at one is $O(\rho^{3/4})$ for each fixed embedding. Consequently for two globally independent draws the probability of agreement $\nu(u/v)=u/v$ within $B$ is $O(\rho^{3/4})$, by comparing the two values of $\nu(w)/w$. Outside $B$ the two draws together cost $O(\rho)$.

If $D>d$, average over the embeddings in §4. The probability of $e(u/v)\le d$ is $O(d\rho^{3/4}+\rho)=o(1)$. If $D\le d$, except at this same cost $u/v$ generates $K_B$, by using $D-1$ in place of $d$ when $D>1$. Its Mahler measure is then $\mathcal H_{K_B}(u/v)$ and (9) proves (10).

## 6. Scope and verification

For one global list of $m$ rotations write $k=\log(2m)$. In the range $\log(2n)\ge C_\delta k^3$ for sufficiently large $C_\delta$, [Dilate height (7)–(8)](dilate-height.md) proposes that fixed positive uniform success $\delta$ forces $D\ll_\delta k$ and that, after losing less than $\delta/2$ in probability, hits have $D h(u)\ll_\delta k$. If $m$ is polynomial in $N$, (2) now forces
$$
           (3-o(1))\log N\le D h(u)\ll_\delta k
$$
on a fixed positive fraction of the draws as $N\to\infty$. Indeed one may take $d\ll_\delta k$ and $H=N^3/(\log N)^3$ in (2), and keep only triples inside $B$. These height restrictions do not imply that any such short list exists. The unrestricted question remains open.

Run the [finite checks](check_radial_lists.py) against the [saved output](radial-lists-results.txt). They test the radial lines including opposite directions, the two sampling masses and the split into low and high bisectors, together with the product and determinant inequalities, positive kernels and interval averaging in finite examples. They do not establish the asymptotic or incidence estimates.
