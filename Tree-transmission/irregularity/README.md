# The second-largest total transmission irregularity of a tree

[Proof, 9 pages](proof.pdf) · [Editable LaTeX](proof.tex) · [Tree transmission project](../README.md)

**12 December 2026 · AI-assisted proof proposal for independent review**

At a vertex, sum its distances to every vertex. The total transmission irregularity $\mathcal A$ adds the absolute differences between these sums over all unordered pairs. Among trees on $n\ge9$ vertices other than the path, the largest value is attained by **attaching a single leaf at a center of the path on $n-1$ vertices**. This tree is unique up to isomorphism except for a second maximizer at $n=10,14$. The table on page 8 includes every smaller order as well.

For example, at order 14 the path scores 1568. The best nonpaths score 1500. They are the tripods with arm lengths $(1,6,6)$ and $(1,5,7)$. The end fork $(1,1,11)$ scores 1476.

## Simultaneous sharp inequalities

Let $D_k$ be the sum of the $k$ largest transmissions minus the sum of the $k$ smallest, including ties with multiplicity. Let $P_n$ denote the path and $F_n=(1,1,n-3)$ the end fork. For $n\ge13$ put $m=\lfloor n/2\rfloor$. Every tree of order $n$ except $P_n$ and $F_n$ satisfies, for $1\le k\le m$,

$$
 D_k(P_n)-D_k(T)\ \ge\ \Gamma_k=
 \min\left\{n-2,\left\lfloor k^2/4\right\rfloor+
 \mathbf 1_{n\equiv k\pmod 2}\left\lfloor k/2\right\rfloor\right\}.
$$

The central tripod $B_n=(1,m-1,n-m-1)$ attains equality for all $k$ at once. Consequently **every nonnegative weighted sum of these tail differences** is maximized over nonpaths by $B_n$ or $F_n$. For total transmission irregularity the weights are two, except at $k=n/2$ for even $n$, where the weight is one. Its precise loss from the path is

$$
 \mathcal A(P_n)-\mathcal A(B_n)
 = \sum_{k=1}^{m}(2-\mathbf 1_{2k=n})\Gamma_k .
$$

The fork loses $n^2-9n+22$, more than this. Summing the [previous sharp losses](../proof.pdf) for the separate indices underestimates the true gap since those minima use different trees. Excluding the fork raises the cap in the formula from $n-6$ to $n-2$. The key is that the only low-cost merge of two positive branches joins two single leaves. For a subtree whose labels sum to zero, a stronger deletion inequality saves the needed extra two units. In the small-branch estimate, three excess positive labels require the full equal-count argument. The bound from two extensions alone can fall short by four.

## Verification

The proof uses the following finite computations plus a general argument for every $n\ge64$. Run these commands locally with C++17 and Python 3.10 or later with assertions enabled. No third-party Python package is required.

~~~sh
g++ -O3 -std=c++17 bound.cpp -o /tmp/tti-bound
/tmp/tti-bound | diff -u gaps.txt -
g++ -O3 -std=c++17 audit.cpp -o /tmp/tti-audit
/tmp/tti-audit | diff -u gaps.txt -
python3 -B direct.py | diff -u direct.txt -
python3 -B algebra.py | diff -u algebra.txt -
~~~

- [Arbitrary-root check](bound.cpp) and [centroid check](audit.cpp) return the same [956 exact gaps](gaps.txt) at orders 13 through 63. The former chooses a branching vertex and treats a tree with forks at both ends separately. The latter classifies each centroid branch by its shape. Both use the signed edge recurrence from the earlier note.
- [Direct enumeration](direct.py) and [output](direct.txt) cover 5,444 unrooted trees at orders 4 through 14. Distances are computed by breadth-first search. This also verifies the central tripod attains every claimed tail optimum at 13 and 14.
- [Algebra and examples](algebra.py) and [output](algebra.txt) verify the polynomial identities by interpolation, selected uniform quadratic estimates by finite differences and the tripod profiles by direct distances through order 200. These last numerical comparisons are supplementary.
- Rebuild the paper with Tectonic using `tectonic proof.tex` or compile twice with pdfLaTeX and the Palatino fonts.

## Attribution and scope

[Tamura, Palacios and Petojević](https://arxiv.org/abs/2612.03860v1) identify this invariant on trees with the hitting-time asymmetry index. Conjecture 7.2 in their paper asks for path maximality of $D_k$. [Trureturing](https://www.trureturing.org/research/tamura-palacios-petojevic-conjecture-7-2/) reports a proof of that comparison. The present question, posed in the [previous project note](https://github.com/blakestone-x/math/blob/d80e641b2541291b010f6199108be5f7570e0f7e/Tree-transmission/README.md), asks for the exact runner-up. Searches for the second maximum under both names of the invariant found no earlier answer. Priority, independent human review and formal verification remain unconfirmed.

The [third-place classification](../third/README.md) now answers the next question for every $n\ge15$ and gives a simultaneous tail comparison from $n=16$.

**Next question.** What is the exact fourth-largest value of $\mathcal A$? Compare a second outward step with the end fork. The first two tail sums must be considered separately.

