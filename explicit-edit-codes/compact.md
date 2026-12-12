# A shorter certificate for two binary edits

This note refines the hash length in *Explicit edit codes by reversible compression of failed hash seeds* for two binary insertions, deletions or substitutions in total. It uses the original irregular-record test. It also works with the appendix's broader adjacency and early rejections. The improvement concerns the hash length, one part of the redundancy. Large matrices still limit practical use.

## Result

Let all logarithms be base two. Write $\lambda(z)=\lceil\log_2 z\rceil$. Keep the paper's parameters
$$
h=\lambda(n),\qquad k=2h+3,\qquad L=3(k+2),\qquad D=8(L+2),\qquad R_*=1+12h.
$$
Define
$$
v_*=4R_*,\qquad A_*=1+2v_*L,\qquad T_*=4v_*^2(2L-k)^2,
$$
$$
C=\lambda\!\left(12(k+2)^2(A_*^3+T_*)\right).
$$
The following explicit label length suffices for all sufficiently large $n$.
$$
r=\max\left\{3h+17+\lambda(2D+1),\quad 7+4C+3\max(0,h+2-C)\right\}.
$$
In particular $r=3h+8\log_2 h+O(1)$. This follows because $A_*=\Theta(h^2)$, $T_*=\Theta(h^4)$ and $k=\Theta(h)$.

| $n$ | $C$ | Original $r$ in bits | Revised $r$ in bits |
|---|---:|---:|---:|
| $2^{64}$ | 82 | 50,880 | 335 |
| $2^{128}$ | 90 | 54,144 | 487 |
| $2^{256}$ | 98 | 57,600 | 879 |
| $2^{1024}$ | 114 | 66,048 | 3,199 |

These are direct evaluations of the formulas. The original choice is $3h+1536\lambda(576(L+4R_*+8)^2)$. At $n=2^{64}$ the main construction would still use a seed of $rL\cdot8(L+1)R_*=328{,}922{,}832{,}000$ bits. The table is not a performance benchmark.

## What the decoder receives

The certificate must reconstruct $R$ independent vectors given the payload $x$, without the seed, using at most $rR-1$ bits. Encode $R$ by $R-1$ ones followed by a zero. Pad the final description with zeros to the prescribed length. All finite choice sets below may be indexed lexicographically.

For $R=1$, describe an irregular record. Use two bits for its length from one through four and two bits per edit for deletion, insertion of zero, insertion of one, or flipping the current bit. Send at most three absolute starts in $h$ bits each. If there are four edits, identify the omitted start in two bits. Its reference point is one of the two boundaries or the other three starts. Use three bits for this choice and $\lambda(2D+1)$ bits for the signed displacement. The total, including the initial zero, is at most $3h+16+\lambda(2D+1)$. As in the paper, the maximum intermediate length is below $n$.

For $R\ge2$, use the paper's witness with $\nu=4R$ bubble occurrences in rule order and
$$
c\le3R+\mathbf 1_{\{R>h\}}
$$
components of bubble adjacency. For each component choose a bubble in its earliest rule as root. Its first, middle and last designated negative windows all occur in $x$, since an earlier supplier would belong to this same component. Their overlaps of at least $k$ letters and $k$-uniqueness align them into one occurrence of the entire negative word.

One bit per occurrence marks the roots. For each root, send only the absolute edit start in $x$ and its two-bit edit type. To recover both local paths, apply the edit at that position and take the **signed integer** spectrum difference from $x$. The unchanged exterior cancels because the two local words share the same first and last $L-1$ letters. The negative and positive edges each form a directed simple path, so both local words can be read in order. This works even if several edit positions give the same result.

## Reusing the window references

For each nonroot record the two flank lengths and the ordered pair of different replacement words from $\{\varnothing,0,1\}$. Each flank has $k+2$ possible lengths by the catalogue definition. Reserve one extra bit for transfer, explained below. This gives $12(k+2)^2$ choices.

Each designated window gets a source, using $x$ whenever possible. Otherwise name an earlier bubble, a side, and an offset on that side, giving at most $A_*$ choices including $x$. Indeed the longest local word has $2L-1$ letters and at most $L$ windows. Draw an undirected link for each reference to an earlier bubble. Contract the connected components of these links. Every contracted component contains an occurrence with all three sources in $x$, by choosing an earliest rule within it.

In each original adjacency component, choose a spanning tree of the contracted components, rooted at the one containing the marked root. Each nonroot tree node needs one connection to its parent. Store it at an occurrence in that node with all three sources in $x$. This occurrence cannot be a marked root. Specify the two bubble indices, two sides and two offsets at which the paths share a $k$-word. Ordinary adjacency supplies even $L-1$ shared letters. There are at most $T_*$ possibilities, since each path has at most $2L-k$ starts for a $k$-word.

Thus each nonroot stores either a triple of sources or a tree connection, with the latter implying three sources in $x$. This gives at most $A_*^3+T_*$ choices. Jointly indexing these choices and the local fields costs at most $C$ bits per nonroot.

## Reconstruction and length

The decoder parses all links before traversal and orders the traversal independently of unused transfer bits. The stored links and tree connections reach all occurrences from the roots. From a completed bubble take any link to an unfinished bubble. The two recorded offsets provide a known $k$-word on its indicated side. For a window reference the shared window itself supplies the first $k$ letters in either direction.

If the known segment is on the positive path, remove the inserted letters within that segment. At least $k-1$ consecutive letters remain in the common flanks after joining them. If necessary extend by one letter to the right when possible, and otherwise to the left, using the reserved transfer bit. The flanks together have length at least $k$. Insert the known negative middle word if the segment straddles the join and keep its first $k$ letters. All offsets follow from the header.

Fill a designated negative window containing the resulting segment and then the remaining windows by overlap. A source in $x$ is located by the known $k$ letters. An unresolved earlier supplier can be recovered recursively using the known segment within that window. Calls strictly decrease the rule index. Complete each bubble once and reuse it thereafter. Fix a deterministic order for choosing links, windows and segments, so the encoder knows exactly which transfer bit to write during a simulation of the decoder. This uses the three-window method of [En Gad, Lemma 5.1](https://arxiv.org/pdf/2609.19493). There is no execution trace to transmit.

The total bit count is at most
$$
R+4R+c(h+2)+(4R-c)C
\le R\left(6+4C+3\max(0,h+2-C)\right).
$$
Indeed the possible extra component contributes at most $h$ bits only when $R>h$, and a negative coefficient of $c$ can be dropped. The proposed $r$ leaves at least one bit of savings. All recovered vectors are the original witness reductions, so the support bound, pivot reconstruction and inverse of the shrinking buffer are unchanged. The encoder and decoder use polynomial time. This refinement does not include the separate proposal to test sums of artificially generated local edits.
