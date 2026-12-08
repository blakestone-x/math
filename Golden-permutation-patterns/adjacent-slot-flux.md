# When moving the inserted maximum increases the total pattern count

For a permutation \(w\), let \(P_k(w)\) be its set of standardized length-\(k\) subsequences, with the empty pattern allowed at length 0. Write \(S(w)=\sum_{k\ge1}|P_k(w)|\). Fix a rotation \(p\) of the current greedy parent of length \(m\); let \(q_g\) be the child obtained by inserting \(N=m+1\) after exactly \(g\) letters. The slots \(0,\ldots,m\) will be read cyclically. Nothing in the following exact counting identity requires the parent to be prolific or greedy.

**Adjacent-slot identity.** Suppose \(0\le g<m\) and \(x=p_{g+1}\). For the edge \(g\to g+1\), let
\[
 C_k=P_k(p)\cup P_k(q_g\setminus x),
\]
where erasing a letter retains relative order. For each \(\sigma\in P_{k-1}(p)\), form the subset \(I_\sigma\subseteq\{0,\ldots,k-2\}\) of zero-based positions at which the letter \(x\) occurs among embeddings of \(\sigma\) that use \(x\). Write \(\sigma^{+r}\) for the pattern with its new maximum in gap \(r\), and \(a_\sigma(r)=\mathbf 1_{\sigma^{+r}\notin C_k}\). Then
\[
 |P_k(q_{g+1})|-|P_k(q_g)|
   =\sum_{\sigma\in P_{k-1}(p)}\ 
      \sum_{[l,h]\text{ a maximal run in }I_\sigma}
        \bigl(a_\sigma(h+1)-a_\sigma(l)\bigr).
\]
For \(k=1\) the inner sum is empty.

**Proof.** Patterns produced without at least one of \(N,x\) are exactly the common background \(C_k\): deleting \(N\) recovers \(p\), and deleting \(x\) yields the same word before or after the move. For subsets retaining both letters, erase \(N\). The old pattern \(\sigma\) and slot of its new maximum uniquely reconstruct the child pattern, regardless of how many embeddings it has. The attainable slots are \(I_\sigma\) on the left and \(I_\sigma+1\) on the right. Count each such slot once after removing the background. Interior terms cancel in every consecutive run. This gives the formula.

**Top-letter specialization.** If the crossed letter is the \((d+1)\)-st largest old label, it must occupy the position of one of the largest \(d+1\) values of every old pattern in which it is retained. Hence \(|I_\sigma|\le d+1\), independent of length. When \(x=m\) the common background is just \(P_k(p)\) (deleting the old maximum replaces it by a larger maximum in precisely the same slot), and every nonempty \(I_\sigma\) is a singleton. In this case moving \(N\) from before to after \(m\) gains exactly one for each old pattern obtainable with \(m\) for which the before extension already occurs in \(p\) but the after extension does not; it loses one in the mirror case. Both/neither cancel. This is a test of the orientation of the top pair entirely on the parent row.

The wrap edge \(m\to0\) has the simpler exact difference
\[
 |P_k(q_0)|-|P_k(q_m)|=\sum_{\sigma\in P_{k-1}(p)}
 \left[\mathbf1_{\sigma^{+0}\notin P_k(p)}
       -\mathbf1_{\sigma^{+(k-1)}\notin P_k(p)}\right],
\]
since an occurrence retaining \(N\) places it first or last. Both formulas also hold for weighted sums over lengths after multiplying by the chosen fixed weights. They allow local comparison without counting the entire scores of the two children.

**A strictly sufficient local test for [A371823](https://lefttosolve.com/p/oeis-a371823).** For each fixed parent rotation let \(s_g=S(q_g)\); the edge differences above compute \(s_{g+1}-s_g\) at every slot, including the wrap. Call a child bad when its minimum Manhattan distance in the linear permutation plot is at most 3. By the [Bevan–Homberger–Tenner breadth theorem](https://arxiv.org/abs/1608.06931), these are exactly the children for which some two deletions coincide as standardized patterns. If
\[
   \max(s_{g-1},s_{g+1})-s_g>0
\]
at every bad slot of every parent rotation, no maximum of the score can be bad, even in case of ties. Thus it suffices to establish this local condition for the actual greedy parents from some row onward and verify the finite prefix directly. It is a sufficient condition, not a claimed equivalence.

There is a real lower boundary to this approach. At row 10 the actual greedy parent admits the bad child \((2,7,4,9,1,6,3,8,10,5)\) of score 415, while its neighboring slots have scores 409 and 404. Nor can one simply replace the greedy hypothesis by parental circular breadth at least 4: start with the non-greedy circle \((1,8,5,2,9,6,3,10,7,4)\) of circular breadth 4 and rotate to start with 9. Insertion at slot 2 yields score 718 at breadth 3, greater than the neighbors' scores 707 and 629.

Nor can an ascent in total score be required to dominate at every length. In the actual row-11 search take \((7,4,11,9,1,6,3,8,5,10,2)\), which has breadth 3 and score 799. Its left slot neighbor scores 842 but its length-five count falls from 98 to 95; its right neighbor scores only 793. These numbers are also obtained by literal enumeration of the 2,047 nonempty subsets in each word. A local proof must account for tradeoffs among pattern lengths.

The [literal checker](verify_slot_flux.js) tests the per-length identities on all 5,912 directed slot edges of all parent permutations through length 6. This is a formal mathematical reduction plus finite checks, not a proof for arbitrary greedy rows.
