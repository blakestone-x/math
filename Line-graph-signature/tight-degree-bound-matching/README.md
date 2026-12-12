# When the degree bound for an acyclic matching is sharp

Let \(K\) be a finite simple connected bridgeless cubic graph with \(O\) original vertices. Leave \(s\) links bare and subdivide each other link once to form \(U\). An acyclic matching is a matching whose full set of endpoints induces a forest.

**Tight-pattern theorem.** Suppose \(s=3k-1\) and \(1\le k<O\). The upper bound \(\alpha_{\rm ac}(U)\le O-k\) is attained exactly when one of at most \(\binom Ok\) exposed-original patterns passes the test below. For fixed \(s\) this is a polynomial-time algorithm. At equality every matching edge goes from an original to a subdivision unit, the induced forest is a single tree, and its complement is independent.

**Five-bare consequence.** With \(s=5\), the exact maximum is either \(O-2\) or \(O-3\). The criterion determines which with at most \(\binom O2\) graphic–partition matroid intersections. Both values occur, and this is a constructive matching result, not a new scalar line-graph signature bound.

## The edge identity

Write \(R=3O/2-s\) for the number of subdivision units. For an acyclic matching of positive size \(M\), let \(x\) be the number of unselected originals, \(b\) the number of matched bare edges, \(c\) the number of components of the induced selected forest, and \(e_0\) the number of edges with both endpoints unselected. Then \(x=O-M-b\), and the number of unselected units is \(R-M+b\). Counting edges of \(U\) by subtracting unselected vertex degrees and adding back the edges counted twice yields
\[
2M-c=(3O-s)-3x-2(R-M+b)+e_0,\qquad
c=3(O-M)-b-s-e_0.
\]
Since \(c\ge1\), when \(s=3k-1\) this proves \(M\le O-k\). If \(M=O-k\), then \(c=1-b-e_0\), forcing \(c=1\), \(b=e_0=0\), and \(x=k\).

## A test for the exposed originals

Fix a proposed exposed set \(X\) of size \(k\), and set \(Y=V(K)\setminus X\).

1. Reject if any original link joins two vertices in \(X\). A bare link would violate independence; a marked link would have no eligible matched original, and its unselected unit would violate independence.
2. Let \(B_Y\) be the bare links with endpoints in \(Y\). Reject if \(B_Y\) has a cycle. Every unit on a marked link from \(X\) to \(Y\) must be selected because the complement is independent; it can only be matched to its neighbor in \(Y\). Reject if two such forced units share that neighbor. Let \(P\subseteq Y\) be the resulting distinct forced neighbors, and \(A=Y\setminus P\).
3. Contract the forest \(B_Y\). For each internal marked link \(uv\) and each eligible endpoint \(u\in A\), add the suppressed edge between the contracted images of its endpoints with color \(u\). Do the same with color \(v\) if \(v\in A\). The test is whether there is a forest containing one edge of each color in \(A\).

Parallel copies of a single link cannot both be in a forest, so the test never matches a unit twice. Expand each chosen link into its marked unit and match it to the original giving its color, and include the forced pendant matches. This produces \(|Y|=O-k\) matching edges and no bare matches. Contracting \(B_Y\) preserves exactly the cycle condition for the remaining internal edges; forced pendant units cannot create cycles. Conversely any optimal matching at the degree bound has the forced pendant matches and gives precisely such a forest by contraction. This proves the criterion. The forest and color restrictions are the graphic and partition matroids, respectively, so the polynomial matroid-intersection method in the [four-bare proof](../four-bare-matroid-intersection-exact/README.md) applies.

## Exact dichotomy for five bare links

Here the represented rank of \(U\) is \(2|V(U)|-|E(U)|+1=2O+1-s=2O-4\), which is even. The [uniform even constructive bound](../paone-paone-unrestricted-proof/README.md) therefore gives at least \(O-3\) pairs. The upper bound and criterion give the dichotomy.

The simple cubic core \(K_4\), with only one marked link, attains \(O-3=1\): it has no independent pair of originals, and there is a matching of size one. For the upper value, take the six-original cubic core with links \(01,02,03,12,14,25,34,35,45\), of which \(01,02,03,12,34\) are bare. Expose \(0,4\); match \(1,2,3,5\), respectively, to the units of \(14,25,35,45\). The selected internal tree after suppressing units consists of \(12,25,35\) and the other units are leaves.

Neither value is limited to small graphs. For the upper value, expand a selected original in the witness into a marked triangle, reattaching its three original links to distinct triangle vertices. Keep the old external match at its reattached endpoint and match the two other new originals to the two triangle units incident to that endpoint. This inserts a tree in place of the old selected vertex, increasing both \(O\) and the matching by two with \(s\) unchanged. Repeat as desired. Cubicity, simplicity and bridgelessness are preserved. For the lower value, take arbitrarily large [doubled-tree quotient constructions](../doubled-tree-bare-quotient-exact/README.md) with three blocks; the blocks can be enlarged by the same triangle operation on marked internals. Change any marked link to bare. Suppressing one subdivision never increases the maximum: if its endpoints were matched by the new bare edge, replace that edge by one incident to the restored unit and omit the other original; if the bare edge was not matched, reinsert the unit unselected, which only removes induced adjacency. Thus the new maximum is still at most \(O-3\), and the even-rank bound gives equality.

## Exact bounded audit

The [verifier](verify.py) independently compares the test with exact induced endpoint-set search and forced leaf matching on all markings with \(s=2,5,8\) of the simple connected bridgeless cubic cores of orders 4, 6 and 8. It checks 7,128 markings, including 4,218 five-bare markings (3,991 attain \(O-2\), 227 attain \(O-3\)). For \(s=8\), none of the tested cores of order at most eight attains equality, but a ten-original Möbius ladder fixture does attain \(O-3=7\). These finite checks do not supply any step of the unbounded proof.
