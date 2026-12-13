# The initial overlap bound for clean anchors

Use [theorem §§1–4](theorem.md), in particular the rotational estimate (10), derived there **without** the present argument. The point of this step is to prove (11) even though the upper shell cutoff $G$ is larger than $\kappa-h/2$.

## 1. The simultaneous deletion

Recall that $P_u(g)$ is taken in the whole pool $P$. Let
$$
q_0=.4963,\qquad \ell=.00002,\qquad z_*=.0076.
$$
Dangerous centers satisfy $|P_u(q_0)|\ge n^{1-\ell}$. We claim there are fewer than $\lceil n^{z_*}\rceil$ of them eventually. Otherwise take exactly that many distinct centers and at each one all circles containing more than $n^{q_0}$ sites. The resulting circles are distinct, of positive radius, numbering at most $n^{z_*+1-q_0+o(1)}$. Together they make at least $n^{z_*+1-\ell}$ incidences with $P$.

Apply [Sharir–Zahl, Theorem 1.3 and Definition 3.1](https://arxiv.org/pdf/1604.07877v1#page=13) in the full dimension-three circle family with $\varepsilon=1/50000$. There are no common components. The classical term, the dimension-three term and the two linear terms, relative to the lower bound in powers of $n$, give the following upper differences after multiplying the first by three and the second by eleven:
$$
\begin{aligned}
&1-2q_0-z_*+3\ell=-7/50000,\\
&4-9q_0-2z_*+11\ell+22\varepsilon=-12031/25000,\\
&\ell-z_*=-379/50000,\qquad \ell-q_0=-12407/25000 .
\end{aligned}
$$
Here the number of circles is less than $n^2$ eventually. The contradiction proves the claim.

For each dangerous $u$, remove $P_u(C)$, $C=.532$, from the possible **anchors**, not from the test set, with $C$ the higher cutoff from [the shell lemma](shells.md). The total number of removed sites is at most
$$
\lceil n^{z_*}\rceil\sup_u|P_u(C)|=o(n^{1+z_*-.0078})=o(m)
$$
since $.0078-z_*=1/5000$ and $m\gg n/L$. This deletion works for all families simultaneously. No assertion that the lower-cutoff shells have small total mass over these centers is used.

## 2. Pin once, then identify the radial obstruction

Consider (4) in the theorem with two distinct normalized points $y_1,y_2$ whose preimages under all $g_i$ are clean. Suppose $\rho-e\ge\kappa$. Use the single pin and cropping in the proof of (6), with $k=\kappa$ and the upper power $h$ in place of $h'$. This gives a family of
$$
r=n^{A+o(1)},\qquad A=\kappa=2417/4000
$$
distinct original frames with restricted sets, total mass $\gg rm/L^3$ and union size at most $mn^{E+o(1)}$ for
$$
E=h/2=12087/112000,\quad
\Lambda=A-2E,\quad
q_*=A-E=55589/112000 .
$$
The pin estimate does not require its sets to contain $y_1,y_2$; the preimage property of the maps is unchanged. Note that
$$
q_*-q_0=17/560000>0,\qquad q_*<G .
\tag{C1}
$$
It is the second inequality that precludes a direct appeal to the conclusion of 1784.

Use the freezing argument of [1784 §2](../adaptive-projected-center-envelope-1784/theorem.md#2-from-arbitrary-frames-to-one-radial-list) with $T=.38$. It satisfies
$$
\begin{gathered}
A/2<T<\Lambda,\qquad E<T,\\
\Lambda+2T-1=8311/56000,\qquad
2\Lambda+9T-4=5511/28000,\qquad
3\Lambda-1-\tfrac32 E=751/224000 .
\end{gathered}
\tag{C2}
$$
All margins are positive. For precision the steps before use of the radial lemma are as follows.

* Freeze all classes of more than $n^T$ frames taking a common $v$ to a common $w$. There are finitely many such labels: two distinct direct isometries agree at at most one input point. Since two different such classes share at most one frame and $A<2T$, their total membership is at most $2r$ eventually. Indeed if it is $I$, Cauchy–Schwarz gives $I^2/r\le I+(I/n^T)^2$.
* For each membership delete $\{w\}$ and the image of $P_v(G)$ from the frame's set; this costs $o(rm/L^3)$ by the first shell estimate. Mark an incidence when some such membership has the preimage on a circle about $v$ carrying more than $n^T$ sites of $P$. All witnessing circles have positive radius and occupancy at most $n^G$.
* Unmarked mass comparable to $rm/L^3$ is impossible. Indeed keep just those incidences and use [1752 §2](../terminal-rich-shell-class-overlaps-1752/theorem.md#2-unmarked-incidences-and-repeated-pinning) as in 1784. The first pin caps every inverse class by $n^T$: within any frozen class the preimages of the pin are distinct (the pin differs from $w$) and lie on one unmarked circle. After a sufficiently large fixed number $l\ge1$ of pins, $U=E/2^l$ satisfies $2U<1/200$, the union is at most $mn^{U+o(1)}$, and the remaining count is $f\ge n^{\Lambda+2U-o(1)}$ at density $n^{-o(1)}$. The elementary motion estimate there, with the nonzero displacement power saving $1/100$ in theorem (2), gives
  $$
  n^{-2U-o(1)}\ll n^T/f+n^{-1/200},
  $$
  impossible by $T<\Lambda$. These further pins are confined to the unmarked alternative.
* For the marked alternative assign each incidence to one witnessing membership. A dyadic occupancy layer $[H,2H)$ has mass $rm n^{-o(1)}$, and on a subsequence $H=n^{\tau+o(1)}$, $T\le\tau\le G$. For each membership let $C_j\subseteq P$ denote the preimages assigned to it in this layer. There are at most $2r$ rows. Since $\sum_{j,k}|C_j\cap C_k|\ge(\sum_j|C_j|)^2/m$, there is a row $C_k$ for which intersecting every row with $C_k$ preserves total mass at least $rm n^{-o(1)}$. Merge these intersections within each frame and take their images. The mass is not counted twice within a frame because the original assignment was unique.

Consequently there are still $n^{A+o(1)}$ frames at density $n^{-o(1)}$, with the same upper union exponent $E$, and all retained preimages belong to one set $S$ on a common system of circles about the center $u$ of that row. We can take $S$ to be all sites of $P$ on those witnessing circles of the reference row; each circle contains between $H$ and $2H$ sites and at most $n^G$ sites. The center itself is excluded. In particular $|S|\ge mn^{-o(1)}$, by dividing the mass by the original count $r$.

## 3. The first radial stage

Apply the proof of [the radial lemma of 1784, §1](../adaptive-projected-center-envelope-1784/theorem.md#1-an-expansion-lemma-on-one-system-of-circles). Its hypotheses on $\Lambda,\tau,E$ in (3) are verified by (C2) and $\tau\ge T$, except possibly $\tau<\Lambda+E=q_*$. If this last inequality holds the radial lemma already gives the contradiction.

Suppose then $\tau\ge q_*$. The center $u$ is dangerous, by (C1), since $H>n^{q_0}$ eventually and $|S|\ge n^{1-o(1)}> n^{1-\ell}$ eventually. Write $z_i=g_i(u)$ for the normalized centers. Each one occurs at most $n^C$ times. In fact for each fixed value $z$ choose one of $y_1,y_2$ which differs from $z$. Its preimages at indices with $z_i=z$ are all distinct, since the inverse maps already agree at $z$. They are clean and lie on one circle of positive radius about $u$. That circle cannot carry more than $n^C$ sites in $P$, by the way clean anchors were chosen. This also covers $z=y_1$ or $z=y_2$.

After the initial dyadic bin of center multiplicities of 1784 §1.1 we have $f=n^{A+o(1)}$ frames with density $n^{-o(1)}$. Call the current image sets $D_i$ again. The total ordered overlap is at least $f^2m n^{-E-o(1)}$ by Cauchy–Schwarz on the union. For any equal-center pair $z_i=z_j$, the direct motion $Q=g_j^{-1}g_i$ is a rotation about $u$, possibly the identity. Its contribution to overlap is at most $r_S(Q)=|\{p\in S:Qp\in S\}|$, because both preimages belong to $S$. Let $k_Q$ count such ordered pairs giving this rotation. Each $k_Q\le f$ since the rotation and first index determine the second; also $\sum k_Q\le f n^C$. Hence by (10) in the theorem,
$$
\begin{aligned}
\sum_{i,j:\ z_i=z_j}|D_i\cap D_j|
&\le \sum_Q k_Q r_S(Q)\\
&\le \Big(\sum_Q k_Q^2\sum_Q r_S(Q)^2\Big)^{1/2}
 \le f m n^{(C+F)/2+o(1)},\qquad F=919/2000 .
\end{aligned}
$$
The equal-center contribution is negligible because
$$
2(A-E)-C-F=13/11200>0.
\tag{C3}
$$
This argument counts all diagonal pairs and uses no lower bound on the number of distinct rotations.

This replaces **only** the initial use of 1784 (5), whose role is to discard equal-center pairs from (6) there. To make the continuation explicit, at stage zero the current center multiplicity power is $c$ and $U=E$. If $\min(c,\tau)\ge\Lambda+U/2$, then [1784 §1.2](../adaptive-projected-center-envelope-1784/theorem.md) bounds opposite-center overlaps by the fixed-center-pair estimate (8) there. The relative powers, multiplying the first by three, are at most
$$
1+\tfrac32 U-3\Lambda,\qquad U/2-\Lambda,\qquad U-\tau ,
$$
all negative by (C2). This contradicts the remaining overlap. Otherwise pin once more. The new count exponent is at least $\Lambda+U$, the new union exponent at most $U/2$ and no center gains frames. Thus with $U'=U/2$ the new center multiplicity power $c'$ satisfies $\min(c',\tau)<\Lambda+U'$, exactly the invariant (5) of 1784. From this point the radial proof of 1784 §§1.1–1.3 applies unchanged. Its terminal stage can be chosen at depth at least one since the required margins in (C2) are strict. All later operations restrict frames and preimages; the common $u$, shell occupancies and distance list persist.

This contradiction proves $\rho-e<\kappa$ for the original family, as claimed.
