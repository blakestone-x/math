# The endpoint for the shortest coefficient interval

27 December 2026 · Addendum to [A logarithmic side length suffices](short-sides.md), abbreviated SS

In SS (1) one can take
$$
               \min_\nu N_\nu\ \ge\
                   c_*\frac{\log(2n)}{\sqrt{\log\log(3n)}}
$$
for **any** fixed $c_*>0$. The implicit constants can depend on $c_*$. This includes the almost-all-pins and hereditary conclusions for each fixed exceptional fraction and each fixed positive density. We explain how to remove the large-constant restriction at the end of SS. The rest of SS and [the progression proof](progression-fibres.md) are unchanged.

After the reductions $H\to\infty$ and $\log n\le C_* H\sqrt{\log H}$ with $C_*$ fixed. This already suffices in SS §2, which loses $O(M\log n/(H\log H))=o(M)$ there. As before work in the case $\log H=o(\log n)$. Leave a larger interval untested, namely
$$
                      X_*<p\le H^a ,
$$
where $a>1$ is a sufficiently large **fixed** number. Its upper endpoint is below $X_{h_0+1}$ for large $n$. The sieve estimates and the lower survival bound still apply. Any constant for dropping only the bands through $h_0$ is independent of $a$, since those tests are unchanged.

In SS §4, for unavailable minima over $p>H^a$ with $l=h_0$, the number of possible primes is $O(\log n/(a\log H))$ by the same norm argument. Their relative cost is now
$$
            O_\theta\left(\frac{\log n}{aH\sqrt{\log H}}\right)
                                     \ll_{\theta,C_*}1/a .
$$
Choose $a$ to make this smaller than a prescribed small fraction of the retained mass. All cases $l>h_0$ in that calculation still have relative loss $o(1)$. SS §5 applies on the original interval $(X_*,H]$, since the modified upper bands have the same estimates. It remains to handle $(H,H^a]$, using only the ambient field $K$.

## Orders in the extra interval

For an ideal over $H<p\le H^a$ use the notation of SS and put
$$
 t_w=\min_{\nu:\,N_\nu\ge U_{h_0+1}} w(g_\nu)
                   -\min_\nu w(g_\nu)\ge0 .
$$
Because all $g_\nu$ are integral of polynomial height, one fixed nonzero long generator gives
$$
                      \sum_w t_w\log Nw=O(\log n).
$$
At $t_w>0$ a positive hit depends only on the short differences and the level shift. As in SS §4 its relative cost after dropping the lower bands and freezing the short coordinates is $O_\theta(\sqrt{\log H}/H)$. Consequently the mean number of hits with $t_w>0$, measured relative to $\Omega_\beta M^2$, is $O_{\theta,C_*}(1)$. For $t_w>B_1$ the corresponding bound is $O_{\theta,C_*}(1/B_1)$. Discard every hit with $t_w>B_1$ and retain arms with boundedly many hits at $1\le t_w\le B_1$ by Markov. Here $B_1$ and the count threshold are sufficiently large fixed integers.

For $0\le t_w\le B_1$ discard hits of normalized order $\lambda\ge t_w+e+1$. With short entries fixed, varying a minimizing long coordinate restricts it to one residue modulo $p^2$ or gives no solution. Indeed subtracting two solutions forces the integer difference to have valuation at least $e+1$. The test is determined modulo $p^{B_1+d+1}$ in the long entries, and
$$
             p^{B_1+d+1}\le H^{a(B_1+d+1)}=U_{h_0+1}^{o(1)}.
$$
The auxiliary estimate of the multiband sieve in band $h_0+1$ therefore applies with density at most $p^{-2}$. These deletions have total relative cost $O_d(\sum_{p>H}p^{-2})=o(1)$. When $t_w=0$ the same estimate with the first-order test gives relative cost $O(1/p)$ for a positive order. Thus after the cap the mean positive log weight on these latter ideals is $O_d(\sum_{p\le H^a}\log p/p)=O_{a,d}(\log H)$. Use Markov once more.

## Descent

Throughout the extra interval each positive order now costs at most $(B_1+d)d\,a\log H$ in log norm. Those with $t_w>0$ occur a bounded number of times per retained arm, and the others already have a total log weight bound. Thus SS (3) holds on the enlarged interval, with cap $B_1+d$ on each positive order. All costs can be fitted into a fixed small fraction of the passing mass by first choosing the sieve exponents as in SS, then $a,B_1$ and the Markov thresholds. The possibly enlarged constant multiplying $\log H$ is harmless since $\log H=o(\log U_{h_0+1})$.

Descend to $H^a$ in SS §6. The ratio height there is still $H^{O(1)}$. Its final deletion still costs $O(M^2/H^3)=o(\Omega_\beta M^2)$. In counting allocations use the enlarged cap and the lower endpoint $X_*$ as before. The number of refinements is bounded and the remaining descent is unchanged. This proves the extension.

The argument still requires a polynomial number of distinct horizontal labels. The endpoint here refers to the range controlled by this proof. There is no assertion that thinner boxes violate the conjecture.

