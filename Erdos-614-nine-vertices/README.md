# The sharp leading constant for nine-vertex windows in Erdős Problem 614

**Further result, 12 December 2026.** The [linear error manuscript](linear-error/README.md) puts the limsup of the error divided by $n$ between $1/3$ and $1/2$. Its [four-graph supplement](linear-error/four-graphs.md) proves the same upper bound for a smaller forbidden family.

**12 December 2026 · Blake Stone with OpenAI Codex · Proposed proof**

[Erdős Problem 614](https://www.erdosproblems.com/614) asks for the fewest edges $f(n,k)$ such that every $k+2$ vertices induce a subgraph containing a vertex of degree at least $k$. We treat $k=7$. Our proposed asymptotic is

$$
\boxed{\binom n2-f(n,7)\sim (n/2)^{4/3}.}
$$

[Proof manuscript](proof.pdf) · [Editable LaTeX](proof.tex) · [Python checks](check.py) · [Reference output](verification.txt)

For a graph $G$ on $n$ vertices call it admissible if no nine vertices induce minimum degree at least two. By complementation the quantity on the left is the largest possible $e(G)$ for admissible graphs.

## Results

- **Upper error.** Every admissible graph satisfies $e(G)\le(n/2)^{4/3}+O(n)$. At $n=2(q^3+q^2+q+1)$ for prime $q$, the symplectic generalized quadrangle gives an admissible graph with $(n/2)^{4/3}+n/3+O(n^{2/3})$ edges. Thus a uniform upper error of smaller order than linear is impossible.
- **Stability.** Let $D=\max\{(n/2)^{4/3}-e(G),0\}$. One can make $G$ bipartite by deleting $O(n+D)$ edges. For each fixed $c>0$, every sufficiently large admissible graph whose edge count is sufficiently close to the asymptotic optimum and whose minimum degree is at least $cn^{1/3}$ is already bipartite. The exact quantifiers are in Theorem 1.
- **Three forbidden graphs.** For any fixed $t\ge2$, excluding just $K_{2,t}$, $C_9$ and the theta with three internally disjoint paths of lengths $2,4,4$ forces the same leading constant. Section 7 gives the upper bound $(n/2)^{4/3}+O_t(n^{7/6})$. The case $t=7$ is a relaxation of the nine-vertex restriction.

## Why the count works

Four- and six-cycles can occur, so paths of length three need not have unique endpoints. The key bound is local. Each six-cycle has at most one opposite pair joined by more than 100 three-edge paths. Two such pairs would supply fresh paths giving a forbidden theta. Mark the two ends of the exceptional pair, or any opposite pair if there is none. Fix a two-edge path centered at a mark. Its complementary four-edge paths must meet each other internally. Specifying a vertex of intersection leaves boundedly many choices by the codegree bound and the unmarked opposite pairs. This gives $O(\sum_v d_v^2)$ six-cycles and a local version valid even when the degrees vary widely.

After controlling the four-cycles and removing low-degree vertices, almost all three-edge paths are unique for their endpoints. Join the corresponding pairs in an auxiliary graph. Three such paths around a triangle would give a nine-cycle unless there is an extra intersection. Counting the intersections bounds the triangles through each vertex, and cutting at a maximum-degree neighborhood gives the factor $1/2$ in the ordered endpoint count. For stability, recoloring each vertex by its neighbors' majority recovers a cut of the original graph. A separate expansion argument rules out even a single internal edge under the stated minimum degree condition.

## Checks

Run `python3 -B check.py` with Python 3.9 or later and ordinary assertions enabled. The tests are independent of the asymptotic proof.

1. For each of the three choices of two opposite pairs in a six-cycle, the program inserts two internally fresh three-edge paths and finds a forbidden nine-vertex set by direct inspection.
2. It checks all 15,504 bipartite graphs on parts of sizes four and five up to relabeling the five-vertex part. For each it counts three-edge path pairs and compares with a separate count of weighted four-cycles and six-cycles. Each six-cycle contributes six unordered pairs of paths when endpoints are ordered. Each four-cycle contributes twice the sum of $d_v-2$ over its vertices.
3. On all 32,768 labeled simple graphs of order six, including graphs with triangles, it checks the crossing-path observation and the local square estimate in Section 7.
4. It constructs the incidence graphs for $q=2,3,5,7$ directly from a symplectic form over the prime field. From each point the endpoints of three-edge paths are exactly the nonincident lines, each reached once.

## Context and limits

[Ma and Tang](https://github.com/QuanyuTang/erdos-614-turan-reduction) give the finite-family Turán reduction. The order of growth for $k=7$ appears in [Erdős Problem a Day](https://erdosproblemaday.com/day/614-induced-min-degree-turan) and in [Shmalo's December 2026 abstract](https://aixiv.online/abs/2612.03601), which also reports constants for $k=3,5$. A follow-up check of [Shmalo’s v1 source, Section 3](https://github.com/yspennstate/erdos614/blob/a122a23fdf0e7046beb768b16292589263094e1e/erdos614.tex) confirms the order for $k=7$ there. See also the [archive](https://doi.org/10.5281/zenodo.25072443). We make no priority claim. [Keevash, Sudakov and Verstraëte](https://arxiv.org/abs/1107.4715) give relevant stability and exact theorems when all short even cycles are excluded. [Liu and Yang](https://doi.org/10.1137/21M1408439) give an order bound for generalized theta graphs.

The exact value of $f(n,7)$ and the general problem remain open in this work. A sharper next target is whether the upper error is at most $(1/3+o(1))n$.
