# The original upper middle band with all switches and occupied arms intact

**Theorem.** Let \(S\) be \(n=25\) or \(26\) distinct planar points whose three largest attained distances are \(D>1>d\). Put \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\), and suppose
\[
 p-2\sigma^2\le\delta<p,\qquad
   \min_{P\ne Q\in S} PQ\ \ge\ \sqrt{D^2-1/4}-\sqrt3/2 .
\]
The original diameter graph is a forest with at least four nontrivial components and has a genuine retained path of order at least eight. There are no original hidden leaves. All actual original switches and occupied arms are marked. There may be any number of original pins and missing original vacant crossed legs, and either actual cut status. Then at least two original distances each occur on at most \(n\) pairs. The restrictions on switches, arms, hidden leaves, component structure, and scale are essential to the scope proved here. This is not a complete theorem at orders 25 and 26 without those restrictions, or a solution of Erdős Problem 132.

The pin-free and fully marked case is [3289][marked]. The pin-free missing-vacant-leg case is [3302][vacant]. If there are both pins and missing vacant legs, the exact mixed result [3314][mixed] applies. We close the last case: \(i\ge1\) pins, with no missing vacant legs.

## Original population forces few pins

Assume failure and adopt the notation and original charges of [3291][pins]. Let \(R\ge8\) be the order of a genuine original long retained path, \(h\) the number of nontrivial diameter components, \(B\) the number of bare components, and \(t=h-B-1\) the number of other nonbare components. Let \(q,g,f\) be occupied jumps, cut components, and empty vacancies, with \(g\ge q\). Let \(e,j\) be original supported singles and ordinary doubles. For active ends \(A\) and cut ends \(C\), write \(a=|A|,\ c=|C|,\ F=S\setminus(A\cup C)=E\sqcup I,\ s=|F|\), with \(E\) the supported singles and doubles and \(I\) the pins. The original ledger gives
\[
 B-i-(g-q)-f\ge1,\qquad j=h-q-f .
\]
Thus \(B\ge i+1\), \(f\le B-1-i=h-t-2-i\), \(a\ge R+2(h-1)+t\), and \(c\ge2q\).

The exact upper column charge of 3291 counts \(k\) true three-vertex star pivots with at least two actual singles, so \(t\ge k\) and \(e\ge2k\). Its original exterior, occupied-strip and internal \(s\)-bound yield
\[
 \mu(d)-n\le 2i+k-\Lambda-(q-q_2),\qquad \Lambda\ge R-4,\quad q_2\le q .
\]
No adjusted site set is used. The populations also give
\[
 n=a+c+j+e+i\ \ge\ R+2h+2t+q+e+2i
       \ \ge\ R+4i+4+6k .
\]
Hence \(i\le3\). For \(i=1\), \(k\le1\) and the original bound already suffices. For \(i=2\), \(k\le1\) and at most one extra pair must be saved. For \(i=3\), \(k=0\) and at most two must be saved.

## Original \(F\) contacts

Use only the local placement and contact-graph arguments of [3313][long], [3314][mixed] and [3298][host], not their global statements with changed hypotheses. A genuine supported target of a pin cannot insert across a seam, cannot insert at a vacancy unless both real crossed legs there are missing, and cannot insert at an occupied jump when the actual first or last arms are filled. The local vacancy proof uses the actual unit-circle cap argument from a single marked leg, not a requirement that some other mark be absent. The occupied proof uses the original first or last cut, including a general monotone cut list. Thus in the fully marked configuration there are **no** \(d\)-pairs between \(I\) and \(E\).

The supported-only original forest follows the same local brackets, good arms, positive short arcs and noncrossing-bridge rejection at an empty vacancy as in [3298][host]/[3314][mixed]. In particular the only possible empty-vacancy bridge is one actual center bridge; no local argument requires any vacant leg to be missing. The empty strict interior of the original long path gives the required opening in the host. The support-only graph is bipartite and has no even cycles, since every realized \(d\)-pair there is a diameter pair. Its number of \(d\)-pairs is at most \(\max(0,|E|-1)\), without any forest assumption on the pins.

For \(i=2\) there is at most one pin–pin pair, so even when \(E\) is empty the count internal to \(F\) is at most \(\max(0,|E|-1)+1\le |F|-1\). This saves the required pair.

For \(i=3\), \(h\ge5\) and \(n\ge R+2h+6+q\) imply \(q\le2\). Since \(f\le h-5\), there are \(j=h-q-f\ge5-q\ge3\) genuine doubles, so \(|E|\ge3\). If the pins have at most two \(d\)-pairs, the internal count is at most \(|E|-1+2=|F|-2\). If the three pin pairs are all \(d\), those three sites form a nondegenerate equilateral triangle. Any \(d\)-pair in \(E\) would be disjoint from its vertices, yet would have to cross all three triangle sides properly by the strict disjoint-diameter crossing property inside \(F\): all original pair lengths there are at most \(d\). A segment cannot properly cross three sides of a triangle. The internal count is then exactly three and again at most \(|F|-2\). This saves both required pairs. Hence \(\mu(d)\le n\) and the original forest also makes \(D\) rare.

[marked]: https://github.com/blakestone-x/math/blob/537a6219cc02e31de4636a6fc7a5fa639e7c4975/Erdos-132-convex-lattice/fully-marked-arbitrary-bare-upper-3289/theorem.md
[vacant]: https://github.com/blakestone-x/math/blob/54cd44d8f433892b872dc08e79aa7bb980241726/Erdos-132-convex-lattice/final-upper-vacant-leg-family-3302/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/b87a42ebd57f64957a04a311a697cf009227e466/Erdos-132-convex-lattice/upper-mixed-order-eight-closure-3314/theorem.md
[pins]: https://github.com/blakestone-x/math/blob/b3b3fa494240c942db63b8c51f4299213f12e99b/Erdos-132-convex-lattice/fully-marked-pins-upper-rebate-3291/theorem.md
[long]: https://github.com/blakestone-x/math/blob/437d1222e0a74ae36d6d35e9b30e85bbc75893b7/Erdos-132-convex-lattice/upper-mixed-long-path-closure-3313/theorem.md
[host]: https://github.com/blakestone-x/math/blob/82f9d6ea60ab37ab9ccfc06b0d4643fc46c19bbc/Erdos-132-convex-lattice/upper-vacant-leg-forest-rebate-3298/theorem.md
