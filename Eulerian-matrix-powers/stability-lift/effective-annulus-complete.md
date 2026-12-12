# An explicit conservative cutoff for the ordinary Eulerian square annulus

**Theorem.** For every integer $n\ge10^{40}$ the ordinary Eulerian-square row has $n$ simple real zeros, one at zero and all others negative. The new assertion proved here is the annular count between the [effective lower cut](effective-lower-cut.md) and the [fixed high cut](effective-modules.md). The previously proved lower and high endpoint counts are used as inputs. The independent [exact finite verification](exact-window-1536.md) reaches row 1536. The range $1537\le n<10^{40}$ is not covered by these two results.

Write $L=\log n$, $v=-u$ and reverse the row so the negative argument is $z=-e^{-v}$. The summand at indices $i,h\ge0$, with $i+h\le n-1$, is
$$
(-1)^{i+h}A(n,n-i)A(n-i,n-i-h)e^{-v(i+h)}.
$$
By Eulerian symmetry the two entries are $A(n,i+1)$ and $A(n-i,h+1)$. The pure-power comparison replaces its unsigned weight by $(i+1)^n(h+1)^{n-i}e^{-v(i+h)}$. The run injection bounds every unsigned summand above by this comparison weight. At indices where the first omitted Eulerian alternating term is small, the comparison is also a relative approximation, as in the [effective winding proof](effective-lower-cut.md).

Throughout the proof constants are deliberately loose. The [independent rational constants replay](effective-annulus-verify.py) uses no floating point and no checks of individual Eulerian rows. In using the cutoff, note that $L^a/\sqrt n$ decreases for $L>2a$, and $L<100$ at $n=10^{40}$.

## 1. Exact-ratio saddles and dividing location

Put $D(x)=\log((x+1/2)/(x-1/2))$, so $D'(x)=-1/(x^2-1/4)$ and $1/x<D(x)<1/x+1/(11x^3)$ for $x\ge9$. Use the ratio saddles
$$
 nD(I)=v+\log H,\qquad (n+1-I)D(H)=v.                 \tag{1}
$$
These are used only on $1.7\sqrt n\le v\le n/11+10$. Set $k=n/v$, so $k>10.99$. For each trial $I$ between $.999k$ and $1.002k$, solve the second equation for $H$. If $k'=(n+1-I)/v$, then $k'\le H\le k'+1/(10k')$: the upper bound follows by evaluating $D$ at $k'+1/(10k')$ using its cubic upper bound. Since $v\ge1.7\sqrt n$, this places $H$ between $.999k$ and $1.002k$. The residual of the first equation is positive at $I=.999k$ by $nD(I)\ge v/.999$ and $\log n<.001v$. At $I=1.002k$, its residual is negative by $nD(I)\le v/1.002+v/(11(1.002)^3k^2)<v$. It is strictly decreasing because, putting $a=n+1-I$ and $G=H^2-1/4$, its two partial derivatives are
$$
 F_I=-n/(I^2-1/4)+Gv/(Ha^2),\qquad F_v=-1+G/(aH).
$$
Here $0\le Gv/(Ha^2)<2/n$ and $0\le G/(aH)<2/v$. Thus both saddles are unique and smooth. In particular $I'<0$ and $H'=-G/a-GvI'/a^2<0$. These formulas and the bounds on $I,H$ give
$$
.98 n/v^2<|I'|,|H'|<1.02 n/v^2.                     \tag{2}
$$
For example, each of $I^2-1/4$ and $G$ lies between $.995k^2$ and $1.005k^2$, $a/n$ differs from 1 by less than $2/v$, and the relative correction to $-G/a$ in $H'$ is less than $2/v$.

An event is a crossing of a half-integer by either $I$ or $H$. There is at least $1/(1.02/1.7^2)>2.8$ distance between consecutive events of either one family. At the lower cut, the ratio saddles differ negligibly from the reciprocal saddles of the winding proof: if $I_{\rm old},H_{\rm old}$ are those saddles, $I_{\rm old}=n/(v+\log H_{\rm old})$ lies in the same trial interval, and for that trial $H-H_{\rm old}$ lies in $[0,1/(10H_{\rm old})]$. The first residual at $I_{\rm old}$ then has absolute value at most $n/(11I_{\rm old}^3)+1/(10H_{\rm old}^2)$; its derivative has magnitude at least $.98n/k^2$. These bounds, and the formula for $H_I=-Gv/a^2$, give $|I-I_{\rm old}|,|H-H_{\rm old}|<1/k$ at the lower cut. There $k>\sqrt n/2$, so neither half-index changes and both new saddles are at distance greater than $.02$ from all half-integers. Consequently the lower cut has more than $.02$ distance in $v$ from every event by (2). At $v=n/11$, (1) puts both saddles in $[10.989,11.022]$, with half-index $\lfloor I-1/2\rfloor=\lfloor H-1/2\rfloor=10$. No event is within 10 of this upper cut by (2).

Choose a dividing location $v_m$ between $10\sqrt{nL}$ and $11\sqrt{nL}$, at which both saddles are at distance greater than $.1$ from every half-integer. Such a choice exists. The change in $H$ across this range is at least $(.98/121)\sqrt{n/L}>2$. In a whole-unit subinterval in $H$ coordinates, the excluded half-integer band for $H$ removes length at most $.2$. The derivative $dI/dH$ lies in $[.95,1.05]$ by (2); $I$ can meet at most two intervals of width $.2$ centered at distinct half-integers (to meet three requires variation at least $1.8$). Their preimages remove length at most $2(.2/.95)<.43$. A choice remains. There is no event within 10 in $v$ of this divider, again by (2), retaining the same bound after extending the high interval left by 10.

## 2. Local weights, common absolute tails and the lower-curvature estimate

For a local group choose positive integer references $R,S$ near $I,H$ as described below, and put $i_0=R-1,h_0=S-1$. Normalize the reversed polynomial by the **signed pure-power** summand at $(i_0,h_0)$. Let $p=n+1-R$, and let $f,g$ be normalized signed one-dimensional comparisons at references $R,S$:
$$
\begin{split}
 f(v)&=\sum_{d\ge 1-R}(-1)^d(1+d/R)^n e^{-d(v+\log S)},\\
 g(v)&=\sum_{e\ge 1-S}(-1)^e(1+e/S)^p e^{-ev}.
\end{split}                                                   \tag{3}
$$
The exact unsigned coupling factor of the pure-power summand relative to the two model summands is $(1+e/S)^{-d}$. A prime denotes differentiation in $v$. In the lower-curvature zone $v\le v_m$, always use $R,S$ nearest integers to the saddles at a group center $v_0$, and work on $|v-v_0|\le.003$. In the upper zone we will use rounded integers or the smaller adjacent integer when a saddle has an event within the group. There $|v-v_0|<6$ and the reference still differs from its saddle at any test by at most $.501$, by (2). In both zones $R,S\in[.95k,1.05k]$ at a test, and $S<\sqrt n$.

First, the total absolute normalized weight outside the central rectangle $|d|\le R/4,\ |e|\le S/4$ is at most $n^2e^{-n/100}$, in both zones. For this discard the coupling $(h+1)^{-i}$ in upper-bounding a pure-power term before normalization. Each uncoupled continuous maximum lies at $x=k$, with relative log loss per $n$ given by $\log(x/k)-x/k+1$. Off the rectangle some $x/k$ is outside $[13/16,19/16]$, so the loss exceeds $.015$. The two reference coordinates together lose less than $2(.05)^2/(2(.95)^2)<.003$ per $n$ compared with the uncoupled maximum. The coupling at the reference costs at most $R\log S<\sqrt n L<.001n$, so the net loss exceeds $n/100$. There are at most $n^2$ actual terms. For a term inside the rectangle both Eulerian entries have relative first-omitted-term size at most $(n+1)e^{-v/2}$, since $i+1,h+1<1.4k$ and $n-i>.99n$. The absolute successive term ratios in the alternating formulas obey the same bound. As $v\ge1.7\sqrt n$, the combined relative error is less than $e^{-\sqrt n/2}$. All central terms are genuine indices because $i+h+1<2.8k<n$.

For the properties of (3), use $A=n/R^2$ or $A=p/S^2$ for a single axis. In the low zone $2<A<200L$, and each first neighbor has log ratio less than $.02$. For $f$ at $v_0$, the forward ratio is $n(D(R+1/2)-D(I(v_0)))+\log(H(v_0)/S)\le 1/S$, with the backward inequality obtained using $R-1/2$. For $g$ use $pD(S\pm1/2)$, so the difference between $p$ and $n+1-I(v_0)$ introduces an error of at most $1/S$. Moving $v$ by $.003$ preserves the claimed bound. On the central part of its axis the log-model curvature (in the coordinate of the term) has magnitude at least $.6A$ with negative sign, since $-p_{\rm axis}/(R_{\rm axis}+d)^2\le-.64A$. Each successive log ratio away from the reference thus drops by at least $.6A$ per step. In particular the unsigned model term at displacement $d$ has bound
$$
 e^{.02|d|-.3A|d|(|d|-1)}\le4 e^{-d^2/5}.               \tag{4}
$$
In the lower-curvature zone the infinite one-dimensional model tails beyond the central range, even after weighting by $(1+|d|)^4$, sum to less than $e^{-n/200}$. Indeed at the last central point of either axis $|d|\ge R_{\rm axis}/4-1$ so $|d|\ge R_{\rm axis}/5$ and $|d|-1\ge R_{\rm axis}/6$; (4)'s first exponent is then at most $-.01p_{\rm axis}+.02R_{\rm axis}<-.009p_{\rm axis}$. The next ratio and every ratio past it have log at most $-.1 A R_{\rm axis}$ by continued log concavity of the power-model sequence. Summing this geometric tail with any of the displayed polynomial factors costs at most $100n^4$, and $p_{\rm axis}>.99n$. The same bounds apply to the Gaussian approximants below.

Write $\gamma=1/S$. In the low zone $\gamma<24\sqrt{L/n}<3\cdot10^{-18}$, and $p_{\rm axis}/R_{\rm axis}^3<4000L^{3/2}/\sqrt n<4\cdot10^{-14}$. In a central coupling,
$$
|(1+e/S)^{-d}-1+\gamma de|
 \le \gamma^2(2d^2e^2+|d|e^2)e^{2\gamma|de|}.
$$
This follows from $|\log(1+s)-s|\le s^2$ and $|\log(1+s)|\le2|s|$ for $|s|\le1/4$, and the second-order exponential remainder. The extra exponential in the inequality is absorbed by weakening (4) to $4e^{-d^2/10}$ on each axis. To bound moments, for all $r\ge0$ integer,
$$
 \sum_{d\in\mathbb Z}4(1+|d|)^r e^{-d^2/10}
 \le 8r!11^{r+1},
$$
using $m^2\ge m$ for $m\in\mathbb Z_{\ge0}$ and the binomial series bound $(m+1)^r\le r!\binom{m+r}{r}$. In particular the first and second moments with the added 1 are bounded by $10^3$ and $3\cdot10^4$. These give the following approximation to the normalized actual polynomial:
$$
 fg-\gamma f'g'+E,\qquad |E|<10^{10}\gamma^2,\qquad |f'|,|g'|<10^3.  \tag{5}
$$
The coupling error from the displayed moment inequalities is at most $3(3\cdot10^4)^2\gamma^2$. The discarded central Eulerian error is at most $10^6e^{-\sqrt n/2}$ by the same envelope, and the outside-model and actual tails just bounded add less than $\gamma^2$, since $\gamma^2>1/n$. This proves (5) with the displayed slack.

## 3. Low-curvature events: pointwise signs and the coupling split

For either model in (3) let $Q$ denote its integer reference coordinate, $p_0$ its exponent, and $Z$ its log tilt ($v+\log S$ or $v$). Set $A=p_0/Q^2$ and $t=Z-p_0/Q$. Compare the model to
$$
 F_A(t)=\sum_{d\in\mathbb Z}(-1)^d e^{-Ad^2/2-td}
 =\prod_{j\ge1}(1-e^{-Aj})(1-e^{-A(j-1/2)-t})(1-e^{-A(j-1/2)+t}).   \tag{6}
$$
Their values and their first derivatives in $v$ differ by less than $4\cdot10^{-6}$. On the central region the log-term Taylor difference is bounded by $p_0|d|^3/Q^3$. The absolute exponential difference is bounded by this log difference times the sum of the two unsigned terms. The Gaussian neighbors differ from the exact neighbors by less than $4\cdot10^{-14}$ in their logs, so both obey (4), with $.02$ preserved by its slack. Summing for value and derivative uses the fourth moment $8(4!)11^5<4\cdot10^7$ on each comparison, plus the negligible tails in Section 2. This gives the asserted bound.

The two nearest Gaussian half-index thresholds are $t=\pm A/2$, and $|t|\le A/2+.02$ in the local interval. If both thresholds are at least $\xi$ away where $0<\xi\le.02$, the two nearest factors in (6) have product of magnitudes at least $(\xi/2)(3/5)$. All remaining factors are positive and their product is greater than $1/2$, by the bound
$$
 \sum_{j\ge1} e^{-Aj}(1+2e^{.02}) <1/2 \qquad(A\ge2).
$$
Thus $|F_A(t)|>\xi/10$, positive between the thresholds and negative just outside either. Within $.003$ of a threshold, its vanishing factor has derivative of absolute value at least $e^{-.003}$; the other factors have product greater than $.43$ and its derivative has absolute value less than 1, by the same geometric sum including the opposite initial factor. The sign-oriented Gaussian derivative is therefore greater than $.4$, and the corresponding exact model derivative greater than $1/4$.

Here the Gaussian thresholds really track the ratio events near a group. For each axis, the two fixed thresholds $Z=p_0/Q\pm A/2$ differ from $p_0D(Q\mp1/2)$ by at most $p_0/Q^3$, by the logarithm series. For $I$ the discrepancy between $p_0D(R\pm1/2)-Z$ and the ratio residual $nD(R\pm1/2)-v-\log H(v)$ is $\log(H(v)/S)$; for $H$ it is $(I(v)-R)D(S\pm1/2)$. Both are bounded by $2/S$ in the sample neighborhood. Hence each threshold comparison differs from its ratio residual by less than $10^{-12}$. The residuals themselves have $v$ derivative between $-1$ and $-.9$ by (2) and the fact that the fixed reference half-coordinates are at least $9.5$. Their signs distinguish the rounded saddle state at the test point. If there is no crossing within $\xi_0$ of a test, with $\xi_0\le.001$, the residual has modulus at least $.9\xi_0$ (follow it toward its zero for $\xi_0$ in the local interval). This bounds each Gaussian threshold distance accordingly. All evaluations are in the trial interval even when a residual is tested just outside the counting interval.

In the zone between the lower cut and $v_m$, group consecutive events whose gaps are at most $d_0=.001$. Groups have at most two members and any two in a group are of opposite families, by within-family spacing. At the two outer samples of every group (first event minus $d_0/4$ and last event plus $d_0/4$), the Gaussian threshold distance on both axes is greater than $d_0/5$. Equations (5) and (6) therefore give the product sign at both samples: each individual factor has modulus above $d_0/100$, while $\gamma |f'g'|+|E|<10^{-11}$. As the rounded state flips in just one axis for a singleton, this proves one sign-changing interval for it.

For a pair, each model has a unique zero within $10^{-4}$ of its own ratio event, by the Gaussian sign comparison at the two ends of this smaller interval: its Gaussian threshold distance is greater than $8\cdot10^{-5}$, leaving Gaussian magnitude greater than $8\cdot10^{-6}$, above the model error. The oriented derivative lower bound throughout the paired neighborhood gives uniqueness. Orient $f,g$ separately so these slopes are both $>1/4$. At the midpoint between their actual zeros the oriented product is nonpositive, but $-\gamma f'g'$ in this orientation is $<-\gamma/16$, larger in magnitude than $|E|$. Thus the oriented polynomial at the midpoint is negative, and at both outer samples it is positive (both oriented model factors change signs across the two outer samples). This gives two disjoint sign-changing intervals. The normalization multiplies by a nonzero factor of constant real sign throughout each local test, so it does not alter these counts. Inter-group gaps exceed $d_0$, so all intervals lie in disjoint group windows, strictly inside the counting interval by the cut margins of Section 1.

## 4. High-curvature events: exact two-term and four-term tests

In the zone from $v_m$ to the fixed upper cut, use groups with consecutive gaps at most 4, and the two outer samples one unit beyond the first and last events. Same-family event spacing exceeds $90L$ by (2), so again groups have at most two events. Let $v_0$ be one event in the group. In an axis with event $I=R+1/2$ use its smaller adjacent reference $R$; analogously for an $H=S+1/2$ event. For an axis not having an event in the group use the nearest reference at $v_0$. By (2) these references differ from the corresponding saddles by less than $.501$ throughout the sample interval (and within $v_0\pm4$ for an inactive axis).

For an event axis, retain its terms of displacement 0 and 1. Their signed ratios are $1,-a$ for the $I$ axis and $1,-b$ for the $H$ axis, with
$$
a=e^{nD(R+1/2)-v-\log S},\qquad b=e^{pD(S+1/2)-v}.
$$
The equality threshold $a=1$ differs from its ratio event by at most $.06$ because the difference at the event is $\log(H/S)$. For $b=1$ the difference is bounded by $.06$ using $(I-R)D(S+1/2)$. In a non-event axis retain the central term and, to bound the error, its two nearest neighbors. The two neighbor ratios of that axis are at most $e^{-2.9}$ at the outer samples of a singleton. To see this, each actual half-index residual has slope within $.01$ of $-1$, by (2) at these high $v$ and $D(Q\pm1/2)<.12$. The state does not change within 4 of the singleton, so an outer sample is at least 3 units to the correct side of each threshold even if that threshold lies outside the counting interval. The discrepancy at a sample in replacing the ratio residual by the fixed-model residual is at most $.06$ from the same log or product bounds as above. This proves the two ratio inequalities.

The absolute normalized error from all discarded terms (and from using pure powers) is less than $n^{-40}$. Here $A=p_{\rm axis}/Q^2\ge80L$ in each axis since $Q\le1.05k$ and $p_{\rm axis}>.99n$. For an event axis the log of the first upper neighbor has absolute value below 6 on all sample points, because each sample is within 5 of the ratio event and the exact equality threshold shifts by at most $.06$. The first lower neighbor is bounded by $e^{6-.6A}$, from the continued log ratio gap across the reference. In an inactive axis the first neighbors are bounded by $e^6$ trivially. For both, every central term at distance $j\ge2$ is bounded by $\exp(6j-.3Aj(j-1))$, as in (4) but now with first ratio $e^6$. The central coupling has magnitude at most $e^{2|de|/S}\le e^{.1(d^2+e^2)}$, since $S\ge10$. After absorbing $e^{.1j^2}$, the tail sum per axis is less than $10^7 n^{-48}$: the initial exponent for $j=2$ is $12.4-.6A$, subsequent ratios are at most $e^{-.4A}$, and in an active axis the excluded $j=-1$ term is at most $e^{6.1-.6A}$. The total normalized absolute mass per axis under the same envelope is less than $10^3$. Thus central tail discards cost less than $2\cdot10^{10}n^{-48}$. Add the outside-rectangle bound and relative Eulerian comparison of Section 2; these still total less than $n^{-40}$.

For a singleton, the two main terms have signed sum $1-a$ (or $1-b$). At the two outer samples the ratio is at least $e^{.9}$ on the left and at most $e^{-.9}$ on the right, so $|1-a|/(1+a)>.4$. The retained inactive-axis neighbors cost less than $(1+a)\cdot 2(10/9)e^{-2.9}<.13(1+a)$, since the coupling among retained immediate neighbors is at most $10/9$. With the further discarded error, the two signs are opposite.

For a paired group, the four main terms have signed sum
$$
1-a-b+c\,ab,\qquad c=S/(S+1)\ge10/11.
$$
At the left sample $a,b\ge e^{.9}$, so the expression divided by $ab$ is at least $10/11-2e^{-.9}>.09$. At the right sample both are at most $e^{-.9}$, giving the expression greater than $.18$. At the exact sample $a=1$ between these two outer tests, the sum equals $-b/(S+1)$. Since the continuous event separation is at most 4 and their shifts are at most $.06$, $b>e^{-4.2}>.01$ at this test, while $S+1<\sqrt n$. This negative depth is much larger than $n^{-40}$, so there are two disjoint sign-changing intervals. Groups are separated by gaps greater than 4, and the endpoint margins exclude any overlap with the neighboring counts.

## 5. Index accounting

The two saddles decrease strictly. Their total number of half-integer crossings between the lower and upper cuts is exactly
$$
 \lfloor I(v_-)-1/2\rfloor+\lfloor H(v_-)-1/2\rfloor-20=N_I+N_H-20.
$$
The divider is not an event and no group crosses it. The two sign constructions therefore yield at least $N_I+N_H-20$ **distinct sign-changing** negative roots in this annulus. They are strictly between the cuts. By the [effective lower sign ladder](effective-positive-ladder.md) there are at least $n-N_I-N_H-1$ distinct negative roots below the lower cut, and the [fixed high-edge count](effective-modules.md) gives 20 simple negative roots above the upper cut. These are disjoint and total $n-1$. The row has degree $n$ and has its additional root at zero. The degree bound then implies that all these roots are simple and there are no others. The annular proof itself only applies for $n\ge10^{40}$. Together with the exact finite verification through 1536, it still leaves $1537\le n<10^{40}$ uncovered; no all-degree claim is made.
