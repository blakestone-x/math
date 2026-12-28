# Trace tests on direction sequences

28 December 2026. For the complete binary rotation model, the proposed betting strategy rigorously gives a gain of order \(h^{2/3}\) provided successive groups of \(O(h^{1/3})\) levels cover an angular interval at resolution \(O(h^{-1/3})\). A related Bellman argument gives \(h^{2/3}\) trace variation for **every** deterministic sequence of planar directions. The distinction is important. Variation alone is not a trace-norm lower bound for a single Lipschitz output.

## Transfer from Walsh martingales

Use the complete tree with \(2^h\) leaves indexed by bits \(\omega\) and locations
\[
 x_\omega=\sum_{i=1}^h r_i\omega_i u_i,\qquad r_{i+1}/r_i\le\rho,\qquad h\rho\le 10^{-3}.
\]
The directions are constant over a level. Rotate the reference axes as convenient and use only levels where \(|u_{i,1}|\ge1/\sqrt{10}\). Write \(s_i=u_{i,2}/u_{i,1}\). All random bits below are independent fair signs \(\varepsilon_h,\varepsilon_{h-1},\ldots,\varepsilon_1\), read in reverse depth order. If \(a_i\) is a function of the signs already seen at bit \(i\), let \(B_i\) have eigenvalues \(2^{-h} a_i\varepsilon_i\) in the normalized Walsh basis. Thus \(B_i\) is real symmetric, and its entries in the physical basis vanish unless the two words first differ at \(i\). Indeed the symbol is independent of bits before \(i\) in physical order, and odd in the current bit. The matrix is supported within the allowed difference rectangles. Write \(J_i\) for the diagonal bit projection.

Set
\[
 K=\sum_i (r_i u_{i,1})^{-1}(2J_i-I)B_i,\qquad
 f_\sigma(x_\omega)=\tfrac12\sum_i \sigma_i r_i u_{i,1}\omega_i
\]
with arbitrary deterministic signs \(\sigma_i\), omitting unused levels throughout. The first is real skew since \(2J_i-I\) anticommutes with \(B_i\). The scalar function is 1-Lipschitz by first-difference domination. The three commutators with the reference coordinates and \(f_\sigma\) respectively have leading terms with trace norms
\[
 \mathbb E\big|\sum_i a_i\varepsilon_i\big|,\qquad
 \mathbb E\big|\sum_i s_i a_i\varepsilon_i\big|,\qquad
 \tfrac12\mathbb E\big|\sum_i\sigma_i a_i\varepsilon_i\big|.
\]
The error in each norm is at most \(2\sqrt{10}\rho(1-\rho)^{-1}\sum_i\mathbb E|a_i|\), by the ideal inequality for the commutator of each term with the tail. Earlier bits commute with that term. A rotation of the reference axes changes the maximum original input norm by an absolute factor. It is also possible to freeze unused bits and apply this argument on the smaller cube.

## Betting when directions recur

Suppose in reverse order there are \(b\) successive disjoint groups each of which contains an \(L^{-1}\)-net of slopes on \([-1,1]\). The selected slopes may range over \([-2,2]\). The result is
\[
 \Lambda_1\ \ge c\min\{b,L^2\}
\]
for the maximum over real 1-Lipschitz \(f\) and real skew \(K\), with unrestricted rank. Thus, if \(b\gtrsim h^{2/3}\) and \(L\gtrsim h^{1/3}\), the gain is \(\gtrsim h^{2/3}\).

Use the first \(k=\min(b,\lfloor L^2/4\rfloor)\) groups. Start a two-coordinate martingale at \(W=1,Y=0\), with positive \(W\) and slope \(Z=Y/W\). If \(|Z|>1\) stop permanently. Otherwise choose one level of the next group with \(|s_i-Z|\le L^{-1}\) using only the current state and the deterministic list. All other bets are zero. At that level use \(a_i=W/2\) and update
\[
 W'=W+a_i\varepsilon_i,\quad Y'=Y+s_i a_i\varepsilon_i.
\]
The mean of \(W\) is one at every step, so \(\sum_i\mathbb E |a_i|\le k/2\). Thus the transfer errors are bounded by an absolute constant.

Under the tilted probability \(dQ=W_{\rm end}\,dP\), the future selected sign at a bet has probabilities \(3/4,1/4\). The slope is a martingale since
\[
 Z'=s_i+(Z-s_i)/(1+\varepsilon_i/2),\qquad
 \mathbb E_Q((Z'-Z)^2\mid{\rm past})=(Z-s_i)^2/3.
\]
Consequently \(\mathbb E_Q Z_{\rm end}^2\le k/(3L^2)\le1/12\). The probability of stopping is at most \(1/12\), because the stopped value then lies outside \([-1,1]\). The leading input costs are at most two and \(\mathbb E_Q|Z_{\rm end}|\le 1/\sqrt{12}\). In contrast
\[
 \mathbb E_P W_{\rm end}\log W_{\rm end}
 =\mathbb E_Q\log W_{\rm end}
 \ge k\frac{11}{12}\left(\tfrac34\log(3/2)+\tfrac14\log(1/2)\right).
\]
The parenthesis is positive.

For \(t>1\) the first crossing of level \(t\) by \(W\) has value at most \(3t/2\). Conditional expectation at that crossing gives
\[
 \mathbb E_P(W_{\rm end}\mathbf1_{W_{\rm end}\ge t})
 \le(3t/2)\,P(W^*\ge t),\qquad W^*=\max W.
\]
Integrating against \(dt/t\) gives \(\mathbb E_P W_{\rm end}\log^+W_{\rm end}\le(3/2)\mathbb E_P(W^*-1)\). At the largest value either \(W^*=1\) or the preceding increment has magnitude \(W^*/3\). Conditional on the whole sample path, averaging independent output signs gives
\[
 \mathbb E_\sigma\big|\sum_i \sigma_i a_i\varepsilon_i\big|
 \ge\max_i|a_i|\ge(W^*-1)/3
\]
by averaging the sign of a largest summand first. Some fixed signs give the claimed gain. Absorb bounded errors using the elementary two-point test for bounded \(k\) or \(L\).

The interval of slopes can be any fixed nondegenerate interval, after recentering the initial slope, changing the stopping threshold and reducing the constant in \(k\). A periodic net of \(m\) equally spaced slopes has lower bound \(c\min(h/m,m^2)\), in addition to \(ch/m\) from the repeated direction. To force the exponent \(2/3\) by this argument when \(m>h^{1/3}\), equidistribution of short consecutive groups is enough. For example use residues of an irrational rotation of bounded continued-fraction type, or cycle a net of \(m\asymp h^{1/3}\) slopes. Cyclically listing a much finer net in increasing order gives another advantage, namely bounded variation inside each cycle.

## All sequences give large variation

Here directions can be arbitrary subject to being constant on each level. By choosing one of the two reference axes one may retain at least \(H\ge h/2\) levels with slopes in \([-1,1]\). Use the transfer from the first section. In the scalar model I show that for some predictable nonnegative wagers \(a_i\le W\), with \(W\) initially one,
\[
 \sum_i \mathbb E a_i
 \ \gtrsim\ H^{2/3}\big(1+\mathbb E|Y_{\rm end}|\big)
\]
for an initial \(Y\) in a fixed bounded interval. One can equally normalize using \(1+|Y_{\rm start}|+\mathbb E|Y_{\rm end}|\). Geometric transfer then gives a lower bound of order \(h^{2/3}\) on \(\sum_i\|B_i\|_1\) relative to the combined input norm. This is the quantity majorized in the published upper estimate.

Here is the deterministic dynamic programming proof. Let \(M\ge1\) be the supremum of the left side divided by \(1+|Y_{\rm start}|+\mathbb E|Y_{\rm end}|\), enlarged to at least one. For a tail of the sequence consider the optimal expectation of future total wagers minus \(M|Y_{\rm end}|\). At a starting state \(W=w\ge0,Y=y\) this is a concave homogeneous function of \((w,y)\), since strategies may be combined linearly path by path, both state equations are linear and the constraints \(0\le a_i\le W\) are convex. At \(w=0\) it is \(-M|y|\). Restrict to \(w=1\) and write \(V_j(y)\) for the value with the last \(j\) directions available. Every \(V_j\) is concave and \(M\)-Lipschitz, since the feasible stakes do not depend on \(y\) and the terminal penalty is \(M\)-Lipschitz. The same bound applies to tails by skipping initial directions. Thus on \([-3,3]\) all values are between \(-3M\) and \(4M\). In defining \(M\) one may instead restrict the starting slope to \([-3,3]\), as only this bound is used.

For the newly prepended slope \(s\), put \(D_j=V_j-V_{j-1}\). Skipping gives \(D_j\ge0\) everywhere. At \(y=s\), stake one. The positive child has \(W=2,Y=2s\), and the negative child has \(W=Y=0\). Homogeneity gives \(D_j(s)\ge1\). Set \(A_j=\int_{-3}^3D_j\), \(B_j=\int_{-2}^2|D_j'|^2\). Since \(s\in[-1,1]\), one has
\[
 1\le C A_j+C\sqrt{A_j B_j}.
\]
Indeed if \(D_j\ge1/2\) from \(s\) to \(s+1\), then \(A_j\ge1/2\). Otherwise the first drop to \(1/2\) occurs over a length at most \(2A_j\), and Cauchy–Schwarz bounds that drop by \(\sqrt{2A_j B_j}\).

The first integrals telescope to \(\sum A_j\le42M\). Take a Lipschitz cutoff \(\zeta\) equal to one on \([-2,2]\), zero off \([-3,3]\), nonnegative with \(|\zeta'|\le1\). By concavity the distribution \(V_{j-1}''\) is a nonpositive measure. Integration by parts yields
\[
 \begin{split}
 \int\zeta (|V_j'|^2-|V_{j-1}'|^2)
 &=\int\zeta |D_j'|^2
   -2\int \zeta D_j\,dV_{j-1}''
   -2\int\zeta' D_j V_{j-1}'\\
 &\ge B_j-2M A_j.
 \end{split}
\]
Thus \(\sum B_j\lesssim M^2\). Summing the previous pointwise-drop estimate gives \(H\lesssim M+M^{3/2}\), proving the asserted variation lower bound.

The obstacle to converting this last argument to a scalar Lipschitz trace output is real. The output signs alone control the expected maximal \(W\), and hence the expected entropy, which is comparable to \(\sum_i \mathbb E(a_i^2/W)\) for these wagers. The variation objective is \(\sum_i\mathbb E a_i\). Small stakes can make these two quantities very different. The quadratic objective destroys the concavity argument as presently stated. Arbitrary trees have the further issue that a Walsh multiplier on the suffix variables requires the same direction at all splits of one depth. No general \(h^{2/3}\) trace lower bound follows from these two arguments alone.
