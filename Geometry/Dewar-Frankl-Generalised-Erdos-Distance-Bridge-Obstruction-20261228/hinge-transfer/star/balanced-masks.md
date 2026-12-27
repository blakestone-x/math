# Sharp pinned distances from balanced projections of a single residue set

**Conditional proof candidate · 27 December 2026 · For independent review**

Let $m,Q$ be positive integers, $Q\le m^{1-\epsilon}$ for fixed $0<\epsilon<1$. Use Gaussian integer coordinates and one nonempty set $S\subset\mathbb Z[i]/(Q)$ of allowed residues. Write $s=|S|$. Let $P$ have $n\ge2$ points and consist of at least a fixed $\delta>0$ fraction of the sites with allowed residues in $[0,m)^2$. Every point of $P$ is such a site.

Use the parameter of [correlated residues](../../pin-scales/correlated.md). For every subset $D$ of the split prime factors of $Q$ forget their entire prime-power coordinates. Write $V_D$ for the resulting image of $S$, and $f_D(w)$ for the number of allowed classes above $w$, extended by zero. Set
$$
 A=\max_D\frac{|V_D|\sum_w f_D(w)^2}{s^2},\quad a=1+\log A,
 \qquad L=\log(2n).
$$

We propose the following estimate with an absolute finite $C$.
$$
 \boxed{\displaystyle \mathcal D(P)=\sum_{x\in P}D_x(P)
 \gg_{\epsilon,\delta} \frac{n^2}{\sqrt L\,a^C}.}                             \tag{1}
$$
Here $D_x$ counts distinct positive distances. In particular **bounded second-moment ratios suffice for the sharp order**, even if many small split primes divide $Q$. There is no hypothesis on additive energy and no factorization assumption on $S$. The previous bound lost up to $\sqrt{\log\log(3n)}$ even at $A=1$. Relative density is measured in the original mask throughout. We never assert that an arbitrary restriction has similar projection ratios.

The argument combines [the congruence proof](../../pin-scales/crt-pins.md) (CP), [two rotations](../../pin-fibers/sparse-structure.md) (SA), [the light-prime sieve](light-sieve.md) (LS) and [the cluster argument](cluster-lemma.md) (CL). The two invocations of box compression in §6 assume [finite degree](finite-degree.md) and [log doubling](log-doubling.md), including their specified uses of [Price v1](https://hexagonmath.org/2612.03581v1) and [Zou v1](https://www.proofforum.org/abs/PF:2026.000053). These preprints and the repository arguments are unverified. The rotation estimates and the first small-doubling conclusion do not require those compression inputs.

## 1. Counting with a choice of projection

Put $M=\lceil m/Q\rceil$. Thus $n\asymp_\delta sM^2$, $\log M\asymp_{\epsilon,\delta} L$. Let $u\ne1$ be a Gaussian rational rotation of reduced denominator norm $q\le M^{1/2}$. For each split prime $p$ put $j_p=|{\rm ord}_{\mathfrak p}(u)|$ using one of the two primes above $p$. Then $q=\prod p^{j_p}$. There are at most $4\cdot 2^{\omega(q)}$ choices of $u$ for fixed $q$.

Take **any** $D$ as above containing all split primes dividing both $q$ and $Q$. At every additional prime in $D$ require $1-u$ to be a unit on both sides. For two subsets $E,F$ of $S$, let $C(u;E,F)$ count ordered pairs in $P^2$ satisfying
$$
 z=x+u(y-x)\in P,\qquad y\bmod Q\in E,\quad z\bmod Q\in F .
$$
Use the probability measure $\nu_D$ giving an individual allowed class above $w$ mass $f_D(w)/\sum_v f_D(v)^2$. We have
$$
 C(u;E,F)\ll_\delta\frac{n^2 A}{q}
                       \sqrt{\nu_D(E)\nu_D(F)}.                              \tag{2}
$$
Indeed replace the square by uniform lifts modulo $Qq$ for the upper bound, at a constant cost by $q\le M^{1/2}$. At primes in $D$ use $(y,z)$ as variables. The cost is $p^{-j_p}$ by CP §2, also valid at an added prime since the Jacobian there is a unit. Drop the constraint on the forgotten coordinates of $x$. At changed primes outside $Q$ integrality costs $p^{-j_p}$. On the remaining coordinates the projected inputs $v,w$ give projected output $(1-u)v+uw$. Writing $f_E,f_F$ for the restricted fiber sizes, the remaining numerator is at most
$$
 \sum_{v\in V_D}\sum_w f_E(w) f_F((1-u)v+uw)
 \le |V_D|\|f_E\|_2\|f_F\|_2 .
$$
The second sum may extend over the entire quotient since $u$ acts bijectively on it. Use $\sum f_E^2\le\sum f_D f_E=\nu_D(E)\sum f_D^2$, and similarly for $F$, then divide by $s^2$. This proves (2). The same bound counts pairs on subsets with the original $n$ on the right.

## 2. Starting without a box

Let $t=\log(3L)+2a$. Suppose $t\le L^\tau$ for a sufficiently small fixed absolute $\tau>0$, and $\mathcal D(P)\le n^2/\sqrt L$. We show that a subset of size $(1-o(1))n$ has log difference doubling $O_{\epsilon,\delta}(t^4)$.

At split primes $e^t<p\le M^\theta$ outside $Q$ require order zero on a selected side of the displacement, for small fixed $\theta>0$. Write $W$ for survival and $\Omega$ for the product of $1-1/p$. Then $\Omega\asymp_{\epsilon,\delta}\sqrt{t/L}$ by Mertens in the two odd classes modulo four, since $\log Q=O_{\epsilon,\delta}(L)$ and the omitted primes above $e^t$ have bounded reciprocal sum. Group by pin, positive radius and both orders above $M^\theta$ as in CP §4. There are boundedly many groups per pin and radius. Comparison ratios have denominator supported on $p\le e^t$ or $p\mid Q$.

For $q\le M^{1/2}$, (2) with $E=F=S$ holds with the extra factor $O(\Omega)$ if we count only passing pairs for such rotations. This is the one-band upper bound after fixing both residues modulo $Qq$, as in CP §4. All tested primes are prime to $Qq$. For $\sigma=1/t$,
$$
 \sum_{q\ {\rm supported}}2^{\omega(q)}q^{-1+\sigma}
 \ll_{\epsilon,\delta} t^{O(1)}.
$$
For $p\le e^t$ use $p^\sigma\le e$ in the Euler product. The other primes number $O_{\epsilon,\delta}(L)$ and have $p^{-1+\sigma}\le e^{1-t}$. Thus comparisons with $t^2<\log q\le\tfrac12\log M$ cost $O(\Omega n^2 A t^{O(1)}e^{-t})=o(t^{-100}\Omega n^2)$.

For larger $q$ first shorten the list. At split $p\le e^t$ outside $Q$ discard arms whose combined order over these primes, on both sides and weighted by $\log p$, exceeds $t^2$. Their cost is $o(t^{-100}\Omega n^2)$. Indeed extract powers of the two ideals one unit at a time with log norm in $(t^2,t^2+t]$. For a fixed resulting ideal of norm $d$, the congruence on the arm costs $O_\delta(\Omega n^2/d)$. Resolve both inputs modulo $Qd$, where $d=M^{o(1)}$, and apply the outer sieve on the free digits. Summing with exponent $1/t$ costs $e^{-t}\prod_{p\le e^t}(1-p^{-1+1/t})^{-2}\ll e^{-t}t^{O(1)}$ in relative units. Now the extra part of a comparison denominator outside $Q$ has log at most $2t^2$, with $e^{O(t^2)}=m^{o(1)}$ choices including sides. The part supported on $Q$ has $m^{o(1)}$ choices by CP §6 since $q\le2m^2$. Thus by CP §6, base arms in groups of size at least four admitting a ratio of denominator norm $>M^{1/2}$ are negligible, using two distinct nonreal rotations. Groups with at most three arms cost $O_{\epsilon,\delta}(\mathcal D(P))$.

For use in §3 write $a_X=|X|/n$. For all $X,Y\subseteq P$ we have
$$
 n^{-2}\sum_{X\times Y} W
 \ge 0.8\Omega a_X a_Y-O_{\epsilon,\delta}\big(\Omega(t^{-10}a_X^{1-1/h}+e^{-t^4})\big),
 \qquad h=2\lceil t^4\rceil .                                              \tag{3}
$$
Use the high sieve above $\exp(t^6)$ and LS §§2–3 below it, restricted to the indicated list. For each original allowed class the free coordinates lie in an $M$-square with affine shifts. For every tested prime in the lower list the mass of any selected residue in $P$ is $O_\delta(1/p+1/M)$ by filling all classes. The proof of LS (6) therefore applies uniformly to an $x$ variable averaged over any one class square and $y$ in the full $Y$. In LS (7) use blocks starting at log prime $t$, with $O(\log t)$ blocks, $\max J\ge \exp(2^j t)$ in block $j$, and $O(h(\log t)^2)$ old primes. The exponential saving beats every power of $t$. Moment moduli have log $O(h t^6\log t)=o(\log M)$ for $\tau<1/20$. The absolute sum before the rectangle error is $t^{O(h)}$ as in LS (8). The full class squares together have $O_\delta(n)$ sites. Restrict by Hölder at the end, retaining $a_X^{1-1/h}$. On each pair of classes all exclusions are affine conditions on free-coordinate differences. The Gram comparison in LS §3 for replacing the high sieve thus has error $O(\Omega_h M^4 e^{-t^6})$ per pair of classes, with $\Omega_h$ the high product. Summation and $\Omega_h/\Omega\ll t^3$ give (3), taking the lower moment error $O(t^{-20})$ before that ratio.

## 3. A reusable step from comparisons to doubling

Here use a working set $B$ of size $N$, with $a_X=|X|/N$ in this section. The following are sufficient, with $b\to\infty$ and $\eta\to0$ such that $\log(1/\eta)=o(b)$.

* All products have passing count at least
  $$
  \Omega N^2\big(0.8 a_X a_Y-O(\eta^2 a_X^{1-1/h}+\exp(-H))\big)
  $$
  with $b=o(\min(h,H))$.
* Except for $O(\eta^2\Omega N^2)$ passing arms, each has two distinct nonreal rotations from a list with $\log q\le b$ carrying it to other arms of the same pin and radius in $B$. The list has size $\exp(O(b))$ by Gaussian factorization.
* For each such pair $u,v$ on each $X\times Y$ the passing simultaneous output count is at most
  $$
      \Omega e^{O(b)}\big(Q_{u,v}(X,Y)+e^{-H}N^2\big),
  $$
  where $Q_{u,v}$ counts ordinary pairs whose two rotated targets are both in $B$.

Then there is $B'\subset B$ with
$$
 |B'|\ge(1-O(\eta))N,\qquad \log(|B'-B'|/|B'|)=O(b^2).                       \tag{4}
$$
Indeed repeat CL §5. While at least $\eta N$ points remain, use them as $Y$ against the full set. Some pair of rotations has ordinary count $\ge e^{-O(b)}N^2$ by the three bounds. SA §4 supplies a cluster inside $Y$ of size $\ge Ne^{-O(b)}$ with difference set of size $\le Ne^{O(b)}$. Remove it. Among the resulting $e^{O(b)}$ clusters, call a product bad if every list pair has ordinary count below $N^2 e^{-C_1 b}$ on it. Taking $C_1$ sufficiently large, summing the last bound over products and rotations shows that bad products contain $O(\eta^2\Omega N^2)$ passing arms including all exceptions. Apply the first bound once per row against the union of bad partners. The errors sum since $\sum_i a_{Y_i}^{1-1/h}\le e^{O(b)/h}$ for the clusters $Y_i$. Thus the bad area is $O(\eta^2 N^2)$. One row has good partners covering $(1-O(\eta))N$ points. Each partner has difference set with the row of size $\le Ne^{O(b^2)}$ by CL §2, including the rational trace calculation. The difference triangle inequality through that row and the sum over all partner pairs give (4).

For §2 take $B=P$, $b=t^2$, $H=t^4$, $\eta=t^{-1/4}$. The ordinary count alone is an upper bound since $\Omega^{-1}\le e^{O(t)}$. First prune arms by the small-prime cost, then use the groups before discarding bases with a large comparison. Each retained base has two nonreal choices because at most two rotations are real. Equation (3) and the loss bounds of §2 give (4), as claimed.

## 4. Testing digits inside a Gaussian box

Now suppose a subset $B$ of the original $P$, $N=|B|\ge c_* n$ for a fixed $c_*>0$, is in a Gaussian Price box with sufficiently large parameter $T\le2L^{1/300}$. Translate by one point and use a direct similarity, writing the coordinates as $w_x=\lambda(x-x_0)$ with $\lambda\in\mathbb Q(i)^*$. The Gaussian ideal is principal, so after division by a generator we have
$$
 |w_x|\le 2\sqrt{Ne^T},\qquad \mu_x w_x\in\mathbb Z[i],\quad
 1\le\mu_x\le e^{2T},\quad\mu_x\in\mathbb Z .
$$
This is CL §3 after anchoring. Rotations are unchanged. Constants may now depend also on $c_*$. Put $Y_0=e^{T^3}$, $R=T^J$ for a sufficiently large absolute $J$, and $X_0=N^\theta$ with sufficiently small fixed $\theta$. Select one side of each split prime. In the local copy of $\mathbb Q_p$ use as label the digit at place zero of $w_x$, also for nonintegral elements. Two elements whose difference has positive order have equal labels. Indeed all digits through place zero agree. Fix $\alpha=1/8$. Among split $R<p\le Y_0$ put a prime on the exceptional list $\mathcal H$ in either case below.

1. The probability of equal labels for independent uniform points of $B$ is $\ge p^{-\alpha}$.
2. With $k_p={\rm ord}_p Q$ (zero allowed), one has $-{\rm ord}_{\mathfrak p}\lambda>k_p$ at the selected side.

Then
$$
                         \sum_{p\in\mathcal H}p^{-1/2}=O(1).                 \tag{5}
$$
For case 2, integrality of $w_x$ forces a specified digit in the original free grid after fixing an allowed class. Thus at most $O_{\delta,c_*}(1/p+1/M)$ of $B$ is integral there. Every other point has $p\mid\mu_x$. Averaging gives $\sum_{\text{case 2}}\log p\le4T$.

For case 1 fix a most frequent label at each prime. It has mass at least $p^{-\alpha}$. If the sum of $p^{-1/2}$ exceeds one, choose a sublist with this sum in $[1,2]$. The expected sum of $\log p$ over hits of these labels is at least $R^{1/2-\alpha}\log R$. In contrast the probability of a sum over $10T^3$ is $O(e^{O(T)-5T^3})$. To see this, extract a subcollection of hits with log product in $(10T^3,11T^3]$. Slice by $\mu_x=m_1$ and enlarge each slice in the coordinates $m_1w_x$ to a square with $O(Ne^{5T})$ sites of side at least $\sqrt N$. On uniform residues the digits are independent uniform, since for each prime the digit is determined modulo $p^{1+{\rm ord}_p m_1}$ with each value equally frequent. The total log modulus is at most $11T^3+2T$. Thus the probability for one subcollection of product $d$ is $O(e^{O(T)}/d)$ after summing squares. Sum over subcollections using $d^{-1}\le e^{-5T^3}d^{-1/2}$ and $\prod(1+p^{-1/2})\le e^2$ on the sublist. The total possible score is at most $2T^3 e^{T^3/2}$, so its expectation is at most $11T^3$ for large $T$. This contradiction proves (5).

Require unequal labels at all split primes in $(R,Y_0]$ outside $\mathcal H$ and at all split $Y_0<p\le X_0$. The latter test is standard one-sided avoidance. Denote the full survival indicator by $W$, and the full and high products by $\Omega,\Omega_h$. Thus
$$
 \Omega\gg\sqrt{\log T/L},\qquad \Omega_h/\Omega\ll T^2 .
$$
We verify the following bounds with $h=2\lceil T/\log T\rceil$:
$$
 \begin{aligned}
 N^{-2}\sum_{U\times V}W
 &\ge \Omega\big(0.8 a_U a_V-O(T^{-10}a_U^{1-1/h}+e^{-T^3/100})\big),\\
 N^{-2}\sum_{U\times V} W\,1_B(x+u(y-x))1_B(x+v(y-x))
 &\ll \Omega_h\big(N^{-2} Q_{u,v}(U,V)+e^{-T^3/100}\big).                    \tag{6}
 \end{aligned}
$$
Here $U,V\subset B$, $a_U=|U|/N$, and the second estimate includes single outputs by repetition. It follows by dropping the low test and applying SA (7) on each pair of slices in the common lattice $(m_1m_2)^{-1}\mathbb Z[i]$, exactly as in CL (10). The square has $O(Ne^{9T})$ sites and one loses only $e^{O(T)}$ after summation against $Y_0^{-1/16}$. The same estimate holds when an extra indicator restricts $y$ and another restricts the output $z$, by the bounded-function form of that proof.

For the first estimate apply LS §2 to label equality, averaging $x$ in one slice square at a time. Low labels are uniform and independent under the residue model just used. The other variable has mass at most $p^{-\alpha/2}$ at any label. These are precisely the two facts used for centering and for LS (6), even for a fixed tuple of second variables in the centering step. The log modulus for a moment term is $O(hT^3\log T+2T)$, since the additional powers divide $m_1$. There are $O(\log T)$ blocks and the fresh-weight product is at most $T^{O(1)}$. Hence LS (7)–(8) work with any fixed polynomial accuracy by choosing $J$ sufficiently large. The total enlargement factor $e^{O(T)}$ before taking the $h$-th root costs only a fixed power of $T$. Keep $a_U^{1-1/h}$ by Hölder.

For the high-frequency replacement of LS §3, work on each pair of slices in their common lattice. First partition both endpoints by the low tested digits at primes dividing $m_1m_2$, costing at most $e^{8T}$ products since the product of those primes is at most $m_1m_2$. With these digits fixed the two nonnegative low polynomials of LS §3 are functions of the common-lattice difference, since at every other low prime both inputs are integral. Their individual Fourier denominators have log $O(T^3\log T)$ and their independent means are at most $e^{O(T)}$. Indeed, summing the monomials absolutely costs at most two per frozen prime and $1+1/p$ at each other low prime. Thus the Gram estimate in [sparse pins (6)](../../pin-fibers/sparse-pins.md) costs $O(\Omega_h e^{O(T)}N^2/Y_0)$ even after summing products and slices. Recombine, then apply the low moment estimate with error exponent at least 20. The same sandwich as in LS §3 gives (6).

Group by pin, radius and orders above $X_0$. The two orders above each split prime have fixed sum at fixed radius, and there are $O(1)$ groups per pin and radius by $|m_1m_2(w_y-w_x)|^2\ll Ne^{9T}$. We may delete $o(T^{-10}\Omega N^2)$ passing arms so that within the remaining groups
$$
                              \log q\le 4T^2.                                \tag{7}
$$
Here are details. Negative selected orders of each displacement have total absolute log cost at most $4T$ by the two denominators. Tested primes have no positive selected orders. For the untreated list $\mathcal U$ consisting of split $p\le R$ and $\mathcal H$, require that positive selected orders cost at most $T^2$. If they cost more, select a subvector of cost in $(T^2,T^2+T^3]$. In the common lattice the condition of positive orders at least these entries implies a congruence of index $d$, the exponential of the selected cost, by multiplication by $m_1m_2$. Its ordinary count on a pair of slices is $O(Ne^{9T}N/d)$, by fixing one endpoint. Multiplying its indicator by the high majorant adds a factor $O(\Omega_h)$ to this upper bound by the same Gram estimate, since the congruence mean is $1/d$. With $\sigma=1/\log R$,
$$
 \prod_{p\in\mathcal U}(1-p^{-1+\sigma})^{-1}\ll(\log R)^{O(1)}              \tag{8}
$$
by (5) and $p^\sigma\le e$ below $R$. Summing costs $O(\Omega_h N^2 e^{O(T)-\sigma T^2}(\log R)^{O(1)})$. The high tested orders are zero since the denominators are units. The difference of selected orders therefore has total absolute log cost at most $2(T^2+4T)$, proving (7). Diagonals are discarded throughout at negligible cost.

## 5. Summing changes caused by point denominators

Fix a rotation within (7). At a changed tested low prime $p$ the two selected orders of $w_y-w_x,w_z-w_x$ are nonpositive and different. At least one of $w_y,w_z$ is nonintegral at this side. Indeed if both are integral and $w_x$ is not, the two orders coincide, while if all are integral both orders are zero. Such a $p$ must divide $Q$ by case 2 of §4. The condition that $w_y$ is nonintegral is determined by its original class, because $\operatorname{ord}_{\mathfrak p}\lambda+k_p\ge0$.

For each original class represented in $B$, record the set of tested low primes at which it is nonintegral, using an empty record for absent classes. The product of the primes in a record is at most $e^{2T}$ since it divides a representative's $\mu_y$. Write $E_d$ for the event that the record contains all prime factors of a squarefree integer $d$, with $E_1=S$.

Factor $q=q_0 q_1$ on $\mathcal U$ and the tested low primes respectively. There are no other changes within a group. Assign every prime of $q_1$ to one of the two nonintegrality events, giving $de=\operatorname{rad}(q_1)$ and restrictions $y\in E_d,z\in E_e$ on classes. Sum over assignments for an upper bound. We claim
$$
 \sum_{\substack{u\ne 1\\\log q\le 4T^2}}q^\sigma
       \sum_{de=\operatorname{rad}(q_1)} C(u;E_d,E_e)
             \ll n^2 A(\log R)^{O(1)},                                      \tag{9}
$$
where only rotations with the indicated supports are summed. In this range $q\le M^{1/2}$ for sufficiently large $n$. Merely applying (2) with a different measure for every $q_1$ would not justify a sum of event probabilities.

**Random enlargement.** Fix $q_0$. Include in $D$ all prime divisors of $q_0$ dividing $Q$. Independently add each tested low prime dividing $Q$ with probability $T^{-5}$. For a particular $u$, (2) applies if all primes of $q_1$ are added and all unchanged primes where $1-u$ is singular are avoided. There are $O(T^2)$ such singular primes, since for $u=\gamma/\beta$ in lowest terms $0<N_{\mathbb Q(i)/\mathbb Q}(\beta-\gamma)\le4q$. Thus the probability is at least $\tfrac12 T^{-5\omega(q_1)}$. Average (2) on this event and bound the nonnegative right hand side by the unrestricted expectation divided by this probability. The result is bounded by
$$
 \frac{O_\delta(n^2 A)}q T^{5\omega(q_1)}
  \mathbb E_D\sqrt{\nu_D(E_d)\nu_D(E_e)} .
$$
For all terms with the same $q_0$ the expectation uses the same distribution. For any fixed $D$ and $\nu=\nu_D$, summing the changed powers and orientations at the primes of $q_1$ now costs at most
$$
 \left(\sum_d \sqrt{\nu(E_d)}
          \prod_{p\mid d}\frac{2T^5}{p^{1-\sigma}-1}\right)^2
 \le \left(\sum_d d^{-7/8}\sqrt{\nu(E_d)}\right)^2
 \le \left(\sum_d d^{-5/4}\right)\sum_d d^{-1/2}\nu(E_d)
 \ll 1 .
$$
Here $d$ is squarefree on tested low primes dividing $Q$, we dropped coprimality between $d,e$, and $J$ is large. The last sum is at most the largest value of $\prod_{p\ {\rm in\ a\ record}}(1+p^{-1/2})$, bounded since there are at most $2T/\log R$ such primes, each exceeding $R$. The $q_0$ sum including orientations is bounded by the square of (8), up to the global four units. This proves (9).

Set $b=(\log T)^3+a^2$. By (6) with the two endpoint restrictions, the cost in passing arms of even one comparison with $\log q>b$ is at most
$$
 O\left(\Omega_h N^2\left[A(\log R)^{O(1)}e^{-b/\log R}
                  +\exp(O(T^2)-T^3/100)\right]\right)=o(T^{-10}\Omega N^2).
$$
Indeed there are at most $\exp(O(T^2))$ choices of rotations and assignments by (7). The first saving is uniform in $a$, since $a-a^2/\log R\le(\log R)/4$. The factor $n^2/N^2$ is bounded.

Assume $\mathcal D(B)\le N^2/\sqrt{\log(2N)}$. Groups of size at most three cost $O(\Omega N^2/\sqrt{\log T})$. Apply §3 with $\eta=(\log T)^{-1/4}$, $H=T^3/100$ and $h$ as in (6), provided $a\le T^\zeta$ for sufficiently small fixed $\zeta>0$. We obtain
$$
 |B'|\ge (1-O((\log T)^{-1/4}))N,\qquad
 \log(|B'-B'|/|B'|)\ll (\log T)^6+a^4.                                     \tag{10}
$$
This step keeps the **original** projection hypothesis throughout.

## 6. Compression and iteration

We specify the conditional inputs to finish the proof. If $t>L^\tau$, Zou's proposed polylogarithmic estimate gives (1) by taking the absolute exponent sufficiently large, since then $a\gg L^\tau$ for large $L$. Otherwise use §2 unless the target is already true. Apply [finite degree §§2–5](finite-degree.md) to the subset from (4) in $\mathbb Q(i)$ with polynomial coordinate bound supplied by $n\gg_\delta m^{2\epsilon}$. Take $5\tau$ below the small-doubling threshold exponent $\chi$ there. That argument up to the first compression gives a fixed positive fraction on a line, the desired pin bound, or a fixed positive fraction in a box in the same field of parameter at most $2L^{1/300}$. Indeed its conjugation-stable case gives parameter $O(L^{20\cdot10^{-5}})$ whenever the large-pin and proper-subfield branches fail. A linear fraction on a line gives a quadratic sum by distances along that line. After relabeling we can start with a box of parameter at most $L^{1/300}$ on at least $2c_*n$ points, for fixed $c_*$ depending on $\epsilon,\delta$ and the inputs.

Let $c_0,c_2,c_3$ be the absolute exponents of the [one-step box alternative](log-doubling.md). Take $0<\zeta<\min(c_0/8,1/20)$ and $T_{\rm stop}=C_*(1+a)^{1/\zeta}$ with $C_*$ a sufficiently large constant. Whenever the current parameter $T>T_{\rm stop}$, either the sharp order follows directly on the current set or (10) applies. On the resulting subset the old box works at $T+1$, and the log doubling plus one is at most $(T+1)^{c_0}$. The alternative gives the sharp order or places all but an $O(T^{-c_3})$ fraction of this subset in a box of parameter $\sqrt{T+1}$. A proper subfield gives collinearity. Otherwise the next coordinates are again in $\mathbb Q(i)$, and the direct similarity multiplier belongs to this field by taking the ratio of any two corresponding nonzero differences. Reflection, if used, can always be undone by conjugating the box.

The losses $O((\log T)^{-1/4})$ are summable, since $\log\sqrt{T+1}\le(2/3)\log T$ for large $T$. Their total can be made less than $1/2$ by the fixed choice of $C_*$. Thus all sizes stay above $c_* n$, validating the constants in §§4–5. The size change also preserves the margin on the box parameter. At termination [box localization §2, (5)](box-local.md) costs at most a fixed power of the final parameter, increased to a fixed minimum if necessary, hence at most $O_{\epsilon,\delta}(a^C)$. This proves (1) under the stated inputs.

## 7. Scope

For example, let $Q$ be the product of the split primes through a growing cutoff. Choose two distinct residues at each prime, differing on both ideal sides. Index the primes by nonzero linear forms on a binary vector space, allowing repetitions, and use the value of each form to select its residue. Take the image of all binary vectors as $S$. All projections have constant nonempty fiber sizes by linearity over the binary field, even if the number of coordinates greatly exceeds the dimension. At each prime with both residues occurring, the collision probability on either side for uniform classes is $1/2$. Taking the side $m$ to be a multiple of $Q$ with $Q\le m^{1-\epsilon}$ realizes this distribution exactly on the full set. Thus the small one-sided collision condition of CL need not hold. Neither the number of exceptional primes nor the loss from enlarging $S$ to the product of its marginals has to be bounded.

The argument applies inside every fixed positive fraction by changing $\delta$. With bounded $A$ this also gives the sharp lower bound on trees, and with the additional rooted drawing input the graph transfer of [pin scales](../../pin-scales/graphs.md). Arbitrary residue sets can have large $A$. The proof also needs a polynomial range of free coordinates in the original grid. Neither requirement has been established for unrestricted planar sets.

For an example where a local row or column bound can also be large, take the first $2^k$ points on the union of the two axes in the split coordinates at $p$, including zero and distributing the remaining points as evenly as possible between the axes. Here $k=\lfloor\log_2 p\rfloor$. Label these points bijectively by $k$ bits. Use a common binary vector space of dimension at least the largest $k$ and any surjective linear map onto the $k$ label bits at each prime. Nonempty projection fibers are uniform because the map to any collection of label strings is linear before the bijections. Both one-sided collision probabilities stay bounded below, and the product of the row and column sizes at zero is of order $p^2$. Repeating coordinate bits can produce density tending to zero in the product of the local projections. The argument of (1) still applies with $A=1$.

[Finite checks](check_balanced_masks.py) · [Results](balanced-masks-results.txt). The tests include a deliberately invalid enlargement through a singular prime. It violates the proposed bound for that enlargement, illustrating why the exclusion in §5 matters.
