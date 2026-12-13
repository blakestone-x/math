# Three pins with intermediate trimming

Use $P=Y$, $m=|P|$, $q=n/m\ll L$, $s=\lceil n^\sigma L^5\rceil$ and [theorem (2)–(5)](theorem.md). In particular
$$
X=Bq^4\ll n^\alpha L^{-3},\quad
\eta\ll\min\big(Xr/(ns),\sqrt{Xs}\big).
$$
We have $r=O(ms)$ **distinct direct isometries**, each with the preimage of zero in $P$. They may have repeated preimages of zero. For each center $v$ let $P_v$ consist of sites of $P$ on positive-radius circles about $v$ with more than $t=n^\gamma L^2$ sites of $P$ each. By [concentration (C1)](concentration.md), $\sup_v |P_v|=o(n/L^2)$.

## 1. Pinning with a density floor

Suppose $a$ distinct frames have sets $A_i\subseteq h_i(P)$ with total size at least $dam$, $0<d\le1$, and union size at most $Em$, $E\ge1$. A pin restricts to a subfamily with a point in common and may restrict the sets. As in [1693, pins §2](../rare-distance-four-elevenths-growth-1693/pins.md), a pin can be chosen with parameters $\nu\ge1$, $u=\nu d/E\le2$, $p>0$, giving new frame count, density lower bound and union parameter
$$
a'\ge a/(2\nu),\qquad d'=p/2,\qquad E'\ll\sqrt{\nu qL/p},
\qquad p\gg d\max(u^{1/20},1/L).
\tag{P1}
$$

For completeness, if $U$ is in the current union, let $W(U)$ count the ordered pairs of points of $U$ occurring together in some $A_i$, without multiplicity. Their lengths belong to the original list of at most $n$ distances by applying $h_i^{-1}$. [Guth and Katz, Proposition 2.2](https://arxiv.org/pdf/1011.4105v3#page=5) bound the number of equal nonzero distance comparisons on $U$ itself by $O(|U|^3\log(2|U|))$ for $|U|\ge2$. Zero adds $|U|^2$. By Cauchy–Schwarz, $W(U)\ll\sqrt{n|U|^3L}$, since $|U|\le rm=O(n^3)$; the smaller cases are immediate.

Write $\ell_x$ for the number of sets containing $x$. Drop points with $\ell_x<da/(2E)$ at cost at most $dam/2$. Classify the rest by dyadic $\nu$ with $a/(2\nu)<\ell_x\le a/\nu$. There are $O(L)$ nonempty classes since $\nu\le a\le r$. Also $\nu\le2E/d$ on them, so the sum of $(\nu d/E)^{1/20}$ is bounded by a geometric series. Thus some class $U$ has $p=\sum_{x\in U}\ell_x/(am)$ satisfying (P1), and $p\nu m\le |U|<2p\nu m$.

Put $S_x=\sum_{i:x\in A_i}|A_i\cap U|$. Then $\sum_{x\in U}S_x\ge p^2am^2$ by Cauchy–Schwarz. Points with $S_x\ge(p/2)m\ell_x$ account for at least half this lower bound, since the rest contribute at most $(p/2)m\sum_{x\in U}\ell_x$. As $S_x\le am/\nu$, there are at least $p^2\nu m/2$ such points. Among them choose one whose row of ordered co-occurrences has at most
$$
O\left(\frac{\sqrt{n(p\nu m)^3L}}{p^2\nu m}\right)
=O(m\sqrt{\nu qL/p})
$$
partners. Restrict to the indices containing this point, with sets $A_i\cap U$. Their total size is $S_x$, and their union is in that row. This proves (P1). Neither the argument nor the bound on $|U|$ assumes distinct owners or $a\le m$.

## 2. When to cut down and trim

Apply (P1) first to (5) with $(a,d,E)=(r,d_0,\eta)$, $d_0>0$ fixed. Use subscript 1 for its parameters. **After** that pin, if more than $m$ frames remain, keep the $m$ with largest sets; this does not lower the average size. Denote the resulting number by $a_1$. We have
$$
a_1\gg \min(m,r/\eta)\gg ns/X,\qquad
a_1\le m,\quad p_1\gg1/L.
\tag{P2}
$$
Indeed $\nu_1\le2\eta/d_0$, $r/\eta\gg ns/X$, and $ns/X\le n/q=m$ since $s\le B$ and $X=Bq^4$. In particular there is no loss from the number of owners per original site.

On these $a_1$ frames call an inverse class the indices with one common value $v=h_i^{-1}w$ at a point $w$. Two distinct classes of size at least two share at most one index, since different direct isometries cannot agree at two points. There are finitely many nonsingleton classes. The classes of size above $2\sqrt{a_1}$ have total membership at most $2a_1$: for their total $M_1$ and count $c_1$, Cauchy–Schwarz on membership gives $M_1^2/a_1\le M_1+c_1^2$ and $c_1\le M_1/(2\sqrt{a_1})$.

Freeze these classes. For each membership in a large class $(w,v)$ delete $\{w\}\cup h_i(P_v)$ from that index's set. The total cost is
$$
O(a_1)(1+\sup_v|P_v|)=o(a_1n/L^2)=o(p_1a_1m).
$$
This uses the floor in (P1) and $m\gg n/L$. Thus we still have density $d_1=p_1/4$ for large $n$ and the same upper bound $E_1$ on union size relative to $m$. No uniform bound on the number of centers per index was assumed.

Now use (P1) twice more, with parameters indexed by 2 and 3. After pin 2 every inverse class of the surviving indices has size at most $t$. Indeed an originally small one has size at most $2\sqrt{a_1}\le2\sqrt m<t$ eventually. In a large one the common pin $x$ cannot equal $w$. The preimages $h_i^{-1}x$ are distinct, as the inverse frames already agree at $w$. They belong to a single circle of positive radius $|x-w|$ about $v$; none could have survived if the circle had more than $t$ sites of $P$. This applies also to $w=0$. The class cap persists on the indices of pin 3, even if a previous pin point is removed from their sets. The three pin points need not be distinct.

## 3. Density accounting

Use $d_2=p_2/2$, $d_3=p_3/2$ from (P1). For $z\in\{1/2,1,2\}$ we claim
$$
d_3^{-4} E_3^2 a_3^{-z}
\ll (qL)^{(7+5z)/4} n^{-z}
X^{(1+11z)/8} s^{(1-5z)/8}.
\tag{P3}
$$
Indeed $a_3\ge a_1/(4\nu_2\nu_3)$ and for $j=2,3$ we have
$$
\nu_j\ll u_j\sqrt{\nu_{j-1}qL}\,p_{j-1}^{-3/2},\qquad
p_j\gg p_{j-1}u_j^{1/20}.
$$
Substitution gives, in order,
$$
\begin{aligned}
d_3^{-4} E_3^2 a_3^{-z}
&\ll(qL)a_1^{-z}\nu_2^z\nu_3^{1+z}p_3^{-5}\\
&\ll(qL)^{(3+z)/2}a_1^{-z}
\nu_2^{(1+3z)/2}p_2^{-(13+3z)/2}u_3^{z+3/4}\\
&\ll(qL)^{(7+5z)/4}a_1^{-z}
\nu_1^{(1+3z)/4}p_1^{-(29+15z)/4}
u_2^{(7+57z)/40}u_3^{z+3/4}\\
&\ll(qL)^{(7+5z)/4}a_1^{-z}\eta^{(1+3z)/4}.
\end{aligned}
$$
The last step uses $\nu_1=u_1\eta/d_0$, $p_1\gg u_1^{1/20}$: the resulting $u_1$ power is $(45z-9)/80>0$, as are the powers of $u_2,u_3$, and $u_j\le2$. Use (P2) and $\eta\ll\sqrt{Xs}$ to obtain (P3).

## 4. Contradiction

After the third pin $a_3\le m$ and the cap $t$ holds on all inverse classes. The [motion estimate](motions.md) gives
$$
1\ll d_3^{-4}E_3^2
\left(B/a_3+\sqrt{B/a_3}+t^2/a_3^2+m^{1/6}\sqrt t/a_3\right).
$$
Apply (P3). For the first and fourth terms the powers of $n$, ignoring powers of $L$, are
$$
-1+5\alpha/2-\sigma/2,\qquad
-5/6+3\alpha/2-\sigma/2+\gamma/2 ,
$$
both negative. In the second use $\sqrt B=\sqrt X/q^2$ to bound it by
$$
q^{3/8}L^{19/8}n^{-1/2}X^{21/16}s^{-3/16}\ll L^{-17/8}
$$
since $-1/2+21\alpha/16-3\sigma/16=0$. For the third use
$$
(qL)^{17/4}n^{-2}X^{23/8}s^{-9/8}t^2\ll L^{-7/4}
$$
since $-2+23\alpha/8-9\sigma/8+2\gamma=0$. Here $q\ll L$, $X\ll n^\alpha L^{-3}$, $s\asymp n^\sigma L^5$, $t=n^\gamma L^2$. Every term vanishes. This proves the claimed contradiction.
