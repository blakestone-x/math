# From predictable local orders or digits to one large set of small doubling

27 December 2026 · Proposed extension for review

The starting point is [From rich rotations to one set of small doubling](../hinge-transfer/star/cluster-lemma.md) (CL). We also use its references [LS](../hinge-transfer/star/light-sieve.md), [SP](../pin-fibers/sparse-pins.md), [SA](../pin-fibers/sparse-structure.md), [SI](../pin-fibers/sparse-iteration.md), and the [leading digit argument](leading-digits.md). The small-doubling conclusion below uses their local arithmetic, sieve and height estimates. The sharp pin conclusion additionally assumes the one-step and terminal inputs of [log doubling](../hinge-transfer/star/log-doubling.md), including the specified Price and Zou preprint estimates. We do not certify those inputs here.

## 1. A mixed hypothesis

Take $n$ points $P$ in an imaginary quadratic box as in CL §1. Write $L=\log(2n)$, $T\le L^{1/300}$ for the box parameter and $S(P)=\sum_x D_x(P)$ for the sum of positive pinned distance counts. In field coordinates put $\mathfrak b=\sum_{x,y\in P}(y-x)\mathcal O$. For each split rational prime $p$ choose one prime ideal $\mathfrak p$ over it. Write $j,j'$ for the chosen and opposite orders of $(y-x)\mathfrak b^{-1}$ on a nonzero arm and $t=j+j'$. The length determines $t$. Define the leading digit $b_p(y-x)$ on the chosen side as in [leading digits §1](leading-digits.md), relative to $\mathfrak b$.

Write $\Pr_*$ for the number of ordered pairs of **distinct** points in an event divided by $n^2$. Choose one of the following tests at each split prime, independently of the choices at other primes. All choices can depend on $P$.

| Test | Failure event $F_p(x,y)$ | Cost $e_p$ |
|---|---|---|
| I | $j\ne0$ | $\Pr_*(F_p)$ |
| II | $j\ne f_p(x,t)$ | $\sqrt{\Pr_*(F_p)}$ |
| III | $b_p(y-x)\notin\lambda_{p,x,t} R_p$ | $\Pr_*(F_p)$ |

The function $f_p$ is arbitrary. In III, $R_p\subseteq\mathbb F_p^*$ has cardinality at most $p^\beta$ and $\lambda_{p,x,t}\in\mathbb F_p^*$ is arbitrary. Here $\beta>0$ is a sufficiently small absolute constant. Only the list $R_p$ must be common across pins and order sums at $p$.

For fixed $B\ge1$ and sufficiently small absolute $\delta>0$ suppose
$$
                   \sum_{p\le Z,\ p\ {\rm split}} e_p\le B Z^\delta
                              \qquad (Z\ge2).                         \tag{1}
$$
For an absolute $a$ specified below put $M=1+\sum_{p\le T^a}e_p$, restricting all such sums to split primes.

* For large $T$ and $S(P)\le n^2/\sqrt L$ there exists $P'\subseteq P$ with
$$
     |P'|\ge(1-O_B((\log T)^{-1/4}))n,\qquad
           \log(|P'-P'|/|P'|)\ll_B M^2(\log T)^4.                    \tag{2}
$$
* With the additional one-step and terminal inputs,
$$
                         S(P)\gg_B n^2/\sqrt L .                      \tag{3}
$$

The same conditional estimate (3) holds on the arithmetic rectangles of CL §7, with $\log(N/n)\le c L^{1/300}$. One may use the original generator ideal in the hypothesis. For such rectangles it suffices to check (1) through a fixed power of $2+\log(N/n)$, as explained in §6.

Using I at every prime recovers the hypothesis of CL. Using II can permit frequent positive orders on **both** sides, provided the way they split is usually determined by the pin and the total. The square root pays for exceptional large primes in slices with varying denominators. Test III needs no such prediction of the order.

## 2. The denominator slices and the large untested primes

Use CL §3, translating by an anchor and writing $\mu_x x\in\mathfrak a$ with $\mu_x\le e^{2T}$ a positive integer, $|x|\le2R$, $R^2\le ne^T N\mathfrak a$, $\log\Delta\le T$. Here $N$ on ideals denotes their norm and $\Delta$ is the absolute field discriminant. On a pair of slices $\mu_x=m,\mu_y=k$ use the lattice
$$
 \mathfrak b_{mk}=\mathfrak b\cap (mk)^{-1}\mathfrak a .
$$
By CL (7) use a coefficient square of $n\le N_{\rm sq}\ll n e^{9T}$ sites. There are at most $e^{4T}$ slice pairs. For individual slices use $\mathfrak b_m$ defined analogously. Set
$$
 r_{\mathfrak p}=\max(0,\operatorname{ord}_{\mathfrak p}(\mathfrak a/\mathfrak b)),
 \quad Y_0=e^{1000T},\qquad H_p=\lceil 1000T/\log p\rceil .
$$
We have $r_{\mathfrak p}\log p\le 2T$ by the individual denominators and the valuation inequality for differences. With $j_*$ the order on the chosen side relative to $\mathfrak b_{mk}$,
$$
 j=j_*+\max(0,r_{\mathfrak p}-v_p(mk)),\qquad
               |j-r_{\mathfrak p}|\le j_*+v_p(mk).                   \tag{4}
$$
The same relations hold on the opposite side.

Choose $\alpha>0$ sufficiently small as in §5. Fix $a>30/\alpha$, $P_0=T^a$, $\delta<\min(\alpha/4,1/(10a))$. Leave $p\le P_0$ untested by the sieve. Partition $P_0<p\le Y_0$ as follows. Use $D_{\mathfrak p,1}$ including the diagonal, as in CL.

* For $r_{\mathfrak p}=0$ call the prime light if $D_{\mathfrak p,1}<p^{-\alpha}/2$, heavy otherwise.
* For $r_{\mathfrak p}>0$ put primes of type II with $e_p<p^{-\alpha}$ in a set $J$. Call all other such primes heavy.

Then
$$
       \sum_{p\in J}\Pr_*(F_p)\ll_B T^{-20},\qquad
                     \sum_{\rm heavy}p^{-2\alpha}\ll_B 1.            \tag{5}
$$
Indeed the first sum is bounded by $\sum_{p>P_0}e_p p^{-\alpha}\ll_B P_0^{\delta-\alpha}$ by dyadic summation. This bound also controls the second sum at primes with $e_p\ge p^{-\alpha}/4$, up to a factor four.

For $r_{\mathfrak p}=0$, SP (3) gives $\sum D_{\mathfrak p,1}\log p\ll T$ on these primes. To see this with varying denominators, use the global collision functions of SP §2 and average over each individual slice square for the variable $x$. For any fixed $y$ the relevant local lattice equals $\mathfrak b$ at the chosen side, so all uniform hit probabilities are unchanged. The positive moment comparison costs at most $O(e^{12T})$ in place of $e^T$ after summing slice squares. The comparison moduli are $\exp(O(T^2))=n^{o(1)}$, and a larger constant in the initial-list threshold suffices. The heavy contribution here is $O(T P_0^{-\alpha})$. For $r_{\mathfrak p}>0$ of type I with $e_p<p^{-\alpha}/4$ the chosen order is zero on at least half of all pairs. Use CL (8a), or average $p^{r_{\mathfrak p}}\mid \mu_x\mu_y$ on those pairs, to get $\sum r_{\mathfrak p}\log p\le8T$ there.

For the remaining primes, of type III with $e_p<p^{-\alpha}/4$, we show their total log weight is $O(T)$. Suppose it exceeds $100T$ and take a sublist of weight $U\in(100T,1100T]$. A positive fraction of all ordered pairs succeed on a subset of weight at least $U/2$ by averaging. There are at most $2^{U/\log P_0}=\exp(o(T))$ subsets.

Fix such a subset, a pair of slices and a pin $x$ in the first. Under uniform coefficient residues of $y$ on $\mathfrak b_{mk}$, the probability of positive relative order $j_*$ on either side is at most $2/p$ by the union bound. If both are zero, then $t$ is fixed by the two offsets in (4). The leading digit relative to $\mathfrak b$ is a fixed nonzero multiple of the first projection of $y-x$ relative to $\mathfrak b_{mk}$ modulo $p$. Success therefore requires one of at most $p^\beta$ values of a surjective linear projection. The local density of this necessary condition, allowing either positive relative order, is at most $(2+p^\beta)/p\le p^{-1/2}$ for large $T$. Distinct rational primes are independent on uniform residues. The product modulus is at most $e^{1100T}$, giving count $O(N_{\rm sq}e^{-U/4})$ for $y$ by direct comparison in the square. Summing the pins, slice pairs and subsets gives $O(n^2 e^{13T-U/4+o(T)})=o(n^2)$, a contradiction. This proves (5).


## 3. Transferring the failures and restricting the heights

Take $C_0\log T\le V\le T$ with $C_0$ sufficiently large **after** $a$ is fixed. Sieve at the chosen side for light primes with $\log p>V$ and all split $Y_0<p\le n^\theta$ as in CL §3. Denote the survival indicator by $W$, the full product by $\Omega$, the high product by $\Omega_h$, so $\Omega_h/\Omega\ll T$. The lower bound on products of subsets in CL (9) and the two-output estimate CL (10) hold unchanged. The selected lattice order agrees with $\mathfrak b$ on all tested sides.

The mean on ordinary pairs of the score
$$
             A=\sum_{\rm light,\ p\le e^V}(\log p)\min(j,H_p)
$$
is $O(V)$, assigning $H_p$ on the diagonal in the truncation. Use LS §4 item 1 and the individual slice comparison of CL §3. The needed smallness is $(T/V)(\log p)p^{-\alpha/2}\le1/4$ since $p>T^a$. The upper estimate of CL (9) gives $\mathbb E W A\ll\Omega V$, with expectations over $P^2$.

We may remove arms with $j$ or $j'$ reaching $H_p$ at any $p\le Y_0$ at cost $o(T^{-10}\Omega_h n^2)$ passing arms. For $p\le e^{2T}$ the slice-square density is at most $e^{-998T}$ on either side by (4). For the rest sum $p^{-H_p}$ as in CL §4. In each case use just the high test. Explicitly, for a nonnegative periodic indicator on differences in a pair square, of independent density $g$ and modulus $e^{O(T)}$ supported on primes $\le Y_0$, the high Gram estimate of CL §3 bounds the count by twice $\Omega_h$ times the ordinary count plus $O(\Omega_h g N_{\rm sq}n/Y_0)$ per slice pair. An arbitrary restriction of the pins is allowed.

Now remove all failures at primes in $J$. Each such $p$ is $\le e^{2T}$ by the bound for $r_{\mathfrak p}$. After the caps, partition the failures by the exact $j,j'<H_p$. The constraint $f_p(x,j+j')\ne j$ restricts only the pins. The order condition is periodic on differences in the pair square modulo $p^{H_p}$ by (4). Apply the same high Gram estimate with $g\le1$ and sum. There are at most $e^{2T}O(T^2)$ terms before slicing, so the errors are negligible. The main term is $O_B(T^{-20}\Omega_h n^2)$ by (5).

For $p\le P_0$ write $F_p^*$ for the failure restricted to $j,j'<H_p$, with zero on the diagonal. We need the stronger estimate
$$
                    \mathbb E W\sum_{p\le P_0}1_{F_p^*}
                               \ll \Omega M.                         \tag{6}
$$
For I and II partition again by $j,j'$. In III partition further by $\lambda_{p,x,j+j'}$. Each term is $1_X(x)G(y-x)$ with $0\le G\le1$ on a single untested modulus $p^{H_p}$. This remains true on each pair square since calculating the digit needs only $j+1$ powers relative to $\mathfrak b$. In the middle moment on individual slice squares, $y$ may lie anywhere in $P$. Varying $x$ by $p^{H_p}\mathfrak b_m$ preserves the indicator on differences since $\mathfrak b_m\subseteq\mathfrak b$.

Apply CL (9), upper estimate, with this single bounded score and the restricted pins. To make the dependence on the score explicit, in LS §2 the score factors have product at most one for each fixed tuple of shifts and depend only on the one untested prime. This leaves the centered moment and support sums there valid. The restriction $X$ is used at the final Hölder step. In the high Gram estimate on each pair square the low upper polynomial times $G$ is nonnegative of independent mean at most two. Thus the upper bound is
$$
        3\Omega\,\mathbb E 1_XG + O_D(\Omega_h T^{-D})
$$
per term. Any fixed $D$ is permitted by choosing the LS moment exponent larger than $D+20$ and then choosing $C_0$ sufficiently large, absorbing the $e^{12T}$ slice factor before taking the moment root. Take $D>2a+20$ since there are $O(T^{2a+2})$ terms. The ordinary means sum to at most $\sum_{p\le P_0} e_p$, proving (6).

Two more deletions bound the initial heights. We can impose
$$
     \sum_{\rm heavy}j_*\log p\le40T,\qquad
             \sum_{p\le P_0}j_*\log p\le100aT                         \tag{7}
$$
at cost $o(T^{-10}\Omega_h n^2)$. For the first use CL (12) with (5). A violating subvector of cost in $(40T,1040T]$ can be chosen by adding units of order. There are at most $\exp(2080\alpha T+O_B(1))$ possibilities of individual density at most $e^{-40T}$. For the second, take a subvector of cost $w\in(100aT,100aT+a\log T]$. The sum of their densities is at most
$$
        \sum e^{-w}
            \le e^{-50T}\prod_{p\le P_0}(1-p^{-1+1/(2a)})^{-1}
            \le \exp(-50T+O_a(\sqrt T)).
$$
For the last estimate sum over all integers from two through $P_0$. Every specified subvector requires membership through at least the specified orders relative to the pair lattice. Each modulus is $e^{O_a(T)}$, so the ordinary count at fixed pin is at most twice the density times $N_{\rm sq}$. The high Gram error also carries the density. The $O(e^{13T})$ total comparison factor is absorbed in both cases for $2080\alpha<1$.

## 4. Counting ratios with a bounded number of failures

Put $\ell=\log T$. Keep arms satisfying the preceding conditions and additionally
$$
             \ell\sum_{p\le P_0}1_{F_p^*}+A\le b,\qquad
                           \ell\le b\le T.                           \tag{8}
$$
Group by pin, length and allocations above $n^\theta$ as in CL §4. There are boundedly many allocations at each length since for an arm $d=y-x$ we have $N((mkd)\mathfrak a^{-1})\ll ne^{9T}$, and $\mathfrak b$ lies locally inside $\mathfrak a$ there. At a split prime, the change in chosen order determines the opposite change. At the tested primes and primes in $J$ the change is zero. This last assertion uses that **both arms** have the same pin and $t$ and both obey the order predictor.

For a ratio $u$ within one group, its height $H(u)$ is the log norm of its denominator ideal. This equals the sum of absolute chosen-order changes times $\log p$. Equations (4) and (7) bound the heavy contribution by $88T$ and the small-prime contribution by $(200a+8)T$, since for each arm $\log(mk)\le4T$. Untested light primes add at most $2b$. Thus $H(u)\le C_*T$ for $C_*=200a+100$.

The common list $\mathcal U(h)$ across all groups of ratios of height at most $h$ satisfies
$$
         \log(1+|\mathcal U(h)|)
           \le C_{a,\beta,B}\,b+2\alpha\min(h,88T)+12\beta h.         \tag{9}
$$
For heavy primes use the signed order count LS (13) with (5). For untested light primes one integer for each arm of size at most $e^b$ suffices. At small primes of type I and II the changes vanish except on the union of the two failure sets. There are at most $2b/\ell$ exceptions. Recording the primes and signed changes of size at most $H_p$ costs $O_a(b)$ in the log count. The ideal orders determine the rotation up to at most six units.

It remains to treat small primes of type III. Let their total log weight be $U$. If $U\le4h+4$, the number of possible signed changes on these primes is at most
$$
                   e^{\beta h}\prod_{p\ {\rm here}}
                              (1+2/(p^\beta-1)).
$$
The log of each factor is at most $\beta\log p$ for sufficiently large $p$ depending on $\beta$, so the log count is at most $5\beta h+O_\beta(1)$.

If $U>4h+4$, take a fixed initial list of log weight $U'\in[4h+4,4h+4+a\ell]$. If $h\le(2a+2)b$ just use the signed order count at exponent two on **all** primes, giving $O(e^{2h})$ possibilities by convergence. Otherwise, on the initial list mark every failure of either arm, and every prime where $u$ is a nonunit. These omissions cost at most $2ab+h$ in log weight by (8) and the height bound. At the other primes record the residue of $u$ on the chosen side. It belongs to $R_p/R_p$ since both arms have the same multiplier and the same first order. The number of codes is at most
$$
                 \prod_{p\ {\rm on\ list}}(2+p^{2\beta})
                           \le \exp(3\beta U'+O_\beta(1)).
$$
The code determines $u$. Indeed if distinct $u,v$ had the same code then the nonzero integral ideal $(u-v)\mathfrak j_u\mathfrak j_v$ for the denominator ideals $\mathfrak j_u,\mathfrak j_v$ would have norm at most $4e^{2h}$. It is divisible by one prime above every recorded prime, of total log weight at least $U'-2ab-h>2h+\log 4$. This contradiction proves (9) in the remaining case. In particular the large number of possible multipliers incurs no cost in (9).


## 5. Producing the clusters

Use the absolute height constant $C_{\rm ht}\ge1$ of CL §4, which gives the SI height implication on slices. In particular if distinct nonreal rotations $u,v$ have simultaneous output count
$$
 Q_{u,v}=\#\{(x,y)\in P^2:x+u(y-x),x+v(y-x)\in P\}
                          \ge n^2 e^{-4w}
$$
for $w\to\infty$, $w=O(T)$, then $\max(H(u),H(v))\le C_{\rm ht} w$ and $\log\Delta\ll w$. Take $\alpha<1/(10000 C_{\rm ht})$, then $a$ as in §2, then $\beta<\min(1/(100 C_*),1/(1000 C_{\rm ht}))$. These choices make the last two terms of (9) together at most $\min(T/4,h/(10 C_{\rm ht}))$ for $h\le C_* T$. The cap $88T$ on the heavy contribution is important since $a$ was chosen after $\alpha$. Choose $C_0$ as in §3 and now write $C_B$ for the coefficient of $b$ in (9).

Here is the deletion argument for any $b$ as in (8) with $C_B b\le T/4$. Discard groups with fewer than four arms as a separate loss $O(S(P))$, and freeze all other groups as comparison partners. Starting at $h=D_* b$ and doubling, remove base arms carrying two distinct nonreal rotations to their group with maximum height in $(h,\min(2h,C_*T)]$. By the height implication each such pair has $Q_{u,v}<n^2 e^{-2h/C_{\rm ht}}$. By CL (10) and (9) the loss per interval is at most a constant times
$$
  \Omega_h n^2\left(
    e^{2C_B b+2h/(5C_{\rm ht})-2h/C_{\rm ht}}
            +e^{2C_B b+T/2-3T}\right).
$$
For $D_*$ sufficiently large the total is $o(T^{-2}\Omega n^2)$ since $b\ge\ell$ and $\Omega_h/\Omega\ll T$. Each remaining base arm has two distinct nonreal comparisons in its frozen group and all comparisons have height at most $D_* b$. This follows by pairing any nonreal comparison with a second one, since at most two real comparisons are possible. Their common list has size at most $e^{C'_B b}$ by (9).

Assume $S(P)\le n^2/\sqrt L$. Start at $V=\max(C_0\ell,\xi\log\Delta)$ with fixed small $\xi>0$, giving $\Omega\gg_\xi\sqrt{V/L}$ by the reciprocal prime estimate used in CL. Set $b=C(\ell M+V)$ with a sufficiently large fixed constant $C$. We claim $\log\Delta\ll_B \ell M+V$ with constant independent of $\xi$. If $b$ exceeds a sufficiently small fixed multiple of $T$, use $\log\Delta\le T$. Otherwise the lower bound in CL (9), §3 here and Markov's inequality give $\gg\Omega n^2$ passing arms after (8). Groups with fewer than four cost $o(\Omega n^2)$. Apply the preceding deletion argument. By CL (10) summed over the remaining list of pairs, some such pair satisfies $Q_{u,v}\ge n^2 e^{-C''_B b}$, taking the small multiple of $T$ small enough that $2C'_B b\le T$. This uses $\Omega_h/\Omega\ll T$ again. The height implication proves the claim. Taking $\xi$ sufficiently small and absorbing gives
$$
                    V\ll_B\ell M,\qquad \Omega\gg_B\sqrt{\ell/L}.
$$

Repeat with this same $V$ starting from all passing arms, now taking $b=\ell^2 M=o(T/\ell)$. The score losses are $O_B(\Omega n^2/\ell)$ by (6) and the estimate for $A$. The loss for short groups is $O_B(\Omega n^2/\sqrt\ell)$. Including the height deletions gives CL (13). Thus with $\varepsilon=\ell^{-1/4}$ we have all the inputs to CL §5, including the product lower bound and the list of size $\le e^{C'_B b}$ with heights $O_B(b)$. That section and its deterministic comparison in CL §2 give one union of clusters of size $\ge(1-O_B(\varepsilon))n$ and log difference doubling $O_B(b^2)$. This proves (2).

## 6. Inheritance and the sharp conditional conclusion

When restricting to $Q\subseteq P$ of size at least $n/2$, its difference ideal is contained in $\mathfrak b$. Write $c_p,c'_p\ge0$ for the fixed offsets to subtract from the two old orders, so the new total is $t_0=t-c_p-c'_p$. In I, a new failure was also an old failure. In II use
$$
        f_p^{\,Q}(x,t_0)= f_p(x,t_0+c_p+c'_p)-c_p ,
$$
clipping to $[0,t_0]$ if needed. In III the new digit is the old digit times a fixed local unit modulo $p$, by division by the new generator and removal of the new power of $p$. Multiply the old multiplier at $x,t_0+c_p+c'_p$ by the same unit. Thus every cost increases by a factor at most four. Direct similarities between noncollinear field copies have field multipliers and preserve the tests by the same generator adjustment. The argument applies also when starting with any fractional ideal containing all differences.

Choose $\delta<c_0/(4a)$ as well, where $c_0$ is the fixed exponent of the log-doubling one-step alternative. The right side in (2) is $O_B(T^{2a\delta}(\log T)^4)$, within its range for large $T$. Apply CL §6, comparing each current subset directly to the original to keep the same $4B$ throughout. The proof of (2) permits the factor two margin on the upper bound for $T$ used there since all the moment moduli are still $n^{o(1)}$. The successive box parameters decrease to $\sqrt{T+1}$ or a terminal branch, and the losses $O_B((\log T)^{-1/4})$ from (2) and $O(T^{-c_3})$ from the alternative are summable above a sufficiently large fixed threshold. This gives (3) subject to those inputs. The reduction for oblique rectangles in CL §7 applies verbatim with inheritance as just proved.

For the finite cutoff in rectangles write $T_r=\log(N/n)$ and $Z_0=(2+T_r)^{1/\delta}$. In the nontrivial case of SP §1 use its selected residue maps for the original generator ideal. For $Z>Z_0$ assign type I at every extra prime. For $p\le e^{100T_r}$ the total additional cost is $O(T_r)$ by SP (3) for large $T_r$. Beyond it and up to $Z$, when $Z\le e^{c\sqrt{\log N}}$ one could apply the same mean argument with increased parameter. A uniform way to cover **all** $Z$ is as follows. For
$$
                  e^{100T_r}<Z\le e^{c\sqrt{\log N}}
$$
use SP (3) with enlarged parameter $\log Z$ in its proof, since the restriction to the rectangle subset costs only $e^{T_r}\le Z$. The sum of the costs is $O(\log Z)=O_\delta(Z^\delta)$. Finally if $Z>e^{c\sqrt{\log N}}$ every nonzero difference contributes at most $O(\log N)$ primes by $N J(d)\ll N^{10}$ in SP §1, which is enough. Here $c$ is sufficiently small and fixed. At bounded $T_r$ the dense result used by CL already applies. This proves the cutoff assertion.

## 7. Large first-order collision probabilities with almost exact allocation

Here is a family where II applies and the all-I criterion fails. In the Gaussian square choose all split primes $p\le X$ and $Q=\prod_{p\le X,\ p\ {\rm split}}p^8$. Take side length $m=Q H$ with $H=\lceil\exp(X^{400})\rceil$. Write $d_p=\lfloor\sqrt p\rfloor$. In the two projections modulo $p^8$ require the first eight digits of the first projection to belong to $\{0,\ldots,d_p-1\}$. Require the eight digits in the other projection to be a fixed bijective function of this word preserving common prefix lengths, reading least significant digits first. For example apply arbitrary permutations to the children of each node of this rooted tree. Take all allowed sites.

The projections are independent coordinates for the full Gaussian lattice modulo $p^8$. By CRT the size is $n=H^2\prod_p d_p^8$ and $\log(m^2/n)=O(X)$, in the required box range. For any pair whose local words differ, the two orders are equal to their common prefix length. Thus $f_p(x,t)=\lfloor t/2\rfloor$ fails with probability at most $d_p^{-8}$, giving $e_p\le d_p^{-4}\ll p^{-2}$. For $p>X$ use I. Up to $H$ we have $D_{\mathfrak p,1}\le1/p+1/H$ by varying the first coarse coordinate at fixed offset modulo $Q$ and second coarse coordinate. Above $H$ each nonzero difference has only a bounded number of prime factors of its squared norm since $Q\le H$. Hence (1) holds with a uniform constant. Any subset of at least half size also satisfies (1) with bounded coefficient, even with arbitrary dependence between the local words.

On the full allowed set, at each listed prime both first projections have collision probability $1/d_p$. The projections are nonconstant, so passing to the difference ideal leaves these first orders unchanged. The all-I cost through $X$ is therefore $\gg\sqrt X/\log X$ by the prime number theorem in the fixed residue class. This violates (1) with I alone for $\delta<1/2$. The mixed criterion still requires control of the local failures. No proof of that control for arbitrary planar sets or arbitrary sparse rectangles is asserted.

[Finite checks](check_local_predictors.py) · [Output](local-predictors-results.txt)

