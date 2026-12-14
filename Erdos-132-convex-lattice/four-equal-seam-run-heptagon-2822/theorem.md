# Four consecutive equal-displacement selected seams force a heptagonal run in a ten-distance palette

Normalize the two largest distances in a finite planar set to \(D>1\) and \(1\). Suppose the original diameter graph is a forest, and use the retained paths and selected seam incidences of [2816][normal]. In particular a selected seam is an original diameter-isolate \(Y_i\) unit from both actual extreme mates of a retained pivot \(X_i\); the displacement is \(|X_iY_i|\).

**Theorem.** If the original set has at most ten distinct distances and four consecutive retained pivots have selected seams of one common displacement \(q\ge1/13\), their six extended path vertices are a six-vertex segment of the step-three traversal of a regular heptagon, up to reflection and similarity. The four isolates are contracted copies of the pivot vertices about that heptagon's center. The contraction factor need not be determined. This is a necessary local shape, not a bound on how many sites can extend the local configuration.

## 1. The common-radius model and the covered domain

Write the six extended vertices as \(X_0,\ldots,X_5\), the four pivots as \(X_1,\ldots,X_4\), and the four isolates as \(Y_1,\ldots,Y_4\). The normal form of [2816][normal] gives a radius \(\rho>0\), contraction \(0<\lambda<1\), \(q=(1-\lambda)\rho\), and common signed step with cosine \(-c\), where \(c=1-\ell^2/(2D^2)\) for common spanning chord \(\ell\). The selected isolates are distinct because contraction is positive. Every nonconsecutive active chord is at most one, as a diameter edge would create a cycle with its intervening diameter path. Thus \(c>1/2\). Also \(c<1\), since the distinct extreme mates have a positive chord. The segments \(X_0X_1\) and \(X_4X_5\) have four cross distances at most one, so the mean of their four squared cross distances, equal to \(D^2/2\) plus the squared distance between their midpoints, gives \(D^2\le2\). Using \(\rho=D/\sqrt{2(1+c)}\) and \(q\ge1/13\) then gives \(1-\lambda\ge\sqrt{3/2}/13>9/100\).

In common squared units \(\rho^2\) set \(a_h=2(1-T_h(-c))\), \(a_0=0\), \(d=(1-\lambda)^2\) and \(U=d+\lambda a_1\). The following thirteen entries all occur by [2816][normal]:
\[
             A_h=a_h\ (1\le h\le5),\qquad
             B_h=\lambda^2 a_h\ (1\le h\le3),\qquad
             C_h=d+\lambda a_h\ (0\le h\le4).
\]
Here \(A_1=D^2/\rho^2\) and \(C_1=U=1/\rho^2\). Necessary inequalities are \(a_1/2\le U\le a_1\), \(169d\ge U\), and \(a_h\le U\) for \(2\le h\le5\). These are used on the closed outer rectangle \([1/2,1]\times[0,91/100]\), with no unproved restriction on the position of the minimum rank.

The entry \(A_1\) cannot equal any of the other twelve entries. Indeed \(A_2,\dots,A_5\le U<a_1\); each \(B_h\) is smaller than \(U\) by \(\lambda^2a_h\le\lambda^2a_1<d+\lambda a_1\); and \(C_0=d<U\). Also \(C_h<U\) for \(h=2,3,4\), since \(C_h\le d+\lambda U<U\), where the difference in the last inequality is \((1-\lambda)\lambda(a_1-(1-\lambda))>0\). Thus \(C_1\) is prohibited from tying any \(B_h\) or any other \(C_h\), but it is still permitted to tie \(A_2,\dots,A_5\).

## 2. The only possible cubic and the finite check

Let \(H(c)=8c^3-4c^2-4c+1\). To prove necessity assume \(H(c)\ne0\). The exact identities
\[
 A_2-A_5=-2(c+1)(2c-1)H(c),\qquad
 A_3-A_4=2(c+1)H(c),\qquad
 C_3-C_4=2\lambda(c+1)H(c)
\]
show that these three comparisons cannot be ties anywhere in the physical domain under this assumption. The extra factors are nonzero because \(c>1/2\) and \(\lambda>0\). No other comparison is removed by factoring. The remaining comparisons may tie wherever their interval enclosures permit it; no additional inequality, assumed ordering, or rank multiplicity enters.

The deterministic [verifier](verify.js) evaluates the \(a_h\) using the factored Chebyshev polynomials
\[
 a_1=2(1+c),\quad a_2=4(1-c^2),\quad
 a_3=2(1+c)(2c-1)^2,\quad a_4=16c^2(1-c^2),\quad
 a_5=2(1+c)(4c^2-2c-1)^2 .
\]
The exact interval endpoints are integers in units of \(2^{-44}\). Multiplication uses all endpoint products with directed division, and squaring uses zero as the lower bound exactly when the interval meets zero; rational outer endpoints are rounded outward. Any strict contradiction among the necessary inequalities of §1 rejects its whole rectangle. Otherwise construct the graph on the thirteen entries, putting an edge for every remaining pair whose value intervals overlap. Each true tie is in this graph, since all deleted comparisons were proved impossible at the putative physical point. Thus a connected component can contribute one or more true values, but distinct graph components contribute different values. Starting from thirteen isolated vertices, each union of two distinct components reduces their count by exactly one. At most two such unions give at least eleven distinct values, contradicting the original palette bound. This graph rule is sufficient, not a claim that all possible ties can occur together.

Every unrejected rectangle is bisected on its longer coordinate, keeping both closed halves. A depth or work cap throws an error rather than classifying a box. Running \(\texttt{node verify.js}\) gives [the exact replay](replay.txt): 1,261 rectangles, maximum depth 18 and no unresolved box. Of the 631 leaves, 178 contradict an active chord bound, 21 the displacement bound, and 432 have at least eleven graph components: 278, 135 and 19 with exactly eleven, twelve and thirteen, respectively. This proves \(H(c)=0\).

The identity \(T_7(c)+1=(c+1)H(c)^2\) gives roots \(\cos(\pi/7),\cos(3\pi/7),\cos(5\pi/7)\); only the first belongs to \((1/2,1)\). Hence the signed step has cosine \(-\cos(\pi/7)\), so its absolute rotation angle modulo sign is \(6\pi/7\). This is the stated step-three traversal; the contraction statement is [2816][normal]. As a consequence a fifth consecutive selected pivot of the same displacement is impossible here: the seven extended vertices would be seven successive step-three vertices, and their two endpoints would be another diameter, closing a cycle. This argument concerns five consecutive equal displacements, not arbitrary separated selected pivots.

The proof does not require \(q\) itself to be the minimum. To apply it in any particular order-21 branch, the common displacement, its bound \(q\ge1/13\), and the original forest hypotheses must actually hold. There is no unrestricted order-21 conclusion.

[normal]: https://github.com/blakestone-x/math/blob/f886aef30b241aa9cd301d2273f948830b90a5dc/Erdos-132-convex-lattice/concentric-all-pair-seam-normal-form-2816/theorem.md
