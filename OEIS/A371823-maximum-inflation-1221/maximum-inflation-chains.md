# A sharp chain law for repeated maximum inflation

[OEIS A371822](https://oeis.org/A371822) constructs a greedy permutation by inserting a largest element, with optional cyclic shifts; [A371823](https://oeis.org/A371823) tracks the pattern-length profile. The theorem below handles the two neighboring slots beside a maximum and every subsequent same-direction inflation, for an arbitrary parent and fixed linearization. This is a structural result for candidate scores, not a row-34 exclusion or a claim that the greedy process follows the restricted move.

Let \(P\) be a permutation of size \(n\ge2\). For \(t\ge1\), let \(P_t\) replace its largest entry by the consecutive increasing block \(n,n+1,\ldots,n+t-1\), leaving the rest unchanged. Let \(f(t)\) count its distinct **nonempty** standardized subpatterns. Then:
1. The increments \(f(t+1)-f(t)\) are nondecreasing in \(t\).
2. From \(t=n-1\) onward \(f(t)\) is exactly affine. For every \(n\ge3\), no smaller universal starting index works.
3. The eventual slope, every earlier increment, and all individual pattern-length counts are determined explicitly by two languages of the uninflated parent. The precise stabilization index is given below.

Reversing positions gives the same theorem for a decreasing maximum block. Inverting the point diagram gives analogous results for a monotone extremal-position block; these symmetries preserve distinct pattern scores.

## Splitting the pattern universe into chains

On nonempty pattern types define \(I(w)\) by adding a new largest entry just after the largest entry of \(w\). This map is one-to-one, with image precisely the patterns whose two largest values form an adjacent **increasing** pair. Removing one of those two entries and standardizing gives its unique predecessor. Consequently every pattern has a unique representation \(I^h(r)\) for some \(h\ge0\) and a root \(r\) outside the image of \(I\).

Let \(U\) be the language of nonempty subpatterns realizable after deleting the maximum of \(P\). Let \(A\) consist of the patterns having **at least one** realization in \(P\) that contains that specific maximum. These languages are not required to be disjoint. Both intersect each chain \(\{I^h(r):h\ge0\}\) in a finite initial segment. For \(U\) delete an entry from the top pair. For \(A\) take an anchored realization and delete the point realizing the **second** largest value, retaining the maximum anchor; the standardized result is the predecessor. Let \(u_r,a_r\) be the numbers of patterns in these two initial segments, taking zero for empty segments.

In \(P_t\), patterns using no block entry are exactly \(U\). If an embedding uses \(s\ge1\) block entries, those selected entries are its \(s\) largest values, contiguous and increasing in the selected subsequence. Collapsing them to one yields a member \(w\) of \(A\); the pattern is \(I^{s-1}(w)\). Conversely, every anchored occurrence of \(w\) can be lifted using any \(s\) block entries for \(1\le s\le t\). Thus the full nonempty language is
\[
  U\ \cup\ \bigcup_{j=0}^{t-1} I^j(A).
\]
Its chain at \(r\) has height (number of vertices)
\[
 H_r(t)=
 \begin{cases}
 u_r,&a_r=0,\\
 \max(u_r,a_r+t-1),&a_r>0.
 \end{cases}
\]
Only finitely many roots contribute. In particular
\[
 f(t)=\sum_rH_r(t),\quad
 f(t+1)-f(t)=\#\{r:a_r>0,\ t\ge1+u_r-a_r\}.
\]
The eventual slope is exactly the number of roots represented in \(A\). For any length \(k\), the exact number of patterns of that length is \(\sum_r {\bf1}_{|r|\le k<|r|+H_r(t)}\). This formula counts pattern types, not embeddings. It answers questions along the whole inflation ray without enumerating the enlarged hosts.

The first index from which all forward increments are constant is
\[
 T=\max\bigl(1,\max_{r:a_r>0}(1+u_r-a_r)\bigr).
\]
Since \(U\) comes from \(n-1\) positions and roots are nonempty, \(u_r\le n-|r|\le n-1\). For \(a_r\ge1\) this gives \(T\le n-1\). Consider \(P=(n,1,2,\ldots,n-1)\). In the identity chain rooted at the singleton, \(U\) has height \(n-1\), while an increasing anchored pattern can contain nothing after its initial maximum. Thus \(a_r=1\), \(u_r=n-1\), and \(T=n-1\).

## Context and test

[Homberger and Vatter's polynomial-class framework](https://arxiv.org/abs/1308.4946) treats monotone inflations of peg permutations more generally. Here the claim concerns the exact finite range, curvature, length profile, and sharp cutoff in the downset of a **single changing host**. No literature-priority claim is made. Run `python3 verify-max-inflation.py` for direct independent enumerations over all parents of sizes two through five and both orientations. The examples are diagnostics, not the proof.
