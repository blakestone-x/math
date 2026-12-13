# Adversarial review of the unit-arm crossing

**12 December 2026 · PASS in the stated range · AI-assisted mathematical review**

The proposed classification for $5\le n\le 2^{4096}$ survived review. The only ties with $B_n$ are $T_4$ at order 27 and $T_7$ at order 86. The elementary $O(N^{1/4})$ and Roth $O_\varepsilon(N^\varepsilon)$ bounds both follow for all orders. The latter has an ineffective constant. Neither bound implies that the set of ties is finite.

Keep the lower endpoint explicit. If the path descriptions are extended to order four, both constructions yield the very same star. The outside family in the ranking problem starts at five. The independent comparison with the best outside tree at 14 is distinct from a tie with $B_{14}$.

I rebuilt the eight-page manuscript with Tectonic and compared the extracted text with the supplied PDF. It agrees. The Python and both C++ transcripts reproduced byte for byte with assertions enabled. I also developed a third large-order search, a scoring method from direct path distances and a symbolic check. No result here is a formal verification or an independent human review.

## The score reduction

Crossing an edge toward a component of order $h$ changes the transmission by $n-2h$. This gives the two lists on page 2, including the odd-order singleton in $B_n$. In the temporary order with new leaves first, moving an inverted pair past each other increases the weighted sum by twice the difference. The two equal leaves in $B_n$ therefore give a factor four. A factor two is required for the single leaf.

The parity adjustment for $S_B$ at even order is valid even when a term is just clipped. The number $r=n-j(j+1)$ is even, so $r_++(r-2)_+=2(r-1)_+$. At odd order the removal from $\Phi(n-1)$ is $(n-1)+(n-2)$. When replacing $\min(i,j)$ by $i$ for the other tree, the affected old values were already below the new leaf because $j<i$. This explains the full subtraction $i(i-1)$. The largest possible $y_+$ is $(n-1)^2/4$, keeping the omitted far endpoint outside. A tie in rounding a square root contributes a zero summand and has no effect on $\Phi$. The two roots differ by less than one, so the rounding difference $d$ really lies in $\{0,1\}$.

[The symbolic check](expansions.py) splits the original weighted sum at $i$, derives the bare polynomial of (2), and verifies both (3) and the expansion $6(c-\beta)k^2+kL+H$ of $3D$ for all four combinations of $e,d$. It treats $p,u$ as independent variables before substitution. The same script checks the radical enclosures by rational endpoints. [All checks pass.](expansions.txt)

## Signs outside and inside the crossing interval

At $k=\sqrt{2n/3}$ the stated negative upper bound divided by $n^{3/2}$ is at most $-32/3+1+4/3+64/9+1/16<0$. At $k\le\sqrt n/2$ the lower bound is positive already at $n=1024$ after the same normalization, with increasing margin. The upper bound on $D'_k/k$ is convex on the indicated interval and both endpoint values are negative. At larger $k$ the derivative jumps upwards at the breakpoints because $y_\pm$ are increasing there. Thus convexity excludes a later return to zero through the penultimate placement. The last two losses follow by moving endpoint zero from vertex 1 to 2 or 3 and applying the sorted weights, with the constant shift made on every vertex. The end fork is a separate strict win.

For fixed parity and $3k^2/2\le n\le4k^2$, the derivative bound $2n/3-8(\sqrt n+1/2)$ is positive from $k=16$. In the rationalized bound on $U$, the average of the two numerator deviations uses cancellation of $+k$ and $-k$ after replacing both denominators by their common lower bound. This is allowed because each numerator is negative. The explicit enclosures on page 5 give $3D/k<-120+98+234/16<0$ at the lower test and $3D/k>13-168/16>0$ at the upper one. The two roots used to define $I$ and to find it by integer arithmetic agree under $x=2k$. The signed squarings test the positive part before comparing squares, so no extraneous branch survives. The strip admits both signs at 1,030 and 1,373 as reported. Retaining every point of the strip as a tie would be incorrect.

## Counting the candidates

On $M\le x<2M$, the pigeonhole approximation may be reduced to coprime terms while preserving $|q\alpha-p|\le 1/M$. For a fixed $j=px-qz_0$, all $x$ lie in one class modulo $q$. A step of $q$ changes the residual by $q\alpha-p$. Bounding the length of the block and of the residual interval gives

$$
1+\min\{M/q,\ 80/(M|q\alpha-p|)\}.
$$

The signs of $\sqrt2$ and $\sqrt3$ give four distinct conjugates. The algebraic integer $3(q\alpha-p)$ has nonzero integral norm. Each other conjugate is bounded by $100q$ even with $|p|\le (|\alpha|+1)q$. The norm estimate therefore provides exactly the lower bound on page 6. Splitting at $q=\sqrt M$ gives $O(\sqrt M)$ per block for the bounded number of choices of $j$. Alternatively [Roth's theorem](https://doi.org/10.1112/S0025579300000644) gives $|q\alpha-p|\gg_\eta q^{-1-\eta}$ after absorbing finitely many exceptions. Since $q\le M$, the second bound gives $O_\eta(M^\eta)$. Summing the geometric series up to $x=O(\sqrt N)$ and taking $\eta=2\varepsilon$ gives the asserted result. The inhomogeneous shift $2\beta$ drops out within each residue class. Roth is applied only to the homogeneous difference.

## Exhaustion through the stated cutoff

The error bound 16 is conservative for both roundings. Before the final division the sums of absolute radical coefficients are $28$ for $3\alpha$ and $128$ for $18\beta$. Thus the two errors are bounded by $28/3+1$ and $128/9+1$. The parity test follows from $x\equiv n\pmod2$ and $z_0=2n-x^2$. The bound $3x^2/8<n$ gives $x<2^{2049}$ throughout the claimed range. Both searches include the full final block.

In the Python sieve, the verified inequality $M|Aq-Wp|\le W$ puts the term $(Aq-Wp)x$ within $2W$ in absolute value. The checked precision gives $16q(x+1)<W$. These explain the inclusive endpoints for $Wj+qB$. The inverse step visits all possible $x$, including the first one in every block. In the C++ search $qh'-rg=W$ implies determinant $-1$ in $(x,z_0)$ coordinates. The corner bounds on $q(E-B)-gx$ take the sign of $g$ into account, and the floor divisions cover negative endpoints. The direct clipped sums agree with the insertion calculation. The two searches visit 247,931 and 175,540 lattice points before the last filters.

### A third search

[Independent Python code](independent.py) uses directed upper approximations $A,B$ to $W\alpha,2W\beta$ with $W=2^{4237}$. Substitute $x=2j+e$ and $z_0=4t+e$. With $Q=4W$, the integer $2Aj+B+(A-W)e-Qt$ lies in

$$
[0,K],\qquad K=80W/M+16(2M+1)<Q.
$$

The one-sided rounding ensures the zero lower endpoint. The code searches this modular interval without requiring the convergents or the chosen reduced basis of either original sieve.

For the general interval $0\le aj+b-Qt\le K$, normalize $a$ by subtracting multiples of $Q$ and reflecting the index if needed, so $0\le a\le Q/2$. The affine expression for the original index is updated at each step. For $l\le j\le h$, the possible $t$ lie between $\lceil(al+b-K)/Q\rceil$ and $\lfloor(ah+b)/Q\rfloor$. If $a>K$, exchange $(j,t)$ for $(t,-j)$, replacing slope and modulus by $-Q$ and $a$. For each retained quotient the only possible original index is $\lceil(Qt-b)/a\rceil$, which lies in the original interval since $K<a$. Thus the exchange preserves all solutions and halves the modulus or better. For $a\le K$ the code enumerates directly by quotient, or by index for short intervals and zero slope. It passes 15,232 small signed tests.

For a path with positions $0,\ldots,L$, $c$ leaves attached at $s$ and total order $n$, the old transmission is

$$
v(j)=j(j-L)+L(L+1)/2+c(1+|j-s|).
$$

The new leaves have value $v(s)+n-2$. The code sums the weighted old ranks on alternating sides of the center and adds $c\sum_j|v(j)-v(s)-n+2|$. It splits at the attachment and at the leaf-value crossing and uses ordinary sums of powers. This method uses neither $\Phi$ nor the path-loss polynomials. It reproduces all 260,609 small comparisons, with an extra check by literal all-pairs graph distances through order 90.

The [third search transcript](independent.txt) visits 41,122 modular candidates and gives the same 28,575 retained cases, 8,819 strict wins and no further equality. These counts include the overshoot in the last block. The independent check shares the mathematical strip condition with the two original calculations.

## Census and earlier rankings

The centroid recursion generates rooted types in nondecreasing size. Unordered multisets with repetition describe the rooted branches, and the cap below half the order enforces a unique centroid. At an even-order centroid edge the unordered pair of halves is disjoint from the first case. A path of length $n-2$ edges in a nonpath tree leaves exactly one vertex attached to an interior point, proving the diameter test for unit-arm tripods.

The census reproduces 1,346,019 trees at orders 5 through 20. At 14 the unique outside winner and one unit-arm tree tie. Literal distance sums on $(2,5,6)$ and $(1,2,10)$ both give 1,448. At orders 27 and 86 the same calculation on the prescribed $B_n,T_i$ gives 21,246 and 2,267,292. The rank corollary retains the fork correction and invokes the earlier outside theorem. The comparison in Theorems 1 and 2 is independent of that supplied rank theorem. [Tamura, Palacios and Petojević](https://arxiv.org/abs/2612.03860v1) give the connection between this comparison statistic and hitting-time asymmetry.

## Replay the new checks

Run from this review folder with assertions enabled. The search needs Python 3.10 or newer and the standard library. The expansion check also needs SymPy, tested with 1.14.0.

~~~sh
python3 -B expansions.py | diff -u expansions.txt -
python3 -B independent.py | diff -u independent.txt -
~~~
