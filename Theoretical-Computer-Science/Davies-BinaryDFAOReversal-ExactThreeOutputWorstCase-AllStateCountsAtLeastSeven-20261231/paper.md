# Exact binary reversal complexity with three output values

Blake Stone — 31 December 2026

## Abstract

For every n ≥ 7, the exact worst-case state complexity of reversal of an n-state deterministic finite automaton with output over a binary alphabet and with three output values is

\[
 3^n-3(2^{\ell_*}+2^{m_*}-2)+m_*,
 \qquad \ell_*+m_*=n,
\]
where (\ell_*,m_*) is the closest-to-balanced coprime pair of positive integers with \ell_*<m_*. In particular, the lower bound of Davies (arXiv:1705.07150v2, Corollary 3) is optimal for three outputs, for every state count in the range of the source's Open Problem 2. The proof uses the orbit of a single kernel pair in the transition monoid to count missing output colorings, and separates all possible permutation cycle structures. This does not assert optimality for four or more output values.

## 1. Statement and antecedents

A DFAO is a deterministic finite automaton with an output label attached to each state. Let Q have n states, let \Delta have three labels, and let \tau:Q\to\Delta be its surjective output map. Given two input transformations a,b:Q\to Q, write M for the monoid they generate, including the identity. Davies's Proposition 4 relates reversal state complexity to the orbit \tau M=\{\tau\circ m:m\in M\}. For an accessible input automaton the equality is exact. Without assuming accessibility, the same expression is an upper bound: take colorings reachable from \tau by the transition g\mapsto g\circ a or g\mapsto g\circ b, with output g(q_0). This computes reversal, and for an accessible original automaton any distinct reachable colorings are distinguishable by a word reaching a state on which they differ.

The source's Theorem 3 and Corollary 3 give, for n≥7 and three outputs, the achievable lower bound
\[
  \max_{\ell+m=n,\ 1<\ell<m,\ \gcd(\ell,m)=1}
       \left[3^n-F(3,\ell,m)+m\right],
\]
where F(k,\ell,m) counts all k-colorings of the complete bipartite graph K_{\ell,m} that separate every edge. For three labels the two nonempty sides must use disjoint nonempty sets of colors. One side is necessarily monochromatic. Counting the color (three choices), the arbitrary assignments of the other two colors to the opposite side, and subtracting the six double-counted cases where both sides are monochromatic, gives
\[
 F(3,\ell,m)=3(2^\ell+2^m-2). \tag{1}
\]
The source explicitly asks in its Section 5, Open Problem 2 (PDF page 17), whether the Corollary 3 bound is optimal for n≥7. We establish that it is when k=3.

For completeness, choose
\[
 (\ell_*,m_*)=
 \begin{cases}
 ((n-1)/2,(n+1)/2), & n\text{ odd},\\
 (n/2-1,n/2+1), & n\equiv0\pmod4,\\
 (n/2-2,n/2+2), & n\equiv2\pmod4.
 \end{cases} \tag{2}
\]
These pairs have both entries larger than one, and are coprime: adjacent integers in the odd case; odd entries of difference two in the second case; odd entries of difference four in the third. For even n≡2 mod 4, the closer unequal pair n/2±1 consists of two even integers and is not coprime. Thus (2) is the closest unequal coprime pair for every n≥7. With \ell+m=n and \ell≤m, increasing m by one and decreasing \ell by one strictly increases
\[
 3(2^\ell+2^m-2)-m,
\]
by 3(2^m-2^{\ell-1})-1>0. Hence (2) optimizes the displayed source lower bound. Define the target deficit
\[
 D_n=3(2^{\ell_*}+2^{m_*}-2)-m_* .
\]
An estimate valid in every case, from (2), is
\[
 D_n\le(51/4)2^{n/2}-6. \tag{3}
\]
Indeed the maximal coefficient of 2^{n/2} in the sum 3(2^{\ell_*}+2^{m_*}) is 3(1/4+4)=51/4 in the last even case; the other coefficients are smaller.

**Theorem.** For all n≥7, every pair of transformations a,b and every output map \tau with three labels satisfy |\tau M|≤3^n-D_n.

Combining this with the source's achieved lower bound proves the exact unrestricted binary three-output worst-case formula.

## 2. Kernel orbit bound

A singular transformation is a transformation that is not a permutation, equivalently one that merges two distinct points. If both generators are permutations, all output colorings are surjective. There are 3\cdot 2^n-3 nonsurjective colorings, by inclusion-exclusion, so the missing count exceeds D_n by (3) for n≥7.

If both generators are singular, select one merged unordered pair of distinct states for each. The simple graph consisting of these at most two edges is a forest. Its proper three-colorings are all unavailable from nonempty words, since the first-applied generator has merged one of the edges and no later transformation can split it. At most one proper coloring, namely \tau itself, is available from the empty word. A forest with at most two edges on n vertices has at least 4\cdot3^{n-2} proper three-colorings. The resulting deficit 4\cdot3^{n-2}-1 exceeds D_n: this is direct at n=7 from (3), and the exponential comparison only improves as n increases.

Otherwise denote the permutation generator by \alpha and the singular generator by \beta. Choose a merged pair p\ne q with \beta(p)=\beta(q), and put
\[
 E(H)=\{\{\alpha^i p,\alpha^i q\}:i\in\mathbb Z\}.
\]
All proper colorings of the graph H are excluded from any word containing \beta. Indeed, in the order that the maps act on a state, the first \beta occurs after some j≥0 copies of \alpha; it merges the pair \{\alpha^{-j}p,\alpha^{-j}q\}, an edge of H. That equality persists after every subsequent map and after labeling. The remaining words are powers of \alpha, whose output colorings constitute one orbit. Consequently, writing C for the number of proper colorings and B for an upper bound for the number of proper colorings in this orbit, the deficit satisfies
\[
 3^n-|\tau M|\ge C-B. \tag{4}
\]

We repeatedly use the bound 3^{r/3} for the order of any permutation on r remaining states. To see it, the order divides the product of the cycle lengths, and every positive integer s satisfies s≤3^{s/3} (check s=1,2,3 and use s+1≤(4/3)s<3^{1/3}s for s≥3). Multiplying proves the bound, including r=0 where the order is one.

## 3. Merged pair in different permutation cycles

Let \ell≤m be the lengths of the two cycles, N=\ell+m, r=n-N, and g=\gcd(\ell,m). Coordinate these cycles by \mathbb Z/\ell and \mathbb Z/m, respectively, with p and q at zero. The edge orbit joins precisely the pairs whose indices agree modulo g, by the Chinese remainder theorem; each of the g classes therefore induces one complete bipartite graph with side sizes \ell/g and m/g. All other r states are isolated. By (1),
\[
 C=3^{r+g}(2^{\ell/g}+2^{m/g}-2)^g. \tag{5}
\]
A general upper bound for B is
\[
 B\le \ell m\,3^{r/3}. \tag{6}
\]
This bounds the order of \alpha itself, by multiplying cycle lengths and the bound for remaining states. When g=1, the graph on the two cycles is complete bipartite. If the orbit of \tau contains a proper coloring, then \tau itself is proper since \alpha preserves the graph. The two sides use disjoint sets of labels and one side is monochromatic. A translation through the length of the other side preserves the coloring on both cycles. The period of its restrictions to those two cycles is thus at most m. The proper output orbit then obeys the sharper bound
\[
 B\le m\,3^{r/3}\qquad(g=1). \tag{7}
\]
If \tau is not proper the orbit contributes no proper coloring and both bounds still hold.

### 3.1. Coprime pair containing every state

If g=1 and r=0, (4),(5),(7) give deficit at least
\(3(2^\ell+2^m-2)-m\).
By the monotonicity proved after (2), this is at least D_n, even allowing \ell=1 (the closest coprime pair is still (2)). This handles the configurations in which the source's optimum occurs.

### 3.2. Noncoprime pair

For integers x,y≥1, the arithmetic-geometric mean bound yields
\[
 2^x+2^y-2\ge 2\cdot2^{(x+y)/2}-2
                  \ge 2^{(x+y)/2}.
\]
In particular (5) gives
\[
 C\ge 3^g (3/\sqrt2)^r 2^{n/2}. \tag{8}
\]
If g≥2 and r≥1, the coefficient is at least 27/\sqrt2>19. If g≥3 and r=0 the coefficient is at least 27. In the remaining case g=2 and r=0, n is even and at least eight, so x+y=n/2≥4, and the first inequality above is at least \((3/2)2^{(x+y)/2}\). Squaring in (5) gives coefficient 9(3/2)^2>19. Thus in every case with g≥2,
\[
 C>19\cdot2^{n/2}.
\]

For any integer N≥2,
\[
 \frac{N^2}{4\,2^{N/2}}\le 2. \tag{9}
\]
One verifies N=2,\ldots,6 directly; thereafter the ratio of consecutive terms is \((1+1/N)^2/\sqrt2<1\) for N≥6, proving the assertion. Combining (5),(6),(8), and \ell m≤N^2/4, now yields
\[
 \frac BC\le 2\cdot 3^{-g-2r/3}\le \frac29 .
\]
Therefore \(C-B\ge(7/9)C>(133/9)2^{n/2}> (51/4)2^{n/2}\), which exceeds D_n.

### 3.3. Coprime pair and at least two remaining states

Suppose g=1, r≥2. If r≥3, (8) gives C≥\(3(3/\sqrt2)^3 2^{n/2}>21\cdot 2^{n/2}\). If r=2, n≥7 implies N≥5, so
\[
 2^\ell+2^m-2\ge (2-2^{1-N/2})2^{N/2}
               >(8/5)2^{N/2}.
\]
Here \(2-2^{1-N/2}\ge2-1/\sqrt8>8/5\). In (5) this gives \(C>(8/5)\cdot3\cdot (9/2)2^{n/2}>21\cdot2^{n/2}\). For both cases, (6),(8),(9) give
\[
 B/C\le 2\cdot 3^{-1-2r/3}
       \le (2/3)3^{-4/3}<1/6.
\]
Thus \(C-B>(5/6)21\cdot2^{n/2}>(51/4)2^{n/2}\), as required.

### 3.4. Coprime pair and one remaining state

Suppose g=1, r=1. The single remaining state is fixed by \alpha, so (7) can be taken as B≤m≤n−2. For n=2t even, N=2t−1; the sum \(2^\ell+2^m\) is minimized among positive integers at \ell=t−1,m=t, whether or not those particular values occur. Hence (5) gives
\[
 C\ge9(2^{t-1}+2^t-2)=(27/2)2^t-18.
\]
For n≥10, t≥5, and using (3),
\[
 C-B-D_n\ge (3/4)2^t-2t-10>0.
\]
At t=5 the last expression is 4 and the increment thereafter is \((3/4)2^t-2>0\). The remaining even n=8 has D_8=109 and \(C-B\ge 9(8+16-2)-6=192\).

For n=2t+1 odd (t≥3), minimizing the sum over \ell+m=2t gives \(C\ge18\cdot2^t-18\). Here (2) gives \(D_n=9\cdot2^t-6-(t+1)\). Thus \(C-B-D_n\ge9\cdot2^t-12-(2t-1)+(t+1)=9\cdot2^t-t-10>0\). This completes all distinct-cycle cases.

## 4. Merged pair in the same permutation cycle

Let that cycle have length m≥2, and write the offset of the pair as d modulo m, 1≤d<m. Set h=\gcd(m,d), L=m/h≥2, and r=n-m. The edge orbit is the graph with edges \{x,x+d\} on this cycle. It consists of h cyclic components of length L; for L=2 each component is one edge. All r other states are isolated. The proper-color count for a cycle on three labels is 2^L+(-1)^L2 (including L=2, where it is 6), for example by taking the trace of the Lth power of the adjacency matrix of the three-label complete loopless graph, whose eigenvalues are 2,−1,−1. Thus
\[
 C=(2^L+(-1)^L2)^h3^r,\qquad B\le m3^{r/3}. \tag{10}
\]

For integer L≥2,
\[
 2^L+(-1)^L2\ge 6^{L/3}.
\]
For L=2 this is direct, and L=3 is equality. For integers L≥3, the sequence 2^L−2 grows by a factor exceeding 2>6^{1/3} at each step. This proves the inequality. In particular C≥6^{m/3}3^r.

For n≥7, B/C≤1/4. To verify this, if m≥3 then \(m/6^{m/3}\le1/2\) (equality at m=3 and decreasing thereafter). If r≥1, the additional factor \(3^{-2r/3}\le3^{-2/3}<1/2\) gives the claim. For m=2 use the actual factor 6 in (10), so the bound is even stronger with r≥5. If r=0 then m=n≥7, and \(m/6^{m/3}\le7/6^{7/3}<1/4\). All cases follow.

Consequently,
\[
 C-B\ge(3/4)6^{m/3}3^r\ge(3/4)6^{n/3}.
\]
For n≥12 this exceeds (51/4)2^{n/2}: the ratio at n=12 is \((3/4)6^4/2^6=15.1875>51/4\), and the ratio increases since \(6^{1/3}>\sqrt2\). It remains to verify the same-cycle bound only for n=7,\ldots,11. Here is an integer certificate, replacing the upper bound for B in (10) by the larger integer \(m3^{\lceil r/3\rceil}\). The minimum of the resulting C−B over every 2≤m≤n and every divisor L≥2 of m is shown:

| n | D_n | minimum certified deficit |
|---:|---:|---:|
| 7 | 62 | 90 |
| 8 | 109 | 250 |
| 9 | 133 | 207 |
| 10 | 395 | 621 |
| 11 | 276 | 1917 |

These values are reproduced by this complete integer calculation (Python 3):

~~~python
from math import gcd
for n in range(7, 12):
    ell = (n-1)//2
    while gcd(ell,n-ell) != 1:
        ell -= 1
    big = n-ell
    D = 3*(2**ell + 2**big - 2)-big
    deficits = []
    for m in range(2,n+1):
        r = n-m
        for L in range(2,m+1):
            if m % L:
                continue
            h=m//L
            C=(2**L + (-1)**L*2)**h * 3**r
            B=m*3**((r+2)//3)
            deficits.append(C-B)
    print(n,D,min(deficits))
    assert min(deficits) > D
~~~

The bound holds for every same-cycle configuration. Together with Sections 2 and 3 this proves the theorem.

## 5. Consequence and scope

The exact maximum is
\[
 \boxed{R_3(n)=3^n-3(2^{\ell_*}+2^{m_*}-2)+m_*,\quad n\ge7.}
\]
Davies's existing Corollary 3 supplies an accessible binary witness for the coprime pair in (2), via its Holzer–König two-generated monoid U_{\ell_*,m_*}. No new generation theorem or witness construction is assumed. This is the exact unrestricted binary worst-case, not a bound confined to a particular monoid. It is the three-output case of the source's Open Problem 2. The four-or-more-output optimality question and the other independent questions about largest two-generated transformation monoids are not asserted here.

## References

* Sylvie Davies, *State Complexity of Reversals of Deterministic Finite Automata with Output*, arXiv:1705.07150v2, https://arxiv.org/abs/1705.07150; CIAA 2018, LNCS 10977, 133–145. Proposition 4; Theorem 3 and Corollary 3 (arXiv PDF pages 9–12); Section 5 Open Problem 2 (PDF page 17). The lower witness formula and its attainment are entirely antecedent results.
* Markus Holzer and Barbara König, *On deterministic finite automata and syntactic monoid size*, Theoretical Computer Science 327 (2004), 319–347. DOI https://doi.org/10.1016/j.tcs.2004.04.010, especially its U_{\ell,m} construction as credited by Davies.
* Companion: Blake Stone, *Two letters cannot realize every output coloring: Davies's DFAO reversal conjecture and exact cyclic-monoid counts* (31 December 2026), for the general kernel-pair obstruction and exact V_n^d orbit formula. The present proof is self-contained apart from Davies's already established lower-bound attainment.
