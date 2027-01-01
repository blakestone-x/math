# Dense power-law concentration in the lower measure of Green–Sawhney's permutation-set asymptotic
Research manuscript, 1 January 2027.

**Scope.** Green and Sawhney (2026) established an asymptotic for the limiting probability that a random permutation preserves a \(k\)-element set, with periodic multiplier \(f=c_0g*\mu*\mu'\). Their conjecture that this multiplier is nonconstant is equivalent to nonuniformity of \(\mu*\mu'\). Here we prove dense one-sided concentration in the lower measure \(\mu'\) alone. We do not claim a common nonzero Fourier coefficient of the two measures, or a solution of the full periodic-factor conjecture.

## 1. Setup and theorem

In [1, Theorem 1.1],
\[
p(k)=(1+o(1))f(\{\log_2 k\})k^{-\delta}(\log k)^{-3/2},
\qquad \delta=1-\frac{1+\log\log2}{\log2}.
\]
The source defines positive nonzero measures \(\mu,\mu'\) with \(f=c_0g*\mu*\mu'\), where \(g\) has every nonzero Fourier coefficient nonvanishing. The authors explicitly leave the conjectured nonconstancy of \(f\) open and indicate that obtaining further information on the two measures would be interesting.

Let \(c=-\log\log2/\log2>0\). In the source's Proposition 1.4, sample independent Poisson multiplicities of mean \(1/(i\log2)\) at each positive integer \(i\). List the resulting multiset increasingly as \(x_1,x_2,\ldots\), with multiplicities counted. Put
\[
\tau_x(\ell)=2^{-\ell}\left|\left\{\sum_{i=1}^\ell \epsilon_i x_i:
\epsilon_i\in\{0,1\}\right\}\right|.
\]
For every Lipschitz \(\psi\) on the circle, the source gives
\[
\int\psi\,d\mu'=\sqrt{2/\pi}\lim_{\ell\to\infty}
E[(\log_2 x_\ell-\ell)_+\tau_x(\ell)^c
\psi(\{\log_2\tau_x(\ell)\})].
\tag{1}
\]

**Theorem.** Define the explicit block-integral threshold \(\gamma_*\) by (15) below. It satisfies \(0\le\gamma_*\le a_3/\log2<a_1/\log2<4/5\); the single-weight root is numerically about 0.748032 in normalized units (not used in the proof). Set \(\theta_j=\{\log_2(j+1)\}\), \(j=0,1,\ldots\). For every \(j\ge0\) and every \(\gamma>\gamma_*\), there are constants \(c_{j,\gamma},\varepsilon_{j,\gamma}>0\) such that
\[
\mu'([\theta_j-\varepsilon,\theta_j])\ge c_{j,\gamma}\varepsilon^\gamma
\quad(0<\varepsilon<\varepsilon_{j,\gamma}).
\tag{2}
\]
The intervals are one-sided arcs on the circle. The phases \(\theta_j\) are dense. In particular \(\mu'\) has full support, is not uniform, cannot have a bounded density on any nonempty arc, and has infinitely many nonzero Fourier coefficients. In fact it admits no local \(L^p\) density for \(p>(1-\gamma_*)^{-1}\).

The mechanism is an exact exponentially tilted defective renewal of separated subset-sum blocks until a large random walk height is attained, followed by a shifted Doob continuation whose expected normalized subset-sum loss is exponentially small in that height. The exponent is analytic, not fitted numerically.

## 2. Source Doob measures

Let \(P\) be a rate-one Poisson point process on \(s>0\) with arrivals \(s_i\). Write \(H_0=0,H_n=\sum_{k=1}^n1/k\), and
\[
\varphi(s)=n\ \Longleftrightarrow\ H_{n-1}<s\log2\le H_n.
\]
The process \(\varphi(P)\) is exactly the lower multiset above (source Definition 5.1). Write \(N(t)=|P\cap(0,t]|\) and, at integer times \(t\ge0\), \(B(t)=t-N(t)\). This is the source's lower walk \(\beta'\), with independent increments \(1-\operatorname{Pois}(1)\). Conditional on the walk, point locations are independent uniform points on the appropriate unit intervals, ordered when needed. All paths include time zero.

As in [1, Proposition 8.1], let \(h'(m)>0\) for \(m\ge0\) be the lower survival harmonic function:
\[
h'(m)=\lim_{T\to\infty}\sqrt T\,P_0(\min_{1\le t\le T}B(t)\ge-m),
\qquad h'(m)\asymp m+1 .
\tag{3}
\]
Here \(P_a\) is the increment law starting at height \(a\), and the prime on \(h'\) labels the lower rather than upper walk. The function is nondecreasing by (3), and harmonic for the walk killed when it falls below zero. The finite Doob measure \(\omega'_m\), defined in the lower analogue of [1, Lemma 8.2 and (8.6)], has on a prefix through integer time \(t\) the density
\[
1_{\min_{0\le i\le t}B(i)\ge-m}h'(m+B(t))
\tag{4}
\]
relative to the ordinary walk law. It has mass \(h'(m)\). Extend to point process histories by using the same conditional uniform locations; (4) then holds for continuous point histories up to integer time \(t\). It applies at bounded integer stopping times by decomposing according to the stopping-time value.

We also use the killed-walk endpoint bound
\[
P_a(B(t)=y,\ \min_{0\le i\le t}B(i)\ge0)
 \le C(a+1)^2(y+1)t^{-3/2},\qquad t\ge1,\ a,y\ge0.
\tag{5}
\]
For \(y\ge a\), shift the walk by \(-a\) and apply [1, Lemma 8.5] with \(m=a,x=y-a\). For \(y<a\), reverse the bridge; its probability equals the probability of an upper walk from \(y\) to \(a\) staying nonnegative, since the upper increments negate the lower increments. Translate by \(-y\) and apply the upper-walk case of the same lemma, giving the bound \(C(y+1)^2(a+1)t^{-3/2}\le C(a+1)^2(y+1)t^{-3/2}\).

Use all arrivals through integer time \(t\) to define
\[
\tau^*(t)=2^{-N(t)}\left|\left\{\sum_{s_i\le t}\epsilon_i\varphi(s_i):
\epsilon_i\in\{0,1\}\right\}\right|.
\]
Doubling the number of choices while adding one translate of the old support shows that this statistic is nonincreasing, lies in \((0,1]\), and converges to a limit \(\tau_\infty\in[0,1]\). It is precisely the starred statistic of [1, Definition 6.1].

Let \(E_m=\{\min_{t\ge0}B(t)=-m\}\), and define the measure \(\lambda_m\) by
\[
\int\psi\,d\lambda_m=\int 1_{E_m}
\tau_\infty^c\psi(\{\log_2\tau_\infty\})\,d\omega'_m
\tag{6}
\]
with integrand zero if \(\tau_\infty=0\); all location randomness is included.

**Lemma 1.** For each \(m\ge0\), \(\mu'\ge\lambda_m\).

Proof. [1, Proposition 15.6 and equation (15.24)] express the bounded-Lipschitz limit \(\mu'\) of measures with integrals
\[
\int\psi\,d\mu'^{(t)}=\sum_{m\ge0}
\int 1_{E_m\cap\{\arg\min B\le t\}}
(\tau^*(t))^c\psi(\{\log_2\tau^*(t)\})\,d\omega'_m .
\]
For nonnegative Lipschitz \(\psi\), all terms are nonnegative. A path in \(E_m\) attains its integer minimum at finite time. The function \(u\mapsto u^c\psi(\{\log_2u\})\) extends continuously to zero with value zero, and the fixed measure \(\omega'_m\) is finite. Dominated convergence on the fixed term proves the claimed test-function inequality, hence measure domination by approximation. \(\square\)

## 3. Loss of subset sums under a shifted continuation

If \(s\) is uniform on \((r-1,r]\), \(r\ge1\) integer, then
\[
\sup_{z\ge1}P(\varphi(s)=z)\le C2^{-r}.
\tag{7}
\]
Indeed the defining interval has length \(1/(z\log2)\); if it meets this bin then \((r-1)\log2\le H_z\le 1+\log z\), so \(z\ge C_1 2^r\). This is the elementary anticoncentration bound in [1, (5.6)].

**Lemma 2.** Uniformly in every fixed lower walk and every preceding point history through time \(r-1\),
\[
E[\tau^*(r-1)-\tau^*(r)\mid B,\text{ preceding locations}]
\le C2^{-B(r)} .
\tag{8}
\]

Proof. Put \(n=N(r-1)\), \(M=N(r)-N(r-1)\), and let \(A\) be the preceding subset-sum support, so \(|A|\le2^n\). Conditional on the walk, the new \(M\) integer points \(X_1,\ldots,X_M\) are independent copies of \(\varphi(s)\) with \(s\) uniform in the new bin. The new support is the union of \(2^M\) translates \(A+\sum_{i\in I}X_i\). Relative to their summed cardinalities \(2^M|A|\), the cardinality loss is at most the sum of pair overlaps: a point counted \(q\) times contributes loss \(q-1\le\binom q2\). For distinct masks \(I,I'\), choose one index in their symmetric difference and condition on all other new points. For each pair \(u,v\in A\), the equation \(u+\sum_I X_i=v+\sum_{I'}X_i\) uniquely fixes the remaining point, with conditional probability at most \(C2^{-r}\) by (7). The expected loss is at most \(C2^{2M}|A|^2 2^{-r}\). Divide by \(2^{n+M}\) and use \(|A|\le2^n\) to obtain (8), since \(n+M-r=-B(r)\). This is also a direct conditional form of the source's Lemma 6.4. \(\square\)

**Lemma 3.** Suppose a prescribed point prefix ends at integer time \(J\) with height \(B(J)=H+a\), where \(H,a\) are nonnegative integers and \(a\le A_0\) for fixed \(A_0\). Append an independent shifted Doob continuation constrained to \(B(J+t)\ge H\), of total mass \(h'(a)\). Normalize that continuation to a probability. Then
\[
E[\tau^*(J)-\tau_\infty]\le C_{A_0}2^{-H}.
\tag{9}
\]

Proof. The translated future walk \(Y(t)=B(J+t)-H\) starts at \(a\), is constrained nonnegative, and has normalized marginals
\[
P(Y(t)=y)=\frac{h'(y)}{h'(a)}
P_a(B(t)=y,\ \min_{0\le i\le t}B(i)\ge0).
\]
Equations (3) and (5) show that, uniformly for \(a\le A_0\),
\[
E2^{-Y(t)}\le C_{A_0} t^{-3/2}
\sum_{y\ge0}2^{-y}(y+1)^2 .
\]
The sum over \(y\) and the subsequent sum over \(t\ge1\) converge. Sum the conditional losses (8) over all future bins. Monotone convergence for the nonnegative losses and \(2^{-B(J+t)}=2^{-H}2^{-Y(t)}\) yield (9). \(\square\)

## 4. Defective renewal of separated subset-sum blocks

We give a block renewal construction that includes the superincreasing single-weight case and improves it strictly when three weights are allowed at a time. Work first with the ideal weights \(y=2^s\), rather than the integers \(\varphi(s)\), and ignore a possible fixed initial list of small weights. At the beginning of a block let \(P>0\) denote the total of all ideal weights already chosen, let \(y_{\rm last}\) be the last one, and put \(w=P/y_{\rm last}\ge1\).

For an integer \(r\ge1\), define the open subset \(\mathcal D_r\) of \(\mathbb R^r\) by requiring \(0<v_1<\cdots<v_r\) and
\[
\left|\sum_{i\in I}v_i-\sum_{i\in I'}v_i\right|>1
\quad(I\ne I',\ I,I'\subseteq[r]).
\tag{10}
\]
Every \(v_i>1\); ordering the \(2^r\) distinct subset sums from zero to their largest value proves
\[
T(v):=1+\sum_i v_i>2^r.
\]
Set \(z(v)=\log_2 T(v)-r>0\), \(\lambda_0=1/\log2\), and define the defective density and its tilt transform
\[
q_r(v)=1_{\mathcal D_r}(v)\lambda_0^r T(v)^{-\lambda_0}\prod_i v_i^{-1},
\qquad
M_r(a)=\int_{\mathcal D_r}e^{az(v)}q_r(v)\,dv
=e^{-ar}\lambda_0^r\int_{\mathcal D_r}T(v)^{-(1-a)\lambda_0}\prod_i\frac{dv_i}{v_i}
\tag{11}
\]
for \(0\le a<1\).

**Lemma 4 (exact block density).** Given the ideal prefix and independent ordinary exponential gaps for the next \(r\) arrivals, transform the new ideal weights to \(y_i=P v_i\). On the region \(\mathcal D_r\), their joint (subprobability) density is
\[
(w'/w)^{\lambda_0}q_r(v),\qquad
w'=T(v)/v_r\in[1,r+1].
\tag{12}
\]
The sum of their gaps minus \(r\) equals \(z(v)+\log_2(w/w')\).

Proof. Let \(g_1=\log_2(wv_1)\) and \(g_i=\log_2(v_i/v_{i-1})\) for \(i>1\). All are positive on \(\mathcal D_r\), so this change of variables is valid in the ordinary exponential joint density. Its Jacobian is \(\lambda_0^r\prod_i v_i^{-1}\), by triangularity in the log coordinates, and its exponential factor is
\(e^{-\sum_i g_i}=(wv_r)^{-\lambda_0}\).
After the block the ideal span becomes \(P T(v)\), and the last weight is \(Pv_r\), so \(w'=T/v_r\). Substitution gives (12); \(1<w'\le r+1\) follows from \(v_r>1\) and \(v_i\le v_r\). Finally,
\(\sum_i g_i-r=\log_2(wv_r)-r=z+\log_2(w/w')\).
\(\square\)

For every \(r\), \(M_r\) is finite and continuous for \(a<1\): the integral is bounded on compact parameter ranges by a constant times
\(\int_1^\infty t^{-1-(1-a)\lambda_0}(1+\log t)^{r-1}\,dt\)
on taking \(t=v_r\), and using \(1<v_i\le t\) for the other coordinates. It is strictly increasing because \(z>0\) on a nonempty open region. Moreover \(M_r(0)<1\): compare (12) for initial \(w=1\) to the ordinary probability of accepting a block, which is at most one, and use \(w'>1\).

The single-weight transform is especially explicit:
\[
M_1(a)=\frac{e^{-a}}{\log2}\int_0^1
u^{(1-a)/\log2-1}(1+u)^{-(1-a)/\log2}\,du
=\frac{e^{-1}}{\log2}
\sum_{k=0}^\infty\frac{2^{-k}}{(1-a)/\log2+k}.
\tag{13}
\]
The first identity follows in (11) by substituting \(u=1/v_1\), and the second by \(s=u/(1+u)\in(0,1/2)\) and the nonnegative geometric series for \((1-s)^{-1}\). In particular \(M_1(a)\to\infty\) as \(a\uparrow1\).

The superincreasing subregion
\[
v_i>1+\sum_{k<i}v_k,\qquad i=1,\ldots,r,
\tag{14}
\]
lies in \(\mathcal D_r\), since the largest selected index dominates the previous ones by more than one. On that subregion the transform is exactly \(M_1(a)^r\). Indeed (14) means that each single-weight addition is an accepted \(\mathcal D_1\) block relative to its then-current span. Repeated use of (12), whose endpoint factors telescope, gives the same defective density as the full block change of variables; also the span grows by the product of the individual factors \(T\), so the total \(z\) is the sum of the individual excesses. Integrate the factored iid single-weight law to get the stated equality. Consequently \(M_r(a)\ge M_1(a)^r\to\infty\).

There is thus a unique \(a_r\in(0,1)\) with \(M_r(a_r)=1\). These thresholds are explicit integral-defined constants. Put
\[
\gamma_*=\inf_{r\ge1}a_r/\log2.
\tag{15}
\]
We record two rigorous comparisons. First \(a_1<11/20\): in (13) at \(a=11/20\), \((1-a)/\log2<15/23\) since \(\log2>69/100\). The first three terms of the series have sum strictly greater than
\[
23/15+23/76+23/244>77/40> e\log2 .
\]
The last inequality follows from \(e<11/4,\log2<7/10\); the bounds \(69/100<\log2<7/10\) follow directly from the power series \(\log2=2\sum_{k\ge0}(1/3)^{2k+1}/(2k+1)\), bounding its tail after the first two terms geometrically. Thus \(M_1(11/20)>1\), proving \(a_1/\log2<4/5\). For orientation only, the integral root numerically evaluates to approximately \(a_1=0.5184964\), or \(a_1/\log2\approx0.7480322\); no numerical value is used in the proof.

Second, \(a_3<a_1\) strictly. The triple \(1.1(3,5,6)\) lies in \(\mathcal D_3\), because the unscaled subset sums are \(0,3,5,6,8,9,11,14\), separated by at least one. It violates (14) strictly at the third coordinate. An open neighborhood of that triple still lies in \(\mathcal D_3\) outside (14), of strictly positive integral in (11). Thus \(M_3(a_1)>M_1(a_1)^3=1\). Strict monotonicity implies \(a_3<a_1\). We have proved
\[
0\le\gamma_*\le a_3/\log2<a_1/\log2<4/5 .
\tag{17}
\]
We do not assert that the variational threshold (15) is optimal for concentration, or that the infimum is attained.

**Lemma 5 (block renewal).** Fix \(r\) and \(a\in(a_r,1)\). There is a compact subset \(\mathcal K\subset\mathcal D_r\) of positive volume so that for some \(\eta>0\), all pairwise distinct subset sums of every \(v\in\mathcal K\) differ by at least \(1+\eta\), and
\[
M_{\mathcal K}=\int_{\mathcal K} e^{az(v)}q_r(v)\,dv>1.
\tag{18}
\]
Starting from any finite ideal prefix with \(w=1\), an ordinary exponential point process has an event of probability at least \(e^{-a(H+z_{\max})}\) on which some finite number \(L\) of successive blocks all belong to \(\mathcal K\), and their cumulative \(z\) first crosses \(H\ge1\), with
\[
H\le Z:=\sum_{i=1}^L z(v^{(i)})\le H+z_{\max},
\qquad
L\le\lceil H/z_{\min}\rceil,
\tag{19}
\]
where \(0<z_{\min}\le z(v)\le z_{\max}<\infty\) on \(\mathcal K\). The total actual gap excess over these \(rL\) arrivals is \(Z-\log_2w_{\rm last}\), with \(1\le w_{\rm last}\le r+1\).

Proof. Exhaust the open region \(\mathcal D_r\) by compact subsets bounded away from the finitely many defining hyperplanes and infinity. Since \(M_r(a)>1\), one such subset satisfies (18) by monotone convergence. Compactness yields the uniform positive margin \(\eta\) and \(z\) bounds. Use the auxiliary iid probability density \(M_{\mathcal K}^{-1}1_{\mathcal K} e^{az}q_r\). Under it the crossing time is finite and bounded as in (19). On each crossing prefix, the ordinary joint density by repeated (12) is the auxiliary density times
\[
(w_{\rm last}/1)^{\lambda_0}M_{\mathcal K}^L e^{-aZ}
\ \ge\ e^{-a(H+z_{\max})}.
\]
All crossing events indexed by their length are disjoint, and their auxiliary probabilities sum to one. This proves the ordinary probability bound. Summing the last assertion of Lemma 4 proves the actual gap-excess identity. \(\square\)

We also need to transfer ideal separation to the integers \(\varphi(s)\). Euler's constant \(\gamma_E\) satisfies \(H_n=\log n+\gamma_E+O(1/n)\), by the classical integral comparison remainder for harmonic sums; for completeness the decrease of \(H_n-\log n\) to \(\gamma_E\) has tail bounded by \(\sum_{k\ge n} O(k^{-2})=O(1/n)\) from \(\log(1+1/k)-1/(k+1)=O(k^{-2})\). The defining interval \((H_{n-1},H_n]\) then gives
\[
\varphi(s)=e^{-\gamma_E}2^s+O(1)\qquad(s>0)
\tag{20}
\]
with universal error constant, by exponentiating the \(O(1/n)\) discrepancy (adjusting constants for the finitely many small \(n\)). 

Suppose a fixed list of initial small integers has total \(j\), followed by a first large ideal weight \(P_0=2^{s_*}\) satisfying \(\varphi(s_*)>j\). Choose \(P_0\) sufficiently large depending only on \(j,r,\mathcal K\). On each accepted block, if \(P\) is the preceding ideal large-weight span and there are \(n\) preceding large weights, the actual preceding integer span is at most \(e^{-\gamma_E}P+C n+j\), by (20). Distinct new masks of the block have integer sums differing by at least \(e^{-\gamma_E}(1+\eta)P-Cr\). The ideal span grows in each block by \(T>2^r\), while \(n\) increases by \(r\). Consequently, by increasing \(P_0\) once, we guarantee \(e^{-\gamma_E}\eta P>C(n+r)+j\) at every block (the linear bound in the block number divided by \(2^{r\,\text{block number}}\) is bounded). The new integer translates of the old subset-sum support are all disjoint, and every accepted block preserves its normalized cardinality exactly.

## 5. Proof of the theorem

Fix \(j\ge0\), and take any \(\gamma>\gamma_*\), with \(\gamma_*<\gamma<1\) sufficient. By (15) choose \(r\) and \(a\in(a_r,\gamma\log2)\), then \(\mathcal K\) as in Lemma 5.

Require exactly \(j\) arrivals before time \(1\), and no arrivals in \((1,T_0]\), for a sufficiently large integer \(T_0\). This has ordinary probability \(e^{-T_0}/j!\). These \(j\) arrivals all map to integer \(1\), since \(H_1/\log2>1\). Require first arrival \(s_*\) after \(T_0\) to be in \((T_0,T_0+1]\), of conditional probability \(1-e^{-1}\). Make \(T_0\) large enough that \(2^{s_*}\) and \(\varphi(s_*)\) meet the rounding/separation requirements after (20), and also \(T_0>j+r+\log_2(r+1)+3\).

Starting from that first large weight (ideal span \(P_0=2^{s_*}\), normalized \(w_0=1\)), apply Lemma 5 with excess threshold \(H\). Write \(L\) for the number of accepted blocks, and \(Z\) for their cumulative \(z\). The last accepted arrival has time
\[
s_{\rm end}=s_*+rL+Z-\log_2 w_{\rm last}.
\]
Let \(J=\lceil s_{\rm end}\rceil\) and require no additional arrival before \(J\), of conditional probability at least \(e^{-1}\) by memorylessness and independence of the next gap at the renewal stopping time. Denote the resulting event of finite stopping prefixes by \(\mathcal P_H\). Since the accepted block coordinates, \(z_{\min},z_{\max}\), and gaps are uniformly bounded on the compact block region with \(1\le w\le r+1\), equation (19) makes \(J\) deterministically bounded for fixed \(H\). The stopping-prefix events at its possible time values are disjoint and can be checked from locations through that time. We have
\[
P(\mathcal P_H)\ge c_j e^{-a(H+z_{\max})}.
\tag{21}
\]

The minimum of the walk over this prefix is exactly \(-m\), \(m=\max(j-1,0)\), attained at time one or time zero. The first bin has exactly \(j\) arrivals and no more occur through \(T_0\). At any completed block the total gap excess since \(s_*\) is the sum of the accepted positive \(z\)'s minus \(\log_2w\), hence at least \(-\log_2(r+1)\). At a partially completed block there are at most \(r\) further gaps, all nonnegative, so the excess can decrease by at most \(r\). The chosen large \(T_0\) ensures that even at every intermediate arrival time \(s_i\) after \(s_*\), the quantity \(s_i-N(s_i)\) remains positive. Between arrivals this quantity increases, so all intervening integer-time heights remain nonnegative as well. Thus no later point before \(J\) attains a smaller minimum.

There are exactly \(j+1+rL\) arrivals through \(J\), so
\[
B(J)=J-j-1-rL=H+d,\qquad
d=\lceil s_*+Z-\log_2w_{\rm last}\rceil-H-j-1 .
\]
The large \(T_0\), \(H\le Z\le H+z_{\max}\), and \(1\le w_{\rm last}\le r+1\) imply that \(d\) is a nonnegative integer bounded by a constant \(A_0\) independent of \(H\). The first \(j\) weights yield support \(\{0,\ldots,j\}\), the first large weight produces two disjoint translates, and each accepted block preserves normalized support cardinality by the margin and rounding argument above. Thus
\[
\tau^*(J)=r_j:=(j+1)/2^j,\qquad
\{\log_2 r_j\}=\theta_j
\tag{22}
\]
exactly.

To every ordinary accepted stopping prefix append an independent **unnormalized** shifted Doob continuation with barrier \(H\), started at relative height \(d\), of mass \(h'(d)\). Call the resulting finite measure \(\sigma_H\). It is a submeasure of \(\omega'_m\) supported on \(E_m\). Indeed decompose by the possible stopping time \(J\), and on any finite history through \(J+t\) the appended density relative to ordinary history is
\[
1_{\mathcal P_H}1_{\min_{0\le i\le t} B(J+i)\ge H}
h'(B(J+t)-H).
\]
On that event the prefix already attained its global minimum \(-m\) and all later heights are nonnegative. By monotonicity, its harmonic factor is at most \(h'(m+B(J+t))\), the factor in (4). The stopping-prefix events are disjoint and \(J\) is deterministically bounded, so the comparison holds on all sufficiently long finite-prefix sigma algebras, then on the full process sigma algebra. This proves the submeasure and support assertions.

Since \(h'(d)\ge h'(0)>0\), (21) gives
\[
\sigma_H(\Omega)\ge c'_j e^{-aH}.
\tag{23}
\]
For each accepted stopping prefix, normalize its continuation to probability. Lemma 3 bounds its expected loss by \(C_{A_0}2^{-H}\). Markov's inequality yields loss at most \(2C_{A_0}2^{-H}\) with continuation probability at least \(1/2\). Integrating over prefixes with their continuation weights, a submeasure of \(\sigma_H\) of at least half its mass therefore has
\[
r_j-2C_{A_0}2^{-H}\le\tau_\infty\le r_j.
\]
For large \(H\) the left endpoint is at least \(r_j/2>0\). The mean-value inequality for logarithms implies phase in \([\theta_j-C''_j2^{-H},\theta_j]\), while the weighting \(\tau_\infty^c\) is at least \((r_j/2)^c>0\). By Lemma 1, (6), and (23),
\[
\mu'([\theta_j-C''_j2^{-H},\theta_j])\ge c''_j e^{-aH}.
\tag{24}
\]
For small real \(\varepsilon\), take the least integer \(H\) with \(C''_j2^{-H}\le\varepsilon\); then \(H\le\log_2(C''_j/\varepsilon)+1\). The right side of (24) is bounded below by a positive constant times \(\varepsilon^{a/\log2}\ge\varepsilon^\gamma\). This proves (2). \(\square\)

## 6. Consequences and exact remaining limitation

For \(x\in[0,1)\), choosing \(j_k+1=\lfloor2^{k+x}\rfloor\) gives \(\log_2(j_k+1)-k\to x\). Hence the phases are dense and (2) proves full support. Every nonempty arc contains such a phase. Taking \(\gamma_*<\gamma<1\) in (2), the ratio of its small one-sided arc mass to arc length tends to infinity. Thus no nonempty arc admits a bounded density. If the restriction of \(\mu'\) to some open arc had a density in \(L^p\) with \(p>(1-\gamma_*)^{-1}\), Hölder would bound each subarc \(J\) by \(C|J|^{1-1/p}\); choosing \(\gamma_*<\gamma<1-1/p\) yields a contradiction. In particular \(\mu'\) is not uniform and has infinitely many nonzero Fourier coefficients, since a finite Fourier spectrum of a finite measure on the circle identifies it with a trigonometric-polynomial density.

This does not determine sharpness of \(\gamma_*\), and does not distinguish singularity of \(\mu'\) itself from absolute continuity with an unbounded density. Most importantly, it does not prove nonuniformity of \(\mu*\mu'\): two nonuniform positive measures can have disjoint nonzero Fourier spectra, and a shared nonzero mode is still needed for the full Green--Sawhney conjecture.

## Reference and priority

[1] B. Green and M. Sawhney, *The proportion of permutations fixing a \(k\)-set*, arXiv:2604.28116v1, 30 April 2026, https://arxiv.org/abs/2604.28116. Direct source Theorem 1.1 and first remark, Proposition 1.4, Definition 5.1, Definition 6.1, Lemma 6.4, Proposition 8.1, Lemma 8.2, lower and upper cases of Lemma 8.5, Proposition 15.6 and equation (15.24). The source walk estimates, Doob construction, and existence of the measures are used as credited antecedents.

Targeted exact arXiv identifier, author and broad semantic queries on the periodic invariant-set and multiplication-table asymptotics were run against the public WRS (14,045 records), AIRR (5,183 records), own repository, and current primary indexed sources, with no matching lower-measure concentration theorem located. This is a scoped non-overlap observation, not a claim of exhaustive priority. The theorem only concerns structural concentration of the lower measure.

