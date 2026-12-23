# Compressing the even jumps

**LEAN-VERIFIED** · [Statements](README.md) · [Finite certificate](lean/Hunt.lean) · [Compiler](verification.txt) · [Kernel](kernel.txt)

## 1. A transfer that permits odd input orders

[`any_order`](lean/AnyOrder.lean) starts from a symmetric $d$-element subset of $\mathbb Z_n$ whose two-fold sums miss at most $h$ residues. If $h+3d+1\le r^2$, every positive coefficient strictly below $n/(d+4r)^2$ works at every sufficiently large exact degree on an even-order cycle. The real version [`lift`](lean/Rates.lean) uses $(D+1)^2$ in the conclusion.

The [previous transfer](../2026-12-23-exact-degrees/circulants/lean/AllDegrees.lean) assumes even $n$. We need to halve an arbitrary even order. Here is how we handle the extra parity case.

* Choose distinct nonnegative slopes such that each nonzero difference divides both slopes. Start with an empty list. If the entries are below $B$, add $B!$ to all of them, then adjoin zero. Old differences divide $B!$, so the property persists. See [`directions`](lean/FreeSlopes.lean).
* With $B$ now a bound on the final slopes, put $L=2nB!$, $P=(t+1)L+1$, $q=P-n$. Then $n,q,P$ are pairwise coprime and $nqP$ is even, since $P$ is odd. If $n$ is odd then $q$ is even.
* Attach to each surviving label the points $(u,iu)$ modulo $q,P$ for centered integers $u$, using the same slope $i$ on opposite labels. To solve $x+y=s\bmod q$, $ix+jy=z\bmod P$, first fix a centered sum and solve for $x$ modulo $P$. When recentering $y$ by $-qk$, add $c$ to $x$ and subtract it from $y$, with $(i-j)c=j(q-P)k$. Our divisibility condition gives integral $c$ and $|c|\le Bn$ for $|k|\le1$. The slope difference is a unit modulo $P$.
* As in [`separate`](../2026-12-23-exact-degrees/circulants/lean/Lines.lean), discarding fixed points and insisting on distinct orbits costs at most $3d+1$ further targets. [`repair`](../2026-12-23-exact-degrees/circulants/lean/Repair.lean) restores all missing fibers at cost at most $2(qr+rP+r^2)$. Thus total size is at most $(d+4r)q+O(1)$ for the fixed seed. The [scale lemma](../2026-12-23-exact-degrees/circulants/lean/Scale.lean) and padding reach every large exact degree.

## 2. A finite improvement rule

Let $S$ be a symmetric additive two-basis of $\mathbb Z_{2w}$. Write $d=|S|$, $e=|A|$ for $A=\{i:2i\in S\}$, and $h=|\mathbb Z_w\setminus(A+A)|$. Each odd target requires one even and one odd summand, so $w\le e(d-e)$. Every missing even target must use two odd summands. [ParitySplit](lean/ParitySplit.lean) verifies both statements, with an explicit translation between the two cyclic groups.

Fix $0<\varepsilon$ and $\sqrt2-1+\varepsilon<u\le1$. Assume $ud^2<2w$, $\varepsilon^2d\ge1000$ and $16h\le(\varepsilon d)^2$. Then [`improve`](lean/Essential.lean) proves that **$u+\varepsilon/100$ works at all sufficiently large degrees**. Only this one finite input is needed.

To check the arithmetic in [`shrink`](lean/Shrink.lean), take the tangent to $2x(1-x)$ at $x=1/\sqrt2$. Its slope is $-2(\sqrt2-1)$, of magnitude less than $5/6$. The mixed count forces

$$e<\frac{d}{\sqrt2}-\frac65\varepsilon d.$$

Put $r=\lfloor 7\varepsilon d/25\rfloor$. The size assumption implies $r\ge0.27\varepsilon d$, hence $h+3e+1\le r^2$. After the reserve for repairing $A$,

$$e+4r\le\frac{d}{\sqrt2}-\frac{2}{25}\varepsilon d,\qquad
2(e+4r)^2\le (1-\varepsilon/10)d^2.$$

It follows that $(u+\varepsilon/100)(e+4r)^2<w$. Apply Step 1 to $A$ on $\mathbb Z_w$. This argument also explains why merely finding few even holes is not a reason to reject a high-ratio example.

## 3. Iteration and the finite equivalence

[`Rate u`](lean/Rates.lean) requires an even order $N>u(D+1)^2$ at every sufficiently large exact degree. From a strict ordinary improvement above $c=\sqrt2-1+\varepsilon$, take an intermediate coefficient $u>c$. At a large square degree $x^2$, adjoin zero and take $r=2x$. The seed size including the repair allowance is at most $x^2+1+8x$. The slack in the coefficient absorbs the extra terms. Step 1 gives `Rate u`.

[`Essential ε u`](lean/Essential.lean) means that all sufficiently large symmetric two-bases beating $u$ on even-order cycles have $16h>(\varepsilon d)^2$. Whenever this property fails, a large counterexample triggers Step 2. If it failed at every available $u>c$, iteration would increase that coefficient by $\varepsilon/100$ each time, eventually exceeding the elementary bound $N\le(D+1)^2$. Thus some $u>c$ has both properties. The [witness theorem](lean/Essential.lean) applies them to the same connection set with zero adjoined.

For [`finite_test`](lean/Hunt.lean), take another large square degree and the same reserve. This supplies the finite witness in the forward direction. Conversely any certificate gives a strict improvement via Step 1 and the strict slack in its size inequality. The lower bound on odd contributions is used to obtain a restricted witness in the forward direction.
