# An explicit observation exponent

Supplement to *Hidden heat in three dimensions*, Sections 4–14. One conservative choice is

$$
 J=6,\qquad P=20,\qquad \gamma=1/124 .
$$

This is an audit of powers, with no numerical estimate of the threshold size of $N$ or claim of optimality for $\gamma$.

## Scope and dependencies

The calculation assumes the finite graph theorem in Section 4 and the modified graph construction in Sections 10–11. In particular it needs the positive switch path with parameter interval $[0,H^{-1/2}]$, uniformly bounded first and second derivatives of edge weights, exact contact equivalence, a fixed relative endpoint peak gap, and $n\asymp6^H$. The small-contrast path uses the companion's walk estimates in addition to its theorem. These are working arguments pending independent review. This note uses the local estimates, geometry, kernel bounds and level iteration in the main draft and tracks their dependence on $n$.

Write $\lesssim$ for an absolute bound with no powers hidden. Work in the unit-room coordinates and with the energy norm $V$ of Section 5 unless specified otherwise. Use $r\le c_*/n$, degree at most four, all positive grounds in $[1,2]$ and the weight ranges in Section 4. For the passage region $Q$, including turns,

$$
 |Q|\lesssim n^3r^2,\qquad |D|\lesssim n,\qquad
 \|\nabla v\|_2\lesssim r\|v\|_V .
$$

## Spatial estimates

The squared discrepancies of aperture or contact means from room means, and of turn-face means from turn means, sum to at most $Cr\|v\|_V^2$. The same holds using mean absolute discrepancies. Indeed the face inequalities in Section 6 give at most $Cr^{-1/2}$ times the local gradient norm and each box occurs a bounded number of times. On a straight run of length $s$, the section-mean variation is at most $\sqrt s/a_e\lesssim1/r$ times the local gradient norm. The squared variations thus sum to at most $C\|v\|_V^2$. Starting from a grounded patch with absolute mean at most $\|v\|_V$, follow a simple path through $O(n)$ terms and apply Cauchy–Schwarz. Every room, section and turn mean, hence also every straight-box mean, is bounded by $C\sqrt n\|v\|_V$.

On each box use Poincaré with its diameter bounded by an absolute constant. Squaring and summing the deviations costs at most $Cr^2\|v\|_V^2$. The mean terms cost at most $Cn$ times the relevant volume times $\|v\|_V^2$. Hence

$$
 \|v\|_{2,D}\lesssim n\|v\|_V,\qquad
 \|v\|_{2,Q}\lesssim n^2r\|v\|_V .
$$

For balls of fixed radius multiple of $r$ centered in $\bar D$, the Section 6 partial-box estimate bounds the mean absolute value on the intersection by $C(\sqrt n+r^{1/2})\|v\|_V$. The mixed-form error in that section is bounded by $C\sqrt r\,|z|\|v\|_V$, since the vector of coefficients of the face errors has Euclidean norm $O(|z|)$ by bounded degree. Here $|z|$ denotes Euclidean norm.

## Steady peak and its curvature

The steady solution $U$ satisfies $\|U\|_V\lesssim n^{3/2}$ by testing with $U$ and applying the volume and $L^2$ bounds. The graph inverse norm is at most $4n^2$ since each vertex value squared is at most $4n$ times the graph energy by a path to ground. Hence $z=L^{-1}\mathbf{1}$ satisfies $|z|\lesssim n^{5/2}$. For the lift $Jz$ the residual consists of the mixed-form error and the passage source, the latter bounded by $|Q|^{1/2}\|v\|_{2,Q}$. Thus

$$
 \|U-Jz\|_V\lesssim n^{5/2}\sqrt r+n^{7/2}r^2
 \lesssim n^{5/2}\sqrt r .
$$

Every box mean is therefore within $Cn^3\sqrt r$ of its lift mean, which is at most the graph peak $F=\max_i z_i$. On each box the $L^6$ deviation of $U$ from its mean is at most $Cn^{3/2}r$. Since the box volume is at least $cr^3$, another $Cn^{3/2}\sqrt r$ in the starting level suffices for the half-volume test of Section 7. The level iteration adds $O(r^2 n^{2/3})$. The maximizing room gives the reverse estimate. Thus

$$
 |F_r-F|\lesssim n^3\sqrt r,\qquad \|U\|_\infty=F_r\lesssim n^{5/2}.
$$

For the fixed geometry in Section 12, the first and centered second divided differences have $V$ norm $O(n^{3/2})$ by their displayed form equations and uniform equivalence of the norms along the path. The coefficient difference quotients through order two are bounded because $\alpha_e\ge1/4$ is held fixed. Apply Section 2 in physical coordinates at scale $\rho=c_1r^2$. The gradient decay for $U$ supplies vector forcing constant $O(n^{5/2})$ for the first differences. If the supremum of such a difference exceeds a large multiple of $n^{5/2}$, its mean absolute value on a ball of fixed radius multiple of $\rho$ at an extremum is at least half its supremum by the oscillation estimate. But the ball corresponds to radius comparable to $r$ in unit-room coordinates, so that mean is $O(\sqrt n\,n^{3/2})$. This gives a supremum bound $O(n^{5/2})$. Using the resulting gradient decay in the second-difference equation gives exactly the same bound. The finitely many decreases of the Hölder exponent and chart size cost only absolute factors. Thus $F_r(s)+Cn^{5/2}s^2$ is convex.

## All-time estimates

Use $\Delta$ for the difference of devices on a common embedding with identical grounds, identical drives and edge differences at most $\sigma$. Both drives have norm at most one. The graph right side has norm $O(\sqrt n)$, $\|L\|\lesssim1$, $\|\Delta L\|\lesssim\sigma$ and $\|\exp(-tL)\|\le\exp(-t/(4n^2))$. Integrating the ODE and its difference with forcing $-(\Delta L)x_1$ gives, uniformly in time with derivatives understood almost everywhere,

$$
 |x|+|x'|\lesssim n^{5/2},\qquad
 |\Delta x|+|\Delta x'|\lesssim\sigma n^{9/2}.
$$

For the residual in Section 8, the contact forcing costs $O(\sqrt{nr})$ in dual energy norm by summing the absolute trace discrepancies. The mixed error costs $O(\sqrt r\,|x|)$. The passage term costs $O(n^{7/2}r^2(1+|x'|))$ by the passage volume and $L^2$ bounds and $\|Jx'\|_\infty\le |x'|$. In the difference the contact forcing cancels, the mixed term costs $O(\sqrt r(|\Delta x|+\sigma|x_1|))$ and the passage term costs $O(n^{7/2}r^2|\Delta x'|)$. Since $r\le C/n$,

$$
 \|R_t\|_{V^*}\lesssim n^{9/2}\sqrt r,\qquad
 \|(\Delta R)_t\|_{V^*}\lesssim \sigma n^{13/2}\sqrt r.
$$

For $w=u-Jx$ the energy test gives $(\|w\|_2^2)'+\|w\|_V^2\lesssim n^9r$. Decay at rate $c/n^2$ from the spatial estimate and zero initial data imply

$$
 \sup_t\|w(t)\|_2^2+\sup_{|I|\le1}\int_I\|w\|_V^2\,dt\lesssim n^{11}r
$$

over time intervals $I$. The form difference costs $C\sigma$ times the two energy norms. For $W=w_2-w_1$ this gives

$$
 (\|W\|_2^2)'+c n^{-2}\|W\|_2^2
 \lesssim \sigma^2\left(n^{13}r+\|w_1\|_{V_1}^2\right).
$$

The exponential convolution is at most $Cn^2$ times the supremum of unit-interval integrals, by a geometric series. Thus $\sup_t\|W(t)\|_2\lesssim \sigma n^{15/2}\sqrt r$. Under graph contact equivalence $W$ equals the physical temperature difference in each contact room. If $T$ denotes the largest patch trace error, the Section 9 strip argument gives $T\le C\sup_t\|W(t)\|_2+CrT$ with an absolute kernel constant. Absorption for small $r$ and the supremum over the drives give

$$
 d(c,h)\lesssim \sigma n^{15/2}\sqrt r .
$$

## Choosing the powers

In Section 13 the graph peak is Lipschitz with constant $Cn^{9/2}$ by the inverse identity, bounded degree and bounded edge derivatives. Since $F(s_*)-F(0)\ge\eta F_*\ge\eta/2$, we have $s_*\gtrsim n^{-9/2}$. The slope $\lambda=\eta F_*/d_*$ is bounded below by an absolute positive constant. Thus $t=n^{-6}\le s_*$ and $Cn^{5/2}t\le\lambda/4$ for large $n$. With $r=n^{-20}$ the peak error is $O(n^{-7})$, both $o(t)$ and at most $\lambda t/8$ eventually. The corrected secant argument applies for $\varepsilon\le t$. For $\varepsilon>t$ this same error is negligible compared with the graph excess, since the cooler graph peak is at least $1/2$. In either case $\sigma\le\varepsilon$ and $d(c,h)\lesssim\varepsilon n^{-5/2}\le\varepsilon/n$ eventually.

Finally take $H=\lfloor(\log_6 N)/62\rfloor$ as in Section 14. Then $n\asymp N^{1/62}$, $B\lesssim n^{61}\le N$ and $n^{-1}\le N^{-1/124}$ for all sufficiently large $N$. All thresholds are independent of $\varepsilon$.
