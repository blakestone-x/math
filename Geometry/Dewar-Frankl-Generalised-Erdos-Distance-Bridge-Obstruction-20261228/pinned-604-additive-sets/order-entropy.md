# Charging order changes inside a pinned circle

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Quantitative pins](quantitative-pins.md) · [Small rotations](light-rotations.md) · [Checks](check_order_entropy.py) · [Output](order-entropy-results.txt)

## 1. Denominators of arbitrary size

Let $P\subset\mathbb C$ be $n\ge2$ distinct sites. Write
$$
       L=\log(2n),\quad B=\log(2+L),\qquad \rho=\frac1{n^2}\sum_x D_x(P)
$$
for the normalized sum of positive distance counts. Draw $x,y$ uniformly distinct in $P$, then $z$ uniformly on the circle at $x$ through $y$, including $y$ itself. Write $u=(z-x)/(y-x)$.

Here is a consequence of our proposed estimate. Take any imaginary quadratic field $F$ and an integer $s\ge0$. For $u\in F$ count the prime ideal factors of its denominator ideal **with multiplicity**, writing
$$
                 \Omega_F(u)=\sum_{\mathfrak p}
                          (-\operatorname{ord}_{\mathfrak p}u)_+ .
$$
There is no bound on norms, discriminant, coordinates of $P$ or heights of rotations. For $0<\delta<1$,
$$
       \boxed{\Pr\{u\in F,\ \Omega_F(u)\le s\}\ge\delta
                         \quad\Longrightarrow\quad
                    \rho\ge \exp(-C_\delta(s+1) B).}                     \tag{1}
$$
One can instead count **distinct** prime ideal factors, including powers up to any fixed power of $2+L$ and allowing dependence on that fixed exponent in $C_\delta$. In fact only the number of allowed exponents per prime matters in this version. They can be arbitrarily large.

Thus a fixed bound on the count of factors with positive success probability gives an inverse logarithmic power for the normalized sum. The power in this result does not give the sharp order conjectured in [Erdős 604](https://www.erdosproblems.com/604). Whereas [Small rotations](light-rotations.md) (LR) uses the sizes of changes on a log scale, a single change here can have arbitrarily large size. For instance in the Gaussian field the rotations $\pi/\bar\pi$ at arbitrarily large split primes have denominator count one. The main new step assigns a capacity to each finite group of targets, rewarding the decrease in uncertainty of the orders when passing to a subset.

### A test on the original distribution of orders

Let $F\subset\mathbb C$ now be any number field of degree $d$. As in LR partition the other sites at each pin $x$ into groups $e$ on individual positive circles, with all within-group rotations in $F$. New ties and singletons are allowed. Write $k(x,y)$ for group size. To obtain a list of unit complex numbers in $F$, fix one target $y_e$ in each group and put
$$
                             u_y=(y-x)/(y_e-x).
$$
Use the following statistics under the **uniform** law of $y$ on the given group. Entropy $\mathcal H$ is Shannon entropy in natural units, with $h_2(t)=\mathcal H((t,1-t))$. At each finite prime ideal $v$ record $T_v(y)=\operatorname{ord}_v u_y$ with the order of a uniformizer equal to one. Choose a reference value $m_v$, zero at all but finitely many places. At an infinite place $v$ record $T_v(y)=\lfloor\log|u_y|_v\rfloor$ using ordinary modulus at the embedding, counting a complex conjugate pair once. Put
$$
 \begin{aligned}
       b_v&=\Pr(T_v\ne m_v)\qquad(v\text{ finite}),\\
       S_e&=\sum_{v\text{ finite}} b_v,\\
       R_e&=\sum_{v\text{ finite}}\min\{B b_v(1-b_v),\,h_2(b_v)\},\\
       E_e&=\sum_{v\text{ finite}} b_v\mathcal H(T_v\mid T_v\ne m_v)
                            +\sum_{v\mid\infty}\mathcal H(T_v).
 \end{aligned}
$$
A term with zero conditioning probability contributes zero. One may take modal values or simply use zeros. All infinite terms vanish if every $u_y$ has modulus one at every infinite place, as for imaginary quadratic fields and more generally CM fields since complex conjugation commutes with their embeddings.

**Claim.** For $R,E\ge0$, write $e=e(x,y)$. Uniformly with absolute positive constants $C,c$,
$$
 \begin{split}
   \Pr\{\log k(x,y)\ge a,\ R_e\le R,\ E_e\le E\}
                 &\le e^{-ca}\\
   \text{if}\qquad a&\ge C\big(B+R+E+\sqrt{d B}\big).
 \end{split}                                                             \tag{2}
$$
There is no hypothesis on the statistics after passing to smaller groups. At each finite place the binary question of equality with the reference value costs at most its entropy, and at most $B b_v(1-b_v)$. Thus $R_e+E_e\le\sum_v\mathcal H(T_v)$, and also $R_e\le B S_e$. In particular (2) gives the same tail for $S_e\le S,\ E_e\le E$ at $a\ge C((1+S)B+E+\sqrt{dB})$. The minimum is taken separately at each place. Section 6 illustrates the gain for a mixture of balanced and rare exceptions.

### From groups to sampling on the whole circle

For (1) make an undirected graph with loops on each circle, joining successful partners. The count is symmetric because inversion acts by conjugation in the field. As in LR §5, remove the current vertex of largest neighborhood with its entire remaining neighborhood as one group. Use that vertex as $y_e$. If $g$ is group size and $k_*$ circle size at the sampled arm, the success probability is at most $2\mathbb E(g/k_*)$ by charging at most $2g^2$ removed ordered edges per group.

With references $m_v=0$, conjugation gives $\sum_{v\text{ finite}}|T_v(y)|\le 2s$ on the group, so $S_e\le2s$. For a nonzero integer random variable $J$ one has $\mathcal H(J)\le\mathbb E(1+|J|)\log2$ by comparison with the probability mass $2^{-1-|j|}$ on nonzero integers. Hence $E_e=O(s)$. With at most $s$ distinct denominator primes and $M$ permitted positive exponents per prime ideal, inverses also determine the numerator possibilities. Require symmetric success by allowing at most the same list on the denominator of the inverse. For imaginary quadratic fields one can always enlarge the lists by including those at the conjugate prime, at most doubling $M$. Now $S_e\le2s,\ E_e\le2s\log(4M)$ for $M\ge1$.

In either case take $a$ at the threshold of (2), enlarged by a constant depending on $\delta$ so that $2e^{-ca}\le\delta/2$. The success probability is at most
$$
                    2e^{-ca}+2e^a\,n\rho/(n-1)
$$
since $\mathbb E(1/k_*)=n\rho/(n-1)$. This proves (1) and its variant. The same argument works with degree term $\sqrt{d B}$ in (2) for CM fields. In the arbitrary-list version the permitted exponents here are fixed per prime before drawing partners.

## 2. Capacity and restriction

We use [Quantitative pins](quantitative-pins.md) (QP), LR and their dependencies, including OpenAI's [*The weak pinned planar distance theorem*](https://github.com/openai/math/tree/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/build/sections) (WP), as proposed proofs. Apply the generic $F$-linear projection of LR §2 to put the sites in $F$ injectively, preserving all specified rotations and groups.

Suppose (2) fails for every choice of constants. As in QP, there is a sequence with probability $\eta>0$ on its left, with
$$
   a/\big(B+R+E+\sqrt{d B}\big)\to\infty,\qquad
                a\le\log n,\qquad \log(1/\eta)=o(a).
$$
Set
$$
             \sigma=\sqrt{\frac{B+\log(1/\eta)}a}=o(1),
                 \qquad \lambda=C_0\sigma B ,
$$
where $C_0$ is a sufficiently large absolute constant chosen in §4. In particular $\sigma a/(B+\log(1/\eta))\to\infty$.

Keep all original maps $T_v$ and reference values unchanged when passing to subsets. For each group and finite place let $\psi_{e,v}$ be whichever of these functions has the smaller value at the **original uniform** exception probability $b_v$, breaking ties arbitrarily.
$$
         \psi_{e,v}(t)=\lambda t(1-t)
                \qquad\text{or}\qquad
         \psi_{e,v}(t)=2\sigma h_2(t).
$$
Keep this choice fixed for all laws and restrictions of this group. For any probability law $\mu$ on a nonempty subset of it, use its $b_v(\mu)$ and $E_e(\mu)$ as in §1, computed now under $\mu$. Put
$$
           P_e(\mu)=\sum_{v\text{ finite}}\psi_{e,v}(b_v(\mu))
                            +2\sigma E_e(\mu).
$$
For the entropy choice the full term from $v$ is $2\sigma\mathcal H_\mu(T_v)$ by the chain rule. The penalty is nonnegative and concave. Indeed a conditional term with the probability of conditioning as a prefactor is the entropy perspective
$$
             -\sum_{i\ne m_v} p_i\log(p_i/b_v(\mu)),
                        \qquad p_i=\mu(T_v=i),
$$
concave by conditioning on the component of a mixture. Equivalently its tangent remainder is given below. The **capacity** of a nonempty subset $A$ of the group is
$$
             Z(A)=\exp\left(\max_{\mu\text{ on }A}
                       \big(\mathcal H(\mu)-P_e(\mu)\big)\right).
$$
Take $Z(\varnothing)=0$. By compactness and continuity a maximizer exists, and $1\le Z(A)\le |A|$ for nonempty $A$. The maximizing law need not be uniform or unique.

Fix one maximizer $\mu$ on $A$, write $Z=Z(A)$, and let $\tau$ be any probability supported on the support of $\mu$. Use the derivative within that face and define
$$
       D(\tau,\mu)=P_e(\mu)+dP_e(\mu)[\tau-\mu]-P_e(\tau)\ge0 .
$$
A term identically zero on the face has zero derivative there. At a finite place with the quadratic choice, the two contributions are $\lambda(b_v(\tau)-b_v(\mu))^2$ and
$$
        2\sigma b_v(\tau)\operatorname{KL}
                  (\tau_v^{\rm off}\Vert \mu_v^{\rm off}),
$$
where the two laws are those of $T_v$ conditional on being off the reference value. Use zero for this last term when $b_v(\tau)=0$. At a finite place with the entropy choice, and at every infinite place, the contribution is $2\sigma\operatorname{KL}(\tau_v\Vert\mu_v)$ on the full symbol laws. These formulas follow by differentiating the entropy sums, with $\operatorname{KL}(f\Vert g)=\sum_i f_i\log(f_i/g_i)$ over positive $f_i$.

Stationarity of $\mathcal H-P_e$ within the face gives
$$
     \mathcal H(\tau)-P_e(\tau)
        =\log Z-\operatorname{KL}(\tau\Vert\mu)+D(\tau,\mu).               \tag{3}
$$
Taking a point mass shows $Z\mu(y)\le1$ for every $y$, since point masses have zero penalty. For a subset $A'$ of $A$ with $p=\mu(A')>0$, take $\tau=\mu(\cdot\mid A')$. Then
$$
                Z(A')\ \ge\ Zp\,\exp(D(\tau,\mu)).                         \tag{4}
$$
This numerical gain after restriction will be used one place at a time.

### The extremal weight

On a retained set of $m$ sites and a group of capacity $Z>0$ there, take total weight
$$
  W_m(Z)=Z\,w_m(Z),\qquad
  w_m(Z)=\left(\exp\big(\sigma(\log Z-a/4-G(m))\big)-1\right)_+,\qquad
  G(m)=\frac{a}{4B}\log(1+\log m).
$$
Take zero total weight on empty groups. Choose a subset $Q$ of $m\ge2$ sites maximizing
$$
                  d_0=\frac1{m(m-1)}\sum_e W_m(Z_e),
$$
where groups are restricted to $Q$ at the surviving pins. The choice of $Q$ is over subsets of the projected configuration. At the original uniform law the binary penalties sum to at most $C_0\sigma R_e$ for $C_0\ge2$, by the placewise choice. Thus in each counted group of (2) we have $\log Z_e\ge\log k-C_0\sigma R-2\sigma E=\log k-o(\sigma a)$ before restriction. Since $G(n)\le a/4$, we obtain
$$
          \log d_0\gg \sigma a,\qquad d_0^{-1}=o(L^{-10}).
$$
Indeed each such group contributes at least $k\exp(\sigma a/3)$ for large $n$ before division by the pair count. Also $m>e^{a/4}$.

At each nonempty restricted group fix a maximizing law $\mu_e$. Give each pair $(x,y)$ there weight $w_m(Z_e)Z_e\mu_e(y)$, and normalize by $d_0m(m-1)$ to form a probability law $q$. Thus conditional on a group the target has law $\mu_e$. Define a second measure $r$ by giving the pair weight $Z_e\mu_e(y)/(m(m-1))$. Then $r\le\pi$, with $\pi$ uniform on the distinct pairs. For $q$ and $r$ the conditional target law agrees on every group used by both. Put $\alpha$ uniform on $Q$.

For a site $v$ with $q_Y(v)<2/m$ remove it and use (4) dropping $D$ at all other pins. For the affected group write $p=1-\mu_e(v)$. Compared with $p W_m(Z_e)$ the remaining weight loses at most
$$
             \sigma p\log(1/p)\,(W_m(Z_e)+Z_e)
                   \le \sigma \mu_e(v)\,(W_m(Z_e)+Z_e).
$$
This is immediate at $p=0$ or zero weight. Otherwise use $G(m-1)\le G(m)$ and $p^\sigma\ge1-\sigma\log(1/p)$. The sum of these costs is at most $3\sigma d_0(m-1)$ since $Z_e\mu_e(v)\le1$. Thus the maximality argument of QP (3), also immediate for the remaining $v$, gives
$$
           \zeta=q_X+q_Y-2(1-2\sigma)\alpha\ge0,\qquad
                             \|\zeta\|_1=4\sigma .                        \tag{5}
$$

### Two subset comparisons

For $C\subseteq Q$ of size $s\ge2$ and each group with source in $C$ write
$$
   p=\mu_e(C),\quad l=\log(1/p),\quad g=G(m)-G(s),\qquad
   D'=\min(D(\mu_e(\cdot\mid C),\mu_e),\ \sigma(l+1)).
$$
Events at $p=0$ have zero measure and are omitted. Denote the group quantities by $p_C,l_C,D'_C$ on its pairs. For $0<u\le1$,
$$
                    q\{x,y\in C,\ p_C\ge u\}\le2u^{-\sigma}\pi(C^2).      \tag{6}
$$
Indeed if the new capacity is $Z'$ then $pW_m(Z)\le u^{-\sigma}(W_s(Z')+Z')$ for $p\ge u$ by (4). Sum over groups and use maximality and $\sum Z'\le s(s-1)$.

For the refined comparison, on a positive-weight group (4) gives
$$
 \begin{aligned}
     W_s(Z')&\ge Zp\big((1+w_m(Z))\exp((1+\sigma)D'+\sigma(g-l))
                                                  -\exp D'\big)\\
             &\ge p W_m(Z)(1+D'+\sigma g-\sigma l)
                               -\sigma Zp\,l\,e^{\sigma(l+1)} .
 \end{aligned}
$$
For the second inequality use $e^t\ge1+t$ on the term with $w_m(Z)$, and $e^{D'}(e^{\sigma(D'+g-l)}-1)\ge-\sigma l e^{D'}$ on the rest. The lower bound on the last line also holds at zero weight. Thus
$$
  (1+\sigma g)q(C^2)
   \le \pi(C^2)+
        \mathbb E_q 1_{\{x,y\in C\}}(\sigma l_C-D'_C)
       +\frac{\sigma}{d_0}\mathbb E_r 1_{\{x,y\in C\}} l_C e^{\sigma(l_C+1)} .
                                                                            \tag{7}
$$
Here the expectation against $r$ need not have total mass one. For singletons all pair terms vanish, and this convention also applies to empty cells.

## 3. Logarithmic bins for nonuniform target laws

Use QP §3 and LR §3 in a number field containing $F,\bar F$ and $\mathrm i$, with the two coordinates $x,\bar x$ and normalized absolute values. In particular $i_j(x,y)$ is minus the log absolute value of the difference in coordinate $j$ at the given place, $d_j$ the sharing depth, equal to $i_j$ at finite places. The errors $d_j-i_j$ have common mean and uniformly exponential tails on distinct pairs at complex places. The sum of raw depths at the source is fixed in each group.

Write $\mathcal I$ for integration over levels and sum over both coordinates and cell occurrences, averaged over grids and summed over places with the product-formula weights. A cell of mass greater than $1/2$ (a giant) is replaced by its complement with multiplicities retained. Put $W_2=\mathcal I(\pi(C^2))$, $A$ the integral of $\alpha(C)$ on complement occurrences only, $W=W_2+A$, $I_q=\mathcal I(q(C^2))$. Use $S^*(y)$ for the sum of the two averaged times spent outside the giant while it exists, summed with the place weights. By QP (5)–(6), (5) above and LR (7),
$$
   I_q=W_2-4\sigma A+\sum_y\zeta(y)S^*(y),\qquad
   \sum_y q_Y(y)S^*(y)\le I_q+2A,\qquad
                          \log m\ll d(W+1).                              \tag{8}
$$
The last bound uses the count of elements of bounded height in the fixed field $F$ applied to ratios $(z-x)/(y-x)$ for arbitrary sites of $Q$, not just partners.

We need the following bin estimate with an absolute $\kappa>0$. For every integer $j\ge1$ and $\nu=q$ or $r$,
$$
       \mathcal I\big(\nu\{x,y\in C,\ j<l_C\le j+1\}\big)
                       \ll e^{-\kappa j}(I_q+W+1).                       \tag{9}
$$
We detail the changes from QP §3. In particular the target law on a group is allowed to be highly nonuniform.

* For $r$ and for the part of $q$ on $Z_e\le e^{2j}$ use the small-fiber proof in [WP](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-weak-pinned-planar-distance-theorem-September-23-2026/build/sections/smallcells.tex). The pair measures are dominated by $e^{2\sigma j}\pi$. It is enough that the conditional target law on each group is the law defining $p_C$. To recall the estimate, set $\tau=\max(2/m,e^{-j/3})$ and use grid buffers of width $j$ at infinity, zero elsewhere. Cells of mass at least $\tau$ cost $O(e^{-j}\tau^{-2} W_2)$. Smaller complements cost $O(e^{2\sigma j}\tau A)$, and smaller actual cells cost
$$
        O\left(e^{2\sigma j}(e^{-j}W_2+\tau A)+je^{-j}+e^{-c_1 j}\right)
$$
for absolute $c_1>0$. Indeed the two complementary levels at the opposite coordinate use only the raw depth identity and the grid tails to bound the integrated conditional mass of errors by $O(e^{-c_1 j})$. The coarser nongiant case charges $2e^{-j}$ times the corresponding opposite pair overlap. Straddling the giant endpoint costs $O(je^{-j})$. When the finer cell is giant the sources at any outside target are in a nested union of size below $\tau m$, so pair domination pays for that case. If $\tau=2/m$ and $\tau>e^{-j/3}$, every smaller cell has size below two and these costs on small cells can be omitted. This proves the required estimate for these measures, for all sufficiently small $\sigma$.

* On the other groups of $q$ we have $\max\mu_e\le e^{-2j}$ by (3). Apply the exceptional-target argument of QP (8) with
$$
     u=e^{-j-1},\qquad \lambda_0=e^{-j/4},\quad
                        \beta=e^{-j/32},\qquad \theta=e^{-j/8}.
$$
It suffices to take $j$ above an absolute constant. At mass at least $\lambda_0$ the cost is $O(e^{-j/2}W_2)$ as before. On smaller cells set $H_y(C)=\{x\in C\setminus\{y\}:p_C(x,y)\ge u\}$, assigning the full-group probabilities even on unused pairs. Use the **full** $q$ and its incoming laws $\rho_y$ to form
$$
          Y_C=\{y\in C:q_Y(y)\ge\beta/m,\quad \rho_y(H_y(C))>\beta\}.
$$
By (6), $|Y_C|\le\theta |C|$ as in QP. Retain $Y_C$ and include each other member of $C$ independently with probability $\theta$ to form $C'$. For $y\in Y_C$, $x\in H_y(C)$ on a group in the present range, the pin is retained with probability at least $\theta$. Conditional on this, the mean of $\mu_e(C')$ is at least $\theta u$ and its variance at most $e^{-2j}$ times its mean. Since $e^{-2j}\le\theta u$ for large $j$, the second moment inequality still gives probability at least $1/8$ of retaining mass $\theta u/2$ or more. Thus applying (6) to $C'$ and using $\mathbb E\pi((C')^2)\le8\theta^2\pi(C^2)$ gives a bound
$$
             O(\theta(\theta u/2)^{-\sigma})\pi(C^2)
                         \ll e^{-j/10}\pi(C^2)
$$
on the exceptional-target contribution at the original level.

For the remaining edges QP's complementary-level argument applies unchanged. On complements the cost is at most $\beta(A+\sum_y q_Y(y)S^*(y))$. On actual cells the coarser nongiant case costs $O(e^{-j} I_q)$ apart from the grid errors, and straddling costs $O(je^{-j})$. For the finer giant case fix a new level and target $y$ outside the giant. Either the target mass is below $\beta/m$, or all the possible source sets $H_y(C)$ used here have $\rho_y$-mass at most $\beta$. Their union has this bound since they are nested, even with the present nonuniform $\mu_e$. Every pair has a unique original level. Integrating gives the same bound as for complements, apart from grid errors. This proves (9).

Consequently integrating (7) on transformed cells and dropping the gain terms gives
$$
 I_q\le W_2+O(\sigma)(I_q+W+1),\qquad
 I_q\ll W+1,\qquad \sum_y\zeta(y)S^*(y)\ll\sigma(W+1).
                                                                            \tag{10}
$$
Indeed $\sigma<\kappa/2$ eventually, so the exponential factor multiplying $l_C$ is harmless. For $l_C\le1$ simply use $I_q$ or $W_2$.

Use $\mathcal I_0$ for the operation with all original cells including giants, omitting their complementary occurrences. We still have (9) with $\mathcal I_0$ in units of $W+1$, since at a giant $C$ with $p_C\le e^{-j}$ one has $p_C\le2e^{-j}(1-p_C)$. The group average of $1-p_C$ at giants integrates to the target mean of $S^*$, bounded by (8)–(10) or by $r\le\pi$. In particular
$$
        \mathcal I_0(\mathbb E_r 1_{\{x,y\in C\}}l_C e^{\sigma(l_C+1)})
                                                       \ll W+1             \tag{11}
$$
since $p\log(1/p)\le 1-p$ also handles the lowest bin on giants. By LR (8) we have $\mathcal I_0(q(C^2)-\pi(C^2))=0$, exactly. This identity uses differences of mean sharing depths and the product formula, avoiding any integral of a diagonal error or of a lone whole-set ray.

## 4. Paying the entropy of an order cut

We prove
$$
  \mathcal I_0\left(\mathbb E_q 1_{\{x,y\in C\}}
                          (\sigma l_C-D'_C)\right)
            \ \ll\ \sigma\left(1+L^{-4}(W+1)\right).                     \tag{12}
$$
All terms are integrable. Indeed $D'_C$ can be bounded by a constant times $1-p_C$ when $p_C\ge1/2$ for each fixed finite configuration. To see this, for a fixed group law there are only finitely many restrictions, and at $p_C=1$ the term is zero. At smaller positive masses use $D'_C\le\sigma(l_C+1)$ and (9). On nongiants one can use (10) on the lowest bin, and on giants use the target mean of $S^*$.

### Finite places

Fix a group of positive weight and a finite place above the prime ideal $v$ of $F$. The raw first depth at its pin is a constant plus a positive multiple of $T_v$. The second depth varies by the opposite amount since $\bar u_y=1/u_y$. Thus after reversing and translating the second level, the two cuts of the group are complementary up to endpoint ties of measure zero. Only the cells containing the pin contribute. If one side has zero probability both contributions vanish. Otherwise call the corresponding symbol events $U,V$ with probabilities $p,q_0=1-p$ under $\mu_e$. Take $U$ to be the side excluding the reference value $m_v$. It is immaterial whether that value occurs. Write
$$
           b=\mu_e(T_v\ne m_v),\qquad
           t=\mu_e(T_v\ne m_v\mid V),\qquad b=p+q_0t .
$$
The cost before using $D'$ at this pair of levels is $\sigma h_2(p)$. Each side's gain is its probability times its clipped $D'$.

At a place with the **entropy choice**, the restriction on either side conditions $T_v$ on a set of its symbols. For a side of mass $w$ the conditional symbol law has relative entropy $\log(1/w)$ against its original law under $\mu_e$. Thus $D\ge2\sigma\log(1/w)$ and $D'\ge\sigma\log(1/w)$, paying the cost on both sides. This holds regardless of how the current law differs from the law used to choose the penalty.

It remains to treat the **quadratic choice**.

If $t\ge1/2$, the conditional entropy term alone in (3) gives on $U$
$$
            2\sigma\log(b/p)\ge\sigma\log(1/p),
$$
since $b\ge(1+p)/2\ge\sqrt p$. On $V$ the same term gives
$$
             2\sigma t\log(b/(q_0t))\ge\sigma\log(1/q_0),
$$
since $b\ge t$. Both bounds survive clipping in the sense that $D'$ still covers the respective logarithmic cost.

If $t<1/2$, the binary quadratic gives at least $\lambda q_0^2/4$ on $U$ and $\lambda p^2/4$ on $V$. Thus on the less probable side, of mass $w=\min(p,q_0)$, the unclipped gain is at least $\lambda/16$. Fix an absolute $C_1$ sufficiently large that (9) gives cost $O(L^{-4}(W+1))$ for the logarithmic tail weighted by $l_C+1$ above $C_1 B$. Take $C_0\ge 16(C_1+2)$. If $\log(1/w)\le C_1 B$ then even the clipped gain on this side pays for the entire entropy, since
$$
                  h_2(p)\le w(\log(1/w)+1).
$$
Otherwise charge the last upper bound just to the smaller side in the tail of (9) for $\mathcal I_0$. This proves the finite part of (12). There is no factor for the size of the residue field or the gap between successive orders.

### Infinite places

At an infinite place over $v$ consider one of the two source depths $d_j$ of the current group, with distribution under $\mu_e$ for a fixed grid. Its raw counterpart $i_j$ varies by at most one on each symbol of $T_v$, by the inverse relation between the two multipliers. At level $r_1$ let $U=\{d_j\ge r_1\}$ have probability $p>0$. Put $p_i=\mu_e(U\mid T_v=i)$ on the positive-mass symbols of probabilities $f_i$. The chain rule gives
$$
 p\log(1/p)-p\operatorname{KL}(\mu_e(T_v\in\cdot\mid U)\Vert f)
                                 =\sum_i f_i p_i\log(1/p_i).
$$
This relative entropy is at most $\log(1/p)$, so $D'$ pays at least $\sigma$ times it. The right side integrates to $O(1)$ in grid expectation. In fact, conditional on the symbol all raw depths are in a fixed interval of width one. Above that interval the expected $p_i$ decays exponentially with distance, and below it the expected $1-p_i$ does, by WP's grid tails. Use $p_i\log(1/p_i)\ll\sqrt{p_i}$ and Jensen above the interval and $p_i\log(1/p_i)\le1-p_i$ below. Sum the two coordinates and use total archimedean weight one. This proves (12).

### Completion

Integrate (7) with $\mathcal I_0$ and use the original difference identity, (11)–(12) and $d_0^{-1}=o(L^{-10})$. As in LR the gain on whole-set cells is zero. Divide by $\sigma$ to get
$$
           \mathcal I_0\big((G(m)-G(|C|))q(C^2)\big)
                      \ll 1+L^{-4}(W+1).                                \tag{13}
$$
Use zero below size two. On actual cells with $|C|/m\le r_0=e^{-a/32}$ and $|C|\ge2$, the gain is at least $a^2/(128B(1+\log m))$ by differentiation. Thus the actual small-cell overlap under $q$ is
$$
       O\left(\frac{B}{a^2}(d+L^{-3})(W+1)\right)=o(W+1)
$$
by (8). For transformed small complements, use (7) without gains, with (9)–(10) and $\pi(C^2)\le r_0\alpha(C)$. These cost at most $r_0 A+O(\sigma)(W+1)$. Thus the whole transformed small overlap is $o(W+1)$ under $q$. On nonsmall occurrences, integrating (7) without gains bounds the $q$ overlap by the uniform one plus $O(\sigma)(W+1)$. Subtract from (8) to obtain QP (9) under the uniform law. As in LR, (10) gives QP (9a).

## 5. Passing to the two contradictions with weighted groups

We check the remaining changes to QP §§4–6, since the maximizing laws $\mu_e$ need not be uniform even on their supports.

Take the integer $K=\lceil e^{a/16}\rceil$. On each group of positive $q$-weight, $Z_e> e^{a/4}$ and hence $\max\mu_e(y)<1/K$ eventually. Every such law is a mixture of uniform laws on $K$-subsets. Indeed the vertices of the polytope of probability vectors with coordinates at most $1/K$ have all coordinates zero or $1/K$, since two strictly intermediate entries admit a perturbation and a lone one is impossible. These mixtures are fixed independently of the hierarchies. Use the group weights from $q$. The resulting family of uniform laws has mean $q_Y\le2\alpha+\zeta$, exactly as required for QP (10).

For $t=\alpha(C)>r_0$ apply Jensen to squared discrepancy. At $t\le r_0$ apply Jensen to $(p-1/K)_+^2$, which vanishes on a one-point intersection for each uniform component and is at least $p^2/4$ if $p\ge2/K$. Thus for the actual group laws we have
$$
 \mathcal I\left(\mathbb E_{e\sim q}\left[
      1_{\{t>r_0\}}(p_C-t)^2+
       1_{\{t\le r_0,\ p_C\ge2/K\}}p_C^2\right]\right)=o(W+1).            \tag{14}
$$
There is no estimate obtained by integrating an unweighted diagonal error.

For the incoming laws use QP (11) with layers of the entries $Z_e w_m(Z_e)\mu_e(y)$ at each fixed target $y$, and levels up to $m^\sigma$ since $Z_e\mu_e(y)\le1$. The mean measure is now $q_X\le2\alpha+\zeta$. The omitted layers of support below $K$ have total weight at most $m^\sigma K/(d_0(m-1))$. On nonsmall occurrences their contribution after integrating is negligible, since
$$
                  \frac{m^\sigma K}{d_0(m-1)r_0^2}=o(1)
$$
by $m>e^{a/4}$ and $\sigma\to0$. This gives QP (12).

* If $W\to\infty$, the first step of QP §5 uses two independent targets in a group with law $\mu_e$. Equation (14) bounds the integrated square on complements, with the remaining $p_C<2/K$ contribution at most $2\sum_y q_Y(y)S^*(y)/K=o(W)$ by (8)–(10). Thus $W_2\gg W$ there. The integrated logarithmic bound (9)–(10) and (14) give QP (13) by the same split at fixed group fraction $\beta$. The cut weights in QP vanish on singletons since every group atom is at most $1/K$. Their change on replacing $\mu_e$ by $\alpha$ is still $o(W)$ by (14). In the projected-distance formula QP (14) the atom at the sampled target contributes two equal infinite depths, whatever its mass. The formula otherwise uses just the constant radius in each group and the uniform grid errors. The tree transport and fluctuation argument applies to these laws with the actual conditionals of $q$, giving the contradiction there.
* If $W$ is bounded on a subsequence, QP §6 uses (14) and the incoming variance only on nonsmall cells, and bounds small discrepancies by the excess measure of (5). It therefore gives the same nonatomic coordinate limits and independence of each source coordinate from the two target coordinates. The fractional linear relation between the two projections holds for every measure on the given circle, in particular for $\mu_e$. The limiting map contradiction QP (15) is unchanged.

This proves (2).

## 6. Interpretation and checks

Consider a group of $k$ unit targets $\pi_j/\bar\pi_j$ at zero, for distinct Gaussian primes above distinct split rational primes. The entropy integral of LR §6 has a factor of order $\log k$ relative to the mean rotation height. Here for the group one can choose a reference on each side to make $S_e=2$ and $E_e=0$ regardless of the primes. Indeed before dividing by any one target there is precisely one exceptional order at each of these $2k$ places, and division translates all orders at each place by a common amount. A single group does not imply many arms. Estimate (2) concerns the prevalence of large groups.

To see how the placewise minimum helps, multiply each of these $k$ targets by all $2^h$ products of subsets of $h$ further rotations $\pi/\bar\pi$ from new and distinct split primes. All $k2^h$ targets are distinct by their orders. With references translated as before, the new places each have $b_v=1/2$, and $E_e=0$ still. We have $S_e=2+h$ but $R_e\le2B+2h\log 2$. For example, take just these sites and the pin, with $h=\lfloor\log k/\sqrt{\log\log k}\rfloor$ and $k$ large. Then $BS_e$ exceeds the log group size by a factor tending to infinity, while $B+R_e$ is of smaller order than the log group size. The estimate constrains how often groups of this type can occur.

For a fixed CM field and a bound of $s$ changes per ray one can allow arbitrarily many possible nonzero orders if their conditional entropy sum, weighted by the respective incidence probabilities, is $O(sB)$. The test can use different reference orders and different prime supports on each circle. It does not infer this condition for a general configuration. A remaining issue is the factor $B$ in the price of a very rare binary exception. It comes from the large-log tail after (9). Can the geometric incidence of many circles sharing a changed prime reduce this price?

Run [the finite diagnostic](check_order_entropy.py) and compare with [its output](order-entropy-results.txt). It checks the capacity identity and restriction with both penalty choices, finite-place cuts, the information identity at an infinite place, the changed thinning estimate, and examples with mixed exception frequencies and arbitrarily spaced orders. It does not establish the asymptotic claims or the prior proposed proofs.
