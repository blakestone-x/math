# One split prime coupled to arbitrarily many inert prime powers

**Direct proposed extension for review · 27 December 2026.** We use [the arbitrary pairs argument](all-paired.md) (AP) and its inputs. We measure fiber sizes over the **entire** inert coordinate, including its higher digits. For each first input the rotation gives a permutation of the other inert coordinates, even when the singularity at a prime is only partial.

Use the Gaussian square, modulus, product of block conditions and fixed relative density of AP §1. In addition to the blocks allowed there, one may use **any number of blocks** each containing one split prime $p$ of exponent one and any number of odd inert primes $r$ of arbitrary exponents $k_r$. The set of permitted residues in each such block is arbitrary and nonempty. There is no bound on the number of inert coordinates or on any prime-size ratios. Then the proposed conclusion is still
$$
               \sum_{x\in P} D_x(P)\gg_{\epsilon,\delta}
                            n^2/\sqrt{\log(2n)} .
$$
Any leftover block containing only inert primes may be treated as one block without tests or changes. As in AP this proof is separate from the conditional box descent.

## 1. Adjusting for partial singularities

Use the tests of AP §2. Even in a large new block at most one prime is tested, so its row bound is $O(1/l)$ with $l$ the least prime there. This is the only use of the number of tested primes in the passing-pair estimate, including the error sums over distinct minima. Keep $d,b,H,s,\lambda$ of AP for this block. In particular $d=|S\triangle H|/s$ for a closest coset $H$ to the allowed set $S$. A changed block near its coset requires at least one of the three classes outside $H$. The large-denominator argument remains unchanged.

For a nonidentity rotation $u=\alpha/\beta$ in lowest Gaussian terms the denominator has only split prime factors. At each inert $r$ in a new block use
$$
                h_r=\min(k_r,\operatorname{ord}_{(r)}(1-u)),
                \qquad R=\prod_r r^{h_r}.
$$
The ideal $(r)$ is prime and $u$ is a unit there. Thus $R$ divides $\beta-\alpha$ in $\mathbb Z[i]$. In AP (2) use the product of these $R$ across the new blocks, the singular unchanged odd split primes of those blocks and the original factors from the other blocks. Its square still divides $N(\beta-\alpha)\le4q$, where $q=N(\beta)$. On a new block with order change $j\ge1$ at $p$ the adjustment is $(p^j/R^2)^\lambda$. If unchanged with a singularity at any prime the adjustment is at most $l^{-2\lambda}$ in a nonexceptional block. The unchanged estimates from AP therefore remain valid.

Let $G=\prod_r \mathbb Z[i]/(r^{k_r})$ be the full inert coordinate space in this block. For a changed block write $z=x+u(y-x)$ as usual. At fixed $x_G=a$ the map
$$
                      t=y_G\longmapsto z_G=\sigma_a(t)=(1-u)a+u t
$$
is a permutation of $G$, since $u$ is a unit everywhere on $G$. For fixed $y_G,z_G$ there are at most $R^2$ choices of $x_G$, since the kernel of $1-u$ on the factor at $r$ has cardinality $r^{2h_r}$. Both facts allow $0<h_r<k_r$.

## 2. A uniform discrepancy estimate

Let $S_t$ be the section of $S$ over $t\in G$, in the two split coordinates of $\mathbb F_p^2$. Put $f_t=|S_t|$ and let $s=|S|=\sum_t f_t$. Define
$$
                  D=\sum_{\substack{a,t\in G\\ f_t\ge\sqrt p\,f_a}}
                               \frac{f_a f_t}{s^2} .
$$
This probability is at most $1/2$. For an unchanged rotation with $u,1-u$ units throughout, raw success is at most
$$
                         1-2D+4p^{-1/4}.                                     \tag{1}
$$
Indeed on nonempty fibers, for given $a,t$, if $f_{\sigma_a(t)}<p^{-1/4}f_t$, varying $y_p$ at fixed $x_p$ gives success probability at most $p^{-1/4}$. Otherwise for each $t$ there are at most $p^{1/4}s/f_t$ possible $a$ by injectivity of $a\mapsto\sigma_a(t)$. Each has probability $\le f_t/(\sqrt p\,s)$ on the discrepancy event. Interchange inputs for the reverse event, as in AP (5).

For a change $j\ge1$ consider either orientation in split coordinates at $p$. Its raw probability is at most
$$
          p^{1-j}\min\{D/2+O(p^{-1/2}),\ R^2/p\}.                            \tag{2}
$$
For the second bound use the kernel estimate in §1 on the inert coordinates and the change from $x,y$ to $y,z$ at $p$ with Jacobian cost $p^{-j}$. Explicitly, for $w\in\mathbb F_p^2$ write $L_t(w), K_t(w)$ for the counts in $S_t$ sharing with $w$ respectively its expanding coordinate and its contracting coordinate. The raw probability on either prescribed orientation is
$$
             \frac{p^{-j}}{s^2}\sum_{a,t\in G}
                      \sum_{w\in S_a} L_t(w) K_{\sigma_a(t)}(w).             \tag{2a}
$$
As in AP (3), the matching first digit of the expanding coordinate is imposed in $L_t$, the further $j-1$ digits cost $p^{1-j}$, and then the output digit there is uniform. The contracted coordinate of the output is fixed by $w$. Extending the sum on $w$ to the whole plane gives $f_t f_{\sigma_a(t)}$, and the kernel bound yields $R^2 p^{-j}$ as claimed.

For the other bound put $T_a=\{t:f_t\ge\sqrt p\, f_a\}$. For pairs with $\sigma_a(t)\notin T_a$ the sum in (2a) before the prefactor is at most
$$
             \sum_{a,t} f_t\sqrt p\, f_a=\sqrt p\, s^2 .
$$
For $t\notin T_a$ use $\sum_{a,t}\sqrt p\, f_a f_{\sigma_a(t)}=\sqrt p\, s^2$ instead, by the permutation property. Thus we can require that **both** $t$ and $\sigma_a(t)$ lie in $T_a$.

Fix $w\in S_a$ and abbreviate $L_t=L_t(w),K_t=K_t(w),m_t=1_{w\in S_t}$. We have $L_t,K_t\le p$ and $L_t+K_t-m_t\le f_t$. In the remaining sum over $t$ subtract $m_t$ from $L_t$ and $m_{\sigma_a(t)}$ from $K_{\sigma_a(t)}$. The cost is at most $\sum_{t\in T_a}(L_t+K_t)\le2\sum_{t\in T_a} f_t$. On the new products use $AB\le p(A+B)/2$ for $0\le A,B\le p$. The sum of their first and second factors is at most $\sum_{t\in T_a}(L_t+K_t-2m_t)\le\sum_{t\in T_a} f_t$. Hence
$$
       \sum_{\substack{t\in T_a\\\sigma_a(t)\in T_a}}
                     L_t K_{\sigma_a(t)}
                      \le (p/2+2)\sum_{t\in T_a} f_t.
$$
Summing over $w,a$ and including the two discarded parts proves (2). The estimate is uniform in the permutations, so the two orientations need not use the same rotation or the same singularity precisions.

## 3. Summing the adjusted changes

For each $j$ and each orientation allow the worst compatible singularity precisions. Multiplying (2) by $(p^j/R^2)^\lambda$ and interpolating the two bounds with weights $1-\lambda,\lambda$ gives
$$
         p^{-(j-1)(1-\lambda)} (D/2+O(p^{-1/2}))^{1-\lambda}.
$$
Thus the total over both orientations and all $j\ge1$, including the test normalization $1+O(1/l)$ on nonexceptional blocks, is at most
$$
                  D+O(\lambda)+O(l^{-1/3}).                                \tag{3}
$$
This uses $2^\lambda z^{1-\lambda}\le z+O(\lambda)$ on $[0,2]$. Exceptional new blocks cost $O(1)$ by the same geometric estimate with no tests. For the part with $p\le R^2$, use just the first bound of (2) with $p^\lambda/R^{2\lambda}\le1$ at the first digit, removing $O(\lambda)$ in (3).

The coset estimate AP (7) for a changed block is also uniform with the adjustment $(p^j/R^2)^\lambda$. To check this, at most one outlier from $H$ costs $O(bp^{-j})$ before adjustment by the split-coordinate argument there. The coset is a product at $p$ and the inert coordinates, so enlarging the inside variables to $H$ gives the same first-digit probabilities. If $x$ and one endpoint are outliers, use
$$
                 O(d^2 p^{1-j}),\qquad O(d R^2 p^{-j}).
$$
The second uses the bound of $R^2$ on the number of $x_G$ with fixed $y,z$. For two outlying endpoints use $O(d p^{1-j})$ and $O(d^2 R^2 p^{-j})$ instead. Interpolation as above and summing the geometric series give a total
$$
                       O(d^{1+\lambda}+b p^{-1+\lambda}).                    \tag{4}
$$
For $p>R^2$ use only the second bound for two outlying endpoints after adjustment, improving the first term in (4) to $O(d^{3/2})$ on this part. All these estimates are uniform per $j$ before summing, so no count of the possible divisors $R$ is used.

## 4. Conclusion

For far blocks with $d\ge d_0$ combine (3) with the unchanged bounds $1-cd$ and (1) just as in AP §5. The singular unchanged alternative has cost $O(l^{-2\lambda})$. For $l^{-1/8}<d<d_0$ sum separately the bound $D+O(l^{-1/3})$ for $p\le R^2$ and the strengthened (4) for $p>R^2$. Against the unchanged bound this leaves the gap $\max(cd,2D)-D\ge cd/2$ up to errors $O(d^{3/2}+l^{-1/4})$. These errors can be absorbed by the same order of choices as AP, first small $d_0$, then small $\lambda$, then large $H_0$. For near blocks (4) is $O(d l^{-\lambda/8})$, exactly the bound needed in AP §5. There is no second split prime to change here. Thus the product, large-denominator and Cauchy–Schwarz arguments of AP prove the claim.

[Finite permutation checks](check_split_inert.py) · [Output](split-inert-results.txt)
