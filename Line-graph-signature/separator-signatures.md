# Small separators in the line-graph signature problem

Write \(s(G)=\operatorname{sig} A(L(G))\) and \(c(G)=|E(G)|-|V(G)|+1\) for a finite connected simple graph \(G\). Let \(f(c)\) maximize \(s(G)\) over **all** such graphs of rank \(c\), with no order, degree, or pendant-tree restrictions. In particular \(f(0)=0\): line graphs of trees have nonpositive signature, and the one-vertex tree attains zero. Adding a leaf does not change \(c\).

## Consequences at the next two ranks

The proved values \(f(i)=\lfloor(i+1)/2\rfloor\) for \(1\le i\le 13\) give the following upper bounds at arbitrary graph order, including arbitrary subdivisions and pendant trees.

| Rank | Sufficient separator | Upper bound |
| --- | --- | ---: |
| 14 | A bridge or one-vertex sum into two pieces of even positive ranks summing to 14 | 7 |
| 15 | A bridge or one-vertex sum into two pieces whose ranks both lie in \([2,13]\) | 8 |
| 15 | A two-edge cut into even positive ranks \((2,12),(4,10)\), or \((6,8)\) | 8 |

In the one-vertex sum, the two pieces can each collect several branches at the articulation vertex. These statements are upper bounds on the indicated subclasses, not unrestricted values for either rank.

**Cubic-catalog pruning.** The first two rows apply also when the specified bridge occurs in a cubic expansion of the branch kernel, even if that bridge was created by a vertex split. Upon contracting the splitting trees, a surviving bridge is still the only cross-edge. If the bridge is contracted, only its splitting tree can meet both sides, and the sides now meet at exactly the single contracted vertex. The side cycle ranks are unchanged: each restriction of the splitting trees contracts a forest within its side. Subdivision and adding back pendant trees preserve those ranks; a surviving kernel bridge corresponds to a path of bridges and permits a cut on any one of them. This argument does not claim a corresponding prune for an arbitrary two-edge cut of the expansion.

## A bordering rule

Let \(A\) be symmetric. Splitting into its kernel and an invertible block, one may eliminate the latter by Schur complementation. If one new coordinate couples nontrivially to the kernel, it forms one hyperbolic pair, with signature zero; otherwise it contributes the sign of its scalar Schur complement. More generally if \(k\) new coordinates pair with the old kernel in rank \(t\), then \(t\) hyperbolic pairs split off and only \(k-t\) new scalar dimensions remain to contribute to the signature. This follows by choosing old kernel and new-coordinate bases in which the nonzero pairing is \(I_t\), then eliminating the invertible block \(\left(\begin{smallmatrix}0&I_t\\I_t&*\end{smallmatrix}\right)\).

## Bridge and edge-cut bounds

Let \(G\) consist of two disjoint connected sides \(H_1,H_2\) joined by \(k\ge 1\) crossing edges. For \(i=1,2\), put
\[
b_i=\max\bigl(\{s(H_i)\}\cup
  \{s(H_i+\text{one leaf at }v):v\in V(H_i)\text{ incident to a crossing edge}\}\bigr).
\]
Then
\[
s(G)\le b_1+b_2+k-1\le f(c(H_1))+f(c(H_2))+k-1.
\]

**Proof.** In \(A(L(G))\), start with \(A_1\oplus A_2\), where \(A_i=A(L(H_i))\), and border by the \(k\) crossing-edge coordinates. The signature gain \(\delta\) is at most \(k\). If \(\delta\le k-1\), the result follows without adding leaves. Otherwise \(\delta=k\). By the bordering rule there is no kernel coupling, and the \(k\)-dimensional Schur complement is positive definite. Its diagonal for a crossing edge at endpoints \(u_1,u_2\) is
\[
\alpha_1+\alpha_2,\qquad \alpha_i=-z_i^{\mathsf T}A_i^\dagger z_i,
\]
where \(A_i^\dagger\) is the inverse on the orthogonal complement of the kernel, zero on the kernel, and \(z_i\) indicates the edges of \(H_i\) incident to \(u_i\). The uneliminated diagonal is zero, even if some crossing edges are mutually adjacent in the line graph. Positivity implies \(\alpha_i>0\) for at least one side. The line graph of that side with a leaf at \(u_i\) is exactly the one-coordinate border by \(z_i\), so its signature gains one. This absorbs the missing unit. For \(k=1\), we have the sharper input-specific expression
\[
s(G)\le \max\bigl\{s(H_1)+s(H_2),\ s(H_1+u_1')+s(H_2),\
s(H_1)+s(H_2+u_2')\bigr\},
\]
with \(u_i'\) a new leaf at \(u_i\); the proof never requires adding two leaves. The \(+1\) in the \(k=2\) bound cannot be omitted as a general statement: a pentagon can be separated by two edges into a two-vertex path and a three-vertex path, both rank zero, yet \(s(C_5)=1\). For the stated rank-15 case, use \(c(G)=c(H_1)+c(H_2)+k-1\). \(\square\)

## One-vertex sum bound

Suppose \(G\) is obtained from \(h\ge2\) disjoint connected rooted graphs \(H_i\) by identifying their roots into one vertex, without other identifications. Then
\[
s(G)\le\sum_{i=1}^h\max\{s(H_i),s(H_i+\text{leaf at its root})\}
\le\sum_{i=1}^h f(c(H_i)).
\]

**Proof.** Write \(M(H)=Q(H)-2I\), where \(Q\) is the signless Laplacian. The nonzero spectra of the two products of the unsigned incidence matrix with its transpose agree, giving \(s(H)=\operatorname{sig}M(H)+1-c(H)\). For the block away from the root in \(M(H_i)\), write \(A_i\) for this block, \(\sigma_i\) for its signature, and \(z_i\) for the root coupling. If \(z_i\) is orthogonal to \(\ker A_i\), put
\[
S_i=\deg_{H_i}(\mathrm{root})-2-z_i^{\mathsf T}A_i^\dagger z_i.
\]
Adding a leaf at the root contributes a negative pivot and raises this residual root scalar by 2: \(+1\) is the root's new degree contribution and \(+1\) comes from eliminating the leaf's diagonal \(-1\). The maximum of the original and leaf-extended vertex-space signatures is thus \(\sigma_i+g_i\), where
\[
g_i=\max\{\operatorname{sgn}S_i,-1+\operatorname{sgn}(S_i+2)\}
=\begin{cases}1&S_i>0,\\0&-2<S_i\le0,\\-1&S_i\le-2.\end{cases}
\]
If the root instead couples to the kernel, the same formula for the maximum \(\sigma_i+g_i\) holds by taking \(g_i=0\): the root gives a hyperbolic pair with or without the leaf, and in the latter case there is also the negative leaf pivot.

For the identified graph, there is one common root diagonal, and the root-deleted block is still \(\bigoplus_i A_i\). If some side couples to its kernel, the identified root contributes zero to the signature. This is at most \(h-1+\sum_i g_i\), because at least one \(g_i=0\) and the others are at least \(-1\). Otherwise the combined root contributes \(\operatorname{sgn}(\sum_i S_i+2(h-1))\); the additive \(2(h-1)\) reconciles the degree-minus-two diagonals. Let \(b\) count \(g_i=0\) and \(d\) count \(g_i=1\). Then \(h-1+\sum_i g_i=b+2d-1\). If \(b+2d\ge2\), this upper bound is at least 1. If \(b+2d=1\), all \(S_i\le0\) with \(h-1\) of them at most \(-2\), so the combined scalar is nonpositive. If \(b+2d=0\), all are at most \(-2\), and the scalar is at most \(-2\). This proves the same bound on the root contribution in every case. Now \(c(G)=\sum_i c(H_i)\) and converting from \(M\) signatures gives the stated inequality. \(\square\)

## Relation to earlier work

Paone and Paone's [rooted-response paper](https://doi.org/10.5281/zenodo.21706797) already develops exact pendant-attachment and leaf-response formulas. The [unboundedness paper](https://arxiv.org/abs/2607.22874), and the companion bounds in [this repository](forest-bounds.md), also use particular square bridges to obtain lower constructions or exactly additive transfers. The present separator inequalities are upper bounds for arbitrary input pieces. Their proofs use the same classical bordering and rooted-response tools, not a new inertia calculus. No priority claim is made. The edit neither replaces the existing forest/loop-double theorem nor changes the unrestricted ranks 14 and 15.

## Independently replayed checks

Run `node separator_signature_verify.js`. The verifier builds actual line graphs and computes signatures by exact BigInt symmetric elimination, without simulating the port formulas. All ordered pairs of the 167 rooted connected labeled simple graphs of order at most four give 27,889 bridge joins and 27,889 one-vertex sums. The analogous two-edge test on sides of order at most three gives 728 joins. It checks the stronger input-specific forms above, not only the fixed-rank upper bounds. Counts include repeated isomorphism types; the proof does not rely on a finite-order assumption.
