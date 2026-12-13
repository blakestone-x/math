# A 13/25 exponent for rare planar distances

Let $A_0$ consist of $n$ distinct points in the Euclidean plane. Call a positive distance **rare** if realized on at least one and at most $n$ unordered pairs. Let $K(A_0)$ count the distinct rare distances and let $F_J$ consist of all pairs at the $J$ largest distinct positive distances.

**Theorem.** Put $\alpha=13/25$. Along every sequence with $n\to\infty$, $K(A_0)\le n/128$, $J\to\infty$ and $J=O(n^\alpha)$,
$$
 e(F_J)=o(nJ).
$$
In particular all but $o(J)$ of those $J$ distances are rare. Without any restriction on $K$,
$$
 \lim_{n\to\infty}\frac{\min_{|A_0|=n}K(A_0)}{n^{13/25}}=\infty .
$$

### Scope and proof ingredients

The [previous transfer](https://github.com/blakestone-x/math/blob/142cfc7aa43011a9eda690419ed820ff6274bdcc/Erdos-132-convex-lattice/rare-distance-251-over-500-growth-1827/theorem.md) used the exponent $251/500$. Here we use one center-independent set of permitted test outputs for the rotation estimate and prune test incidences in large classes of maps agreeing at a point. No exceptional anchor set is needed, and only one concentric-shell threshold is required. The proof uses the following results, not any earlier growth assertion outside its range:

* **M:** [*Beyond a square root for rare planar distances*](../rare-distance-beyond-square-root-manuscript-1809/beyond-square-root.pdf), [pinned source](https://github.com/blakestone-x/math/blob/b67f8e775f611e5686ab1f57890fa9df47b75574/Erdos-132-convex-lattice/rare-distance-beyond-square-root-manuscript-1809/beyond-square-root.tex). Use §§3–7, the normalized-shape argument of §12 and Appendix A.
* **D:** [Two-way confocal accounting, (3)](https://github.com/blakestone-x/math/blob/5959779a8660589a63602478d834edc25207ac32/Erdos-132-convex-lattice/two-way-confocal-comparison-1822/theorem.md).
* **R:** [Rotation energy on a common large set of outputs, (1)–(2)](https://github.com/blakestone-x/math/blob/555da9d691062e9887c2e9ea64b8e1f726c7610a/Erdos-132-convex-lattice/large-core-rotation-energy-1835/theorem.md).
* **P:** [Common-image pencil obstruction](../common-image-pencil-obstruction-1837/theorem.md), theorem SHA-256 `6e954fb6b339808cbaa00cb61dfa9774b6f653edac7c8e312bbce2533e9dce9a`.
* **U:** [Adaptive pin and rotation frequency bounds](../adaptive-pin-rotation-frequency-1840/theorem.md), theorem SHA-256 `ace3bc35b4e2a2415f529f8c07e2567efc7c9184a5661a180adb86323ec4cdb3`. U uses P, M (10) and M Lemma 7.

For the qualitative result and prior quantitative work, including Mehta and Davis, see M §1 and its references. This is a growth bound for [Erdős–Pach #132](https://www.erdosproblems.com/132), not the assertion for every finite cardinality or a nearly linear lower bound. It does not give an evaluated onset. No priority, external peer review or formal verification claim is made.

## 1. Pool and shell inputs

All decimals below are exact. Write $L=\log(2n)$ and refer to upper and lower powers as in M: an upper power $x$ means at most $n^{x+o(1)}$, and similarly for a lower power. Set
$$
 \alpha=.52,\qquad \sigma=.097,\qquad
 G=.5222,\qquad \varepsilon=1/50000,\qquad \beta=1/250 .
$$

Suppose the edge conclusion fails, taking a subsequence with $e(F_J)\gg nJ$. The total number of distinct distances including zero is at most $n$ eventually: each nonrare length uses more than $n$ pairs. By M Appendix A with $\delta=.001$ and $K(A_0)\le n/128$, every circle contains fewer than $n^{.751}$ sites eventually. M §3 now supplies an ordered pool $P$ with
$$
 m=|P|\gg n/L,\quad q=n/m\ll L,\quad
 n^{2/5}\le B\le n^{\alpha+o(1)},\quad B=o(m).
$$
Here $B$ is a padded upper bound on violation degree. The proof needs only $J\to\infty$ and $J=O(n^\alpha)$, not a lower power on $J$. All increments in the forward order across gaps at least $g=2B+2$ have slopes of absolute value at most $1/10$ and positive horizontal component by M (4), so are in a cone of angle less than $\pi/2$. M §4 gives upper powers $(\alpha+2)/3$ and $7/12+19\alpha/24$ for the two terms of the nonzero displacement estimate. Their maximum is $199/200$, less than $1-\beta$ by $1/1000$. Thus every nonzero displacement occurs at most $mn^{-\beta}$ times eventually. We use this saving, not M's original $1/100$.

For the circle estimate we need only
$$
 \sup_v |P_v(G)|=o(n/L^6),
 \tag{1}
$$
where $P_v(G)$ denotes sites on positive-radius circles about $v$ carrying more than $n^G$ sites of $P$ each. Apply the **first** part of the proof of M Lemma 6 at the present $G$. If (1) fails, choose varying violating centers. A dyadic occupancy band $(U_1,2U_1]$ carries $m'\gg n/L^7$ sites. Thus the parameters $\lambda,x$ of M §7 are $0,\alpha$ in the power bounds there. Rebuild the ordered groups and parts on this subsequence as in M §5; $B=o(m')$ and $s'=\lceil n^\zeta\rceil=o(B)$.

Use these rows for $n^{\rho_-}\le U_1\le n^{\rho_+}$, taking the first row at a tie. In both rows $0<\zeta<\min(2/5,\rho_-)$. The maxima in M §7 are
$$
\begin{array}{ccc|rrr}
 \rho_-&\rho_+&\zeta&\max{\rm(S2)}&\max{\rm(S3)}&\max{\rm(S4)}\\ \hline
 .5222&.570&.0905&-1/2000&-399/100000&-119/400000\\
 .570&.751&.275&-1/250&-179/400&-2617/200000
\end{array}
$$
Specifically (S2) pays for line extraction and pruning, (S3) for distinct radial-center overlaps, and (S4) for nonradial ellipse incidences. The bounds are strict for $\varepsilon$ as above. The contradiction in M §7 is therefore uniform in $v$, proving (1). In particular (1) is $o(m/L^3)$ since $m\gg n/L$.

## 2. Rotation and frame bounds

Take R with $a=\alpha$, this $G$, the order and ranks of the original pool and $H=L^8$. The cone, rank count and uniform circle condition required by R were just established. It gives $P^\sharp\subseteq P$ with complement $O(m/L^8)$ independent of the center, and the energy bound U (1) by taking both sets of R equal to the tested $S$. The function is
$$
\begin{aligned}
 \gamma_0&=\alpha+(G-1)/2=.2811,\\
 F(\tau)&=\max\left(0,\frac{\gamma_0+\tau}{2},
 \frac{2\alpha+2\gamma_0+\tau}{6},\gamma_0-\alpha+\tau\right),\qquad
 Q_0=F(G)=8033/20000 .
\end{aligned}
$$
It is nondecreasing and $1$-Lipschitz. This verifies all three pool hypotheses of U.

Let
$$
 h=\frac{5(\alpha+\sigma)}{14}=\frac{617}{2800},\qquad
 \kappa=1-\alpha+\sigma=\frac{577}{1000}.
$$
Suppose $r_0=n^{\rho+o(1)}$ distinct direct isometries $g_i$ have test sets $D_i\subseteq g_i(P)$ of total mass $\gg r_0m/L^2$, and
$$
 \eta=\max(1,|\bigcup_iD_i|/m)=n^{e+o(1)},\qquad 0\le e\le h .
$$
We claim
$$
 \rho-\tfrac52 e\le Q_0,\qquad \rho-e<\kappa.
 \tag{2}
$$
Here and below pass to subsequences for bounded logarithms. The exponents refer to the **original** family; U deletes test incidences internally before the relevant pins. No earlier restriction of anchors or of rank columns is made.

For U (3) the three margins $Q_0-1/3$, $Q_0-3h/2$, $\min(1,2G)-Q_0-5h/2$ are
$$
 4099/60000,\qquad 2489/35000,\qquad 1661/35000.
$$
For U (2) take
$$
 A=\kappa,\quad E=h/2=617/5600,\quad
 \Lambda=A-2E=4993/14000,\quad C_0=G,\quad T=.35 .
$$
The margins are
$$
\begin{array}{ll}
 T-A/2=123/2000,&\Lambda-T=93/14000,\\
 T-E=1343/5600,&\Lambda+2T-1=793/14000,\\
 2(A-E)-C_0-F(G)=1371/140000,&2\Lambda-F(G)=43629/140000 .
\end{array}
$$
For the remaining continuum guard, put $\tau_0=2\Lambda-\gamma_0=30253/70000$. We have $T<\tau_0<G$, and at $\tau_0$ the second branch $(\gamma_0+\tau_0)/2$ equals $\Lambda$ while all others are strictly smaller. Every nonconstant branch increases strictly, so $F(\tau)\ge\Lambda$ requires $\tau\ge\tau_0$. The function $2\tau-F(\tau)$ is increasing. Hence
$$
 2\Lambda+2\tau-F(\tau)-1-2E
 \ \ge\ 5\Lambda-2\gamma_0-1-2E=23/35000>0.
$$
For example, in this application eight pins after shell projection suffice for the pencil lemma P (4): at $U_*=E/2^8$, $4U_*<\min(\beta,\Lambda)$, $U_*<T$ and $\Lambda+2T>1+6U_*$. Thus U (4)–(5) give (2).

## 3. Placements in narrow rank windows

Apply M §5 to the full $P$ with $s=\lceil n^\sigma\rceil=o(B)$. The disjoint parts of sizes $[s,2s)$ cover $\gg m$ sites and satisfy M (7). All $P$ sites are available for tests.

If parts with more than $s/10$ sites on a line account for $\gg m$ sites on a subsequence, M Lemma 5 applies since
$$
 B^2q^4/(sn)\le n^{2\alpha-\sigma-1+o(1)}=n^{-57/1000+o(1)}.
$$
It gives $r_0=O(m)$ distinct direct frames of density bounded below by a positive constant and
$$
 \eta\ll\min\big(Bq^4r_0/(ns),\sqrt{Bq^4/s}\big).
$$
The second bound has upper power $(\alpha-\sigma)/2=h-31/3500$. The first forces $\rho-e\ge\kappa$, contradicting (2).

Otherwise use parts covering $\gg m$ sites with at most $s/10$ sites on any line. Take all ordered noncollinear triples in them as placements, $M_0\asymp ms^2$ in total: after two different sites are chosen there are at least $9s/10$ choices off their line. By M (8) there are $\gg M_0m$ incidences with tests of rank span at most
$$
 W=\lceil C_1 q\sqrt{Bs}\rceil\le n^{(\alpha+\sigma)/2+o(1)}
$$
for a sufficiently large fixed $C_1$. Keep all incidences of width at most $W$. A record is the ordered triple of squared distances to the test. There are at most $O(n W^2)$ records.

**Dyadic layer.** Split as in M §12 by two counts:

1. The number $[R_1,2R_1)$ of placements of the ordered shape in the full family, with congruence allowing reflection.
2. The number $[D_*,2D_*)$ of incidences of this shape and record together among **all** width-restricted incidences.

Keep a layer of mass $N\gg M_0m/L^2$. The count $Q_*$ of ordered equal-record pairs in this layer, including the diagonal, satisfies
$$
 Q_*\gg N^2/(nW^2)\ge n^{P_*-o(1)},\qquad
 P_*=3+3\sigma-\alpha=2771/1000.
 \tag{3}
$$

**One shape for the frequency test.** There are at most $M_0/R_1$ shapes in the layer, so choose one carrying $\gg R_1m/L^2$ incidences. Send the first anchor to zero and the second onto the positive horizontal axis by direct isometries. Keep the more populous of the two third-anchor positions, measured by incidence mass. This gives $R_1/L^2\ll r_0\le2R_1$ distinct frames with density $\gg L^{-2}$, taking images of the retained tests: a normalized triangle fixes the placement under the inverse frame. Also $R_1=O(ms)$, by choosing two ordered anchors from one part and then at most two third anchors.

For a fixed oriented triangle its record fixes the test image uniquely. Every occurrence of a retained shape and record passed both layer tests before choosing orientation. Thus $\eta\ll R_1/D_*$, including the maximum with one since $D_*\le 2R_1$. For another bound, split first ranks into blocks of $W$ consecutive ranks; the other two lie in that block or its two neighbors. By the three-fixed-point estimate of [Solymosi and Zahl, §1.1 and Theorem 1.4](https://arxiv.org/pdf/2211.13294#page=3) as used in M §12, each block contributes $O(W^{12/7})$ images, uniformly in the noncollinear anchors. Consequently $\eta\ll qW^{5/7}\le n^{h+o(1)}$.

Take a common subsequence with $\log_n R_1\to\rho$, $\log_n D_*\to\nu$, $\log_n\eta\to e$. The frame count exponent is $\rho$, so (2) applies. We have $\nu\le\rho-e$, hence
$$
 \rho\le Q_0+5h/2<1,\qquad
 \nu<\kappa,\qquad
 \nu\le\min\big(\rho,(3\rho+2Q_0)/5\big).
 \tag{4}
$$
The particular shape, chosen orientation and all subsequent test restrictions were used only to prove (4). They do not replace the layer in (3).

## 4. Two-way comparison on the original layer

Apply D (3) to the full layer of §3 with $M=M_0$, part parameter $s$, multiplicity floor $R_1$, cap $2D_*$ and $\varepsilon=1/50000$. Write $A_\varepsilon=10/(2-21\varepsilon)$ and $B_\varepsilon=21/(2-21\varepsilon)$. Take
$$
 u_0=.0026,\qquad u=u_0+\max(0,\rho-Q_0)/12,\qquad
 w=\max(4,\lceil n^u\rceil).
$$
This choice is after the limiting frequency is known: D is uniform in $w$ and does not select the layer by this threshold. We have $0<u<\sigma$ for $0\le\rho\le1$. The upper powers of $b,b_0,H_w$ in D are $1+2\sigma-\rho$, $1+4\sigma/3-\rho$, $1+2u$. Also $M_0b\le M_0^2\le n^3$ eventually.

The terms proportional to $D_*M_0m$ and $D_*m^2s^2$ have excess $\nu-\kappa<0$ over the lower power $P_*$. For the other five terms the upper excesses are
$$
\begin{aligned}
 d_1&=\nu+2(1+2\sigma)-\rho-P_*,\\
 d_2&=\nu+1+2\sigma+2(2+4\sigma/3-\rho)/3-P_*,\\
 d_3&=\nu+[2+2(2+4\sigma-\rho)+1+2u]/3-P_*,\\
 d_4&=\nu+[10+19(2+4\sigma-\rho)+2(1+2u)]/21+3\varepsilon-P_*,\\
 d_5&=\nu-\kappa+(A_\varepsilon-3)\sigma+(3-B_\varepsilon)u.
\end{aligned}
$$
Replace $\nu$ by the last bound of (4). The resulting expressions are affine on each side of $\rho=Q_0$ with left slopes $0,1/3,1/3,2/21,1$ and right slopes
$$
 -2/5,\qquad -1/15,\qquad -1/90,\qquad -13/45,\qquad -50357/1999580 .
$$
Thus they attain maxima at $Q_0$. In order these are
$$
\begin{aligned}
 \alpha+\sigma-1&=-383/1000,\\
 \alpha-2/3-\sigma/9+Q_0/3&=-4241/180000,\\
 \alpha+(2u_0-\sigma-2+Q_0)/3&=-2603/60000,\\
 \alpha+(13\sigma+4u_0-13+2Q_0)/21+3\varepsilon&=-101/525000,\\
 Q_0-\kappa+(A_\varepsilon-3)\sigma+(3-B_\varepsilon)u_0&=-1507409/1999580000.
\end{aligned}
$$
Every excess is strictly negative, contradicting (3). This proves the edge estimate.

Each nonrare length contributes more than $n$ pairs, giving the prefix assertion. If $K(A_0)=O(n^\alpha)$ along a subsequence, then $K(A_0)\le n/128$ eventually and $J=\max(2K(A_0)+2,\lceil n^{2/5}\rceil)$ satisfies the theorem's size conditions. [Guth–Katz, Theorem 1.1](https://arxiv.org/abs/1011.4105) guarantees $\gg n/\log n$ distinct distances, so this prefix exists even for any fixed implied constant. At least half of it would be nonrare, a contradiction. This proves the unconditional limit.

**Reproduction.** With assertions enabled run `python3 -B verify.py` and compare to [replay.txt](replay.txt). The rational ledger checks the displacement and shell bounds, both frequency guards including their continuum condition, the linear case, and both affine pieces of the comparison. The geometric proofs are not inferred from this computation.
