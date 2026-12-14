# Extreme tournament scores on twelve-cycles

**14 December 2026 · Internal adversarial review · PASS in the stated scope**

I found no blocking mathematical error in the frozen draft. The coefficient 16 survives. The new bound is on the fraction of bad twelve-cycles in the specified split graphs. It tends to zero. There is no new fixed-fraction theorem, no change to the limsup interval $[2/5,11/20]$ and no new upper estimate on $g(n)$ in place of checkpoint 18.

I reviewed the draft against base commit 2a082ee200de011904d69098308e9e36b9e30ad5. The SHA-256 digests are

| File | SHA-256 |
|---|---|
| README.md | 8b9611d3f81f758488bc68a8936ca7805b02ac0f92868f2894d17448c9a50854 |
| proof.tex | a6ea2d039a9b00ac21cb139d0d1b7409ba6056c1589993a80fc44941aff2ae0e |
| proof.pdf | 869d951e8edee2c76d451626490de2ef4a3128a09c431d37d5b88f404af42c6f |
| check.py | aacac0d28ea2f489ebcbc56c33450340a4607f4944cfacf8bb270bc5dcd19d15 |
| verification.txt | 9ae466c39c92dfbe5cd9e0a8416eaf4209fee6ef27c46ea3201c47ba31d43125 |

## Graph hypotheses and inherited inputs

The [UCSD statement](https://mathweb.ucsd.edu/~erdosproblems/erdos/newproblems/SparseInducedSubgraphs.html) asks for every induced set of $k+2$ vertices to have maximum degree at least $k$. At $k=13$, complementary degrees sum to 14. A fifteen-vertex subgraph of minimum degree two survives taking its induced closure, so omitting “induced” in the forbidden configuration is harmless. Admissibility belongs to the original graph. The paper uses clean arcs and branch multiplicities on copies, with the forbidden configurations checked on original labels as in the earlier proofs.

I used the inherited split-degree and walk estimates from linear-error §§02–06, the completion and cycle counts from twelve-cycles §§01–03, and the adjacent-mark formula from adjacent §§08–11. I checked their hypotheses and normalizations here. This review does not independently reprove these three upstream analyses. In particular the factor 24 counts both orientations and all starts, whereas an expectation for one position is multiplied by 12. The definitions of a good arc agree with pressure §§01–02. In arc-frontier §01 a repeated trim forces the common extension, so a free arc is on only one clean ten-cycle.

Write $B=nd^4$. The first-position failure probability is at most $\eta$. Its estimate $1-E/B+O(d^{-1/2})$ and the inequality $P_4-E\ge12C_1+2S-20J_{\rm dirty}$ imply $S+F=O(B/t)$ in the restricted regime. The restriction $\eta\le16/t$ loses nothing. Counting internal arrows in a low-score set of size $h$ gives $h(h-1)/2-f\le uh$. This yields the claimed $R_0$ and selected square mass. Selection by both scores is reversal invariant. The prefix bound for marks applies with parameter $\min(u,d^{1/5})$, since the outgoing sum is at most the starting degree. Reversal and trim uniqueness provide all the distinct marks required for adjacent §§08–11. Capping costs $O(B/\sqrt d)$ by Cauchy–Schwarz on the degree variance.

I also checked occupancy §§02–04 and variance §§02–03, 07. In a transitive triple the two reconstructed branches at the reverse prefix are distinct because $p_i\ne p_j$. In clipped-scores §03 two common incidence neighbors are impossible, so they recover $P_k$. The three factors sum for fixed $(c,p_k,y_k)$ to $O((L^2/(ud))^3)$ by summing first over $y_j$, then $p_i,p_j$. Thus $Z=O(nd^5/u^3)=O(Bt^{3/5})$. The paired-arrow involution is on all arrows. Restricting actual arrows to selected endpoints loses at most $2R_0$ weight, giving

$$
\sum_{\mathcal M} l w_A \le 2\sum e+4R_0+2F+S.
$$

Using only the paired arrows internal to the selection without this error would require further justification. Similarly $h_A$ need not equal $i'$. Only the positive part of $i'-h_A$ matters for the upper bound, and unselected paired heads cost at most $R_0$ incidences. The excess inequality follows from $\sum (b_j-1)_+^2\le h(h-1)$ on the columns of the $h$ large rows. Summing over all prefixes is legitimate because $k_T\le L$, the number per starting vertex is at most $L^3$, and $\sum(D_x-t^3)_+\le d^{-2/3}\sum(D_x-d)^2$. The omitted-start errors are $O(B/t^2)$. This recovers the induced score bound.

## Marking, arrow deletion and a common completion

For the marked inequality subtract the tournament charges first. Internal tournaments cost $\binom{a_0}2+\binom{b_0}2$, and the unwanted directions at unmarked vertices are paid in full. Only after this relaxation may the unmarked graph be cloned without preserving its tournament. The per-vertex contribution within either of two nonadjacent twin classes is constant and there are no edges between them. Copying the better class preserves transitive-triple exclusion. Another twin class cannot split, and the sum of squares strictly grows. Thus the quotient has at most three vertices. A common out-neighbor forces independence, giving the loss $gx$ and the upper bound $x(a_0-x)+\binom x2$ on internal edges in $A$. The reverse argument applies to $B$, including an empty unmarked part.

With $z_j$ the deviations of the three class sizes from the displayed center, the square loss in $e_C+mc_1$ is exactly $\sum z_j^2/2\ge(g-m)^2/4$. For $0\le g\le m$ the two clipped squares combined with factor $1/2$ are at most $(1-g/m)^2(m^2+(a_0-b_0)^2)/4$ when $m>0$. For $g>m$ they vanish. This proves the claimed inequality even before using the full imbalance penalty.

Fix one completion and mark sides before sampling. An arrow charge in the sampled tournament requires both endpoints regardless of retention or deletion. The expected charge is $\sigma^2P_T$. Three independent arrow trials on three sampled vertices give expected triple count $\sigma^3z$, including repeated numerical weights. Deleting a set consisting of one chosen arrow per triple can only destroy triples. After division by $\sigma^2$, the exact allowance in the marked estimate using folded scores is

$$
(1-\sigma)(l/3+m/2)/\sigma +\sigma z.
$$

Vertex deletion charged at the sampled order would introduce an additional term of order $\sigma^2 lz$. Even on charts of size comparable to $t$ the aggregate available estimate for that term is only $O(B)$. Arrow deletion resolves this loss while keeping all sampled marks. The variance estimate uses the same completion. The tangent to $(4e^2/l-le)/3$ at $5l^2/16$ gives the claimed $1/96$ offset after comparison with the cyclic triangle count. Both inequalities hold for every chosen completion, so their maximum is available.

## Score comparison and independent exact arithmetic

Splitting $k$ small folded scores by charge side gives a sum at least $k^2/(4l)$ with the half units. Taking a minimum over cut positions proves the integrated comparison for clipped linear functions and hence for nondecreasing concave functions. The mesh loss in the mark fraction is at most $1/(12l^2)$. At the maximizing cut one gets $b\ge r/4$ and $3b=1-2r$, including $r=0$. On $[0,b]$ the cubic second derivative is at least $19/6$, making $g$ concave. For $b<1/4$ clipping $g$ above zero gives a nondecreasing concave minorant with the constant continuation. Both chord tests are needed because the midpoint sign can change. The four polynomial tests below use direct rational expansion after cancellation, with all 26 coefficients positive.

For $2\le a\le23/10$, $E''\le a^2/4-7/6$ wherever smooth and the slope jumps down at a cap. Thus the cost of interpolation in $r$ is at most $L_0R^2/8$. The variance expression for $r\ge R$ is nondecreasing once the lower endpoint test passes. On the tail $p\ge1/a$ the derivative of $v-h_a$ is $(a^2/2-1)(1-2p)\ge0$. The manuscript's interval bounds use positive numerators and the correct endpoints.

My alternate mesh used a different inequality. For $p\le1/a$ the expression $A=-1+3/(2a)+a^2p(1-p)^2/2$ is convex in $a$. Its tangent at the cell midpoint, minimized over both endpoints, lower-bounds that piece. For the late comparison, if $p\ge1/\alpha$ the true minorant is constant in $p$ throughout the cell, so use the cap at $\alpha$. Otherwise take the smaller of that cap and the tangent bound plus $v$. Extending the first polynomial piece even where the cap is forced gave a negative lower margin in my initial test. This was a loss in my test, corrected by using the forced cap. Quadratically spaced panels then gave these minima, each strictly above $1/5000$.

| Range | Cells | Panels | Minimum marked margin | Minimum variance margin |
|---|---:|---:|---:|---:|
| $[2,23/10]$ | 487 | 97 | 0.00061286018 | 0.00030119242 |
| $[23/10,6]$ | 643 | 101 | — | 0.00257509139 |

The author's checker separately matched verification.txt byte for byte. My independent tests also maximized the edge count of a transitive-triple-free subgraph inside every tournament through order five, then checked all 33,866 mark subsets. Sampling all 64 tournaments on four vertices contributed 7,232 weighted outcomes with zero, repeated and unit weights. The finite diagnostics support the implementation. The cloning and expectation proofs establish the unbounded statements.

## Incomplete and large charts

For $l\le200t$ completion modifies at most $2f$ directed score entries counted with multiplicities. Half shifts add $l$ units, so the bounded Lipschitz cost is $O((2f+l)/t)$. At $l=1$ the comparison remains valid. At $l=0$ omit the chart. For $l>200t$ and $f\le l^2/1000$, the proportion below $l/16$ in either direction is at most $1/4+2/l+2/\sqrt{500}<1/2$. On the remainder $X,Y>12$ and $X+Y\ge a/8$. The lower bound $18a-26$ there gives an overall mean at least $9a-14>7a/3$. For larger $f$, $f/t$ absorbs the $O(l^2/t)$ deficit. This avoids extending the compact Lipschitz argument or assuming near-completeness of each chart.

Since $\sigma=1/u$, both $S/\sigma$ and $\sigma Z$ are $O(B/t^{1/5})$. The sum of $z/l$ is bounded by $uS+Z/u$ by splitting at $u$. The extra $1/t$ gives the required total error. The pointwise inequality $J(a)\ge(2-w)(a-2)$ cancels the paired weights and leaves $2\sum(2-w_A)\ge4\sum l^2/(3t)-O(B/t^{6/5})$. The square mass is $2B+O(B/t^{1/5})$. Multiplication by $12/B$ after halving gives $16/t-O(t^{-6/5})$, equivalent to $16d^{-1/3}-O(d^{-2/5})$.

## Independent replay

The following stand-alone checker uses Python 3 and SymPy. Only the displayed decimal diagnostics use floating point.

~~~python
from fractions import Fraction as Q
from sympy import symbols, cancel, Poly, factor

b, w = symbols("b w")


def U(x):
    return (Q(9, 4) - 2 * x) * (Q(1, 3) - x) ** 2


def v(x):
    return (x - Q(1, 2)) ** 2


lam = 1 - U(b) / v(b)
D = lam * (1 - 3 * b) ** 2 / 12 - (1 - lam) / 96


def g(p):
    return lam * (b - p) + (1 - lam) * v(p) - U(p)


proof = [
    (
        (Q(27, 32) * b * (1 - b) ** 2 - (Q(1, 2) - U(b)) ** 3) / (1 - 3 * b) ** 2,
        Q(1, 16),
        Q(1, 3),
        7,
    )
]
for k in [0, 1]:
    proof.append((v(b) * (D + b * (g(0) + 2 * k * g(b / 2)) / 2), Q(1, 11), Q(1, 4), 6))
proof.append((v(b) * D / (1 - 3 * b) ** 2, Q(1, 4), Q(1, 3), 3))
for f, lo, hi, m in proof:
    r = Poly(cancel(f), b)
    assert r.degree() <= m
    P = Poly(cancel((1 + w) ** m * r.as_expr().subs(b, (lo + hi * w) / (1 + w))), w)
    print("degree", P.degree(), "least coefficient", min(P.all_coeffs()))
    assert min(P.all_coeffs()) > 0 and P.degree() == m
c, R = Q(47, 200), Q(3, 10)


def seq(a, b, n):
    return [a + (b - a) * Q(j, n) ** 2 for j in range(n + 1)]


def testing(early, n, k):
    s, t, end = (Q(2), Q(23, 10), R / 2) if early else (Q(23, 10), Q(6), Q(1, 2))
    nodes = seq(0, end, k)
    samples = [(x, x * (1 - x) ** 2, v(x)) for x in nodes]
    out = []
    for i in range(n):
        a = s + (t - s) * Q(i, n)
        d = a + (t - s) / n
        m = (a + d) / 2
        h = (d - a) / 2
        assert h > 0
        const = -1 + 3 / (2 * m)
        sq = m * m / 2
        der = 3 / (2 * m * m)

        def lower(y):
            return const + sq * y - h * abs(m * y - der)

        q = 1 / a
        Hcap = v(q) + (a - 2) ** 2 / (2 * a)
        if early:
            Ac = lower(c * (1 - c) ** 2)
            gc, hc = Q(1, 3) - c + Ac, v(c) + Ac
            W = min(Hcap, hc)
            M = min((a - 2) ** 2 / (2 * a), Ac)
            cost = max(Q(0), d * d / 4 - Q(7, 6)) * R * R / 8
            assert M >= cost
        oldp = 0
        h0, g0 = Q(0), Q(0)
        esum, hsum = Q(0), Q(0)
        for p, y, z in samples:
            val = lower(y)
            if early:
                G = min(gc, Q(1, 3) - p + val)
                H = min(hc, z + val)
                esum += (G + g0) * (p - oldp)
                g0 = G
            else:
                H = Hcap if a * p >= 1 else min(Hcap, z + val)
            hsum += (H + h0) * (p - oldp)
            oldp, h0 = p, H
        if early:
            assert h0 >= W
            out.append(
                (esum - R * R / 3 + (1 - R) * M - cost, hsum + (1 - R) * W - Q(1, 96))
            )
        else:
            out.append((hsum - Q(1, 96),))
    for vals in zip(*out):
        print(n, k, min(vals), "at", vals.index(min(vals)), "decimal", float(min(vals)))
        assert min(vals) > Q(1, 5000)


testing(True, 487, 97)
testing(False, 643, 101)

from itertools import combinations

for n in range(1, 6):
    E = list(combinations(range(n), 2))
    counts = outcomes = 0
    for code in range(1 << len(E)):
        orient = [(i, j) if code >> k & 1 else (j, i) for k, (i, j) in enumerate(E)]
        jv = [sum(b == i for a, b in orient) for i in range(n)]
        av = [min(j, n - 1 - j) for j in jv]
        TT = []
        for tr in combinations(range(n), 3):
            fs = [k for k, (a, b) in enumerate(orient) if a in tr and b in tr]
            if len({orient[k][1] for k in fs}) < 3:
                TT.append(sum(1 << k for k in fs))
        best = max(s.bit_count() for s in range(1 << len(E)) if all(s & t != t for t in TT))
        for marks in range(1 << n):
            m = marks.bit_count()
            fees = sum(f for k, f in enumerate(av) if marks >> k & 1)
            assert 6 * best <= 2 * (n * n - m * (n - m)) + 6 * fees + 3 * m
            counts += 1
        if n == 4:
            # sigma=2/5, weights in {0,1/3,2/3,1}, all vertices marked
            weights = [(code + k) % 4 for k in range(len(E))]
            sums = [0] * 6
            for sm in range(1 << n):
                size = sm.bit_count()
                vp = 2**size * 3 ** (n - size)
                active = sum(
                    1 << k for k, (a, b) in enumerate(orient) if sm >> a & 1 and sm >> b & 1
                )
                charges = sum(
                    (jv[a] > n - 1 - jv[a]) + (jv[b] <= n - 1 - jv[b])
                    for k, (a, b) in enumerate(orient)
                    if active >> k & 1
                )
                edge = active
                while True:
                    mass = vp
                    for k, t in enumerate(weights):
                        mass *= (t if edge >> k & 1 else 3 - t) if active >> k & 1 else 3
                    tri = [t for t in TT if edge & t == t]
                    left = edge
                    for t in tri:
                        left &= ~(t & -t)
                    assert all(left & t != t for t in TT)
                    assert 6 * left.bit_count() <= 2 * size * size + 6 * charges + 3 * size
                    for i, h in enumerate(
                        [1, edge.bit_count(), len(tri), charges, size, size * size]
                    ):
                        sums[i] += h * mass
                    outcomes += 1
                    if edge == 0:
                        break
                    edge = (edge - 1) & active
            W = Q(2, 5)
            from math import prod

            z = sum(
                prod(Q(t, 3) for k, t in enumerate(weights) if tr >> k & 1) for tr in TT
            )
            assert [Q(x, 5**n * 3 ** len(E)) for x in sums] == [
                1,
                W * W * sum(weights) / 3,
                W**3 * z,
                W * W * sum(av),
                W * n,
                W**2 * n * n + W * (1 - W) * n,
            ]
    print(
        "order",
        n,
        "tournaments",
        1 << len(E),
        "marked checks",
        counts,
        "sampling outcomes",
        outcomes,
    )
~~~
