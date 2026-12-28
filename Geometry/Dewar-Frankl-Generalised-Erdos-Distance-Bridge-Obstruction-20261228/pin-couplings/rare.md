# One wide transition per path and the cost of covering it

28 December 2026 · Independent example for [Paths, §1](paths.md)

Every path spends its entire excess at one level, different for different paths. We determine the asymptotic cost of covering this example by the earlier [support condition](support.md) at the same modulus. The counting proof is independent of the proposed distance bounds.

## 1. Construction

Set $e=10^{-5}$, $a=e/2$ and fix $0<\rho<9/1600$, for instance $\rho=10^{-3}$. Here $\rho$ denotes the exponent $\kappa$ in [Paths](paths.md). Take all primes $p_i\equiv1\bmod4$ in $[R,2R)$, indexed by $1\le i\le t$. By the prime number theorem in this fixed progression, $t\sim R/(2\log R)$. Choose distinct split primes $l_i$ in $[2R,4R)$ and a split prime $q$ in $[4R,8R)$. Set
$$
       W=\lfloor R^{e+\rho}\rfloor,\qquad Q=q\prod_i l_i p_i,\qquad m=Q^2 .
$$
Use these Gaussian residues $S$ modulo $Q$, in decreasing prime order. Use the two split projections as coordinates.

* At $q$ choose an index $j\in\{1,\ldots,t\}$ using any injective encoding.
* At each $l_i$ encode any $y_i\in\mathbb F_{p_i}^2$ by its standard representatives, which fit since $l_i>p_i$.
* At $p_i$ prescribe $y_i+(r_i,r_i^2)$ in $\mathbb F_{p_i}^2$. Set $r_i=0$ unless $i=j$. At $i=j$ allow $0\le r_i<W$.

Chinese remaindering gives $|S|=tW\prod_i p_i^2$. Under its uniform law the index, vectors and single free $r_j$ are independent and uniform. The lower symbols together are uniform on their full product even given $j$, by translation of the independent vectors. The allowed fraction of the square is $|S|/Q^2=tW/(q^2\prod_i l_i^2)\to0$. Each class has exactly $Q^2$ sites, so the intersection fractions below also hold for the lifted sets.

Let $f_p$ denote the conditional probability of the actual next symbol. Use baselines $b_q=1/t$, $b_{l_i}=1/p_i^2$ and $b_{p_i}=p_i^{-a}$. For every path simultaneously at every $U\ge2$,
$$
  \sum_{\substack{p\mid Q\\p\le U}}
       \big(|\log(f_p/b_p)|-a\log p\big)_+\le \rho\log U .               \tag{1}
$$
Indeed all terms vanish except possibly at $p_j$, where the term is $(\log W-e\log p_j)_+\le\rho\log p_j$. In contrast the maximum conditional atom times maximum support at **every** $p_i$ is $W$, both jointly and on either individual projection since $2W<p_i$ for large $R$. The large support occurs on exactly $1/t$ of paths there. Thus the proposed estimate in [Paths](paths.md) applies to every fixed positive fraction of the allowed sites.

## 2. Sharp cover cost

Let $S'$ be any competing nonempty mask with the old bound $V_p W_p\le C p^e$ for fixed $C\ge1$. The two maxima are over all feasible histories of $S'$ as in [Support, §1](support.md). The proof even allows choosing at each lower prime to impose this bound instead on just one split projection, conditioning on the full preceding history. Write
$$
        c=|S\cap S'|/|S|,\qquad B=|S'|/|S|,\qquad D=C(2R)^e<W .
$$
For $c>0$ we have
$$
              B\ \ge\ c\left(\frac WD\right)^{
                 t(c-D/W)/(1-D/W)-1}.                                  \tag{2}
$$

Write $w_i=\min(W,W_{p_i})$ using the competing widths for the chosen joint or projected laws. Under $S$ conditional on $j=i$ and all encoded vectors, the sole free lower transition can hit at most $w_i$ admissible symbols of $S'$ out of $W$, by injectivity on either projection. This includes prefixes which have already failed. Thus $tc\le\sum_i w_i/W$.

Conversely under $S'$, after exposing $q$ and all $l_i$, either that prefix is invalid in $S$ or it fixes $j$ and the full vector list. Each lower level except $p_j$ has to hit a prescribed symbol. Its conditional probability is at most $\min(1,D/w_i)$ for every history. Dropping the one free level costs at most $W/D$, giving
$$
       c/B=\Pr_{S'}(S)\le (W/D)
                  \exp\left(-\sum_i(\log(w_i/D))_+\right).
$$
The summand dominates $(w_i-D)\log(W/D)/(W-D)$ by concavity of the logarithm on $[D,W]$ and nonnegativity below $D$. This proves (2).

**One mask.** For fixed $0<c_0\le1$ the least $\log B$ for a mask capturing at least $c_0|S|$ is
$$
                         (\rho c_0+o(1))t\log R .                       \tag{3}
$$
The lower bound follows from (2). To attain it, fix $h=\lceil c_0t\rceil$ indices and allow just these at $q$. Keep the vector choices unchanged. At the chosen index $j$ keep width $W$. At the other $h-1$ selected indices allow $0\le r_i<d=\lceil W/R^e\rceil$. Leave the remaining indices forced. All initial choices have the same continuation count. On the $h$ levels the maximum atom times width is at most $W/d\le R^e$ when $h>1$, and is one if $h=1$. The competing mask captures $h/t$ and has size ratio $(h/t)d^{h-1}$, proving (3).

**Several comparable masks.** Even when $B\le R^A$ for fixed $A>0$, (2) gives $c\le D/W+O_{A,C}(1/t)$ by taking logs when $c>D/W$. Thus covering a fixed positive fraction with such masks requires $\gg R^\rho$ of them. Conversely put $K=\lfloor R^e\rfloor$ and cover $[0,W)\cap\mathbb Z$ by $\lceil W/K\rceil$ intervals of $K$ integers, allowing overlap at the end. Use a mask per interval, restricting the free $r_j$ to that interval. To keep these masks genuinely comparable in size, enlarge the selector alphabet at $q$ to $\lceil tW/K\rceil$ symbols, assigning each extra symbol to any one index and the same rules. There is room since $q^2\gg R^2$ and $tW/K=o(R^2)$. All selector symbols have equal continuation counts. Each mask has size ratio $1+o(1)$ and satisfies $V_{p_i}W_{p_i}=K\le p_i^e$. Together they cover $S$. The order $R^\rho$ is therefore sharp.

The lower bound on the number of masks also permits competitors from [Marginals, §1](marginals.md). There $V_p W_p\le D_p$, the ratio of largest to smallest positive transition probability, since the smallest is at most $1/W_p$. Call an index large if $w_i>2D_{p_i}$. With $h$ large indices the conditional hit argument gives $c\le B\,2^{1-h}$. Thus for $c\ge R^{-\rho}$ and $B\le R^A$ we have $h=O_A(\log R)$. The first width bound and the reciprocal-sum condition of that note then give
$$
       c\le h/t+\frac{2\sum_i D_{p_i}}{tW}
          \ll \frac{\log R}{t}+\frac{(\log R)^2}{W}
          =o(R^{-\rho}),
$$
a contradiction for large $R$, with fixed law constants understood. For either older criterion divisors of $Q$ also give no escape, since lifting back to $Q$ merely inserts independent uniform levels.

## 3. Independent blocks

Suppose a product of arbitrary masks on disjoint blocks of the primes contains $A\subset S$ of size $c|S|$ for fixed $c>0$. For each index $i$ write $c_i=\Pr_S(A\mid j=i)$. At least $ct/2$ indices have $c_i\ge c/2$. If every block contains fewer than $ct/4$ lower primes, two different blocks outside the selector block contain lower primes with $c_i\ge c/2$. Call one such block $U$, group **all** other nonselector blocks into $V$, and write $T$ for the selector block. For $B=T,U,V$ put $H_B=\prod_{l_i\in B}p_i^2$.

Projection onto $q$ and the upper symbols in $T$ gives at least $ctH_T$ possibilities by uniformity. In $U$ fix one qualifying index $i$ with $p_i\in U$ and condition on $j=i$. The upper symbols of $U$ are uniform on $H_U$ choices. If $l_i\in U$, the lower symbol at $p_i$ adds $W$ equiprobable choices given these upper symbols. If $l_i\notin U$, it adds $p_i^2\ge W$ by the independent vector $y_i$. Thus the $U$ projection has at least $(c/2)W H_U$ elements. The same holds for $V$ with its own qualifying index. The product therefore has size at least $(c^3/4)W|S|$.

Consequently a comparable product covering a fixed fraction requires a block with at least $ct/4$ lower primes for large $R$. This excludes [sparse independent blocks](../growing-blocks.md) and every cap $O(R^\gamma)$ with fixed $\gamma<1$, also for bounded unions by pigeonholing. These comparisons fix the residue description and square. They do not exclude unrelated geometric arguments.

[Finite diagnostic](check_rare.py) · [Saved output](rare-results.txt). The small alphabet test uses illustrative widths so that the masks can be checked exactly. Separate integer tests exercise the actual exponents. No finite test certifies the asymptotic statements.
