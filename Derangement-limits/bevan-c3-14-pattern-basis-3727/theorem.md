# The fourteen-pattern basis of the double-chevron grid

Write the class \(C_3\) in Bevan's picture orientation, with top row \((-,-)\) and bottom row \((+,+)\). The complete classical basis is
`21435, 21453, 31425, 31452, 32145, 32415, 32451, 34215, 34251, 34521, 35214, 35241, 45213, 45231`.

All fourteen patterns have length five. The reversed list is already catalogued for the opposite signing in [OEIS A163824](https://oeis.org/A163824). The proof below supplies an explicit all-size bound and a complete verification; it does not claim priority for identifying the candidates or the known exact count.

## An obstruction on at most seven points

A position cut x gives a left prefix and a right suffix. For either one separately, an ascent starting at value u requires a threshold y≥u, and a descent starting at v requires y<v. A single column can be gridded if and only if it avoids 213 and 231. Indeed, a point with both a higher and lower follower immediately gives those incompatible requirements. Conversely, if every point is an extreme among its followers and the lower and upper bounds conflict, take an ascent starter u and a descent starter v with u≥v. If they coincide, the point is not extreme. If u precedes v, it has the later lower value v and a higher follower. If v precedes u, it has the later higher value u and a lower follower. Both contradict extremality.

Let a be the first cut with an individually feasible right suffix, and b the last with individually feasible left prefix. If a>b, take a column obstruction on at most three points from positions ≤b+1 and another from positions ≥b+1. Their union cannot avoid both obstructions at any cut, giving a witness of size at most six.

Otherwise let the whole permutation be nongriddable. At cut a both intervals are nonempty but disjoint, and a>0 because the empty left prefix imposes no bound. Choose a left pair P and right pair Q as follows.

- If the left interval is below the right one, take a left descent with high value h witnessing its upper bound y<h. Take a right ascent with low value at least h. If any point newly moved between a and b exceeded h, it would form 213 with P and would violate individual prefix feasibility at b. Therefore Q is wholly to the right of b.
- If the left interval is above the right one, take a left ascent with low value u witnessing its lower bound y≥u. Take a right descent with high value at most u. If a newly moved point between a and b were below u, it would form 231 with P, again impossible. Thus Q is wholly to the right of b.

The two pairs conflict whenever all of P is left and all of Q is right. After the first point of Q moves left, that point together with P makes a forbidden left triple (213 or 231 according to the case). Add one right-column obstruction of size at most three in the suffix beginning at position a, which exists by minimality of a. Whenever a cut is before the last point of P, all of this suffix obstruction is to its right. These three cases cover every cut of the restricted permutation on the two pairs and added obstruction. The full nongriddable witness has at most seven points.

## Complete finite step

The class is hereditary, since restricting a gridded permutation gives a gridding of its pattern. Thus every basis element must occur through size seven by the witness bound. The attached checker enumerates every permutation through that size, evaluates the exact two-column interval predicate, and tests every one-point deletion of each nongriddable word. It finds exactly fourteen minimal failures, all at size five. This finishes the proof.

## Prior art and scope

[Bevan's slide, PDF p. 27](https://sites.cs.st-andrews.ac.uk/pp25/program/slides/bevan.pdf#page=27) identifies the double-chevron row and marks its fourteen-pattern basis conjectural. [Albert–Brignall (2016)](https://arxiv.org/abs/1511.00473) established finite basing and the relative juxtaposition framework; the argument here gives an explicit short witness for this signing. The exact count itself is prior work: see [A163824](https://oeis.org/A163824) and its [public Lean development](https://raw.githubusercontent.com/lefttosolve2/open-math-agents/8340209/proofs/oeis-a163824.lean). Our orientation follows Bevan's pictured row; position reversal both switches the two sign-rows and reverses each pattern. The completeness proof is internally audited, not externally peer reviewed or formalized in Lean.
