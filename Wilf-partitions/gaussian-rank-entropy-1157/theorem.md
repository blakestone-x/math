# Two lower-order terms for Wilf partitions, even with a single cycle

All logarithms are natural. Define

* \(W(n)\): partitions of \(n\) with pairwise distinct positive multiplicities
  ([A098859](https://oeis.org/A098859), Wilf partitions);
* \(P(n)\): those in which the set of positive multiplicities is the set of
  part sizes ([A114640](https://oeis.org/A114640));
* \(C(n)\): those in which the map from part size to multiplicity forms one
  cycle ([A403230](https://oeis.org/A403230)).

Append a subscript \(k\) to require exactly \(k\) distinct part sizes.
Write
\[
 K=(6n)^{1/3},\qquad h=\log K,\qquad
 F(K)=K\left(h-\tfrac12\log h+\tfrac12\log\pi-1\right).
\]

**Theorem.** For each \(A\in\{W,P,C\}\),
\[
 \boxed{\log A(n)=F(K)+o(K).} \tag{1}
\]
More sharply, if \(k\) is any integer sequence with
\(c_n=(K-k)h/K\to c\in(0,\infty)\), then
\[
 \boxed{\log A_k(n)=F(K)-K I(c)+o(K),\qquad
 I(c)=c-\tfrac12-\tfrac12\log(2c).} \tag{2}
\]
In particular, under the uniform measure in each of the three classes,
\((K-k)\log K/K\) converges in probability to \(1/2\), with exponentially
small tails in \(K\) outside every fixed neighborhood.

These are pointwise claims at **each exact integer** \(n\), not cumulative
counts. They do not give a multiplicative equivalent for \(A(n)\) itself.

### Antecedents and scope

[Fill, Janson and Ward, Theorem 3.1 and §5](https://arxiv.org/pdf/1203.2670)
established the leading order for \(\log W(n)\) and singled out lower-order
terms as unknown in 2012. [Wagner](https://arxiv.org/abs/1307.6391) credits
an independent leading result to Kane and Rhoades. Jovovic's entries
A114640 and A403230 already state the corresponding leading formulas.
Here the refinements are the log-log and linear terms, the support-size
profile, and their persistence all the way down to one cycle. No claim of
priority is needed. The construction below develops the reversed-block
idea of Fill, Janson and Ward, replacing uniform blocks by Gaussian edge
counts and using a directed tour to enforce a single cycle.

## 1. Gaussian upper bound for the full Wilf class

Order the distinct part sizes and positive multiplicities separately:
\(a_i=i+d_i\), \(b_i=i+e_i\), \(1\le i\le k\), with nonnegative
nondecreasing \(d_i,e_i\). A rank permutation \(\sigma\) specifies the
multiplicity \(b_{\sigma(i)}\) of part \(a_i\). Put
\[
 B_k=\frac{k(k+1)(k+2)}6,\qquad
 G(d)=\sum_{i=1}^k(k+1-i)d_i.
\]
Then
\[
 \sum_i a_i b_{\sigma(i)}
 \ \ge\ B_k+\tfrac12\sum_i(i+\sigma(i)-k-1)^2+G(d)+G(e). \tag{3}
\]
The rank-product term satisfies the displayed square identity exactly,
by expansion and \(B_k=\sum i(k+1-i)\). Apply rearrangement separately
to \(\sum d_i\sigma(i)\) and \(\sum i e_{\sigma(i)}\), and drop the
nonnegative mixed term. Thus \(k\le K\). With \(d_0=0\) the increments
\(d_i-d_{i-1}\) have weights \(r(r+1)/2\) in \(G\), \(r=k+1-i\).
Consequently, for \(t>0\),
\[
 \log\sum_d e^{-tG(d)}
 \le \sum_{s\ge1}\frac1s\sum_{r\ge1}e^{-tsr^2/2}
 =O(t^{-1/2}),
\]
by the Gaussian integral comparison. The same holds for \(e\).
Weight (3) exponentially to obtain
\[
 W_k(n)\le \exp\{t(n-B_k)+O(t^{-1/2})\}\,\operatorname{per} U,
 \quad U_{ij}=e^{-t(i+j-k-1)^2/2}. \tag{4}
\]

Here is the weighted random-order entropy estimate needed for the permanent,
following the idea of [Radhakrishnan's proof of Brégman's theorem](https://doi.org/10.1006/jcta.1996.2727).
For a positive matrix with entries at most 1 and row sums at most \(S\), give
a permutation probability proportional to its product of entries. Then
\(\log\operatorname{per} U\) is the entropy of this law plus its expected
log weight. Reveal rows in increasing order of independent uniform priorities,
independent of the permutation. By the entropy chain rule, the conditional
contribution of a row is bounded by the log sum of its still-available
weights: for conditional probabilities \(p_j\), use
\(\sum p_j\log(U_{ij}/p_j)\le\log\sum U_{ij}\).
Conditional on the full permutation and the row's priority \(u\), its own
column is available and all other columns are individually available
with probability \(1-u\). Jensen's inequality therefore gives
\[
 \log\operatorname{per} U
 \le k\int_0^1\log(1+(1-u)S)\,du
 =k\left(\log S-1+O(\log S/S)\right) \quad (S\to\infty).
\]

Take any fixed \(a>0\), \(t=2ah/K^2\).
We can take \(S=1+\sqrt{2\pi/t}\), again by integral comparison.
Uniformly for \(1\le k\le K\), (4) gives
\[
 \log W_k(n)\le f_a(k)+o(K),\quad
 f_a(k)=k\left(h-\tfrac12\log h+\tfrac12\log(\pi/a)-1\right)
        +\frac{ah}{3K^2}(K^3-k^3). \tag{5}
\]
Zero counts may be read as having log \(-\infty\). For \(a=1\), writing
\(u=1-k/K\), we have
\[
 [f_1(k)-F(K)]/K
 =u(\tfrac12\log h-\tfrac12\log\pi+1)-hu^2(1-u/3)
 \le O((\log h)^2/h)=o(1).
\]
This gives the total upper bound, since there are at most \(K\) choices of
\(k\). When \(c_n\to c\), (5) yields
\[
 (f_a(k)-F(K))/K=(a-1)c-\tfrac12\log a+o(1).
\]
Choosing \(a=1/(2c)\) gives the upper bound in (2).

## 2. A Gaussian table of transitions

For the lower bound in (2) it is enough to produce single cycles.
Fix \(0<b<c\), and set
\[
 J=\lfloor\log h\rfloor,\qquad
 q=\lceil J\sqrt{h/b}\rceil,\qquad
 L=\lfloor(k-6)/q\rfloor,\qquad s=qL,\qquad d=k-2-s.
\]
For sufficiently large \(n\), \(4\le d\le q+3\), \(s\sim K\),
\(LJ\sim K\sqrt{b/h}\), and \(q\) is polylogarithmic in \(K\).
The core consists of the \(s\) consecutive labels \(d+1,\ldots,k-2\)
in \(q\) consecutive bins of size \(L\). We prescribe the number of
arrows from each bin to each other bin, concentrated near the reversed
bin. Let
\[
 w_z=\frac{\exp(-z^2/(2J^2))}{\sum_{|v|\le J^2}\exp(-v^2/(2J^2))}
 \quad (|z|\le J^2),\qquad w_z=0\quad (|z|>J^2).
\]
For \(1\le i,j\le q\), take \(M_{ij}=\lfloor Lw_{j-i}\rfloor\)
when \(j\ne i\), and put all remaining mass of row \(i\) at \(M_{ii}\)
to make the row sum \(L\). This table is symmetric, hence has column
sums \(L\) as well. The actual transition counts are
\(N_{ij}=M_{i,q+1-j}\). This directed multigraph on the bins is strongly
connected. Indeed it allows a step from \(i\) to its reversal and then
to either existing neighbor of \(i\), since both the central and
first off-diagonal entries of \(M\) are positive for large \(n\).

Let \(H\) be Shannon entropy in nats. The following estimates are the
only features needed from the table:
\[
 \frac1q\sum_i H(N_{i,*}/L)=\log J+\tfrac12\log(2\pi e)+o(1),
 \qquad
 \sum_j\frac{N_{ij}}L(i+j-q-1)^2\le (1+o(1))J^2. \tag{6}
\]
Indeed Riemann sums with Gaussian tails give normalizer
\((1+o(1))J\sqrt{2\pi}\) and second moment \((1+o(1))J^2\).
The second-moment bound follows because mass removed by truncation or
rounding goes to the center. The entropy of \(w\) is the log normalizer
plus its second moment divided by \(2J^2\). In an interior row the total
absolute change by rounding is \(O(J^2/L)\); since
\(L\min_{|z|\le J^2} w_z\to\infty\), the derivative of \(-u\log u\)
along the affected positive probabilities is \(O(1+\log L)\).
This costs \(o(1)\) per row. At most \(2J^2\) boundary rows occur and
their possible entropy loss or gain in the average is
\(O(J^2\log(2J^2+1)/q)=o(1)\). This proves (6).

## 3. Enforcing one cycle while retaining the entropy

Temporarily distinguish parallel arrows of the table. Choose a rooted
in-arborescence directed toward bin 1, possible by strong connectivity
(for example, follow decreasing shortest-path distances to 1). At every
nonroot bin put the chosen tree arrow last in a list of its outgoing
arrows, permuting all others freely; at the root use any order.
Starting at 1, always take the next unused outgoing arrow in that bin's
list. This is a complete Euler tour. Indeed the walk can stop only at
the root by balance. The unused arrows then form a balanced table; if a
nonroot bin has any unused outgoing arrow its tree arrow is unused, so
the tree path forces an unused outgoing arrow at the root, impossible.

There are at least \(L!((L-1)!)^{q-1}\) such distinguished tours, since
the tour recovers the lists. Forgetting the names of parallel arrows
costs a factor at most \(\prod_{ij}N_{ij}!\). Assign core labels to the
successive visits (departures) of their own bin in \((L!)^q\) ways.
Each resulting directed cycle has at most \(L\) starting points in
bin 1. Thus the number of distinct directed cycles on the core is at least
\[
 \frac{(L!(L-1)!)^q}{\prod_{ij}N_{ij}!}.
\]
No identification with the reversed orientation is made. By Stirling,
with total error \(O(q^2\log(L+1))=o(K)\), the logarithm of this lower
bound is
\[
 s\left(\log L-1+\frac1q\sum_i H(N_{i,*}/L)\right)+o(K)
 =s\left(\log(LJ)+\tfrac12\log(2\pi e)-1\right)+o(K). \tag{7}
\]
Using \(s=k-O(q)\), \(k=K-(c+o(1))K/h\) and the estimate for \(LJ\),
this is
\[
 F(K)+K\left(\tfrac12\log(2b)+\tfrac12-c\right)+o(K). \tag{8}
\]

## 4. Exact weight, not just weight at most n

Give a directed cycle the weight \(\sum u v\) over its arrows
\(u\to v\); it records the partition with part \(u\) occurring \(v\)
times. For a core edge from bin \(i\) to bin \(j\), the offset from
reversal about the core endpoints obeys
\[
 |u+v-(2d+s+1)|\le L|i+j-q-1|+L.
\]
By (6) and the triangle inequality in mean square, the root-mean-square
offset over core arrows is at most \((1+o(1))LJ\). Inserting the chain
\(1,2,\ldots,d\) into the edge leaving the least core label gives a
cycle on \(1,\ldots,k-2\). The new reversal sum is \(k-1= d+s+1\);
the change of center by \(d=O(q)=o(LJ)\) is negligible. The \(d+1\)
new edges contribute \(O(qK^2)=o(K^3/h)\) to the squared offsets.
The exact rank-square identity in (3) therefore bounds this cycle's
weight \(U\) by
\[
 U\le B_{k-2}+\tfrac12(1+o(1))s(LJ)^2+o(K^3/h)
 \le n-\left(c-b+o(1)\right)\frac{K^3}{2h}.
\]
All estimates hold for every tour and every assignment. In particular
\(n-U>10k+60\) eventually. Choose \(w\in\{k+1,k+2,k+3\}\) so that
\(v=(n-U+14-7w)/3\) is integral. Then \(v>w>k\). Replace the edges
\(1\to2\) and \(3\to4\) by \(1\to v\to2\) and \(3\to w\to4\).
These replacements change the weight by \(3v+7w-14=n-U\), leave one
cycle, and give exactly \(k\) labels. The operation is injective:
deleting the two labels greater than \(k\) and the chain recovers the
core cycle. This is why the lower bound works at every prescribed
integer weight without any residue or subsequence restriction.

By (8), sending \(b\uparrow c\) after taking the lower limit proves
(2) for \(C\) and hence, by \(C_k\le P_k\le W_k\), for all three
classes. Taking an integer \(k\) nearest \(K-K/(2h)\) proves (1).

## 5. Concentration

For \(0<\epsilon<1/2\), take \(c_-=1/2-\epsilon\) and \(c_+=1/2+\epsilon\).
For \(c_n\le c_-\) use (5) with \(a=1/(2c_-)>1\).
On \(k\ge K(1-c_-/h)\) the function \(f_a\) is decreasing for large
\(K\), since its derivative is \(h-ah(k/K)^2+O(\log h)\).
For \(c_n\ge c_+\) take \(a=1/(2c_+)<1\); now the function is increasing
on \([0,K]\). In either case the extremal boundary value in the relevant
bound is at most \(F(K)-KI(c_\pm)+o(K)\). Both rates are strictly
positive. Summing over at most \(K\) support sizes and dividing by
(1) proves the claimed exponential tails; larger neighborhoods follow
by inclusion.

## Independent finite checks

Run `python3 check.py` (standard library only). It compares the three
published OEIS prefixes, checks the ordered-cycle count independently
by anchoring the minimum and retaining both orientations, and tests
(3), the directed-tour counting bound and the exact two-label filler.
The finite checks are not used to infer the asymptotic estimates.
