# An independent test of the threshold in Problem 16

**12 December 2026 · Computer-assisted proof proposal.** This check uses a single progression, the known first four positive terms and integer arithmetic in the Python standard library. It does not require the formulas on the other residue classes, the published table of sixth terms or an external solver.

[Nathanson, Problem 16](https://arxiv.org/pdf/2310.18277#page=12) asks about a quasipolynomial valid for every $h\ge5$. For this interpretation the sixth positive term gives a negative answer. Write $h=10+30m$ and set

$$
 b=h+1,\quad u=hb+1,\quad t=h/2,\quad z=t+1,\quad v=tu+tb+z.
$$

The first four positive terms are $1,b,u,v$ by [Nathanson and O'Bryant](https://arxiv.org/abs/2311.14021). The [checker](threshold.py) verifies the following two identities on this progression.

$$
\begin{aligned}
 X=\gamma_5(h)&=Lv+Ku+Jb+I &&(m\ge0),\\
 (I,J,K,L)&=(5m+3,5m+2,5m+1,20m+7),\\
 Y=\gamma_6(h)&=QX+Rv+Su+Tb+U &&(m\ge1),\\
 (U,T,S,R,Q)&=(m+3,23m+9,7m+2,6m+1,16m+5).
\end{aligned}
$$

If $\gamma_6$ agreed with a quasipolynomial of period $P$ for every $h\ge5$, the polynomial on the class of 10 would agree with $Y$ on $h=10+30Pj$ for every positive $j$. Polynomial identity forces agreement at $h=10$. There $X=4448$ and the extrapolated value $Y=23180$ fails the defining condition because

$$
 23180+9\cdot1=3\cdot111+616+5\cdot4448+0.
$$

Both sides have exactly ten terms. Even the actual sixth term at $h=10$ is unnecessary for this contradiction.

## What the checker proves

For the weights $1,b,u,v,X$ write a candidate as $i+jb+ku+\ell v+qX$ by descending division. For the fifth-term test omit the $X$ digit. Every signed representation in these weights is obtained by adding integer multiples $a,d,c,e$ of

$$
 (b,-1,0,0,0),\quad (1,h,-1,0,0),\quad
 (z,t,t,-1,0),\quad (I,J,K,L,-1).
$$

For the fifth term omit the last vector and final coordinates. Recover the multipliers from the highest weight down to $b$, after which the coefficient of $1$ is forced. A representation supplies a collision using one copy of the candidate exactly when every subset of its coefficients has sum in $[1-h,h]$. The largest and smallest subset sums select the positive and negative parts, and zero pads each multiset to $h$ members.

**Smaller candidates.** The proposed digits are canonical by substitution. We have $tu<v<(t+1)u$ and $Lv<X<(L+1)v$. Lower digits therefore obey $0\le i,j\le h$, $0\le k\le t$ and, for the sixth-term test, $0\le\ell\le L$. The code checks the box with the leading digit one less than the proposed digit, then each possible first strict decrease in the lower digits when the leading digit agrees. For the listed multipliers the leading signed coefficient stays in $[0,h]$, since it is between zero and $L+2$ or $Q+2$. Decreasing the leading digit further preserves the collision. Hence testing all nonempty lower subsets both alone for the lower bound and with the leading coefficient for the upper bound suffices.

Each coverage test removes regions by splitting on the first failed inequality. The integer complement of $f\le0$ is $1-f\le0$. For an emptiness check the parameter is $n=m+1$ for $X$ and $n=m$ for $Y$. A row has the form $w\cdot x+sn+c\le0$, with $x$ the lower digits. The function `merge` retains at most one row per nonzero normal $w$, which can only enlarge the set. It certifies a contradiction when a zero-normal row, or the sum of two opposite-normal rows, has $s\ge0$ and $s+c>0$. Since $n\ge1$ this is valid on the entire progression. Elimination takes positive linear combinations cancelling one digit. When a common divisor divides all variable coefficients including $s$, division and upward rounding of the constant preserves the integer solutions. A surviving cell need not contain an integer solution. Only certified empty cells are discarded.

**The target.** We have $2X>hv$ and $2Y>hX$, so after cancelling common terms only one copy of the candidate can remain. A signed subsum with weights at most $w$ has absolute value at most $hw$. In the sixth-term test, comparing the successive remainders modulo $X,v,u$ gives

$$
 |e|X<hv+X<3X,\qquad
 |c|v<hu+(1+|e|)v<5v,\qquad
 |d|u<hb+(1+|c|+|e|)u<8u.
$$

The unit coefficient gives $|a|b\le4h+7+4(t+1)<8b$. For the fifth-term test take $e=0$ and use the same bounds to obtain $|c|\le2$, $|d|\le3$ and $|a|b\le2h+3+2(t+1)<4b$. For each possible tuple a signed subset violates a budget for every $n\ge1$. The test checks the inequality at $n=1$ and checks its slope.

Run `python3 threshold.py` with Python 3.10 or later. The [expected output](threshold.txt) records the peak cell counts and the 245 and 10,125 exclusions.
