# A quartic obstruction to conflicting jumps

23 December 2026 · **LEAN-VERIFIED** · [Theorem](README.md) · [Mixed failures](mixed.md) · [Source and build notes](notes.md)

This guide explains the formal proof. The main difficulty is that one failed generator removes jumps of both signs everywhere. Counting ordinary representations of a target by two jumps would overestimate how many failures they tolerate.

## 1. A local certificate

For each target $z$ in a finite abelian group with symmetric connection set $S$, find a finite set $J$ with

$$
|J|\ge 2k,\qquad J\subseteq S,\quad z-J\subseteq S,\qquad
J\cap(-J)=\varnothing,\quad (z-J)\cap(-(z-J))=\varnothing .
$$

The two sets may overlap each other. Each path from $0$ to $z$ through $a\in J$ has jumps $a,z-a$. Failing a type $\{x,-x\}$ removes at most one first jump and at most one second jump. Each removed jump in a given position blocks just one path. Thus at least $2(k-f)$ choices of middle vertex survive any $f<k$ failures. Translation handles all pairs. This is [`Paths`](lean/Rich.lean), [`residual`](lean/Loss.lean) and [`joint`](lean/Mixed.lean).

## 2. Lines with a fifth-power translation

Fix $4\mid n$, $2k+296\le n$, and $2k\le R^2$. Use

$$
b=n^2+16,\quad L=b!,\quad q=tL+1>4(b+1)L+R,\quad p=q+L .
$$

The three moduli $n,q,p$ are pairwise coprime. We work in their product, a cyclic group of order $W=nqp$. Every prime $P\mid p$ satisfies $P>b$ because $p$ is coprime to $L$. We will reduce equations modulo one such prime.

For $x\in\mathbb Z/n$ with $2x\ne0$, write $X$ for its centered integer representative. With $H=\lfloor q/2\rfloor+(b+1)L$ include every jump

$$
g(x,u)=(x,\ u\bmod q,\ X^2u+X^5\bmod p),\qquad -H\le u\le H.
$$

Negation sends $(x,u)$ to $(-x,-u)$. The omitted labels are exactly $0,n/2$.

Consider $z=(a,s,t')$ with $2a\ne0$. Set $y=a-x$. At most six choices of $x$ are excluded by $2x=0$, $2y=0$ or $x=y$. Also $x=-y$ would give $a=0$. Thus the two slopes $X^2,Y^2$ differ and are below $b$. For every remaining $x$, we can represent $z$ by $g(x,u)+g(y,v)$.

Here we use [`Transfer.solve`](../2026-12-23-exact-degrees/circulants/lean/Increments.lean) with vertical target $t'-X^5-Y^5$. To see its mechanism, first fix a centered lift $u+v$ of $s$. The difference of the slopes divides $L$ and is invertible modulo $p$. Choose a centered $u$ solving the vertical congruence. If $v$ is out of range, shift $v$ by a multiple of $q$ to center it. Correct the resulting vertical error by adding an integer to $u$ and subtracting it from $v$. Since $q=p-L$, one such shift requires a correction of absolute value at most $bL$. The formal bound is $H$. See [the coverage proof](lean/Bends.lean) and [the label count](lean/Labels.lean).

## 3. Why both signs are rare

Suppose a jump and its negative both occur as first steps to the same $z$. Choose representatives with the **same** $x,u$ in

$$
g(x,u)+g(y,v)=z,\qquad -g(x,u)+g(h,w)=z.
$$

Use $X,Y,Z$ for the centered lifts of $x,y,h$. Set

$$
A=X+Y,\quad B=Z-X,\quad U=u+v,\quad V=w-u.
$$

Each of $A,B$ is in $[-n,n]$ and reduces to the nonzero label $a$, giving at most two choices apiece. Each of $U,V$ reduces to $s$. Since $4H<3q$, each differs from the centered lift of $s$ by $-q,0$ or $q$. There are at most $2^2\cdot3^2=36$ tuples.

Write $T$ for the reduction of $t'$ modulo $P$. The two vertical equations give

$$
\begin{aligned}
T-X^5-(A-X)^5-(A-X)^2U&=(2AX-A^2)u,\\
T+X^5-(B+X)^5-(B+X)^2V&=(2BX+B^2)u .
\end{aligned}
$$

Multiply the first by $2BX+B^2$ and subtract the second times $2AX-A^2$. The right side vanishes. The left side is a quartic in $X$ with leading coefficient

$$
15AB(A+B).
$$

It is nonzero. Indeed, modulo $n$ the first two factors $A,B$ reduce to $a$ and $A+B$ to $2a$. All three are nonzero integers of magnitude at most $2n<P$, and $P>15$. No division by a possibly vanishing slope expression occurs in this elimination.

Each tuple gives at most four roots. Reduction modulo $P$ is injective on the centered labels. Therefore there is a forbidden set of at most **144 labels** containing every conflict. Reject a representation whenever either label belongs to this set. This costs at most $288$ further first labels. We still reach at least $n-6-288\ge 2k$ first labels. The first jumps in the surviving representations form $J$. Swapping the steps preserves membership, so $z-J=J$. The conflict test gives the required disjointness from $-J$.

[Polynomial and root count](lean/Quartic.lean) · [Carry ranges](lean/Carries.lean) · [Elimination in the product group](lean/Collision.lean) · [Construction of $J$](lean/Bends.lean)

## 4. The two exceptional targets in the first coordinate

Let $c=n/4$. Add the following rectangles and their negatives, with $0\le i,j<R$ and unrestricted $s',t'$ in their respective cyclic groups.

$$
(c,s',j),\qquad(c,i,t').
$$

For $a=2c$ take the paths with first and second jumps $(c,s-i,j)$ and $(c,i,t'-j)$. For $a=0$ take $(c,s+i,j)$ and $(-c,-i,t'-j)$. In both cases $R^2$ first steps are distinct since $R\le q,p$. Each position has one fixed first coordinate, $c$ or $-c$, which differs from its own negative. This proves the certificate even for the zero target. The two sets of first and second jumps need not coincide here. [Lean repair](lean/Rectangles.lean)

The cost is at most $4Rp$ additional jumps. Altogether, before padding, the size is at most

$$
(n+4R)q+n\big(2(b+1)L+1\big)+4RL.
$$

None of these jumps is fixed by negation. [`assemble`](lean/Model.lean) transfers the sets by the Chinese remainder theorem.

## 5. Obtaining every degree and every large multiplicity

For fixed $n,k,R$, the additive cost above is constant, and consecutive allowed $q$ differ by $L$. For any rational $\rho<kn/(n+4R)^2$ with $\rho\ge0$, [`model_scale`](lean/Model.lean) uses the [earlier scale lemma](../2026-12-23-exact-degrees/circulants/lean/Scale.lean) to give a threshold $d_0$. For every $d\ge d_0$ the model satisfies

$$
|S|+3<d,\qquad d+1<W,\qquad \rho d^2<kW .
$$

The ratio $kn/(n+4R)^2$ tends to $1/2$ along $n=4u^2$, $k=2u^2-148$, $R=2u$. For any rational $a/b'<1/2$ with $a\ge0$, [`growing`](lean/Growing.lean) chooses $\rho=(3a+1)/(3b')$ strictly between the target and $1/2$ and fixes **one** such model family with coefficient exceeding $\rho$. In particular $d_0$ is independent of the subsequent $m$.

For the requested $m,D$, put $\ell=\lfloor m/k\rfloor+1$, $d=\lfloor D/\ell\rfloor+1$. Then $m<k\ell\le m+k$ and $\ell\le 2m$. When $D/m$ is sufficiently large, $d\ge d_0$. Take full preimages under reduction from order $\ell W$ to order $W$. This multiplies every certificate size and the cost by $\ell$, preserving disjointness from negatives in each position. Coprimality of $\ell$ and $W$ is unnecessary. The even order, absence of fixed jumps and slack in the cost permit [padding to exactly $D$](../2026-12-23-parity/lean/Survival.lean) with a symmetric zero-free superset. At least one nonzero target remains outside it. This guarantees exact diameter two before and after the allowed jump failures.

With $N=\ell W$ we have $D<\ell d$, whence

$$
\frac{mN}{D^2}>\frac{m}{k\ell}\rho\ge\frac{m}{m+k}\rho.
$$

For all sufficiently large $m$ this exceeds $a/b'$. Passing to real coefficients gives [`circulants`](lean/SharpTradeoff.lean). For fixed $m$, one can instead start with $k=m$ and $\ell=1$. [`uniform83`](lean/FixedMultiplicity.lean) covers $m\ge2048$ by combining the growing theorem with finitely many fixed cases. For the latter it uses $n=2m+296+2(m\bmod 2)$ and $R=\lfloor\sqrt{2m}\rfloor+1$. The inequality $8(n+4R)\le17m+2416$ suffices.

## 6. Sharpness for the original conditions

**Paths.** Fix a vertex $u$ in any simple graph of maximum degree at most $D$. Sum the common-neighbor counts over all targets. This gives $\sum_{x\sim u}\deg x\le D^2$. Dropping the diagonal subtracts $\deg u$. Adding one direct path per neighbor restores exactly that amount. Thus $r(N-1)\le D^2$. [`vertex_cap`](lean/PathCap.lean)

**Jump failures.** Write $S=T\cup\{0\}$ where $T$ is the symmetric connection set of size $D$. Each nonzero target needs at least $j$ unordered representations $x+y=z$ with $x,y\in S$, allowing repeats. Otherwise choose a nonzero jump from each representation and fail its type. This kills all direct and two-step routes to $z$. Among the $(D+1)^2$ ordered pairs, exactly $D+1$ have zero sum and at most $D$ remaining pairs are diagonal. Hence twice the number of unordered representations with nonzero target is at most $D(D+2)$. This gives $2j(N-1)\le D(D+2)$. [`jump_cap`](lean/JumpCap.lean)

For $M=\max(r,2j)$, the two counts imply $M(N-1)\le D(D+2)$. In the lower construction take $m=\lceil M/2\rceil$. Then $2m\ge r$ and $m\ge j$. The rounding loss is at most one unit in $2m$, uniformly negligible as $M$ grows. [`tradeoff`](lean/SharpTradeoff.lean) handles this step. [`sharp`](lean/Optimum.lean) proves attainment of the finite maximum in the stated range and both sides of the error estimate. Its upper error is bounded using $MN\le D^2+3D$ when $M\le D$.
