# Slower revelation and a centered estimate for the unlabelled primes

**28 December 2026 · AI-assisted proposed proof for independent review**

[Grid guide](README.md) · [Requested digits](requested-lifts.md) · [Spread sieve](spread-sieve.md) · [Check](check_slower_revelation.py) · [Output](slower-revelation-results.txt)

## 1. Beyond a square root

Let $P$ be any $n\ge2$ sites in an arithmetic rectangle of volume $N$ in the plane with any two independent real steps. Write $L=\log(2N)$ and $D_x(P)$ for the number of distinct positive distances from $x$ to $P$. For sufficiently large $N$ and some absolute $c>0$ we propose
$$
 \boxed{\quad
 \log(N/n)\le c\sqrt{\frac{L\log L}{\log\log L}}
      \quad\Longrightarrow\quad
        \sum_{x\in P} D_x(P)\gg\frac{n^2}{\sqrt{\log(2n)}} .
 \quad}                                                                  \tag{1}
$$
In particular every fixed multiple of $\sqrt L$ is included. The same estimate holds in the many-rectangle version of [Longer lifts §1](long-lifts.md) (LL), with exactly its assumptions on the split orders, origins, norm and sides and with $c$ and the implied constant allowed to depend on $\beta,C$. This suffices for (1) by the single-rectangle reductions there, since $n=N^{1-o(1)}$. In either version, for each fixed $\epsilon>0$, all but at most $\epsilon n$ pins see $\gg n/\sqrt{\log(2n)}$ distances, allowing dependence also on $\epsilon$. Apply the sum result on a putative exceptional fraction using $2c$, for which we prove the sum estimate below.

We use [Requested digits](requested-lifts.md) (RD), [Cube root](cube-root.md) (CR), [Spread sieve](spread-sieve.md) (SS) and LL with their dependencies as proposed proof inputs. We retain the references of RD, in particular AP for [All powers](all-powers.md) and TM for [Thin masks](thin-masks.md). As there, sieve and reciprocal-prime inputs use the arguments of [Price](https://hexagonmath.org/2612.03581v1) cited in LL. We explain every change to RD.

Two costs of RD have log modulus of order $T^2$ at log density loss $T$. We slow down the rate of revealing new digits, and relax the spread requirement of SS by the same factor. We can pay the resulting loss in a comparison once a sufficiently large prime changes. We also need the log score of the unlabelled primes in **one** arm. Summing the relaxed bounds separately would lose too much. Instead we center each prime-power agreement and include this extra factor in the moment of the sieve polynomial.

### Parameters and the discriminant

Use LL's $N,\beta,C,\theta,X=N^\theta$ and the split observations of LL §2. Write
$$
 T=2c\sqrt{\frac{L\log L}{\log\log L}},\qquad
 W=\log T,\qquad S=\frac{\kappa W}{\log W},\qquad
 B=\frac{T^2}{S},\qquad \xi=S/T .
$$
Here $\kappa>0$ will be a sufficiently small fixed constant. Then $S\to\infty$, $S\log W=\kappa W$, $S=o(W)$ and $B/L\to 8c^2/\kappa$. We use the box-counting convention of RD §2. For each of finitely many fixed multiples $C_0 B$ we may require $C_0 B<\min(\theta,\beta/100)L$ by reducing $c$ after $\kappa$ is fixed. This includes the combined log modulus of the initial powers and the advances in (6), $200B$ for extraction, and the sums of log moduli, log term counts and log sup norm bounds in the two moment transfers below. For these transfers require in addition $hV\le\beta L/1000$ across all bands so the exponentially small errors before taking roots remain negligible even at the scale $e^{-V/8}$. As in RD, the constants for a first use of the score estimate are fixed using $C_1$ from the preliminary case, then those for auxiliary moduli using this score bound. None needs a positive lower bound on $c$. We assume $n/N\ge e^{-T}$.

In LL §2 we again reduce to $\log\Delta\le C_1 T$. In its preliminary case change only the estimate on the unsieved mean of the orders through $e^{10T}$. Apply [Power density §2, (4)](../pinned-604-additive-sets/power-density.md) with $T'=T+\log 8$ on each piece of adequate density. Its proof uses only primitive nested observations, length of each side at least $N^\beta$ and the initial pointwise bound $O(\log N)$ for the sum of the scores averaged over partners at a fixed site. The latter holds by LL (2) on differences of assigned sites in a piece, with the diagonal adding $O(e^{100T'}T'/|P_j|)=o(1)$ for the assigned set $P_j$. Indeed the thresholds $(\log N)/20$ and $N^{1/10}$ for products in that proof can be changed to $\beta(\log N)/10$ and $N^{\beta/2}$ respectively. All products for the centered moment there are $\exp(O(T'))=N^{o(1)}$. For any two adequate pieces the cross agreement probability at each power is at most the mean of the two within-piece probabilities by Cauchy–Schwarz on the two residue distributions. Thus the low score is $O(T)$ on the required mixtures. This replaces the use of moments of log modulus $O(T^2)$ in LL §2. The higher powers, caps, one-band sieve and rotation argument there are unchanged.

## 2. A sieve with weaker spread

Use the setting of SS §1 with the present $B,T$, and denote the test there by $W_f$ to distinguish it from $\log T$. In SS §2 maximize
$$
                       l^{2-\xi}\Pr_{F_0}(C_l),\qquad l\le e^{200B}.
$$
As there, $\log l\le 3T/\xi=3B$. We obtain subclasses of density at least $e^{-8B}$, lists $J$ with $|J|\ll B/W$ and $\sum_{p\in J}1/p=O(1/W)$, and, for $s\le e^{150B}$ away from $J$, the single-side-per-prime estimate
$$
                       \Pr_{F'}(A)\le s^{-1+\xi}.                          \tag{2}
$$
Here and below the primes of the extraction and sieve are outside the label set and above $B$.

SS (1) holds unchanged, and SS (2) for $q\le e^{C_*T}$ becomes
$$
             \mathbb E W_f' A_q\ll_{C_*}\Omega_f q^{-1+\xi}.                \tag{3}
$$
$\Omega_f$ is the independent product for the original free tests. To verify this, use SS §3, cutting at $d_U=e^{100B}$ for a prime support $U$ of the sieve polynomial. Larger supports cost $O(\Omega_f e^{-40B}/q)$ by the same Gram bound using the new densities. For the smaller supports use CR §2 with the exponent $1/T$ replaced throughout by $\xi$. In the band $V\le\log d_U<2V$ take $h=\lceil10T/V\rceil$ and extract $e^{-V/8}$. The base in CR (2) becomes
$$
                     C\sqrt h\, B^{-3/8+\xi}=O(T^{-0.24}),
$$
since $h\ll T$ and $B=T^{2-o(1)}$. The log moduli and log term counts are $O(hV+T)=O(B)$, so the same transfer gives $O(T^{-0.2} q^{-1+\xi})$ after normalizing by $\Omega_f$. Use $q=1$ for the lower bound with the source indicator as in SS. This proves the assertions.

### A score estimate without the factor $Y^\xi$

We need SS (7) and cap removal on unlabelled primes $B<p\le Y\le e^{C_* T}$ with all the tests above $Y$. A cap $h_p=\lceil 2\log Y/\log p\rceil$ is hit with $W_f'$-weighted probability at most $O(\Omega_f Y^{-1+2\xi})$ in total by (3). We claim
$$
 \mathbb E W_f' \sum_{p,i}(\log p)\sum_{j\le h_p}
               1_{\pi_{p,i}(x)=\pi_{p,i}(y)\bmod p^j}
                     \ll_{C_*}\Omega_f\log Y .                              \tag{4}
$$
Omit $J$, where all contributions vanish. Majorize by the upper polynomial on the test primes outside $J$. For each agreement $r=p^j$ write its indicator as $1/r$ plus a centered factor. The $1/r$ terms give the desired bound by the $q=1$ upper estimate for the polynomial itself and $\sum_{p\le Y}(\log p)/p\ll\log Y$. For the centered terms divide the whole expression by $\Omega_f\log Y$, leaving weights $\log p/\log Y\le1$.

The supports $d_U>e^{100B}$ of the polynomial again cost $o(1)$. Apply the high-frequency estimate for $q=r$ and $q=1$ with coefficient $1/r$ separately for each power, then sum. For smaller supports, including the constant, take the $y$ average in $F'$ first as in SS (5). The resulting function of $x$ for $(U,p^j,i)$ has the following properties.

1. It is centered in each prime in $U\cup\{p\}$ for independent uniform index residues of $x$, fixing the others. In particular $p\notin U$.
2. Writing $d=d_U p^j$, it is bounded by $C^{|U|+1}d^{-1+\xi}$. Expand the centered factors and use (2) on each subproduct. Indeed $\log d\le100B+3C_*T\le150B$.
3. In each band $V\le\log d<2V$ group by the number $k=|U|+1$ of distinct primes. For each chosen set of primes the extra prime is identifiable by its range through $Y$. Sum its possible exponents and both sides **after** extracting $e^{-V/8}$. The sum of the absolute bounds is at most
$$
               e^{-V/8} C_0^k \prod_{a\in U\cup\{p\}} a^{-7/8+\xi},
$$
by the geometric series in $p^{-(7/8-\xi)}$. The sum still has the centering property under uniform residues, using the highest power needed at that prime.

Thus exactly the partition count of CR (2) applies with $k$ slots per factor. A prime occurring in only one factor kills the expectation, even if the exponent there exceeds one. Each set can be ordered in $k!$ ways as the distinguished prime is identifiable, and for a block of multiplicity $u\ge2$ the bound is $C^u B^{1-7u/8+u\xi}$. For transfer to the full box expand back into individual powers. Each term uses log modulus at most $2V$ and is specified by $d$ and the side. For a product of $2h$ terms the log modulus, log count and log bound after extraction are $O(hV)=O(B)$. The total error in the moment is $\exp(-\Omega_\beta(L))$ by box counting, negligible after taking roots by the choice of $c$ in §1. Restriction to the source costs at most $e^{T/h}\le e^{V/10}$. Summation over $k$ and bands now gives $o(1)$ as in (3), proving (4). In particular the constant $C_3$ in LL (10) can still be fixed independently of the later rotation parameters.

## 3. Using fewer new digits at the high primes

Use the original site law and piece assignments as in RD. Start with label primes through $B$, and allow additions through $e^{3T}$. Define $J_p$ as in CR §3 with collision threshold $(S/T)^2$. Use RD's $m_{p,l}$ for the largest mass of any symbol on either side at depth $l$, $a_p=2\sum_{l=1}^{J_p}m_{p,l}$. Through any first crossing of $50B$ in added log weight,
$$
   |\mathcal B|\ll B/W,\qquad \sum_{p\in\mathcal B}J_p\log p\ll B,
                 \qquad\sum_{p\in\mathcal B} a_p\log p\ll T.               \tag{5}
$$
Indeed CR (3) works with $S$ in place of its $w^b$. For powers $p^{J_p-1}>T^{10}$ the entropy charge is $\gg(S/T)\log(p^{J_p-1})$, so a first crossing of a sufficiently large constant times $B$ is impossible. Each final increment is $O(T)$. The exponential moment of RD (2) gives the last estimate since $B\le T^2$.

Keep RD's $m=\lceil T\rceil$ rounds, $V_0=W^{12}$ and
$$
 b_p=\min(J_p,\lfloor V_0/\log p\rfloor)\quad(p\le\sqrt T),
            \qquad b_p=0\quad(p>\sqrt T).
$$
Change the coarse depth at a prime entering in round $t_p$ to
$$
            k_p(t)=J_p+\lfloor(t-t_p)(a_p/S+b_p)\rfloor .                 \tag{6}
$$
The fine depth is again $k_p(t)+J_p$. The log modulus is $O(B)$ by (5), since $T^{3/2}V_0=o(B)$. In particular the data are consistent under the reference laws of RD with entropy budget $T+\log 2$ and the fine boxes retain sides at least $N^{\beta/2}$.

On the adequate fine classes of RD, use CR's heavy and medium-or-heavy masses $u_p,v_p$ at thresholds $T^{-3/2}$ and $100/B$. Add candidate primes with $u_p>S/T$ until none remains in each round. The entropy argument of RD §3 charges at least $(S/(16T))\log p$ per addition, ruling out the first crossing used in (5). At the end of each round,
$$
                \max u_p\le S/T,\qquad
                \sum u_p\ll T/W,\qquad \sum v_p\ll T .                     \tag{7}
$$
For $u_p$ the factorial moment in CR §3 of order $\lceil20T/W\rceil$ uses log modulus $O(T^2/W)=o(L)$. For $v_p$ use order $\lceil T\rceil$ only through $e^{T/S}$, so the log modulus is $O(B)$ and the reference ratio at most $1/50$. Above $e^{T/S}$ through $e^{3T}$ use order $\lceil20T/W\rceil$ as for $u_p$, since $2B e^{-T/S}/100\le T^{-0.4}$. Higher primes through $e^{200B}$ are below both symbol thresholds by box counting after restriction as in CR (4).

### Likelihoods and losses before the cutoff

Keep the three likelihoods $L_t,H_t,G_t$ of RD §4. The first uses the next $b_p$ low digits. The second uses the requested high digits conditioned also on these low digits. The third uses all requested digits given the coarse data alone. The chain order is unchanged. Since each transition contains the next $b_p$ low digits before any newly exposed high digit, the proof of RD (7) gives a round with
$$
      \mathbb E\log L_t\ll1,\qquad
      \mathbb E\log H_t+\mathbb E\log G_t\ll S .                            \tag{8}
$$
In fact, for a fixed digit at depth $D$ the count $n_l$ of rounds where $D-k_p(t)=l$ has partial sums through $j$ bounded by $1+j/(a_p/S+b_p)$. Thus $\sum_l2m_{p,l} n_l\le 2+S$ by summation by parts as in RD. Sum the three expectations with coefficients $1,1/S,1/S$ and use the global chain rule before averaging over rounds.

Use the kernel estimates and marks of RD §5. In (9) there the whole product at primes above $\sqrt T$ still costs $O(1)$, and we can **improve** the last bound of RD (9) to
$$
         \int f(x)g(y)\mathcal K^*(c_x,c_y)\,d\mathbb P^2
                   \ll (\log W)\|f\|_{1+1/W}\|g\|_{1+1/W}
$$
for nonnegative inputs, with the implied constant independent of $\kappa,c$. Indeed split the supremum over cutoffs into two ranges. For $Y\le W^4$ the entire high product above $W^4$ is fixed and satisfies the norm estimate with constant cost by CR §4. All partial products through $W^4$ cost $O(\log W)$ pointwise by Mertens. For $Y>W^4$ no prime through $W^4$ is used. Pay $O(1)$ pointwise for primes above $B$ and for a partial band in $(W^4,B]$ as in CR, then sum the bounds on fixed products of complete bands over $O(\log W)$ cutoffs. The two contributions add.

First marks for agreement through $J_p$ cost
$$
           O\big((\log W)(B/W)(S/T)^2\big)=O(\kappa)
$$
by CR (6), since raising $(S/T)^2$ to $2/(1+1/W)-1$ costs a bounded factor. Very light sources on a subclass list cost $O(1/W)$ uniformly, using $|J|\ll B/W$. Heavy at both endpoints costs
$$
        O\left((\log W)\sum_p u_p^{2/(1+1/W)}\right)
             \ll (\log W) S/W=\kappa
$$
by (7). The remaining medium and heavy marks cost $O(W T^{-3/2}\sum_p(v_p+u_p))=o(1)$ as in RD. Marking $\log G_t>W^3$ in either order costs $O(WS/W^3)=o(1)$ by (8), the likelihood negative-part bound and the pointwise $O(W)$ maximal kernel bound.

These marks have total maximal-kernel mass $O(\kappa)+o(1)$, uniformly in the choice of cutoff. Discard rows above the square root of this bound, losing $O(\sqrt\kappa)+o(1)$ in site mass. Also discard classes with $\log L_t>D$ as in RD, where $D$ is a large fixed constant. Change the threshold in the two-input $H_t$ mark to $DS$ for the log likelihood in each order. The unweighted mean of the row probabilities $r(x)$ in RD §5 is still $O(1/D)$ by (8). The event for the other input still depends only on its high-prime label. Thus the row estimate there, including discarding rows with $r(x)>D^{-1/2}$, holds unchanged **for every common cutoff**, without a factor depending on $S$.

Apply the reserve argument of RD with these prunings. LL (8) still gives $R^{0.56}\ll T$ in the interval case, and $\log Y\le(C_1+1)T$ in either case. Use §2 with $C_*=C_1+1$ for the scores and then a sufficiently large fixed $C_*$ for the auxiliary moduli. The deleted cap hits cost $o(\Omega_f)$ when present, since $Y>B$. By (4) we may keep LL (10), in particular its fixed $C_3$. Choose $\kappa$ so the extra row and site losses $O(\sqrt\kappa)$ are smaller than the fixed tolerances in RD §5. This choice is possible after fixing the local kernel and eligibility constants and before taking the large threshold $H$. In particular on a success rectangle of smaller mass $s$ and larger mass bounded below, the additional loss is $O(\sqrt\kappa)s$ by the row bound. There is no required comparison between $\sqrt\kappa$ and $\eta$. All selection and row estimates now have the same constants up to fixed factors, so the arm reserve with success fractions is $\gg\eta^2\Omega n^2$ as in RD. Here $\eta=1$ in the fixed case and $\eta=R^{-0.04}$ in the interval case, with $\Omega$ as in LL (9).

## 4. Comparisons with two thresholds for the extra cost

As in RD §6, consider nonreal rotations and write $q=q_bq_f$ with $q_f\le Y^{C_3}$ and $q_b$ supported on the label primes. Let $P_*$ be the largest prime dividing $q$, with $P_*=1$ if $q=1$. The extra loss from (3) is
$$
               q_f^\xi\le\exp(C_3(C_1+1)S).
$$
It is one when $P_*\le\sqrt T$ since $B>\sqrt T$. The estimate LL (14), **retaining** its $1/q_f$ before summing over rotations, holds up to a fixed multiple of
$$
 \begin{cases}
       e^D,                    &\log q\le V_0,\ P_*\le\sqrt T,\\
       \exp(O_D(S)),           &\log q\le V_0,\ P_*>\sqrt T,\\
       \exp(W^3+O(S)),          &\log q>V_0 .
 \end{cases}                                                              \tag{9}
$$
Indeed in the first line only low digit pairs are needed. Bound one input's subprobability on these using $L_t$ alone. In the second line use the two alternatives of RD §6 with thresholds $D,DS$ on the log likelihoods. In the third use $G_t$ as there. The support, ordering and local digit statements are unchanged. In particular the same bounds hold after reversal, since the list exclusions are imposed at the new target of the reversed comparison. No likelihood cost is raised to the number of changed primes.

### Paying (9)

For the first line use the fixed-factor estimates of RD. The last line is absorbed exactly as in RD §7 with $Z=W^4$, since $W^3+O(S)=o(Z)$. This includes rotations with only small prime divisors but a large product. For the middle line a different fact is available, namely $\log P_*>W/2$. Use the same restriction to the nonedges in the fixed case and to joined pairs in the interval case as in RD. These restrictions refer to the original integral estimates before the external loss in (9).

* In the fixed case the nonedge estimate on this range is $O(e^{-cW})$ before the extra cost, for some fixed $c>0$. Indeed for $P_*>Y$ the small-variation prefix bound of LL §6 saves a fixed power of the largest dyadic scale. For $P_*$ through $\max(H,\Delta)$ the small-variation discriminant bound saves a fixed power of $\Delta$, and $\Delta>\sqrt T$ in this range for large $T$. The remaining nonedge bins of TM §8 item 2 decay exponentially in the pair total, which dominates a fixed multiple of $\log P_*$ by LL §6. Thus $\exp(O_D(S))$ is affordable.
* In the interval case, above $Y$ retain dyadic decay $O(U^{-0.005})$ from $O(U^{-0.006})$ since $\log(2U)\ge\log P_*>W/2$. This sums to $o(\eta^2)$ as the minimum witnessing scale increases, since $Y\ge\exp(R^{0.19})$. For $P_*\le Y$ one has $\log Y>W/2$. If $\Delta^a>\exp(R^{0.19})$, the bound with saving $\Delta^{-1/16}$ absorbs (9), the factor $\exp(16R^{0.04})$, powers of $\log(2Y)$ and $\eta^{-2}$. Otherwise $R^{0.19}>W/2$. On $\log q>R^{0.42}$ the exponent $-c_2R^{0.23}+O(R^{0.04}+\log R)$ of RD §7 suffices. At smaller denominators shared cut successes exclude joined pairs for cuts, while for either-far the exponent $-c_3R^{0.52}+O(R^{0.42})$ suffices. All losses here are uniform on the indicated ranges.

Consequently the nonedge bound and the joined-pair deletion give the same conclusion as RD §7. This proves (1). The choices of fixed constants follow RD, since the only growing losses occur on ranges with the additional savings just checked.

## 5. Limits and verification

The present argument uses small upper bounds on $T^2/(SL)$ for the moduli and $S\log W/W$ for the marks. Even with no logarithmic losses in the mark estimate, this strategy for paying the second line of (9) relies on comparing $S$ with $W$. The proof does not reach arbitrary power density or arbitrary planar sets in [Erdős 604](https://www.erdosproblems.com/604).

Run [the check](check_slower_revelation.py) and compare [its output](slower-revelation-results.txt). It verifies the distinguished prime-power calculation for correlated residues, includes mixed powers at a repeated prime, and tests the digit charges with nonintegral advancement rates. These are finite diagnostics. They do not verify the asymptotic arguments or the internal proof inputs.
