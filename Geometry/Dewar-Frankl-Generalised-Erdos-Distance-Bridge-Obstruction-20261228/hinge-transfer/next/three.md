# Three bridges in series, with arbitrary intervening blocks

**Proposed extension for review.** We assume the same intermediate estimates as [path compression](pathcompression.md), [paths after compression](pathmarks.md), and [the two-terminal lemma](coredomains.md). They include substantial inputs from [Price v1](https://hexagonmath.org/pdf/2612.03581v1). The argument below details the changes to those reductions. It does not treat a branching tree of bridges.

## 1. A support bound with two different connectors

Let $C_1,C_2$ have respective sizes $w_1,w_2$. Each is either a chain of blocks as in [alternating walks](alternating.md), abbreviated AW, or a single vertex serving as both terminals. Construct $J$ by joining a new leaf to the first terminal of $C_1$, joining the second terminal of $C_1$ to the first of $C_2$, and joining the second terminal of $C_2$ to another new leaf. Write

$$
 d=w_1+w_2-2,\qquad F=\#\{\text{injective length records of }J\},\qquad H=F/n^d.
$$

For two singletons the path notes apply directly, so orient $J$ with $C_1$ nonsingleton below. Recall the selected directed families $E_i\subset X_i\times Y_i$ in AW §§2–4, the initial sizes $m_i$, the finite probability law $\nu$ and $M=\sum\nu_i m_i>0$, $\bar m_r=\sum\nu_i m_{ir}$. As there, nonempty choices have side sizes $\ge n/L^{D_1}$ for fixed $D_1$, the upper degree bounds (3) there, and $m_i/n\to\infty$ uniformly. All comparisons below are within a choice.

For each $i$ allow any of the segment kernels of [path marks, §1](pathmarks.md), including plain length equality. Use the same kernel under reversal by transport, and suppose the resulting comparison matrices on $P^2$ have norm $\le N$. Then

$$
 \boxed{\displaystyle H\gg\frac{M^6}{n^4N^2\sum_r\bar m_r^2}.} \tag{1}
$$

In using a color comparison matrix with $\le B$ colors at each length, take the single-group kernel. Its norm cost is at most $B$ times that of the color matrix. In using the two-level kernel for §25, the comparison across different groups has no such factor. The kernels have nonnegative entries, so taking subfamilies does not increase these norm bounds.

### Building the walk

Suppress the choice subscript. Alternate $E,E^t,E,\ldots$ with connectors $C_1,C_2,C_1,C_2,\ldots$. Thus the terminal pool for $C_1$ is $Y$ and that for $C_2$ is $X$. Use the drawings and the head omissions of AW §3 for nonsingletons. After those omissions iteratively remove vertices in either role whose current degree falls below $m/(16s)$ for that role's original side size $s$. Delete the incident edges. Since each vertex is removed once, the extra cost is at most $m/8$ edges. More than half of the original edges remain.

Start with a uniform remaining forward edge. Each extension chooses uniformly among next edges and connector drawings. Require that the three arms and two connectors in each successive copy of $J$ be injective. The copies start at arms $1,3,5,\ldots$, so only the last arm is shared between consecutive copies. For a nonsingleton the proof of AW §3 gives $\gg m n^{w_j-2}$ options at that step. Indeed at most $D\sqrt{2\epsilon}m$ next edges are lost to deficiencies, $O_J(n)$ to intersections with the already drawn part of that copy, and $O_J(n^{w_j-3})$ completions per eligible edge to a nonterminal hitting any of its other points. Each such step makes the next edge have probability $O(1/m)$ even given the past.

For a singleton one must continue at the current point. Only this prescribed coincidence is allowed, and the new endpoint must avoid all previously used points in that copy. There are at least $m/(16s)-O_J(1)\gg m/s$ options. This is $\gg m n^{w_j-2}$ since $w_j=1$. Moreover, a particular outgoing edge has at most $Dm/s$ possible preceding edges. Each has mass $O(1/m)$ from the preceding nonsingleton step, and the transition to this specified edge has conditional probability $O(s/m)$. Hence its marginal mass is $O(1/m)$ as well. This argument is uniform in the number of repetitions of the pattern.

The comparison matrix $K_j$ of each connector has row and column sums $O(n^{w_j-1})$ by AW (1), with the identity on the terminal pool for a singleton. All the bounds also give at least $c m^3 n^{d-2}$ injective copies for one period with its two end arms included.

### Entropy of the records

Take $2l+1$ arms. For a fixed choice, the entropy of the full input is at least

$$
 (2l+1)\log m+l(d-2)\log n-O(l).
$$

The number of pairs of inputs with identical records is bounded by

$$
 n^2 N^{2l+1}(C n^d)^l. \tag{2}
$$

To see this, first fix the lengths and all the connector records. For each arm tuple use as a coefficient the number of compatible connector drawings with those records. The tensor product of the segment kernels dominates the all-ones matrix in positive semidefinite order by the argument of path marks §1. Apply this to the vector of these coefficients, then sum over all records. Dropping the local injectivity constraints gives the product of the matrices
$A K_1 A^t K_2 A\cdots$ between all-ones vectors, where $A$ is the comparison matrix of the kernel. This proves (2). In particular the comparison with the all-ones matrix is made on tuples of segments before rearranging entries into matrices on paired points.

As in AW §4, sample $i$ with probability $\nu_i m_i/M$. The unconditional record entropy is at least twice the conditional input entropy averaged over choices, less the log of (2). Replace the sampled average of $\log m_i$ by its lower bound $\log M$. Every shared arm length has entropy at least $\log(M^2/\sum_r\bar m_r^2)-O(1)$. By the chain rule, the record entropy is at most

$$
 l\log F-(l-1)\log(M^2/\sum_r\bar m_r^2)+O(l).
$$

Combining and dividing by $l$ as $l\to\infty$ gives (1). The proof retains one full length entropy per copy despite the two distinct types of connector. The input entropy argument for nonempty choices uses a lower degree bound only for singleton steps.

## 2. Height compression

Now assume $H\le A n^3 L^{-3/2}$ for fixed $A$. This condition is inherited by positive-density restrictions with a changed constant, since $F$ is monotone. For a directed segment family of density $\alpha\ge L^{-1}$ use the rectangle selection AW (3) with $\omega=1$, the single-choice estimate (1), and the [ordinary norm bound](../hinges.pdf) on the reversal closure. Writing $q=n^{-3}\sum_r m_r^2$ for the original multiplicities, we have

$$
 H\gg\frac{n^3\alpha^{6.006}}{q(\sqrt L+L^{2/3}q^{1/3})^2}.
$$

Put $p=3.6036=(3/5)\cdot6.006$. For $q\le t$, $t\ge1$, this implies $\alpha\ll_A(L^{-0.1}t)^{1/p}$, trivially also when $\alpha<L^{-1}$. Indeed $\alpha^{6.006}\ll_A L^{-1/2}q+L^{-1/6}q^{5/3}$. For $\alpha\gg L^{-u}$, $u<0.0277$, this forces $q\gg_A L^{0.1}\alpha^p$. The bound on the area of classes of size $\le nK$, $K\ge1$, is $O_A((L^{-0.1}K)^{1/(p-1)})$ by substitution as in [the two-bridge transfer](transfer.md), §1. The first term gives $(L^{-1/2}K)^{1/5.006}$, which suffices when $K\le L^{0.1}$. Splitting the reference estimate at $K=L^{0.1/p}t^{1-1/p}$ gives the same $(L^{-0.1}t)^{1/p}$ bound as for area.

Apply [path compression](pathcompression.md) with these four replacements for (A)–(D). To specify the changes numerically,

* In the one-per-radius test and the deletions of low classes take $O_A(L^{-0.038})$ in place of $O_A(L^{-1/26})$. Delete the exceptional pins as there, obtaining the same $O_A(n L^{-0.02})$ cap on all remaining radii counts and hence on collinearity.
* A budget $n^3 L^v$ with $v=0,0.035,0.04,0.085,0.02$ respectively costs $O_A(L^{-b})$ with $b=0.0277,0.018,0.0165,0.0041,0.022$. Thus the original stated losses at Propositions 7.1 and 8.1 and at (10.3) in that note are preserved. Powers of $W$ on strict margins are harmless.
* Replace the lower comparison exponent at area $\gg L^{-u}$ by $0.1-3.6036u$. In particular $u=0.015$ gives $0.045946>0.04$, $u=0.0075$ gives $0.072973$, $u=0.02$ gives $0.027928>0.024$, and $u=0.012$ gives $0.0567568>0.02$. In the sparse-grid test use $L^{0.1}/W^{36.036}$ at area $\gg W^{-10}$. In §21.3 the final loss is $O_A(L^{-(0.1-3\tau)/p})=o(1)$.

All comparisons use the ambient set at small test sizes. These changes leave the cutoffs and the generation at $\exp(L^{0.05})$ in that note available.

## 3. Marks and exceptional comparisons

Follow [path marks](pathmarks.md), including its change in §21.5. In §25 the ordinary estimate above deletes $o(1)$ area in the large-discriminant case with $q\ll R^{0.09}$. In the small-discriminant case use the kernel there, with norm $\le nD$ in that notation. For the restricted marks, with original area $\alpha\ge L^{-1}$, (1) gives $\alpha^{6.006}\ll_A L^{-3/2}qD^2$. Thus the saving exponent for three arms in §2 of that note is divided by $1.001$. It remains greater than $0.18$, hence more than $0.16$. This supplies the same retention and lists.

For both uses of §22 put $\lambda=|Z\setminus\mathcal E|/(\omega_*n^2)$ as in path marks §3. If $\lambda\ge R^{-0.05}$, take the AW rectangle selection as in [the two-bridge transfer](transfer.md), §3. Then $m\gg\lambda^{1.001}\omega_* n^2$. Apply the drawing count at the end of the construction in §1 above to these selected edges.

To count equal-color pairs of drawings use the original normalized matrix $A$ of path marks (5) on $Z\setminus\mathcal E$, before selection. Insert the two normalized matrices $B_j=K_j/n^{w_j-1}$ to obtain the upper bound

$$
 n^2(n\omega_*)^3 n^d
 \langle{\bf1}, A B_1 A^t B_2 A{\bf1}\rangle,
$$

where the inner product uses uniform probability on $P^2$. Both $B_j$ and their transposes have bounded operator norm in every $L^r$, $1\le r\le\infty$, by the row and column bounds. Thus the argument after (5) there bounds the inner product by $O(R^{0.63})$. More explicitly, the main part costs $O(R^{3\cdot 0.21})$ by the three norm bounds. An error at either end has arbitrarily small inverse-power second norm after applying it to $\mathbf 1$, with at most polynomial costs elsewhere. For the middle error the two test vectors still have polynomial third norms after applying $B_1^t,B_2$. The same truncation and first moment of the error apply.

Squaring the drawing lower bound and dividing by the collision bound and at most $R^{0.12}$ color lifts gives

$$
 H\gg \lambda^{6.006}\omega_*^3 n^3 R^{-0.75}
 \ge n^3L^{-3/2}R^{0.45-0.05\cdot6.006}.
$$

This contradicts the hypothesis at large $R$. The resulting $R^{-0.05}$ loss suffices for both applications, since the required stronger retention uses $R^{-0.04}$.

## 4. The last box estimates

In §27 select from the entire passing family after exclusions using (26.6) in AW (3), so $m\gg\omega n^2$. Count the $\gg m^3n^{d-2}$ injective drawings as above. Bound colored collisions by $O(n^2(n\omega T^{116})^3 n^d)$ using the [weighted norm](../boxnorm.md) three times and the two connector norms. Since the label count per length is bounded, this gives

$$
 H\gg n^3\omega^3 T^{-348}\gg n^3 L^{-3/2} T^{-198}.
$$

In particular $\omega\ll_A T^{116}/\sqrt L$ and (27.2) follows. The configuration is not collinear because of the pin selection of §2.

### Line deletion in (28.3)

Only a line cap $O_A(n L^{-0.02})$ is available here. To justify the cutoff at $L^{0.17}$, first consider lines with at most $\sqrt n$ points. By Szemerédi–Trotter the number of ordered segments on these lines above the cutoff is $O(n^2 L^{-0.17})$ by dyadic summation. Their loss follows as in §28.1 from the pointwise weight cutoff. The relative loss is $O(L^{-0.17+1/2-0.495\log 2+0.00002})=o(1)$.

For lines with $h>\sqrt n$ points, use the weight **averaged over choices**. The weight before line deletion of a segment is bounded by its probability of passing. By (26.6) at $T'=T^{10}$, the total weight on any such line is $O(\omega_* n^2(h/n)^{1.9})$. The sum of $h$ over these lines is $O(n)$. Indeed their number is $O(\sqrt n)$ by the rich-line estimate, and point-line incidences are then $O(n)$. The maximum $h/n$ is $O_A(L^{-0.02})$. Thus the total cost of the latter lines is $O_A(\omega_* n^2L^{-0.018})=o(\rho\omega_* n^2)$, since $\rho\ge S^{-0.02}\ge L^{-0.00002}$. This preserves (28.3) and the same line cutoff for §28.7.

### Comparison lower bound and conclusion

Use §4.1 of path marks for the improved exponent $3/13$. Apply the mixture and rectangle selection in [the two-bridge transfer](transfer.md), §4, with the same $T'=T^{10}$. For each nonempty choice the comparison kernel with a single group has $N\ll n\omega_*T^{1160}$ since its extra factor is bounded. We have $M\gg\omega_* n^2\rho^{1.001}$ and $\sum_r\bar m_r^2\le Q_w$. Formula (1) now yields

$$
 Q_w\gg_A \rho^{6.006} n^3 L\omega_*^3(\omega_*\sqrt L)T^{-2320}.
$$

This still suffices since $0.02\cdot6.006+2320/G=0.1201432<1.8/13$. Thus §29 and §§30.1–30.2 have the original threshold.

For the discarded family of §30.3 write $z=m/(\omega n^2)$ in the notation of path marks §5. If $z\ge T^{-100}$ make the rectangle selection at the original $T$ as in §5 of the two-bridge transfer. In (1) use $M\gg\omega n^2 z^{1.001}$, $N\ll n\omega T^{116}$ and $\sum_r\bar m_r^2\le mnT^{-500}$. This gives $z^{5.006}\ll_A T^{-418}$. Either case suffices for the same deletion and displacement count. All uses of AW here have side sizes at least an inverse power of $L$ times $n$ and sizes $\gg n^2/L^{O(1)}$ before starting the walk.

Conclude as in §5 of path marks, using §3 above in the second construction. In the uniform iteration constant replace the exponent $3$ by $d+3$ because $F$ is the monotone count. This gives a bounded-parameter box on a positive fraction of the input, hence bounded additive doubling there. Applying the §27 lower bound above to that set gives $F\gg_A n^{d+3}/L^{3/2}$. Taking $A=1$ rules out a sequence of smaller order under the stated inputs.

