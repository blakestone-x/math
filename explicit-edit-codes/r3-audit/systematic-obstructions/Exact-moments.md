# A common two-deletion output for low-degree checks and exact positional moments

Proof proposal for independent review, 12 December 2026. This note gives a restricted impossibility result for systematic binary encoding. It makes no lower-bound claim for general systematic codes. The key example is that moving an inserted $10$ across $011100$ leaves both the first and the second integer position sums unchanged. A family of longer examples preserves any fixed number of exact moments.

**Prior-art correction.** Grigorescu, Sudan and Zhu, *Limitations of Mean-Based Algorithms for Trace Reconstruction at Small Distance* (2020), Section 5 and Theorem 9, already use the alternating-background factor $\prod_j(1-X^{3^j})$ and the pair-level construction $a10e,ae01$ to match deletion-trace moments; see https://arxiv.org/abs/2011.13737. The alternating product, Prouhet moment identity and pair-level confusable example are therefore not new here. The additional claim under review is the simultaneous $Q$-state common-output family with short-window spectra, arbitrary bounded-degree prime-field checks, extra colours and explicit window uniqueness.

## Statement

Fix a prime $p$, an integer $d\ge1$, and a binary payload length $n$. Consider an encoder that transmits the payload $x$ unchanged followed by a tag. Allow its tag to be any deterministic function of the following data.

1. All integer moments $M_r(x)=\sum_{j=0}^{n-1}j^r x_j$ for $0\le r\le d$, where $M_0$ denotes weight.
2. All unweighted counts of binary substrings of all lengths at most $L\ge1$, without range restrictions.
3. Any fixed finite list $F_1,\ldots,F_u$ of $\mathbb F_p$-valued functions having polynomial representations on Boolean inputs of degrees at most $e_1,\ldots,e_u$.
4. An arbitrary additional function $c(x)$ taking at most $A$ values.

All checks may depend on $n$. In particular a menu of functions at $m$ entries with $a$ extra colours is covered by pooling all functions and taking $A=ma$. The choice of entry and colour may depend on the entire payload. No computational bound is imposed.

Set
$$
 Q=A+1,\qquad D=(p-1)(Q-1)\sum_{j=1}^u e_j,
 \qquad b=2\left\lceil\frac{3^d+1}{4}\right\rceil .
$$
Here $b$ is an even block length used only in the proof. Let $k$ be a positive integer satisfying
$$
 R=\left\lfloor\frac{k-4L-2}{b}\right\rfloor-1,
 \qquad Qn^2 2^{-R}< 2^{-D}, \tag{1}
$$
and assume
$$
 2+4LQ+(Q-1)b\lceil k/b\rceil\le n. \tag{2}
$$
Then the encoder fails to correct two deletions even on the subset of payloads with all length-$k$ windows distinct. In fact there are $Q$ distinct such payloads having identical data in items 1–3 and a **single common subsequence of length $n-2$**. The same failure holds if a longer uniqueness length is used, up to $n$.

For fixed $p,d$ take
$$
 k=4L+2+b\big(D+\lceil\log_2(Qn^2)\rceil+3\big).
$$
This satisfies (1), and (2) holds eventually whenever $Q(D+L+\log n)=o(n)$ and $Q\le n$. In particular polylogarithmic parameters suffice. For constant $A$, total degree $O(\log n)$ and $L=O(\log n)$, the resulting uniqueness length is logarithmic. It need not be as short as $2\lceil\log_2 n\rceil+3$.

## Blocks with identical moments

Let $U=(10)^{b/2}$ and set
$$
 J=\left\{\sum_{h=0}^{d-1}\epsilon_h 3^h:\ \epsilon_h\in\{0,1\}\right\}.
$$
These indices are distinct by base-three representation. The largest is $(3^d-1)/2<b$. Form $V$ by complementing precisely the positions of $U$ in $J$, using zero-based indexing. The change polynomial is
$$
 \sum_{j=0}^{b-1}(V_j-U_j)X^j
 =-\prod_{h=0}^{d-1}(1-X^{3^h}).
$$
Indeed parity of a subset sum is parity of the subset size, since every summand is odd. Applying $X\,d/dX$ fewer than $d$ times leaves a factor $1-X$. Evaluating at 1 proves that $U,V$ have equal integer moments of orders $0,\ldots,d-1$. At $d=2$, they are $101010,011100$.

Every concatenation $S$ of these blocks and even alternating pieces $(10)^j$ therefore has the same moments through order $d-1$ as an alternating word of its length, by binomial expansion at each shifted start. In $10S$ versus $S10$ the change of the moment of order $r\le d$ contributed by $S$ depends on the polynomial $(j+2)^r-j^r$ of degree at most $r-1$, or zero for $r=0$. The contribution of the moved pair depends only on the length. Replacing $S$ by its alternating counterpart leaves the difference unchanged and makes the two strings identical. Thus these moments agree, also after placing both words at any common absolute position.

## The common subsequence and the checks

Take a word $y$ of length $n-2$ with $Q$ marked gaps, each surrounded by the fixed guard $G=(10)^L$ on both sides. Between consecutive guarded regions put $\lceil k/b\rceil$ independent block choices, each $U$ or $V$. Put all remaining letters at the end as filler. Condition (2) supplies room. In state $x^{(i)}$ insert $10$ at the $i$-th gap only. All states give $y$ on deleting this pair.

The intervening string between any two gaps satisfies the preceding moment calculation. The changes to every unweighted window count of length at most $L$ are independent of the chosen gap, since each insertion has identical left and right neighbourhoods of at least $L$ letters. Equivalently, replacing $GG$ by $G10G$ adds the same local count difference everywhere and all boundary-crossing windows match.

Represent the choices by Boolean variables $z$, one per block, with 0 selecting $U$. Fix the filler arbitrarily. Every payload coordinate of every state is a constant, a variable or its complement. At $z=0$ all states are identical, since the entire guarded region is alternating. Over $\mathbb F_p$, form
$$
 P(z)=\prod_{j=1}^{u}\prod_{i=2}^{Q}
 \left[1-\big(F_j(x^{(i)})-F_j(x^{(1)})\big)^{p-1}\right].
$$
Its degree is at most $D$. It has $P(0)=1$ and on Boolean inputs is the indicator that all the supplied checks tie, by Fermat's theorem.

A polynomial of degree at most $D$ with a nonzero Boolean value has support fraction at least $2^{-D}$ under independent fair Boolean variables. To see this, multilinearize and pick a highest-degree nonzero monomial of degree $h\le D$. Fix all variables outside it arbitrarily. Its coefficient remains nonzero, so at least one assignment of the $h$ variables has nonzero value, by uniqueness of the multilinear Boolean representation over any field. This uniqueness follows by evaluating on subsets in increasing cardinality. Thus each filler admits tie probability at least $2^{-D}$.

## Uniqueness of the short windows

Use independent fair block variables and independent fair filler letters. Fix one state and two distinct starting positions of length-$k$ windows, the second to the right of the first. Each block has one last position depending on its variable, namely its start plus $\max J$. Every filler position is also a last occurrence of its own variable. Call these positions selected.

The first window meets at most one guarded region because adjacent regions are separated by at least $k$ block letters. Discarding that region removes at most $4L+2$ letters and leaves at most two intervals. Every $b$ consecutive letters of either interval contain a selected position. The block selections have spacing $b$ and filler letters are all selected. Hence the first window contains at least $R$ selected positions by taking floors in the two intervals.

For equality of the windows, the bit at each such position must match the corresponding bit strictly to its right. This latter bit is a constant or depends on a variable with a strictly later last occurrence. Reveal variables in decreasing order of their last occurrences. At each selected source the required bit is already determined, while its own variable is still fair and independent. Thus the probability that these selected equalities all hold is $2^{-r}$ for $r$ selected sources, at most $2^{-R}$. This reasoning also handles overlapping windows.

Summing over states and fewer than $n^2$ position pairs bounds repeat probability by $Q n^2 2^{-R}$. By (1) it is below tie probability, with no assumption of independence between the events. A joint choice with every check tied and every state window-distinct therefore exists.

Finally these states are distinct. Equality of two states would give $10S=S10$ for their intervening string $S$, of length at least $k$. The common segment $10S$ would then have identical length-$k$ windows two positions apart. This contradicts uniqueness. Two of the $Q>A$ states have the same extra value, hence the same tag. Deleting the inserted pair from each gives exactly the same payload and preserves both tags, proving the assertion.

## Consequences and limits

With fixed $p,d,A$, $L=o(n)$, and a requirement to serve every binary payload, the theorem forces total degree $\sum e_j=\Omega_{p,d,A}(n)$. Indeed the displayed choice of $k$ satisfies (2) for every total degree below a sufficiently small positive constant times $n$ for all large lengths. With $p=2$ and $O(\log n)$ such check bits, at least one has Boolean degree $\Omega(n/\log n)$. A sum modulo $p$ of arbitrary position-dependent tables, each inspecting at most $w$ bits anywhere in the payload, has degree at most $w$ by the Boolean point indicator formula. Thus the result covers distant products and nonlinear local checks as well as unrestricted functions of the exact integer moments and unweighted spectra.

The result does not cover arbitrary further global nonlinear summaries, arbitrary independently weighted integer checks, or joint low-degree checks over different characteristics. It gives no general impossibility for systematic coding and no construction below coefficient three. Position moments of the raw bits differ from moments of the sequence of run indices. The common-output examples here say nothing against a list-size guarantee based on the latter. The argument is existential for general checks. No efficient search for witnesses against arbitrary supplied functions is claimed.

The companion program `moment_check.py` performs exact finite checks. It uses seeded test inputs and compares full windows and full deletion outputs. A finite experiment does not prove the theorem over all lists.
