# A 251/500 exponent for rare planar distances

For $n$ distinct points $A_0$ in the plane let $K=K(A_0)$ count the distinct positive distances realized on at least one and at most $n$ **unordered** pairs. Let $F_J$ consist of all pairs at the $J$ largest distinct positive distances, where $J$ is a positive integer.

**Theorem.** Put $\alpha=251/500$. Along every sequence with $n\to\infty$, $K\le n/128$, $J\to\infty$ and $J=O(n^\alpha)$,
$$
 e(F_J)=o(nJ).
$$
In particular all but $o(J)$ of those distances are rare. Unconditionally,
$$
 \frac{\min_{|A_0|=n} K(A_0)}{n^{251/500}}\longrightarrow\infty .
$$

**Dependencies and changes.** Write [M](../rare-distance-beyond-square-root-manuscript-1809/beyond-square-root.pdf) for the manuscript *Beyond a square root for rare planar distances*, [pinned source](https://github.com/blakestone-x/math/blob/b67f8e775f611e5686ab1f57890fa9df47b75574/Erdos-132-convex-lattice/rare-distance-beyond-square-root-manuscript-1809/beyond-square-root.tex), and [D](../two-way-confocal-comparison-1822/theorem.md) for *Two-way confocal accounting for Euclidean distance records* (theorem SHA-256 `055795749ac8a2f1684bcfd37e5fe4471ded2f62dae19b3a07361625f7363557`). We use the proofs of M with changed parameters, **not** its theorem beyond its stated range. Here are the two principal changes:

* Run the equal-center obstruction on clean families both with and **without** a preliminary pin. The latter improves the frequency bound needed for pairs of noncongruent shapes.
* Use D on the entire final layer, with a local threshold chosen **after** its shape frequency is known. No local conic selection is needed, even for parts concentrated on conics.

We give all changed exponent tests below. The result strengthens the exponent $10001/20000$ in M; it does not give a numerical onset, a nearly linear rate or the two-distance assertion for every finite cardinality in [Erdős–Pach #132](https://www.erdosproblems.com/132). For prior work, including Mehta and Davis, see M §1 and Appendix B. No priority, external peer review or formal verification claim is made.

## 1. Geometric inputs

Use M's notation, powers and subsequence conventions: an upper power $a$ means a bound $n^{a+o(1)}$, $L=\log(2n)$, and all terminating decimals below are exact. Throughout set
$$
\begin{array}{c|cccccc}
 &\alpha&\sigma&G&C&\lambda_*&\gamma\\ \hline
 &.502&.1078&.5141&.533&.0075&.2962
\end{array}
\qquad
 \varepsilon_0=\ell=1/50000,\quad q_0=.4966,\quad z_*=.0072 .
$$

Assume the edge estimate fails, so $e(F_J)\gg nJ$ on a subsequence. As in M §3 the full list of distance ranks including zero has size at most $n$. M Appendix A with $\delta=.001$ bounds every circle population by $n^{.751}$ eventually under $K\le n/128$. M §§3–6 give the ordered pool $P$, its supporting lines, long-gap and packing properties, and the rank and incidence bounds. In particular
$$
 m=|P|\gg n/L,\quad q=n/m\ll L,\quad
 n^{2/5}\le B\le n^{\alpha+o(1)},\quad B=o(m).
$$
Here $B$ is the padded violation-degree bound. This does not require a power lower bound for $J$. For M (5), the larger of $(\alpha+2)/3$ and $7/12+19\alpha/24$ is $3923/4000<.99$, so the same translation saving $\beta=1/100$ holds relative to $m$.

For a center $u$, write $P_u(g)$ for the sites of $P$ on positive-radius circles about $u$ carrying more than $n^g$ sites of $P$ each. We need M Lemma 6 with the new $G,C,\lambda_*$:
$$
 \sup_u|P_u(G)|=o(n/L^6),\qquad \sup_u|P_u(C)|=o(n^{1-\lambda_*}).
 \tag{1}
$$
Rerun M §7. A violating center would yield a dyadic band $(U,2U]$ of occupancy, on $m'\gg n/L^7$ sites at $G$ or $m'\gg n^{1-\lambda_*}/L$ at $C$. Put $\lambda=0,\lambda_*$ respectively, $x=\alpha+4\lambda$, $s'=\lceil n^\zeta\rceil$, $n^{\rho_-}\le U\le n^{\rho_+}$. The part conditions hold since $\alpha<1-\lambda$, $0<\zeta<\min(\rho_-,2/5)$. Taking the lower range at a tie, the maxima of the lists (S2), (S3), (S4) in M are
$$
\begin{array}{ccc|rrr}
 \rho_-&\rho_+&\zeta &\max{\rm(S2)}&\max{\rm(S3)}&\max{\rm(S4)}\\ \hline
 .5141&.570&.079&-7/1000&-127/50000&-1/6250\\
 .570&.751&.270&-17/1000&-227/500&-1821/100000\\
 .533&.570&.103&-1/1000&-1423/12500&-1/3000\\
 .570&.751&.285&-1/500&-893/2000&-1071/100000
\end{array}
$$
The first two rows use $\lambda=0$, the last two $\lambda=\lambda_*$. Here (S2) pays for line extraction and pruning, (S3) for radial overlaps and (S4) for record ellipses. All are strictly negative, so (1) follows, uniformly since the violating centers could vary. Thus the proofs of M Lemmas 7 and 8 in §§8–9 apply with these constants: their only pool-specific power inputs are the translation saving and the first estimate in (1).

## 2. Frequencies before any anchor deletion

Write
$$
 h=5(\alpha+\sigma)/14=3049/14000,\qquad
 \kappa=1-\alpha+\sigma=3029/5000,\qquad
 q_*=\kappa-h/2=69567/140000 .
$$
Consider M (22): $r_0\le n^{1+\sigma+o(1)}$ distinct direct isometries $g_i$, sets $D_i\subseteq g_i(P)$ with mass $\gg r_0m/L^2$, and relative union size
$$
 \eta=\max(1,|\bigcup_iD_i|/m)\le n^{h'+o(1)},\qquad 0\le h'\le h .
$$
Pass to limits $\log_n r_0\to\rho$, $\log_n\eta\to e$. By M §10 put
$$
 \Psi(x)=\min(x-G,x/4,(x-4/11)/2,(6x-2)/15).
$$
We have $\Psi(.98)=.245>h$, and $\Psi(x)\ge(x-G)/2$ on $[G,.98]$ by checking each affine function at the endpoints. Consequently the same cropping and pinning arguments as M (23)–(24) give
$$
 \rho<.98,\quad \rho-2e\le G,\qquad
 \Psi(k)>h'/2\ \Longrightarrow\ \rho-e<k\quad(0<k<1).
 \tag{2}
$$

We specify the layer argument used twice. As in M §12, use $M_0=n^{1+2t+o(1)}$ distinct ordered noncollinear triples within disjoint parts, with $t=0$ or $\sigma$. For $t=\sigma$ parts have size $O(n^\sigma)$. Suppose $\gg M_0m$ placement–test incidences have rank span at most an integer $1\le W\le n^{(\delta+t)/2+o(1)}$, where $0<\delta<1$ and $h'=5(\delta+t)/14\le h$. Use **all** incidences of width at most $W$. There are $O(nW^2)$ records of three squared distances. Keep a dyadic layer of mass $N\gg M_0m/L^2$ by the number $[R,2R)$ of placements of a shape in the full family and the number $[D_*,2D_*)$ of incidences of that shape and record in the width-restricted family. In particular the number $Q_*$ of ordered equal-record pairs in the layer satisfies
$$
 Q_*\gg N^2/(nW^2)\ge n^{3+3t-\delta-o(1)} .
 \tag{3}
$$

M §12, “One normalized shape,” gives a family as above with $\log_n R\to\rho$, $\log_n D_*\to\nu$ and $\nu\le\rho-e$. Indeed a shape carrying $\gg Rm/L^2$ incidences has $R/L^2\ll r_0\le 2R$ frames after orientation, and $R\le n^{1+\sigma+o(1)}$ by fixing two anchors when $t=\sigma$. All occurrences of a retained shape and record pass both dyadic tests. Thus $\eta\ll R/D_*$, while the three-pin bound of Solymosi and Zahl in M gives $\eta\ll qW^{5/7}$. Orientation and the choice of this shape are only for the frequency bound; (3) and its upper comparisons always use the **whole layer**.

### Auxiliary circles and rotations

Use M §13 with block length $b=\max(2B+2,\lceil n^\alpha\rceil)=n^{\alpha+o(1)}=o(m)$. The separated-block rank sum and five-piece telescope there are unchanged. If some centers had $\gg m$ sites on positive-radius circles each with more than $n^\gamma$ sites in their own block, the resulting $M_0\asymp m$ noncollinear triples would have $\gg M_0m$ incidences of width $O(qbn^{-\gamma})$. Use the preceding layer with
$$
 t=0,\quad \delta=2(\alpha-\gamma)=.4116,\quad
 h'=.147,\quad k=1-\delta=.5884 .
$$
Here $\Psi(k)-h'/2=1/1250>0$, so (2) gives $\nu<k$. Use M §12's original comparison at $t=0$, with the trivial local conic cap, regardless of block size. The first upper excess over (3) is $\nu-k<0$ and the other four in M (29), using $\nu\le\min(\rho,(\rho+G)/2)$, are
$$
 -1471/2500,\qquad -837/10000,\qquad -837/10000,\qquad -55449/350000.
$$
This proves M Lemma 9 for our $\gamma$ **without assuming any clean anchors**.

M Lemma 10 now holds with
$$
 F=\max\left(0,\frac{\gamma+3G}{4},
 \frac{2\alpha+2\gamma+7G}{12},\frac{\gamma-\alpha+2G}{2}\right)
 =3677/8000 .
$$
Indeed in its proof the local circle deletion applies only to the auxiliary sites $X$; it does not restrict the set $S$ being rotated. Against a fixed positive excess above $F$ the incidence epsilon can be taken sufficiently small as in M. Thus uniformly for $u$ and $S\subseteq P\setminus\{u\}$ of occupancy at most $n^G$ per circle about $u$,
$$
 \sum_Q r_S(Q)^2\le n^{2+F+o(1)},\qquad r_S(Q)=|\{p\in S:Qp\in S\}|,
 \tag{4}
$$
over rotations about $u$, including the identity.

## 3. A second clean frequency bound

A center $u$ is dangerous if $|P_u(q_0)|\ge n^{1-\ell}$. There are fewer than $\lceil n^{z_*}\rceil$ such centers eventually. Otherwise use exactly that many and their circles with more than $n^{q_0}$ sites of $P$. These are distinct circles, at most $n^{1+z_*-q_0+o(1)}$, carrying at least $n^{1+z_*-\ell}$ incidences. In M (11) with $d=3$, unit weights, $\varepsilon=\varepsilon_0$ and at most $n^2$ circles, the four upper excesses, multiplying the first by three and second by eleven, are
$$
\begin{aligned}
 1-2q_0-z_*+3\ell&=-17/50000,\\
 4-9q_0-2z_*+11\ell+22\varepsilon_0&=-24157/50000,\\
 \ell-z_*&=-359/50000,\quad \ell-q_0=-24829/50000.
\end{aligned}
$$
This is impossible. Remove $\bigcup_{u\ {\rm dangerous}} P_u(C)$ **as anchors only**. By (1) the cost is $o(n^{1+z_*-\lambda_*})=o(m)$ since $\lambda_*-z_*=3/10000$. Call the remaining sites clean. All tests and all shell occupancies still refer to $P$.

**Claim.** In a family as in M (22), suppose two fixed distinct normalized points $y_1,y_2$ have clean preimages under every frame. They may depend on the family, and need not belong to the sets $D_i$. Then
$$
 \rho-e<\kappa,\qquad \rho-2e\le q_* .
 \tag{5}
$$

First consider any family of these direct frames satisfying M (13)–(14): count $n^{A+o(1)}$, $0<A<1$, density $\gg L^{-3}$, union at most $mn^{E+o(1)}$, $E\ge0$, and, with $\Lambda=A-2E$,
$$
 A/2<T<\Lambda,\quad E<T,\quad 3\Lambda>1+\tfrac32 E,\quad
 \Lambda+2T>1,\quad 2\Lambda+9T>4 .
 \tag{6}
$$
We show that $A-E\ge q_*$ is impossible. M Lemma 8 supplies $f=n^{A+o(1)}$ frames with restricted tests in a common $S\subseteq P\setminus\{u\}$, $|S|=mn^{-o(1)}$, on shells about $u$ of occupancy between $n^{\tau+o(1)}$ and $n^G$ in $P$, where $\tau\ge A-E$. As $q_*-q_0=43/140000>0$, we have $S\subseteq P_u(q_0)$ eventually and $u$ is dangerous. Write $z_i=g_i(u)$. By M (16),
$$
 \sum_{i,j:z_i=z_j}|D_i\cap D_j|\ge f^2m n^{-E-o(1)}.
$$

For any one value $z$ choose $y_1$ or $y_2$ different from it. Among $i$ with $z_i=z$, its preimages are distinct since the inverse direct isometries already agree at $z$. These clean sites lie on one circle of positive radius about $u$, hence that circle has at most $n^C$ sites of $P$. Thus the multiplicity of each $z$ is at most $n^C$.

For an equal-center pair, $Q=g_j^{-1}g_i$ is a rotation about $u$ and $|D_i\cap D_j|\le r_S(Q)$. The number $k_Q$ of ordered pairs yielding it is at most $f$ since one index and $Q$ determine the other, and $\sum_Q k_Q\le f n^C$. By (4) and Cauchy–Schwarz, including all diagonals, the same sum of overlaps is at most
$$
 \left(\sum_Q k_Q^2\sum_Q r_S(Q)^2\right)^{1/2}
 \le fm n^{(C+F)/2+o(1)}.
$$
This is impossible since $2q_*-C-F=333/280000>0$.

Apply this argument twice.

* If $\rho-e\ge\kappa$, pin once by M Lemma 7, keeping at least $n^{\kappa-o(1)}$ frames with density $\gg L^{-3}$ and relative union power at most $h/2$. Keep the largest sets up to $\lfloor n^\kappa\rfloor$, or all if fewer; this does not decrease density. Use $A=\kappa$, $E=h/2$, $T=.38$. Now $A-E=q_*$ and the six positive margins in (6), in order $T-A/2,\Lambda-T,T-E,3\Lambda-1-3E/2,\Lambda+2T-1,2\Lambda+9T-4$, are
$$
 771/10000,\quad561/70000,\quad7591/28000,\quad
 197/280000,\quad10361/70000,\quad6861/35000 .
$$
* If $\rho-2e>q_*$, use the original family **without a preliminary pin**. Take $A=\rho<.98$, $E=e\le h$, $T=.491$. We have $\Lambda>q_*>0$, $A-E\ge\Lambda$ and density $\gg L^{-2}$. Using just $.98,h,q_*$ as respective upper, upper and lower bounds on $A,E,\Lambda$, the same margins are at least
$$
 1/1000,\quad827/140000,\quad153/560,\quad
 11483/70000,\quad67047/140000,\quad98897/70000 .
$$

The two clean preimage conditions hold through all restrictions; neither relies on the normalized anchors belonging to the tests. Both alternatives lead to the contradiction just proved, yielding (5).

## 4. The full noncollinear layer

Use M §5 on $P$ with $s=\lceil n^\sigma\rceil=o(B)$. As in M §15 discard parts with at least half their sites unclean and remove unclean anchors in the rest; this costs $o(m)$ sites. Subdivide the remainders into sizes $[s_0,2s_0)$, $s_0=\lfloor s/2\rfloor$, adjoining the final remainder to a full part. The parts cover $\gg m$ clean sites; M (7) persists up to constants with $s_0$ since all original groups, active columns and tests remain.

If parts with more than $s_0/10$ sites on a line account for $\gg m$ sites, apply M Lemma 5. Its smallness condition holds since $2\alpha-\sigma-1=-519/5000<0$. By M (9) we get direct frames with constant density, $r_0=O(m)$, and
$$
 \eta\ll\min(Bq^4r_0/(ns_0),\sqrt{Bq^4/s_0}).
$$
The second estimate has upper power $(\alpha-\sigma)/2<h$; the first forces $\rho-e\ge\kappa$. Both normalized anchors have clean preimages, contradicting (5).

We may therefore use parts covering $\gg m$ sites with at most $s_0/10$ sites on any line. Keep **all** ordered noncollinear triples in them: after choosing two different anchors at least $9s_0/10$ choices of third anchor are off their line. Thus $M_0\asymp ms_0^2$. By M (8) there are $\gg M_0m$ incidences of width $O(q\sqrt{Bs_0})$. Taking the ceiling of a sufficiently large constant times this scale, apply §2 above at $t=\sigma,\delta=\alpha$. For its shape family the normalized first and second anchors have clean preimages. Hence by (5)
$$
 \nu\le\rho-e<\kappa,\qquad
 \nu\le\min(\rho,(\rho+q_*)/2) .
 \tag{7}
$$
By (3) the full layer's lower power is $P_*=3+3\sigma-\alpha=14107/5000$.

Use D (3) with $M=M_0$, $s=s_0$, the dyadic $R$ of §2 above, multiplicity cap $2D_*$ and $\varepsilon=\varepsilon_0$. Write $A_\varepsilon=10/(2-21\varepsilon)$ and $B_\varepsilon=21/(2-21\varepsilon)$ for its inverse exponents. Set
$$
 u_0=.0144,\qquad u=u_0+\frac{\max(0,\rho-q_*)}{14},
 \qquad w=\max(4,\lceil n^u\rceil).
$$
We have $0<u<\sigma$ since $\rho<.98$. This choice is made after passing to the limiting layer exponents. D holds for every $w$ with constants independent of $w$, and choosing it neither changes the layer nor excludes placements.

In D the respective upper powers of $b,b_0,H_w$ are $1+2\sigma-\rho$, $1+4\sigma/3-\rho$, $1+2u$. Also $M_0b\le M_0^2\le n^3$ eventually. The terms containing $D_*M_0m$ and $D_*m^2s_0^2$ have excess $\nu-\kappa<0$ over $P_*$. The five other excesses are bounded above by
$$
\begin{aligned}
 d_1&=\nu+2(1+2\sigma)-\rho-P_*,\\
 d_2&=\nu+1+2\sigma+2(2+4\sigma/3-\rho)/3-P_*,\\
 d_3&=\nu+[2+2(2+4\sigma-\rho)+1+2u]/3-P_*,\\
 d_4&=\nu+[10+19(2+4\sigma-\rho)+2(1+2u)]/21+3\varepsilon-P_*,\\
 d_5&=\nu-\kappa+(A_\varepsilon-3)\sigma+(3-B_\varepsilon)u .
\end{aligned}
$$
Use the second bound on $\nu$ in (7). Each expression is now affine on each side of $\rho=q_*$. The five left slopes are $0,1/3,1/3,2/21,1$; the right slopes are
$$
 -1/2,\quad-1/6,\quad-5/42,\quad-115/294,\quad-25105/699853 .
$$
Thus maxima occur at $q_*$ and are, in order,
$$
\begin{aligned}
 \alpha+\sigma-1&=-1951/5000,\\
 \alpha-2/3-\sigma/9+q_*/3&=-13871/1260000,\\
 \alpha+(2u_0-\sigma-2+q_*)/3&=-3551/140000,\\
 \alpha+(13\sigma+4u_0-13+2q_*)/21+3\varepsilon&=-229/1225000,\\
 q_*-\kappa+(A_\varepsilon-3)\sigma+(3-B_\varepsilon)u_0&=-16956067/13997060000.
\end{aligned}
$$
Every excess is negative, contradicting the lower power in (3). This proves the edge estimate.

Each nonrare distance contributes more than $n$ pairs. If $K=O(n^\alpha)$ on a sequence take $J=\max(2K+2,\lceil n^{2/5}\rceil)$. By [Guth–Katz, Theorem 1.1](https://arxiv.org/abs/1011.4105), there are $\gg n/\log n$ distinct positive distances, enough for this prefix. Yet at least half the prefix would be nonrare, a contradiction. This proves the unconditional limit.

**Reproduction.** Run `python3 -B verify.py` with assertions enabled and compare with [replay.txt](replay.txt). The script checks the rational powers, both applications of (6) and the two affine pieces in the final comparison. It is not a formal proof of the geometric inputs.
