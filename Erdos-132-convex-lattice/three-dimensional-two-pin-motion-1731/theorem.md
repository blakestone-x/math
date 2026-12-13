# Two normalized pins and a skew-line motion estimate

Let $n\to\infty$, $L=\log(2n)$. Let $P$ be an ordered set of $m\le n$ planar sites with at most $n$ distinct distances including zero, and let $q=n/m$. Assume that for some $B\ge1$ each fixed displacement occurs on $O(B)$ ordered pairs of $P$ whose index gap is at least $2B+2$. For $t\ge2\sqrt m$ write $P_v$ for the sites on positive-radius circles about $v$ carrying more than $t$ sites of $P$ each. Assume
$$
1+\sup_{v\in\mathbb R^2}|P_v|=o(m/L).
\tag{1}
$$

Suppose $1\le r\le n^2$ distinct direct plane isometries $h_i$ have $h_i^{-1}(0)\in P$, possibly repeated. Suppose sets $D_i\subseteq h_i(P)$ satisfy
$$
\sum_i|D_i|\gg rm,\qquad
\left|\bigcup_i D_i\right|\le\eta m,\qquad \eta\ge1.
$$
Define
$$
H=\max(1/m,\eta/r),\qquad
T(z)=(qL)^{(3+z)/2} H^z\eta^{(1+z)/2}.
$$

**Theorem.** Under these assumptions,
$$
1\ll
 (B+m^{1/6}\sqrt t)T(1)+\sqrt{B/m}\,T(0)
 +B^{3/4}T(3/4)+\sqrt L\,T(1/4)+t^2T(2).
\tag{2}
$$
Constants can depend on those in the displacement and density hypotheses. This is a geometric transfer estimate, not by itself a lower bound for rare distances.

**Mechanism.** [The motion lemma](motions.md) refines the short-gap estimate of [batch 1712](https://github.com/blakestone-x/math/blob/25a032f980ad472785ce8746d0b45dd72757248c/Erdos-132-convex-lattice/rare-distance-forty-one-over-102-growth-1712/motions.md). It charges actual survivors at a given inverse multiplicity and uses point–line incidences in three dimensions when many such inverse classes share a center. The source of the spatial estimate is Sharir and Solomon's Theorem 2; the lines with the same center but different inverse values are pairwise skew. The pinning below is the density-floor method of [1712, pins §§1–2](../rare-distance-forty-one-over-102-growth-1712/pins.md), used twice rather than three times.

## 1. Pinning

Suppose a current family of $a\le r$ frames has sets $A_i\subseteq h_i(P)$ with total size at least $dam$, $0<d\le1$, and union of size at most $Em$, $E\ge1$. A pin restricts to indices and subsets with a common normalized point. We can achieve new frame count $a'$, density lower bound $d'$ and union bound $E'm$ satisfying
$$
a'\ge a/(2\nu),\quad d'=p/2,\quad E'\ll\sqrt{\nu qL/p},\quad
p\gg d\max(u^{1/20},1/L),\quad 0<u=\nu d/E\le2
\tag{3}
$$
for a dyadic $\nu\ge1$ and some $p>0$.

Here are the details. Drop points of membership $\ell_x<da/(2E)$ losing at most half of $dam$. Group the rest by $a/(2\nu)<\ell_x\le a/\nu$. There are $O(L)$ nonempty layers since $\nu\le a\le n^2$. Also $\nu\le2E/d$, so the sum of $u^{1/20}$ is bounded by a geometric series. Some layer $V$ therefore has mass fraction $p=\sum_{x\in V}\ell_x/(am)$ as in (3), and $p\nu m\le |V|<2p\nu m$.

For $x\in V$ write $S_x=\sum_{i:x\in A_i}|A_i\cap V|$. By Cauchy–Schwarz the sum of $S_x$ is at least $p^2am^2$. At least half this bound is contributed by points with $S_x\ge(p/2)m\ell_x$, since the rest contribute at most $(p/2)m\sum_{x\in V}\ell_x$. As $S_x\le am/\nu$, there are at least $p^2\nu m/2$ such points. The nonzero lengths of ordered pairs occurring together in any $A_i\cap V$ are among the at most $n$ distances of $P$. [Guth and Katz, Proposition 2.2](https://arxiv.org/pdf/1011.4105v3#page=5) on equal nonzero distances in $V$, with $|V|^2$ zero comparisons added, and Cauchy–Schwarz bound the number of these co-occurring pairs including diagonals, without multiplicity, by $O(\sqrt{n |V|^3 L})$; here $|V|\le rm\le n^3$ and the singleton case is immediate.

Consequently some such $x$ has at most $O(m\sqrt{\nu qL/p})$ co-occurring partners. Keep the indices containing $x$ and intersect their sets with $V$. Their total size is $S_x$, and their union is contained in this row of partners. This proves (3); we may take $E'\ge1$ since $\nu,q\ge1$, $p\le1$ and $n$ is large.

## 2. Intermediate trimming

Apply (3) with initial parameters $(r,d_0,\eta)$ for fixed $d_0>0$. Use subscripts $1,2$ for successive pin parameters. After the first pin keep the $m$ densest sets if more than $m$ remain, which does not lower the average size. The resulting count satisfies
$$
a_1\gg \min(m,r/\eta)=H^{-1},\qquad a_1\le m,\quad p_1\gg1/L.
\tag{4}
$$
Freeze the inverse classes of these $a_1$ frames. By [motions (1)](motions.md) the classes of size above $2\sqrt{a_1}$ have total membership at most $2a_1$. For each membership of index $i$ in such a class $(w,v)$ delete $\{w\}\cup h_i(P_v)$ from the corresponding set. By (1) the cost is $o(a_1m/L)=o(p_1a_1m)$. We retain density $d_1=p_1/4$ and the same union bound $E_1m$.

Apply (3) again. Every inverse class of the resulting $a_2$ frames has size at most $t$. In an originally small class this holds by $2\sqrt{a_1}\le t$. In a large one the common second pin $x$ is different from $w$; its preimages are distinct, since the inverse frames already agree at $w$. They lie on one circle of positive radius $|x-w|$ about $v$, which could not have more than $t$ sites of $P$ or the pin would have been deleted. This includes classes at $w=0$ and does not require the first pin to survive in the sets.

## 3. Two-pin calculation

For $z\in\{0,1/4,3/4,1,2\}$, using $d_2=p_2/2$, $a_2\ge a_1/(2\nu_2)$ and $\nu_2\ll u_2\sqrt{\nu_1 qL}\,p_1^{-3/2}$, we have
$$
\begin{aligned}
d_2^{-4}E_2^2 a_2^{-z}
&\ll(qL)a_1^{-z}\nu_2^{1+z}p_2^{-5}\\
&\ll(qL)^{(3+z)/2}a_1^{-z}
 \nu_1^{(1+z)/2}p_1^{-(13+3z)/2}u_2^{z+3/4}\\
&\ll (qL)^{(3+z)/2}H^z\eta^{(1+z)/2}=T(z).
\end{aligned}
$$
Indeed $p_2\gg p_1u_2^{1/20}$, $\nu_1=u_1\eta/d_0$, $p_1\gg u_1^{1/20}$. The resulting $u_1$ exponent is $(7+17z)/40>0$; also $z+3/4>0$ and $u_1,u_2\le2$. The last inequality uses (4). Apply [motions (M)](motions.md) with $a=a_2\le m$, density $d_2$, union parameter $E_2$ and $R=t$. Since $\log(2a_2)\le L$, this proves (2).

**Checks.** Run `python3 verify.py` with Python 3.9 or later and assertions enabled. It tests the motion chart, common-center skewness, exact counting with output multiplicity and the exponents. These are finite diagnostics, not a computer proof of the general inequality. No priority, external review or formal verification is asserted.
