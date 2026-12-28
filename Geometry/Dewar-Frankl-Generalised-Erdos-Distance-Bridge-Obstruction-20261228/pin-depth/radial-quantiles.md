# Radius counts at a prescribed root through intermediate densities

**28 December 2026 · Proposed proof for independent review**

[Prescribed roots](prescribed-root.md) (PR) · [Two-edge paths](rooted-path.md) (RP) · [Critical pins](critical-pins.md) (CP) · [Diagnostic](check_radial_quantiles.py) · [Output](radial-quantiles-results.txt)

## 1. Results

Put $\mathcal B=\{0,\ldots,m-1\}^2$, $N=m^2$, $L=\log N$, $W=\log L$, $h=\log 2$. Take $n$ sites $P\subseteq\mathcal B$, including a prescribed pin $a$, and write
$$
       T=\log(N/n),\qquad B=1+T/\log(2+T).
$$
Here $n$ counts selected points and $N$ counts available sites. For a fixed connected simple labeled graph $G$ with a specified root, write $R_G$ for the minimum number of edge-length records of injective drawings on $P$ with root at $a$, over such $P,a$. Denote the single edge minimum by $R_1$. Equivalently it minimizes the number $D_a(P)$ of positive radii from $a$.

### A single edge

For $1\le T\le C W$ with any fixed $C$, let $t\ge0$ solve
$$
 \begin{gathered}
     \lambda=e^t,\quad \sigma=\sqrt{\lambda W},\quad
     J(\lambda)=1-\lambda+\lambda\log\lambda,\quad
     \Psi(b)=e^{b^2/2}\Phi(-b),\\
     W J(\lambda)-\log\Psi(t\sigma)=T ,
 \end{gathered}                                                           \tag{1}
$$
where $\Phi$ is the standard normal distribution function. The left side increases strictly from $\log 2$ to infinity by the integral formula for $\Psi$ in §3. Then
$$
 \boxed{\quad R_1\asymp_C
           n\, 2^{-\lambda W}\frac{1+t\sigma}{\sqrt W} .\quad}              \tag{2}
$$
In fact the same estimates hold at **every** fixed grid site $a$ when minimizing only over $P$. For any fixed $0<\rho<1$ and $n=\lfloor\rho N\rfloor$, the corresponding answer is
$$
          R_1\asymp_\rho n\,2^{-W-q_\rho\sqrt W}/\sqrt W,\qquad
          q_\rho=\Phi^{-1}(1-\rho).                                       \tag{3}
$$
Thus the single-pin expansion in CP (17) has a bounded error. For $T=cW+O(1)$ and fixed $c>0$ let $\lambda_c>1$ solve $J(\lambda_c)=c$. Then
$$
       R_1\asymp_c n L^{-h\lambda_c}
                            W^{h/(2\log\lambda_c)}                          \tag{4}
$$
with dependence also on the bounded perturbation of $T$. This follows by expanding (1) at $\lambda_c$, since
$\lambda W=\lambda_c W-(\log W)/(2\log\lambda_c)+O_c(1)$.

For $T/W\to\infty$ with $T\le \log n+O(1)$ the leading coefficient is
$$
                    \log(n/R_1)=(h+o(1))\,T/\log(T/W).                      \tag{5}
$$
In particular this includes $T=W\log W$. These ranges cover the square budgets of PR, using the exact $T$ after rounding the side. The formulas concern exceptional, prescribed roots. They are compatible with the conjecture of Erdős #604 about a favorable pin.

### Graphs

Let $u$ be the number of vertices, $k$ the number of bridges, $j$ the number of bridges incident to the root, and $\ell$ the number of its degree-one neighbors. Write $\mathcal L_G=\log(n^{u-1}/R_G)$ and $D=\log(n/R_1)$. For $1\le T\le C W$ or at any fixed positive density strictly below one, we obtain
$$
 \begin{aligned}
  jD+\tfrac{k-j}{2}W-(u-1-j)T-O_G(1)
      &\le \mathcal L_G\\
      &\le jD+\tfrac{k-j}{2}W+O_G(B).
 \end{aligned}                                                            \tag{6}
$$
Here and below constants can depend on the indicated density or $C$. The upper bound on the loss uses PR §4 for the bridgeless components. Consequences include the following.

* At fixed density the error in CP (18) is $O_{G,\rho}(1)$. In the whole range $1\le T=o(W)$, (6) determines the log loss up to $O_G(1+T)$, which is $o(\sqrt{WT})$.
* With $j=0$ we have $\mathcal L_G=kW/2+O_G(B)$, using a packed square for the opposite bound. If every bridge connects the root to a leaf then $\mathcal L_G=kD+O_G(B)$, including when a bridgeless component also contains the root.
* At $T=cW+O(1)$ a star rooted at its center has log loss $k h\lambda_c W-(kh/(2\log\lambda_c))\log W+O_G(1)$.
* For $T/W\to\infty$ with $\log(T/W)=o(\log W)$,
$$
          \mathcal L_G=(\ell h+o(1))\,T/\log(T/W).                        \tag{7}
$$
This uses the separate result of RP. At $T=W\log W$ this identifies the leading loss whenever $\ell\ge1$. For $\ell=0$ the right side gives only an upper bound of smaller order. It leaves the leading coefficient on the smaller scale in RP open.

### Paths of two edges

For a path of two edges rooted at an endpoint, the gap in (6) can be closed to leading order. More generally take $b\ge1$ labeled two-edge paths sharing just their common endpoint, the root. Allow $\ell$ additional leaves at that root. Suppose
$$
       1\le T=o(W\log W),\qquad E=(W+T)/\log W .
$$
When $\ell>0$ assume also $T\le W$. Use the following parameters, which can vary with $N$,
$$
        c=T/W,\qquad J(\lambda_c)=c,\quad \lambda_c>1,\qquad
        \lambda_*=\min(\lambda_c,2^{1+\ell/b}).
$$
We obtain
$$
 \boxed{\quad
      \mathcal L_G=W\big[b/2+(b+\ell)h\lambda_*-bJ(\lambda_*)\big]
                                    +O_G(E).\quad}                         \tag{19}
$$
In particular for the single two-edge path the coefficient is $1/2+h\lambda_c-c$ up to $c=2\log 2-1$. It **stays at $3/2$** after that, even when $T/W\to\infty$ in this range. For example $T=W\sqrt{\log W}$ gives $\mathcal L_G=(3/2+o(1))W$. The proof in §§7–9 combines the equal-radius translations of RP with an upper sieve on the **same** displacement that is being translated. The transition in (19) is the optimum over smaller occupied squares inside the given budget.

A main obstacle in (6) is that the possible first-edge lengths from a prescribed root can be concentrated on a vanishing fraction of targets. We prove a pin estimate on subsets of a narrow interval of representation counts to handle the next bridge.

## 2. Representation counts on translated squares

Write $r(d)=r_2(d)$ for the number of signed ordered representations of a positive integer $d$ as a sum of two squares. For $v\in\mathbb Z[i]\setminus\{0\}$ set
$$
       F(v)=\log_2(r(|v|^2)/4)
               =\sum_{p\equiv1\bmod4}\log_2(1+v_p(|v|^2)).
$$
We use the moment generating function on $\mathcal B-a$, deleting zero, and on disks $0<|v|^2\le cN$ for fixed $c>0$. The average on either domain satisfies
$$
      \mathbb E e^{zF(v)}
       =\exp\big((e^z-1)W\big)\left(A(z)+O(L^{-1/2})\right).               \tag{8}
$$
This is uniform for $z$ in a sufficiently small complex neighborhood of any fixed compact real interval $[0,D_0]$. The analytic function $A$ is positive there on the real axis, $A(0)=1$, and is independent of $a$ and the choice of these domains. We may omit any one specified split prime from the definition of $F$ in (8), with a correspondingly modified $A$ uniformly bounded on the same neighborhood. We detail both the analytic input and the transfer from disks, since variation of the pin inside the square matters for (2).

### The analytic input on disks

We use the standard first-order Selberg–Delange theorem in its complex parameter form, as in G. Tenenbaum, *Introduction to Analytic and Probabilistic Number Theory*, Ch. II.5. The Dirichlet series for $\sum_{0<|v|^2\le x}e^{zF(v)}$ after division by four has Euler factors
$$
 \begin{cases}
 (1-2^{-s})^{-1}, &p=2,\\
 \sum_{a\ge0}(a+1)^{1+z/h}p^{-as}, &p\equiv1\bmod4,\\
 (1-p^{-2s})^{-1},&p\equiv3\bmod4.
 \end{cases}
$$
It is $\zeta(s)^{e^z}L(s,\chi_4)^{e^z} H_z(s)$ with the character modulo four. At split primes the first-order coefficients match since $2^{1+z/h}=2e^z$. Thus $H_z$ is an absolutely convergent product on $\Re s>1/2$ with uniformly bounded factors and product on $\Re s\ge3/4$ for bounded $z$. A single omitted split prime replaces that factor of $H_z$ by $(1-p^{-s})^{2(e^z-1)}$, again uniformly bounded. This replacement needs no division by a possibly vanishing local factor.

For clarity on the theorem's hypotheses, the quotient by $\zeta(s)^{e^z}$ is analytic in a standard zero-free region $\Re s\ge1-c_0/\log(3+|\Im s|)$ for small fixed $c_0$ and is $O_\epsilon((3+|\Im s|)^\epsilon)$ there for every $\epsilon>0$. These are the usual fixed-character estimates. For the complex power, on a slightly wider such region the ordinary bound $|L(s,\chi_4)|\ll \log(3+|\Im s|)$ near one follows by partial summation of the periodic character, truncating at a fixed power of $3+|\Im s|$. Apply Borel–Carathéodory to $\log L$ on disks of radii comparable to $1/\log(3+|\Im s|)$ centered just to the right of one. At the centers the Euler product bounds the logarithm by $O(1+\log\log(3+|\Im s|))$. Shrinking the region by a fixed factor gives that bound throughout the required strip, using the Euler product farther right. The zero-free region here is only for the fixed character, with $L(1,\chi_4)=\pi/4$. The absolute coefficients are majorized by the same series for a fixed larger real parameter, for which the same estimates apply. Thus Selberg–Delange gives the sum divided by four as
$$
  x(\log x)^{e^z-1}
       \left(\frac{L(1,\chi_4)^{e^z} H_z(1)}{\Gamma(e^z)}
                                +O(1/\log x)\right)
$$
uniformly on the stated neighborhood, also for the single-prime omissions. Taking the average at $x=cN$ proves (8) with $A$ equal to $4/\pi$ times the displayed leading coefficient. The number of points in the disk is $\pi cN+O_c(\sqrt N)$. The positivity and normalization follow from the Euler factors and the moment at zero.

### The shape of the averaging region

View $e^{zF(v)}$ as a function of the principal ideal $(v)$. Expand it as
$$
                   e^{zF(v)}=\sum_{\mathfrak d\mid(v)} g_z(\mathfrak d)
$$
by ideal Möbius inversion. The coefficients factor over **rational** primes. At a split pair of ideals above $p$ with exponents $a,b$, the coefficient is the backward difference in both indices of $(a+b+1)^{z/h}$, using zero at negative indices. In particular either single side at exponent one has coefficient $e^z-1$. At all other primes, or a prime omitted from $F$, only the constant coefficient survives.

For $b_z(d)=\sum_{\mathrm N\mathfrak d=d}|g_z(\mathfrak d)|$ we have ordinary multiplicativity, $b_z(p)=2|e^z-1|$ on active split primes, and $b_z(p^j)\ll (j+1)^{C_0}$ uniformly on compact $z$ sets. Thus
$$
 \sum_{d\le X}\frac{b_z(d)}d\ll(\log(2X))^{|e^z-1|},
 \qquad
 \sum_{d\le X} b_z(d)\ll X(\log(2X))^{|e^z-1|-1}.                           \tag{9}
$$
The first follows by an Euler product and Mertens in the fixed progression. For the second, $\sum_{p^j\le x} j\log p\,b_z(p^j)\ll x$ by Chebyshev for the first powers and the polynomial bound for the others. Hence $\sum_{d\le X} b_z(d)\log d\ll X\sum_{d\le X} b_z(d)/d$ after separating the exact prime powers. Use $\log d\ge(\log X)/2$ above $\sqrt X$ and the first bound below.

The ideal lattice $\mathfrak d$ is a rotated square lattice of spacing $\sqrt d$. Its nonzero count in $\mathcal B-a$ differs from $N/d$ by $O(1+\sqrt{N/d})$, uniformly in $a$. The same holds on the disk of squared radius $N$ with main term $\pi N/d$. Use the common cutoff $d\le2N$ in both expansions. By (9) and partial summation the difference of the averages, up to the harmless normalization of the two areas, is $O(L^{|e^z-1|-1})$. For real $z\ge0$ we have $|e^z-1|-\Re e^z=-1$, so throughout a sufficiently small neighborhood this error is $O(L^{-1/2})$ relative to $|\exp((e^z-1)W)|$. This proves (8).

### A congruence estimate for one interval

For any real interval $I$ of length one, any split side $\mathfrak p$ of norm $p\le W^4$, and any residue $c$ modulo it,
$$
   \#\{v\in\mathcal B-a:v\ne0,\ v\equiv c\bmod\mathfrak p,\ F(v)\in I\}
                     \ll N/(p\sqrt W).                                   \tag{10}
$$
To see this, first omit $p$ from $F$, calling the resulting function $F'$. On any single residue class modulo the rational integer $p^r$, where $r=\lceil10\log W/\log p\rceil$, the average of $e^{i\xi F'}$ for $|\xi|\le c_1$ is bounded by
$$
                     O(e^{-c_2 W\xi^2}+L^{-1/3}).
$$
Indeed $p^{2r}\le W^{28}$, and the preceding ideal expansion involves only ideals coprime to $p$. In the specified residue the count for an ideal of norm $d$ has main term $N/(p^{2r}d)$ by the Chinese remainder theorem, with error $O(1+\sqrt{N/(p^{2r}d)})$. Even charging a factor $W^{28}$ on the previous normalized error is harmless. Apply (8) to the omitted-prime disk average, with $|\xi|$ sufficiently small.

Integrating against the triangular Fourier kernel on $[-c_1,c_1]$ gives probability $O(1/\sqrt W)$ in each unit interval for $F'$ on the residue class. Indeed the inverse kernel is a positive multiple of a squared sinc function bounded below near zero, and can be centered at the interval midpoint. Except on the two sides' order-$r$ divisibility events, $F-F'$ is fixed on each class. The discarded events cost $O(N/p^r)\ll N/(p\sqrt W)$ by lattice counting. Summing over the classes with prescribed residue modulo $\mathfrak p$ proves (10).

## 3. A uniform quantile for the tilted law

Write $P_t$ for the law obtained by reweighting the uniform distribution of nonzero displacements by $e^{tF}$ and dividing by its mean. Uniformly in $0\le t\le D_0$ on either domain of (8),
$$
    \sup_x\left| P_t\left(\frac{F-\lambda W}{\sigma}\le x\right)
                                    -\Phi(x)\right|\ll_{D_0} 1/\sqrt W ,
         \qquad \lambda=e^t,\quad \sigma=\sqrt{\lambda W}.                   \tag{11}
$$
To check the error, the exact analytic prefactor obtained by dividing the left side of (8) by the exponential is uniformly bounded with bounded derivative on a smaller neighborhood, by Cauchy's formula. It is bounded below on the real interval for large $N$. The characteristic function of the normalized variable in (11) at $u$, $|u|\le c_3\sigma$, is therefore
$$
            \exp(\sigma^2(e^{iu/\sigma}-1-iu/\sigma))
                                      (1+O(|u|/\sigma)).
$$
The difference from $e^{-u^2/2}$ is $O(e^{-c_4u^2}(|u|+|u|^3)/\sigma)$ by Taylor expansion and interpolation of the two exponents. The ordinary Esseen smoothing inequality bounds the distribution function error by a constant times $1/(c_3\sigma)$ plus the integral of this difference in absolute value divided by $|u|$ on that interval. This proves (11).

Use $t$ from (1), bounded above in terms of $C$, and write $k_0=\lambda W$, $b=t\sigma$, $P_0$ for the original uniform law. With $\phi$ the standard normal density,
$$
             \Psi(b)=\int_0^\infty e^{-bx}\phi(x)\,dx\asymp(1+b)^{-1}.
$$
This integral is decreasing. Undo the tilt in (11) at the threshold $k_0$. Since the test $e^{-bx}1_{x\ge0}$ has bounded variation uniformly in $b\ge0$,
$$
 \begin{aligned}
     P_0(F\ge k_0)
       &= e^{-WJ(\lambda)}(A(t)+O(L^{-1/2}))
                              (\Psi(b)+O(1/\sqrt W))\\
       &= e^{-WJ(\lambda)}(\Psi(b)+O(1/\sqrt W)).                          \tag{12}
 \end{aligned}
$$
Here $(A(t)-1)\Psi(b)=O(t/(1+t\sigma))=O(1/\sqrt W)$. The constant in the error can exceed the main term when $t$ is fixed away from zero. We need the following two-sided bracketing, with constants $D_1,c_5>0$ depending only on the fixed budget range,
$$
 \begin{aligned}
  P_0(F\ge k_0-D_1)&\ge e^{-T}+c_5 e^{-WJ(\lambda)}/\sqrt W,\\
  P_0(F\ge k_0+D_1)&\le e^{-T}-c_5 e^{-WJ(\lambda)}/\sqrt W.                 \tag{13}
 \end{aligned}
$$
By (11) any fixed interval of width $D'$ immediately below or above $k_0$ has tilted mass at least $(c D'-C')/\sqrt W$ for sufficiently large $N$, with constants independent of $D'$. The lower interval gains weight at least one on undoing the tilt relative to its weight at $k_0$. Use $A(t)\gg 1$ and take $D'$ large enough to beat the error in (12). For the upper interval and $t\le1/D'$ the same works with weight at least $e^{-1}$, on choosing $D'$ large from the outset. For $t\ge 1/D'$ use (11) to bound every tilted unit interval by $O(1/\sqrt W)$. Summing above $k_0+D_1$ gives
$$
       P_0(F\ge k_0+D_1)
           \ll e^{-WJ(\lambda)}\frac{e^{-tD_1}}{(1-e^{-t})\sqrt W}.
$$
This is at most $e^{-T}/2$ for $D_1\ge D'$ sufficiently large because $\Psi(b)\gg 1/\sqrt W$. Enlarging $D_1$ preserves the other bounds, proving (13).

The error margin in count units is a fixed multiple of
$$
                    H_*=\frac{N e^{-WJ(\lambda)}}{\sqrt W}
                       \asymp_C \frac{n(1+t\sigma)}{\sqrt W}.             \tag{14}
$$
This tends to infinity, so dropping zero makes no difference to the inequalities with a smaller constant. Every choice of $n-1$ nonzero displacements from the prescribed pin includes at least $c H_*$ with $F<k_0+D_1$. Each radius accounts for at most $4\cdot 2^{k_0+D_1}$ such displacements. Conversely there are enough displacements with $F\ge k_0-D_1$ for a set of the required size. All representations of any one of their squared radii lie in the disk $0<|v|^2\le2N$. The number of those radii is at most
$$
      \frac14\sum_{0<|v|^2\le2N}e^{-hF(v)}1_{\{F(v)\ge k_0-D_1\}}
                     \ll_C H_*\,2^{-k_0}.
$$
For the last inequality use (8)–(11) on the disk, summing successive unit intervals above the cutoff with geometric ratio $e^{-t-h}$. These bounds prove (2).

For fixed density $\rho$ one can instead set $t=0$ in (11), center the brackets at $k_0=W+q_\rho\sqrt W$ and take $H_*=N/\sqrt W$. The same argument gives (3) and the same lower count $c H_*$ for $F<k_0+D_1$. This includes densities above $1/2$.

## 4. Larger budgets

Suppose $R=T/W\to\infty$ and $T\le\log n+O(1)$. For a fixed $\epsilon>0$ put $s=\lfloor(\log R-\log\log R)/h\rfloor$. By PR (2) for integer moments,
$$
  \sum_{d\le 2N} r(d)^{s+1}
       \le 4^{s+1}\, 2N (1+\log(2N))^{2^{s+1}-1}
       \le N\exp(O(T/\log R)).
$$
Hence the number of available nonzero displacements with $r(|v|^2)>\exp((1+\epsilon)h T/\log R)$ is at most
$$
              N\exp\big(-(1+\epsilon+o(1))T\big)=o(n).
$$
This bounds the loss from above as in §3.

For the construction put $j=\lfloor(1-\epsilon)T/\log R\rfloor$ with $0<\epsilon<1$. Prescribe the pin near the center of the square and work in the disk of displacement radius $m/4$. We find at least $n$ nonzero points on circles with $2^j$ or more lattice points in that disk. Then take $n-1$ displacements on at most $\lceil(n-1)/2^j\rceil$ of the circles, filling circles successively. We have $j=o(\log n)$, so rounding is harmless.

If $\log T>(\log W)^2$, take the first $j$ split rational primes and form the product ideal of one side above each. Its norm is $\exp((1+o(1))j\log j)$ by the prime number theorem for $1\bmod4$, and $\log j\sim\log R$. This is at most $\exp((1-\epsilon/2)T)$ eventually. There are $\gg N$ divided by this norm nonzero multiples in the disk, more than $n$. Every corresponding squared radius has at least $2^j$ representations.

If $\log T\le(\log W)^2$, adapt PR §5 with split primes $T^2<p\le N^{1/(5j)}$. Their reciprocal sum is $\mu=(1/2+o(1))W$ by Mertens, since $\log j=o(W)$. Choose one side per prime and count, for each nonzero displacement in the disk, the number $Z(v)$ of $j$-subsets of these sides dividing it. Let $e_j$ be the sum of the products of reciprocal primes over these subsets. Then
$$
 \sum_v Z(v)\gg N e_j,\qquad
 \sum_v Z(v)^2\ll N e_j\,2^j e^\mu,\qquad
                         e_j\ge (W/3)^j/j!.
$$
Indeed each union of at most two subsets requires an ideal of norm at most $N^{2/5}$, so its count is comparable to $N$ divided by the norm. After fixing the first subset one may choose the intersection in at most $2^j$ ways and sum all subsets outside by the Euler product. The last inequality follows by successive sampling, losing at most $j/T^2=o(1)$ in reciprocal sum at each choice. Cauchy–Schwarz yields at least
$$
 N\exp(-j\log(j/W)-O(j+W))\ge N\exp(-(1-\epsilon+o(1))T)
$$
points with $Z(v)>0$. This exceeds $n$ and again gives the required rich circles. Letting $\epsilon$ decrease proves (5).

For (7) delete all $\ell$ leaves adjacent to the root. The remaining rooted graph has no degree-one neighbor of the root, so RP (1) supplies at least $n^{u-1-\ell}\exp(-O_G(W+B))$ internal records, with the singleton case immediate. Each extends in at least $(R_1-O_G(1))^\ell$ ways on the labeled leaves, since occupied positions cost boundedly many radii. On a minimizing single-edge set the reverse upper bound $n^{u-1-\ell}R_1^\ell$ follows by counting all placements of the remaining vertices. Thus $\mathcal L_G=\ell D+O_G(W+B)$. In the range of (7), $W+B=o(T/\log(T/W))$, proving that formula. For the use of RP near the upper budget endpoint, (7) only involves $T=W^{1+o(1)}$, well within its range.

## 5. A pin estimate on intervals of representation counts

Suppose $0\le T\le C W$. Fix positive constants $c,C_1$. Take $U,Z\subseteq\mathcal B$ with $|U|\ge c n$. Use either of these assumptions.

1. $|Z|\ge c n$, with $i=0$.
2. For a fixed grid site $a$ and one interval $I$ of length one, all $z\in Z$ satisfy $z\ne a$ and $F(z-a)\in I$. For some integer $0\le i\le C_1 W$,
   $$
                   |Z|\ge c n/(\sqrt W(2+i)^2).
   $$

In either case there is a $z\in Z$ with
$$
        D_z(U)\ge \frac{n}{\sqrt L}\exp(-C_2(B+\log(2+i))).                \tag{15}
$$
All constants may depend on $c,C,C_1$. The sets need not be nested. In particular, case 1 gives a pin sum $\gg n^2 L^{-1/2}\exp(-O(B))$ on every $P$ in this range. Case 2 allows a smaller pin family than a direct application of case 1.

### Averaging an avoidance test

Put $d=1+T+\log(2+i)$. For every Gaussian prime ideal $\mathfrak p$ above a split prime $p\le N^{1/10}$ and every residue $b$ we have
$$
      \Pr_{z\in Z}(z\equiv b\bmod\mathfrak p)\ll e^{3d}/\sqrt p.             \tag{16}
$$
Case 1 uses just the full square count $O(N/p)$. In case 2 use (10) for $p\le W^4$, translating the residue by $a$. At larger primes the full square count suffices since $\sqrt W\le\sqrt p$. This is the only use of the interval assumption.

For large constants $C_3,C_4$ put
$$
    Y=\exp(C_3 d),\qquad K=\lceil C_4 d/\log(2+d)\rceil,\qquad
                       \eta=1/(1000K).
$$
At each split prime $Y<p\le N^\eta$ designate one of its two sides, the same for every pin. Let $w_z(x)$ be the indicator that $x-z$ avoids divisibility by every designated side. On independent local residues its mean is
$$
          P_*=\prod_p(1-1/p)\asymp \sqrt{\log Y/(\eta L)}
$$
over this range by Mertens. In particular $P_*\gg1/\sqrt L$.

We use the block calculation of CP §3 with the following parameters. For one or two pins the avoidance probability on the square is the independent value times $1+O(e^{-A d})$ for any desired fixed $A$, on taking $C_4$ sufficiently large. We can include a single congruence modulo an ideal supported on primes through $Y$ of norm at most $Y^{5\lceil d\rceil}$. This multiplies the independent probability by the reciprocal norm, with the same relative accuracy. Indeed divide the tests into blocks
$2^{-j-1}\eta L<\log p\le 2^{-j}\eta L$, $j\ge0$, and truncate inclusion-exclusion through order $2(K+j)$ in each. The single-site failure probability is at most $2/p$, with bounded total per block and survival bounded below by a constant. The product Bonferroni argument of CP §3 bounds the sum of relative errors by
$$
            \sum_{j\ge0}\frac{O(1)^{2(K+j)+1}}{(2(K+j)+1)!}
                 \ll e^{-A d}.
$$
The product of the rational primes in any term is at most $N^{\eta\sum_j(2K+2j+1)2^{-j}}$. The additional norm costs $\exp(O(d^2))=N^{o(1)}$, so the combined modulus is at most $N^{1/10}$. Tile by squares of this side for each term. Complete tiles have the exact Chinese remainder proportions. The sum of unsigned local means divided by the desired probability is at most $L^{O(1)}$ by expanding products of one plus the excluded proportions and dividing by survival. Hence the relative boundary error $O(N^{-2/5}L^{O(1)})$ is negligible even at the specified accuracy. This proof allows $Y$ up to any fixed power of $L$ as used here.

For two distinct pins the local joint probability is at most $P_*^2 e^{2S}$, where
$$
      S=\sum_{\substack{\mathfrak p\ {\rm designated}\\
                                   \mathfrak p\mid z-z'}}1/p ,
$$
since equal residues give a local ratio $(1-1/p)^{-1}$ and unequal ones give at most one. Put $Y_j=Y^{2^j}$ and let $S_j$ be the part with $Y_j<p\le Y_j^2$. We may include the diagonal in this average. Each $S_j=O(1)$ by Mertens, and (16) gives $\mathbb E S_j\ll e^{3d}/\sqrt{Y_j}$ over independent uniform $z,z'\in Z$. Telescoping the product in increasing $j$ gives
$$
           \mathbb E e^{2S}-1\ll\sum_{j\ge0} e^{O(j+1)}\mathbb E S_j
                                  \ll e^{3d}/\sqrt Y .
$$
The diagonal in the lattice second moment costs $O(P_*/|Z|)$ separately, negligible since $|Z|\ge N L^{-O(1)}$. Consequently $f(x)=|Z|^{-1}\sum_{z\in Z}w_z(x)$ satisfies
$$
                  \mathbb E_{x\in\mathcal B}(f(x)-P_*)^2
                                        \ll e^{-Ad} P_*^2
$$
for any fixed $A$ on taking $C_3,C_4$ sufficiently large, with an absolute constant in the final error. By Cauchy–Schwarz, $n=N e^{-T}$ and a suitable $A$, we have $\sum_{x\in U} f(x)\ge c n P_*/2$.

### Small prime powers

Use both sides of split primes $p\le Y$. For a fixed pin discard targets reaching order $r_p=\lceil4\log Y/\log p\rceil$ on either side. This costs $O(NP_*Y^{-3})$ by the additional congruence estimate since $p^{r_p}\le Y^5$. Make this less than $c n P_*/16$. The diagonal is negligible as well.

The logarithm of the number of allocations of the remaining small orders at fixed norm is at most
$$
        \sum_{\mathfrak p:\,p\le Y}
                  \sum_{j=1}^{r_p}\frac{1_{\mathfrak p^j\mid x-z}}j .
$$
Indeed a split pair of orders $a,b$ has $1+a+b\le(1+a)(1+b)$ choices, and $\log(1+a)\le\sum_{j=1}^a 1/j$. The sides through $p\le(2+d)^{1/3}$ contribute deterministically $O((2+d)^{1/3}\log(2+d))=O(d/\log(2+d))$. Write $U_z(x)$ for the rest.

As in [Typical pairs §3](typical-pairs.md), expand the $k'$-th power for $k'=\lceil d\rceil$. Every monomial is one congruence of norm at most $Y^{5k'}$, using the highest repeated order. With independent geometric variables $V_{\mathfrak p}$ of tails $p^{-j}$ on these remaining sides,
$$
       \frac1N\sum_{x\in\mathcal B}w_z(x)U_z(x)^{k'}
           \ll P_*\,\mathbb E\left(\sum V_{\mathfrak p}\right)^{k'} .
$$
This follows from the nonnegative expansion and the extra-congruence estimate. Take $\theta=\log(2+d)/8$. Since $e^\theta/p\le(2+d)^{-5/24}<1$, the log exponential moment of the sum is $O(e^\theta(1+\log\log Y))=O(d)$. The bound $v^{k'}\le (k'/(e\theta))^{k'}e^{\theta v}$ for $v\ge0$ bounds the last moment by $(C_5 d/\log(2+d))^{k'}$. Markov's inequality at a sufficiently large multiple of $d/\log(2+d)$ costs at most $c n P_*/16$ weighted targets per pin.

Consequently some pin retains $\gg n P_*$ targets in $U$. At a fixed positive squared radius the small orders cost $\exp(O(d/\log(2+d)))$ choices and the middle orders are fixed by the designated side. Above $N^\eta$ the total orders are $O(1/\eta)$ by the norm bound $2N$. Together with the four Gaussian units this gives at most $\exp(O(d/\log(2+d)))$ points per radius. Division proves (15), since $d/\log(2+d)\ll B+\log(2+i)$.

## 6. Assembling the graph

We prove (6). Use the bracket center $k_0$ and scale $H_*$ in §3 for the given density. At the prescribed root $a$, at least $c_6 H_*$ of the $n-1$ targets in $P$ have $F(y-a)<k_0+D_1$, and $R_1\asymp H_*2^{-k_0}$. Divide these targets into intervals
$$
                  k_0+D_1-i-1\le F(y-a)<k_0+D_1-i,\qquad i\ge0 .
$$
Only $O(W)$ indices occur since $F\ge0$. At least one $i$ has $\gg H_* /(2+i)^2$ targets by summability.

Construct nested sets $P_0=P,P_1,\ldots,P_u$ of size at least $n/2$. Use case 1 of (15) to retain in $P_s$ the pins of $P_{s-1}$ seeing at least $n L^{-1/2}\exp(-C_7 B)$ distances into $P_{s-1}$. For $C_7$ fixed sufficiently large at most $n/(2u)$ pins are lost per step, by applying the lemma to any proposed larger exceptional set. On the chosen interval of targets use case 2 of (15) into $P_u$, with $c$ sufficiently small. Since $H_*\gg n/\sqrt W$, at least half of its targets see
$$
                  \ge n L^{-1/2}\exp(-C_8(B+\log(2+i)))                      \tag{17}
$$
lengths into $P_u$, increasing $C_8$ if needed. These good targets provide at least
$$
                 c_9 H_*\,2^{-k_0}\,\frac{2^i}{(2+i)^2}                  \tag{18}
$$
different lengths at $a$ by the representation upper bound on the interval.

Delete bridges and root the resulting tree of components at the component containing the prescribed vertex. At a component of size $w$, once its attachment is placed, choose an injective drawing of that component with its other vertices in the current pool in at least $n^{w-1}\exp(-O_G(B))$ different records. This is PR §4, applied after deleting the bounded forbidden set and adjoining the attachment point. Every pool has comparable size. More explicitly, a pool of $n'$ available sites including the attachment fits in side $\lceil\sqrt{n'e^{T'}}\rceil$ with $T'=\max(1,\log(N/n'))$, so $1+T'/\log(2+T')=O_G(B)$. A singleton gives one record.

Start with pool $P_u$. Each bridge incident to $a$ uses one unused target per length in (18). Such a target, if it must itself supply bridges, uses (17) to enter $P_u$. Every other bridge from a vertex placed in $P_s$ uses one endpoint per length into $P_{s-1}$ with the defining pin bound. Continue in the pool $P_{s-1}$ for the new component. There are enough layers since fewer than $u$ bridges lie on any path. At each stage one placement per partial record suffices, distinct partial records stay distinct, and occupied sites cost only boundedly many labels. All counts used here grow unboundedly.

If $j\ge1$, multiplication gives at least
$$
      n^{u-1-k} R_1^j (n/\sqrt L)^{k-j}
                \exp(-O_G(B))\,
                  \frac{2^{ij}}{(2+i)^{O_G(1)}}
$$
records. The last quotient is bounded below by a positive constant depending on the fixed data. If $j=0$ dispense with the interval choice altogether, using just the nested pools and PR. This proves the upper bound on the loss in (6).

For the reverse direction use a set achieving $R_1$. Each bridge at the root has at most $R_1$ labels, each other bridge has $O(N/\sqrt L)$ by Landau–Ramanujan, and each component of size $w$ contributes $O_G(N^{w-1})$ records by taking displacements from one vertex. This proves (6). If $j=0$ instead put the $n$ points in a square of side $\lceil\sqrt n\rceil$ and use the same bound on that square. If every bridge joins $a$ to a leaf, use the sharper count $n^{u-1-k}R_1^k$ by assigning the nonleaves first. For a centered star the lower bound is the falling factorial $(R_1)_k$ by using distinct radii, proving the stated refinement from (4).

## 7. A set of many points with a common count of large prime factors

We now prove (19). Translate the prescribed root to zero, write $Q(y)=|y|^2$, and use
$$
    X=\exp(W^6),\quad Z=N^{1/W^3},\quad K=\lceil C_{10} E\rceil,\quad
                    Y=N^{1/(10000K)}
$$
for a sufficiently large absolute constant $C_{10}$. In particular $X<Z<Y$ for large $N$. Let $w(v)$ be the indicator of avoiding one designated side of every split prime $X<p\le Y$, and denote its independent local probability by $P_*$. Thus
$$
                          P_*=\exp(-W/2+O(\log W)).
$$
All constants in the estimates below can be chosen uniformly for $1\le T\le W\log W$. In (19) we restrict to $T=o(W\log W)$ so the stated error is smaller than $W$.

For a nonzero displacement in the difference square, let $s(y)$ count the distinct split rational primes $X<p\le Z$ dividing $Q(y)$. Outside a set of $O(N\exp(-4(W+T)))$ displacements we have
$$
    r(Q(y))\le 2^{s(y)}\exp(O(E)),\qquad
              w(y)=1\ \Longrightarrow
       \#\{v:Q(v)=Q(y),\ w(v)=1\}\le \exp(O(E)).                           \tag{20}
$$
Here is a verification, including the dependence on the cutoffs.

* For split $p\le X$ use the small-prime argument of §5 with orders cut at $\lceil4\log X/\log p\rceil$ and moment $\lceil W+T\rceil$, now without the avoidance weight. Each monomial has norm at most $X^{5\lceil W+T\rceil}=N^{o(1)}$. The order cutoffs cost $O(N/X^3)$ displacements. The deterministic sum through $p\le (2+W+T)^{1/3}$ is $O((2+W+T)^{1/3}\log W)=O(E)$, using $\log\log X=6\log W$. For the remaining sides take $\theta=\log W/8$. The log exponential moment is $O(W^{1/8}\log W)$, so the same moment inequality and a sufficiently large multiple of $E$ give the required exceptional bound.
* A split prime $p>X$ with $p^2\mid Q(y)$ costs $O(N/p^2)$ displacements, by the three ideals of norm $p^2$ and their spacing. For $Z<p\le Y$, having at least $K$ distinct split prime factors costs at most
$$
         O(N)\frac{(2\sum_{Z<p\le Y}1/p)^K}{K!}
         \ll N\exp(-4(W+T)).
$$
Indeed choose $K$ primes and a side at each. Each resulting norm is at most $Y^K=N^{1/10000}$, the sum of reciprocals is $O(\log W)$, and $\log K\sim\log W$. Primes above $Y$ have total order $O(K)$ deterministically. This proves the first bound of (20). In the second, avoidance fixes all middle allocations of a given norm. The small allocation bound at the actual displacement bounds the total number of small allocations for its norm by §5.

By (8) at $z=1$ we can discard from $P$ the points with $F(y)>10(W+T)$, losing $o(n)$. If $\lambda_c$ stays bounded, also discard those with $F(y)>\lambda_c W+W/\log W$. This loses $o(n)$ uniformly on any bounded range of $\lambda_c$. Indeed tilt at $z=\log(\lambda_c+1/\log W)$ in (8). The increase in $WJ$ above $T$ is $\gg W/(\log W)^2$ by $J''(\lambda)=1/\lambda$. It suffices to use this last removal for $\lambda_c\le e$. Since $s(y)\le F(y)$, some integer $s\le10(W+T)$ remains on a subset $A\subset P\setminus\{0\}$ with
$$
                 |A|\gg n/(W+T),\qquad s(y)=s\quad(y\in A).
$$
Require the first bound of (20) throughout $A$ by discarding its exceptions before this selection. Put $\lambda=\max(1,s/W)$.

On $A^2$ we have $\gg |A|^2 P_*$ pairs with $w(z-y)=1$. Indeed repeat the avoidance estimate of §5 with $X$ as lower cutoff, $Y$ as upper cutoff and truncations $2(K+j)$ in the blocks. The independent approximation has relative error $O(\exp(-10(W+T)))$ by increasing $C_{10}$. The diagonal in the second moment is negligible. For the shared-residue estimate use simply $O(N/(p|A|))$ for each residue, from lattice counting. The bound after telescoping is $O((N/|A|)/\sqrt X)$, again negligible. Thus the variance on the full translated square is $\ll P_*^2\exp(-10(W+T))$, sufficient by Cauchy–Schwarz even on $A$. We can impose (20) also on $z-y$, by its exceptional count per fixed $y$. Removing a bounded number of forbidden sites from either position costs $O_G(|A|)$ pairs and is harmless. All remaining pairs have three distinct vertices since $w(0)=0$.

### Two nonnegative majorants

For $p\in(X,Z]$ split, use the sum of the two side-divisibility indicators on a displacement. Define $F_+(v)$ to be the elementary symmetric polynomial of order
$$
                           r_0=\max(0,s-\lfloor W\rfloor)
$$
in these sums, divided by $\binom{s}{r_0}$. It majorizes $1_A(v)$ because the $s$ corresponding factors are at least one. Define $w_+(v)$ by multiplying the even Bonferroni upper polynomials of orders $2(K+j)$ on the blocks from the preceding avoidance calculation. Thus $w_+\ge w\ge0$. Write their finite Fourier expansions as
$$
          F_+(v)=\sum_\xi c_\xi e(\xi\cdot v),\qquad
          w_+(v)=\sum_\eta d_\eta e(\eta\cdot v),\qquad e(t)=e^{2\pi i t}.
$$
Each frequency has squarefree denominator, denoted $d(\xi)$ or $d(\eta)$. At each prime its component lies on one of the two dual lines of the split projections, including zero. Each nonzero component is a character of the corresponding side. We use the following estimates.
$$
 \begin{aligned}
 c_0&\le \exp(-WJ(\lambda)+O((\log W)^2)),&
                 d_0&\ll P_*,\\
 |c_\xi|&\le \exp(O(W))/d(\xi),&
              |d_\eta|&\le \exp(O(W))/d(\eta).                             \tag{21}
 \end{aligned}
$$
Indeed the selected sides have reciprocal norm sum $\mu=2\sum_{X<p\le Z,\ p\equiv1\bmod4}1/p=W+O(\log W)$. Thus $c_0\le\mu^{r_0}(s-r_0)!/s!$, giving the estimate by Stirling when $s>W$, and $c_0=1$ otherwise. Here $s/W=O(\log W)$, so the error from replacing $\mu$ by $W$ is $O((\log W)^2)$. The $d_0$ bound is the independent upper sieve. At nonzero frequencies every denominator prime must be in the expansion term, on the specified side, with coefficient $1/p$. Sum freely over the remaining primes at cost $\prod_{p\le Y}(1+2/p)=\exp(O(W))$.

Each frequency uses $O(W^2)$ primes, since the number of nonempty blocks is $O(W)$ and $K=O(W)$. Moreover $d(\xi)\le Z^{r_0}$ and $d(\eta)\le N^{(4K+4)/(10000K)}$ by the geometric series over blocks. Hence $d(\xi)d(\eta)\le N^{1/1000}$ eventually. This denominator bound applies also to sums of frequencies and to integer linear combinations of a pair.

## 8. Two Fourier variables on equal-radius chords

For torus frequencies define
$$
 \begin{aligned}
   P_A(\theta)&=\sum_{z\in A} e(\theta\cdot z),\\
   M_A(\xi,\eta)&=\sum_{\substack{y,y'\in A,\ y\ne y'\\Q(y)=Q(y')}}
                       e\big(\xi\cdot(y'-y)-\eta\cdot y\big).
 \end{aligned}
$$
We need the following bound for the two expansions of §7,
$$
   \sum_{(\xi,\eta)\ne(0,0)}
      |c_\xi d_\eta P_A(\xi+\eta) M_A(\xi,\eta)|
                                     \ll N^2\exp(-W^5).                    \tag{22}
$$
The difficulty in using RP §4 directly is that $\xi$ and $\eta$ can use the same side at the same prime, including cancellation in $\xi+\eta$. We use the weights
$$
                       \beta(\xi,\eta)=1/(d(\xi)d(\eta)).
$$

We give the details of the weighted orthogonality argument. On a box of side $O(H)$ with $H\gg\sqrt m$, the $\ell^2$ norm of a Fourier sum with coefficients bounded by one, over **distinct** two-dimensional frequencies of denominator at most $D=N^{1/1000}$, is $O(H^2)$. Indeed the character Gram matrix has diagonal $O(H^2)$, off-diagonal $O(HD^2)$ by geometric summation in a coordinate separated by $D^{-2}$, and at most $O(D^3)$ entries per row. Since $D^5\ll H$ the assertion follows from the row bound and the coefficient norm $O(H)$.

Consider a linear map on pairs of frequencies taking a pair to a single two-dimensional frequency by integer matrices. Call a prime good for this map if the linear action on **each** input alone is injective on **each** of its possible dual lines modulo that prime. At a good prime the sum of the local weights over a fiber is at most $1+O(1/p)$ at zero, and $O(1/p)$ elsewhere. In fact with exactly one input nonzero there are at most four choices and they cost $1/p$ each. With both nonzero there are $O(p)$ choices by fixing the first input then solving on each possible line of the second, and they cost $1/p^2$ each. The prime components of a fixed target frequency are unique by the Chinese remainder theorem.

On any portion where all active primes are good the total fiber weight is therefore at most $\exp(O(W))$, using Mertens through $Y$. At a **nonzero** target this improves to $\exp(O(W))/X$ since some prime exceeds $X$. The map $(\xi,\eta)\mapsto\xi+\eta$ has all primes good, so the box estimate gives
$$
                  \sum \beta(\xi,\eta)|P_A(\xi+\eta)|^2
                                   \ll N^2\exp(O(W)).                      \tag{23}
$$
At a zero target there need be no saving. We also use a crude version for maps with bad primes among the divisors of an integer of size $O(N^2)$. At any bad prime the total local weight is $O(1)$, by summing both inputs freely on their lines. Each pair uses at most $O(W^2)$ out of $O(\log N)$ bad primes, so summing over those subsets gives the uniform fiber bound $\exp(O(W^3))$.

We next split the chord sum according to whether its variable frequency vanishes. Write $\mathcal I$ for rotation by a quarter turn. As in RP, each ordered nontrivial chord has a unique parameterization
$$
         y'-y=k v,\qquad y'+y=l\mathcal I v,
$$
where $v$ is primitive with first nonzero coordinate positive, $k\ne0$ and $l$ are integers. Work on a shell $D_0\le|v|<2D_0$ and put $H_0=m/D_0$, so $|k|,|l|\ll H_0$. The coefficient of each term in the chord sum just restricts parity, membership, and the given parameters.

* If $D_0\le\sqrt m$, fix $v$ and vary $k,l$. Split these into parity classes and write them as twice a variable plus a fixed remainder. The two-dimensional frequency on the new variables, up to a constant phase in the sum, is
$$
              \big((2\xi+\eta)\cdot v,\ -\eta\cdot\mathcal I v\big).
$$
The primes not dividing $Q(v)$ are good. Indeed the two linear forms $x\pm r y$ with $r^2=-1\bmod p$ evaluate nontrivially on $v$ at these primes, and they span the dual lines individually. Moreover the target is nonzero if the inputs are not both zero and all active primes are good. At each odd active prime the second coordinate detects any nonzero $\eta$ there, since $Q(\mathcal I v)=Q(v)$. If $\eta$ vanishes, the first detects any nonzero $\xi$.
* If $D_0>\sqrt m$, fix $k,l$ and vary $v$ in parity classes in the same way. The resulting frequency is
$$
               2k\xi+(k\,\mathrm{Id}-l\mathcal I)^{\mathsf T}\eta .
$$
All primes not dividing $k(k^2+l^2)$ are good by the determinants. The target can now be zero even with only good primes. But a zero target at a nontrivial pair requires both inputs active at each active prime. In this case we will use both frequency maps together.

In either shell let $B_0=D_0^2$ in the first case and $B_0=H_0^2$ in the second. There are $O(B_0)$ choices of fixed parameters including parity, with variable box side $O(H_1)$ where $H_1=\max(D_0,H_0)$. In particular $B_0 H_1^2=N$.

For a fixed nontrivial input pair, at most $O(B_0 W^2/X)$ choices have a bad active prime. Indeed for each such prime the count for $v$ is $O(D_0^2/p)$ by spacing in either ideal of norm $p$, with zero vector excluded. For $k,l$ use the same count $O(H_0^2/p)$ on $k^2+l^2$ and also on $p\mid k$ since $k\ne0$.

At each fixed parameter choice denote by $M_0$ its variable sum, including the constant phase. Its coefficients after removing this phase are independent of the frequencies. For that choice split the nontrivial input pairs into three parts.

1. All active primes are good and the target is nonzero. The box estimate with $H=H_1$ and the improved fiber bound give
$$
                     \sum\beta |M_0|^2
                           \ll H_1^4\exp(O(W))/X .                          \tag{24}
$$
2. A bad prime is active. We can still bound the same sum by $H_1^4\exp(O(W^3))$ for each fixed choice. To sum the $M_0$ on this part over the fixed parameters use Cauchy–Schwarz **at each input pair** with the count $O(B_0 W^2/X)$ of such choices above. Then sum with weight $\beta$. This gives
$$
         \sum\beta\left|\sum_{\rm bad}M_0\right|^2
             \ll (B_0 W^2/X)\cdot B_0 H_1^4\exp(O(W^3))
             \ll N^2\exp(O(W^3))/X .                                      \tag{25}
$$
3. All active primes are good and the target is zero. Only the long-direction case remains. For a fixed $k,l$ the map
$$
          (\xi,\eta)\longmapsto
        \big(\xi+\eta,\ 2k\xi+(k\,\mathrm{Id}-l\mathcal I)^{\mathsf T}\eta\big)
$$
is invertible at each good prime since $k^2+l^2$ is a unit there. Thus the first output uniquely determines the input pair on this part. Moreover both inputs are active somewhere, so $\beta\le X^{-2}$. Consequently
$$
              \sum\beta |P_A(\xi+\eta)|^2
                              \ll N^2/X^2
$$
on this part by orthogonality, while $\sum\beta |M_0|^2\ll H_1^4\exp(O(W))$ by the ordinary good-prime fiber bound.

By (21) the absolute coefficient product in (22) is at most $\exp(O(W))\beta$. Apply Cauchy–Schwarz with this weight. For part 1 use (23) and (24) for each fixed parameter, then sum over the $O(B_0)$ choices. For part 2 apply (23) and (25), taking the chord sum on this part before absolute values. For part 3 use the two estimates just proved for each fixed parameter. Together these cost $O(N^2\exp(O(W^3))/\sqrt X)$ per shell. The $O(\log m)$ shells preserve (22).

## 9. Optimizing the occupied square for two-edge paths

For the $\gg |A|^2 P_*$ pairs from §7 consider records $(Q(y),z-y)$. Write $H$ for the number of pairs. The diagonal in the sum of squares of the record counts contributes exactly $H$. Off the diagonal a matching pair has $y'\ne y$ with $Q(y')=Q(y)$, and $z'=z+y'-y$. So the off-diagonal sum is at most
$$
 \begin{aligned}
  \sum_{\substack{y,y'\in A,\ y\ne y'\\Q(y)=Q(y')}}
           \sum_{z\in A} F_+(z+y'-y) w_+(z-y)
       &=\sum_{\xi,\eta} c_\xi d_\eta P_A(\xi+\eta)M_A(\xi,\eta)\\
       &\le |A|^2 P_*
                   \exp\big((h\lambda-J(\lambda))W+O(E)\big).
 \end{aligned}
$$
Indeed all nonzero terms together are negligible by (22), and $M_A(0,0)\le |A|\exp(h\lambda W+O(E))$ by (20). Use (21) for the zero term. The error in (22) remains negligible even when $J(\lambda)$ grows, since $\lambda=O(\log W)$.

Writing $U_0$ for the off-diagonal upper bound, Cauchy–Schwarz gives at least $H^2/(H+U_0)$ records. This increases with $H$, so its lower estimate in §7 suffices. We obtain at least
$$
              |A|^2 P_*\exp\big(-[h\lambda-J(\lambda)]_+ W-O(E)\big)
$$
different vector records, where $[x]_+=\max(x,0)$. Replacing the second vector by its length merges at most $\exp(O(E))$ records by (20). We may thus draw one two-edge path from the root in at least
$$
                 n^2\exp\big(-(1/2+[h\lambda-J(\lambda)]_+)W-O(E)\big)
$$
different length records. A single root leaf has at least $n\exp(-h\lambda W-O(E))$ choices from $A$. Both estimates still hold excluding any bounded number of occupied sites. Iterating with one placement per partial record gives
$$
          \mathcal L_G\le W\big[b/2+\ell h\lambda+
                           b[h\lambda-J(\lambda)]_+\big]+O_G(E).            \tag{26}
$$

For $\ell=0$ the maximum of $h\lambda-J(\lambda)$ on $\lambda\ge1$ is one, at $\lambda=2$. If $\lambda_c<2$ we can restrict to $1\le\lambda\le\lambda_c+1/\log W$ by §7. For $\ell>0$, $\lambda_c\le e$ and $h\lambda-J(\lambda)$ stays positive through $e+1/\log W$ for large $N$. Here maximize $(b+\ell)h\lambda-bJ(\lambda)$ up to $\lambda_c$, allowing an error $O_G(1/\log W)$ in the coefficient. Its derivative is $(b+\ell)h-b\log\lambda$. In each case this proves the upper bound on the loss in (19).

For the opposite bound, use a square of side
$$
            m'=\left\lceil\sqrt{n\exp(WJ(\lambda_*))}\right\rceil
                       \le m.
$$
Put $N'=(m')^2$, $W'=\log\log N'=W+o(1)$, $T'=\log(N'/n)=WJ(\lambda_*)+o(1)$. Since $T\ge1$, also $T'\ge1$ for large $N$. Use (2) inside this square to choose $P,a$ with
$$
               \log(n/D_a(P))=h\lambda_* W+O_G(E).
$$
Indeed the parameter $\lambda'$ of (1) for the smaller square is bounded and satisfies $W'J(\lambda')=WJ(\lambda_*)+O_G(\log W)$. Since $J'(1)=0$ and $J''$ is bounded below on the relevant compact interval, $|\lambda'-\lambda_*|\ll_G\sqrt{(\log W)/W}$. This is sufficient. Every first edge has at most $D_a(P)$ choices, and every second edge at most $O(N'/\sqrt{\log N'})$ by Landau–Ramanujan. Multiplying the upper bounds gives the reverse inequality in (19).

## 10. Limits and verification

The single-pin bounds (2) and (3) are up to bounded factors. Resolving limiting constants may require the exact spacing of the logarithms of representation counts. The leading coefficient in (5) does not supply a bounded-factor estimate at larger $T$. In (6) the two bounds can separate at $T\asymp W$ when a bridge at the prescribed root leads to further vertices. Section 9 handles paths of two edges but leaves longer paths open. The error in (19) reaches order $W$ at $T=W\log W$. None of these prescribed-pin results establish unrestricted Erdős #604.

[Standard-library checks](check_radial_quantiles.py) · [Saved output](radial-quantiles-results.txt). The tests use finite ideal expansions, small grids, chord frequencies and the bracketing equations. They cannot certify Selberg–Delange, the asymptotic estimates or the cited graph inputs.
