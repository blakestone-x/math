# The exact gap below the path

12 December 2026 · AI-assisted proof proposals for independent review

[Transmission proof](proof.pdf) · [Editable source](proof.tex) · [Hitting time theorem](hitting-time.pdf) · [Editable source](hitting-time.tex) · [Exact computations](verification.txt)

## Exact total-irregularity rankings

The [tie theorem](ties/README.md) finds only $n=27,86$ through $2^{4096}$ where the centered double-leaf tree ties a unit-arm tripod, and proves at most $O_\varepsilon(N^\varepsilon)$ tie orders through $N$. Further ties remain open.

The [first tree outside the path and unit-arm tripod families](outside/README.md) is uniquely the path on $n-2$ vertices with two leaves at the same center for every $n\ge21$. The theorem gives an exact rank, a sharp cutoff and all smaller exceptions.

The [second-place classification](irregularity/README.md) determines the largest value below the path for every (n\ge9). The [third-place classification](third/README.md) determines the next distinct value for every $n\ge15$ and proves a simultaneous tail comparison from $n=16$. The [fourth-place classification](fourth/README.md) settles the following distinct value for every $n\ge15$, including the fork crossover at odd orders and its rank $(2/\sqrt3)n^{1/4}+O(1)$. These packages include editable proofs, independent branch recurrences and complete small-order censuses.

## Two sharp second maxima

The transmission of a vertex is the sum of its distances to all vertices. Let $D_k(T)$ be the sum of the $k$ largest transmissions minus the sum of the $k$ smallest, counting ties with multiplicity. For an $n$-vertex tree, put $m=\lfloor n/2\rfloor$, $c=\lfloor k^2/4\rfloor$, $d=\lfloor(n-k)^2/4\rfloor$ and $u=\lfloor k/2\rfloor$.

**Transmission theorem.** For every $n\ge7$ and $2\le k\le m$, the largest value is $(n-k)c+kd$, attained only by the path. The largest value over nonpaths is smaller by exactly

$$
\min\{n-6,\ c+\mathbf1_{n\equiv k\pmod 2}u\}.
$$

For example, at $n=52$ the gap at $k=4$ is 6, attained by attaching a leaf at the center of a 51-vertex path. At $k=16$ it is 46, attained by moving one endpoint of a 52-vertex path one step inward to make a fork. The proof supplies examples in both regimes without claiming a classification of every runner-up.

For $k=1$ the path shares its maximum with precisely the other trees having a chain of length $\lfloor(n-1)/2\rfloor$ as a branch at some centroid. At $k\ge2$ the only nonpath ties occur at $(n,k)=(6,3)$, for the tripods with arms $1,1,3$ and $1,2,2$. Their $D_3$ is 12.

**Hitting time theorem.** For the simple random walk, sum the larger of the two directional expected hitting times over unordered vertex pairs. For every $n\ge4$, the unique maximizer among nonpaths is the tripod with arms $1,1,n-3$. Its deficit against the path is $2n^2-13n+25$. The [one-page proof](hitting-time.pdf) uses the path comparison for total transmission irregularity and a separate Wiener index estimate.

## Merging two pendant paths

[Proof](merging.pdf) · [Editable source](merging.tex) · [Check](check-merge.py) · [Output](merge-checks.txt)

[Palacios and Petojević](https://doi.org/10.3390/math14142525) treat a leaf and a path of length $b$ when $n\ge2b+2$. Their concluding remarks propose replacing any two pendant paths at a common vertex with one of their combined length. We obtain a quantitative bound with no length restriction. For lengths $a,b\ge1$, write $p=n-a-b-1$ for the number of vertices outside the two arms and their junction. After the replacement,

$$
HT(T')-HT(T)\ge W(T')-W(T)=pab ,
$$

where $W$ sums distances over unordered pairs. Thus the hitting time index strictly increases if the junction has any other neighbor. The proof separates the transmission changes into a nonnegative shift and transfers between symmetric positions on the path. It yields another proof of the path maximum by eliminating one leaf per step.

Run `python3 check-merge.py` to compare the predicted gain with directed hitting times. The checks cover every rooted attachment with up to seven outside vertices and all positive pairs of lengths giving total order at most twelve, allowing duplicate tree shapes, plus ten larger examples. The proof is independent of those checks.

## Attribution and method

[Tamura, Palacios and Petojević, arXiv:2612.03860v1](https://arxiv.org/abs/2612.03860v1), pp. 16–18 and 24, state Conjecture 7.2 for all the $D_k$ and show how it implies Conjecture 7.1 and the path bound for hitting times. They prove $k=1,2$ and check through order 15. The [trureturing dossier](https://www.trureturing.org/research/tamura-palacios-petojevic-conjecture-7-2/) already registers the path inequality as proved. It describes a threshold argument based on comparing charges per vertex on branches. We have not replayed that formalization. We claim no priority for either path conjecture or the implied path optimum for hitting times.

The [new argument](proof.pdf) uses the same centroid and threshold idea. Give the largest and smallest selections opposite signs. An edge with $s$ vertices beyond it contributes $n-2s$ times their total sign. A nonpositive branch can be detached under the conditions on page 2. Two positive branches can be merged using an explicit nonnegative polynomial. Tracking the cost of each operation reduces a putative near-extremizer to a path with a single extra leaf. Accounting for the two selection sizes recovers the parity correction. A direct attempt to merge all branches indiscriminately fails when total signs are negative.

The sharp second maxima are the proposed extensions. Searches for earlier results in the preprint literature and on the web did not locate these refinements. This is no guarantee of priority. No proof assistant or independent human review is claimed.

## Reproduce the checks

The proof of the sharp transmission gap uses a finite calculation through order 51 and an analytic argument from order 52. Run from this directory with a C++17 compiler and Python with SymPy.

```sh
g++ -std=c++17 -O3 check.cpp -o /tmp/tree-gap
/tmp/tree-gap > /tmp/tree-gap.txt
diff -u verification.txt /tmp/tree-gap.txt
g++ -std=c++17 -O3 audit-tree.cpp -o /tmp/tree-gap-audit
/tmp/tree-gap-audit > /tmp/tree-gap-audit.txt
diff -u verification.txt /tmp/tree-gap-audit.txt
python3 identities.py
```

- [Centroid recurrence](check.cpp) implements page 8 of the proof. It optimizes over all labelings, with leaf counts capped at three to separate paths and nonpaths.
- [Second implementation](audit-tree.cpp) roots at a vertex of degree at least three, uses unrestricted subtree sizes, and partitions the children into three nonempty forests. This covers exactly the nonpaths because every nonpath has such a vertex. The edge identity still holds when $n-2s$ is negative, as the total label of the full tree is zero. A direct distance formula supplies the path value. The two programs share the edge identity. Both reproduce all 48 rows of [deficits](verification.txt), with one value per $k$ in increasing order. The second program also compares path and fork hitting times directly for each order using the expected time $2s-1$ to reach the parent from a vertex with a subtree of size $s$.
- [Exact identities](identities.py) expands the merge, extension and quota formulas symbolically, checks all six trees of order six directly and compares the proposed examples by distance sums through order 180. These evaluations supplement the coverage argument.

Compile each manuscript twice with pdfLaTeX to resolve references.

**Next question.** What is the exact second maximum of total transmission irregularity itself? The path bound and the separate second maximum for hitting times do not determine it.
