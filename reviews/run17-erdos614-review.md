# Independent review of heavy-branch occupancy and transitive triangles

**PASS · 13 December 2026 · Internal adversarial review**

I found no blocking error in the [manuscript](../Erdos-614-fifteen-vertices/occupancy/proof.tex), [certificate](../Erdos-614-fifteen-vertices/occupancy/check.py) or [summary](../Erdos-614-fifteen-vertices/occupancy/README.md). The failure coefficient increases to 14 in a lower bound that still tends to zero. The occupancy gap is an average over actual heavy branches in the rare-failure regime. The examples against a pointwise gap have failure fraction tending to one.

I checked the uses of the [adjacent-mark estimate](../Erdos-614-fifteen-vertices/adjacent/proof.tex) and [prefix incidence construction](../Erdos-614-fifteen-vertices/clipped-scores/proof.tex). I take the inherited split-graph estimates, original-label restrictions, trim uniqueness and twelve-cycle estimates as inputs. This review does not reprove the full earlier series or constitute formal verification, external peer review or a priority determination.

## Reproduction

I ran the submitted Python program with assertions enabled and compared the complete output byte for byte with [verification.txt](../Erdos-614-fifteen-vertices/occupancy/verification.txt). It matched. This includes 1,000 rational weighted tests, twenty cyclic equality examples and all four graph scans. They recover occupancies $2,6,7,10$ and respectively $0,0,70,100$ distinct transitive-triangle keys.

I independently enumerated all 59,808 partial orientations of orders two through five using a skew-symmetric matrix with entries in $\{-1,0,1\}$. For each unordered triple I tested for three nonzero entries and both signs in cyclic order. In every case the resulting count $Z$ satisfied both inequalities

$$
12Z\ge 3\sum_j d_j^2-4me,\qquad Z\ge e^2/m-me/3.
$$

I rebuilt the 786-point mesh and its 257 sample values per point using rational coordinates, a separate piecewise slope function, and integer square roots rounded down at denominator $9900\cdot10^9$. I evaluated the two terms of each symmetric score directly, formed the lower envelope of the three touching lines, and summed the endpoint-pair averages. The minimum margins against the two target lines were

$$
\frac{17289344543600204721}{15859712000000000000000}\quad(a=77/50),
\qquad
\frac{354271668189763836173}{77856768000000000000000}\quad(a=447/100).
$$

Both exceed $1/1000$. The per-cell interpolation allowance is $1/10000$. Square-root rounding only lowers the positive products and the intercepts used in the comparison.

## Triangle reconstruction and weighted transfer

For $i\to j,i\to k,j\to k$, the six labels $(c,b,a,p_i,p_j,y_j)$ determine the last four edges of the paired head $A_{jk}$. Trim uniqueness gives $x$, which fixes the first four edges of $A_{ik}$ and thus its extension. The two paired heads differ because $p_i\ne p_j$ by internal disjointness. Both start at $(x,a,b,c)$ and share $P_k$ in the incidence graph of that prefix and its reverse. A second candidate for $P_k$ would make a quadrilateral. Its endpoint therefore fixes the chart, and the first steps recover the remaining branches. The incidence used here agrees with the direction in the earlier construction. Exchanging the two heads twice restores the original arrow.

For fixed $c,b,a$, the sum over $y_j$ uses the **reversed** weight bound. The remaining two sums are each $O_C(d/u)$. With $u=t^{4/5}$ the triple mass is $O_C(NL^2d^3/u^3)=O_C(Bt^{3/5})$. Reversal of the family is needed for the occupancy weights.

Summing common-neighbor lower bounds over edges counts each triangle three times. A cyclic triangle uses three directed two-edge paths, so subtracting at most $\sum i_jo_j/3$ gives the first inequality above. Independent retention and Jensen's inequality give the weighted version. The charts of size below $u$ cost at most $uS=O(B/t^{1/5})$, and dividing the transitive mass by $u$ gives the same order. Thus the weighted incoming sum is at most $2B/3+O_C(B/t^{1/5})$. The outgoing sum agrees by reversal. Moving to $m'$ costs at most $H_0+2F$, giving the claimed $4B/3$ term.

## Continuous scores and failure fraction

At a fixed total score the positive clipped products are concave. The upward penalty bends are covered by the touching lines on the half interval. At a tie the derivative from the left of the lower envelope is at least that of the touching line, and from the right at most that of the line. Nonnegative line slope and symmetry permit reflection. At fixed $p=x/a$, the inserts $1/\lambda+1/\mu$ include changes of branch in each touching point and every penalty bend of its value. The slope changes at $1.32,1.76,3.12$ are in the hundredth mesh. The product of affine slope and displacement has second derivative at most 6 there. The fixed-argument positive scores are concave in the other coordinate, and the uncut ray contributions have second derivative below 1. Subtracting $4a^2$ therefore suffices. The integrated lower comparison follows by concavity and convexity of the target maximum. In the outer ranges I checked the factors $4/15$ and $1/3$ in the two integrals and the signs of the endpoint margins.

For $\eta\le15/t$, the first-arc estimate forces $S+F=O(B/t)$ and $E=B+O(B/t)$. The selected charts lose $O(uS+\sqrt{F\sum m^2})=O(B/t^{1/5})$ in squared size. The opposite-side Cauchy–Schwarz bound uses the sum of squared weights at most $t^2$. An omitted right branch costs its incoming degree times $\lambda/t$. At exceptional starts the equality of incoming and outgoing totals holds after summing the charts at that start, giving the stated $O(B/t^2)$ error. The transition to induced scores increases only the penalty part, at total cost $O(B/t^{6/5})$.

For $m'/t$ bounded above and away from zero, the completion errors sum to $O(S/t+F/t+\sqrt{SF/t})$, including one bounded Riemann error per relevant chart. The large-chart missing-degree error is $O(\sqrt{BF}/t)$. In a tournament reversing an arrow from larger or equal indegree toward smaller or equal indegree spreads the two scores. This proves the transitive minimizer by strict concavity and then perturbation. The small- and large-chart endpoint inequalities have slack. Together these give the dual inequality uniformly over the weights in $[0,1]$.

The weighted selection now has total $2-w$ mass at least $(7/16)(4-4/3)B/t-O(B/t^{6/5})$. The upper cap at one costs $O(B/\sqrt d)$ on removal by trim uniqueness and the degree variance. The spacing parameter is restricted to $\min(u,d^{1/5})$, as required by the earlier estimate. Multiplication by $12/B$ gives $14/t-O(t^{-6/5})$. Since $t\sim d^{1/3}$ and $1/t=d^{-1/3}+O(d^{-2/3})$, this yields $14d^{-1/3}-O(d^{-2/5})$. The complementary case $\eta>15/t$ is immediate for large $d$.

## Average gap and limits

For the unclipped moment, the prefix argument with all right vertices costs $\sqrt{L/t^3}\,S$ plus the omitted units. When $f\le(m')^2/1000$ and $m'>Kt$, fewer than half the vertices in total can have either induced score below $m'/16$. This supplies the $O(K^{-1/2})$ tail after summing. In the bounded-range estimate one can use $\sqrt{Y'}$ directly on the left, or $\min(\sqrt K,\sqrt Y)$, since $Y'\le K$ even if the original chart is large. This justifies the multiplier $\sqrt K$ on omitted vertices and exceptional starts. Integrating $x\sqrt{a-x}$ and applying the tournament comparison yields $\sum_{a\le K}m'a^{3/2}\le(15/4)H_0+o_K(B/t)$.

The truncation misses at most $\epsilon S$ selected branches, hence costs at most $Kt\epsilon S$ in weighted mass. Hölder's inequality uses $(1-W_*)^3\le1-W_*$. For every intermediate family, comparison with $\min(1,k/d)$ first uses nonnegativity and then removes the cap with the same variance error. The limit order is $d\to\infty$, then $\epsilon\downarrow0$, then $K\to\infty$. The constant is $(2/3)^3/(15/4)^2=128/6075$. The normalized size is bounded along each sequence with $\eta=O(d^{-1/3})$, so there is a positive average gap in that regime.

## Genuine graph example

The original connections from $b_i$ to $c_j$ for $i\ne j$ have minimum length five through either pole. A cycle of length at most ten using two added paths therefore needs the same endpoints. Every crossing arc through a primary pole fixes its two primary indices, and the unique secondary chart on them includes the primary cycle. This accounts for the common complement edge. Any half-cycle recurring on two cycles is a chart path by the same classification. Sharing the double star preserves bipartiteness. Each excursion between distinct star vertices has length at least seven by girth and star diameter three, so mixed cycles have length at least fourteen. No arc is shared between copies.

In the fifteen-vertex obstruction the forest outside a shortest cycle has attachments producing a shorter cycle for length at least twelve. For length ten, one five-vertex path is forced. Its attachments would supply a six-edge complement to a four-edge arc, disagreeing at both ends with the existing complement. This contradicts the proved property.

The small component has $O(D^2)$ vertices for $s=\lfloor D^{1/3}\rfloor$. Appending [Benson's girth-twelve graph](https://doi.org/10.4153/CJM-1966-109-8) with $D=q+1$ gives $d=D-O(D^{-2})$ while $(n/2)^{1/5}=D-4/5+O(D^{-1})$. No split is needed, and both scores exceed $t^{4/5}$ eventually. The chosen interior has $D-1$ matched extensions. The large component has no ten-cycles, giving $\eta\to1$ by the first-arc estimate. This refutes a uniform pointwise gap in the stated finite regime and leaves the rare-failure regime of Theorem 2 intact.

No correction is requested. The package explicitly preserves the previous negative $n^{14/15}$ term and the linear limsup interval $[2/5,11/20]$.
