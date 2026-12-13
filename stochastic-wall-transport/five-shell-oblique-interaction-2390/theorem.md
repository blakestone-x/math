# When the lowest and highest torus shells can interact at rank at most five

## 1. Statement

Write $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$, $e_q(x)=\exp(iq\cdot x)$ and $S_m=\{q\in\mathbb Z^3:|q|^2=m\}$. A field on shell $m$ has Fourier support in $S_m$. Its rank is the dimension of the real span of its values, equivalently of the real and imaginary parts of its Fourier coefficients. Complexify real coefficient spaces with **bilinear** dot product. Two real fields interact if their fixed real spans are not perpendicular, equivalently if some Fourier coefficients have nonzero bilinear product. This is distinct from their pointwise inner product being nonzero.

**Theorem.** Let $P$ be a real unit field on shell 32 in any finite-dimensional real Euclidean space, with $\operatorname{rank}P\le5$. These are equivalent:

1. Some real field $B$ on shell 2467 satisfies $P\cdot B=0$ pointwise but interacts with $P$.
2. There is such a $B$ of unit norm.
3. $P$ has exactly two antipodal frequency pairs $\pm p,\pm r$ and $|p\cdot r|=16$.

In particular the interaction requires rank **four**, and the field in condition 1 need not be assumed unit.

**Four-shell corollary.** A pointwise orthonormal frame on shells $32,33,2466,2467$ in $\mathbb R^8$ cannot have its shell-32 field of rank exactly five. This applies also with a fifth column on shell 441. It does not assert any bound on the other possible ranks, raise the lower bound on the ambient dimension, or exclude every such frame.

The interaction theorem extends the [rank-four shell-32 support method, §§3–5](https://github.com/blakestone-x/math/blob/7d4a22c00bd0fcf4616f6e57e5b4e91c5f3e8ed1/stochastic-wall-transport/five-shell-rank-four-rigidity-2340/theorem.md). We give its full proof, including the rank-five box and full-support arguments. The corollary uses a separate six-coordinate argument at the pinned references in §6.

## 2. The low support census

Write $P_a$ for the coefficient at $a$, with $P_{-a}=\overline{P_a}$. At twice an occupied frequency the unique summand pair is the doubled one by strict convexity. Thus $P_a\cdot P_a=0$, so its real and imaginary parts are nonzero, perpendicular and of equal length. Each occupied antipodal pair spans a real plane. At a nonzero frequency with just one unordered representation by two distinct occupied points, the corresponding coefficients pair to zero by unit norm. Hence a collection of lines (antipodal pairs) participating in no repeated nonzero sum gives mutually perpendicular real planes, also perpendicular to the entire remaining support.

For later use a unit field on a positive shell in at most three real dimensions is a singleton (one antipodal pair). Order its signed support in strictly decreasing generic height, first $a$, last $-a$. At $a+b$ for any intermediate $b$, all other unordered representations use only points earlier than $b$; otherwise one point would have to exceed $a$ or the pair would be unchanged. Inductively all earlier coefficients are proportional to the first and hence mutually perpendicular. Therefore the coefficient at $b$ is perpendicular to the first and is itself isotropic. A totally isotropic space (all pairings zero) lies in its perpendicular and has dimension at most half the ambient complex dimension, so these two vectors are proportional. An intermediate point would put a nonzero vector and its conjugate on this isotropic line, impossible by positivity of the Hermitian norm. This proves the assertion, also for constant positive norm after rescaling.

The low shell consists of the signed permutations of $(4,4,0)$, hence six lines. For any repeated nonzero sum of two points, the two different unordered pairs use four distinct lines. Indeed doubling is unique, a shared signed point gives the same pair, and opposing points across pairs would require $|2a+b|=|b|=|a|$, forcing $b=-a$. Divide the resulting four-point relation by four and reduce modulo two. The number of lines with each zero-coordinate position is even. Since there are just two lines per position, the four must use both lines at each of two positions. They constitute a box: up to permuting coordinates, the eight frequencies are
$$
      \{\pm e\pm f\pm g\},\qquad
      e=(0,0,4),\quad f=(2,2,0),\quad g=(2,-2,0).              \tag{1}
$$
All signs are independent. The [checker](verify.py) also enumerates all line subsets, counting repeated labels by unordered representations including doubles:

| Number of lines | Subsets with no repetition | Subsets with repetitions | Repeated labels in each latter subset |
|---:|---:|---:|---:|
| 1 | 6 | 0 | |
| 2 | 15 | 0 | |
| 3 | 20 | 0 | |
| 4 | 12 | 3 | 6 |
| 5 | 0 | 6 | 6 |
| 6 | 0 | 1 | 18 |

Three lines and four nonbox lines would need six and eight dimensions, respectively. With five lines, one zero-coordinate position occurs on a single line. That line cannot occur in any repetition, so its plane is orthogonal to the other four lines. Its own contribution has constant norm by isotropy and reality. The rest then has constant positive norm in at most three dimensions, impossible by the singleton observation. The remaining possibilities are one or two lines, a box, or all six lines.

## 3. An interacting edge excludes full support

On the full high sphere $S_{2467}$ join distinct $q,r$ if $q-r\in S_{32}-S_{32}$. The checker obtains a matching: 120 isolates and 24 edges, all signed permutations of
$$
           w\pm v,\qquad w=(35,35,3),\qquad v=(2,-2,0).
$$
If $P\cdot B=0$, the restriction of $B$ to each component is separately perpendicular to $P$ as a complexified polynomial: any mixed sum repeated across distinct high vertices would join them. Thus isolates cannot interact and no additional high mode affects any edge equation, even if the actual low support is smaller. If the two fields interact, fix an interacting edge and normalize it as displayed. Let $Z_+,Z_-$ be the orthogonal projections of its two coefficients into the complexification of the real span of $P$. Then
$$
              e_v Z_+\cdot P+e_{-v} Z_-\cdot P=0.
$$
A collision requires low frequencies $l-v,l+v$ with $l\in S_{24}\cap v^\perp$, by their two equal lengths. Consequently
$$
         Z_+\cdot P=e_{-v}L,\qquad Z_-\cdot P=-e_v L,\qquad
         0\ne L,\quad \operatorname{supp}L\subseteq
                    \{(2\sigma,2\sigma,4\tau):\sigma,\tau=\pm1\}.        \tag{2}
$$
Fix an occupied $l=(2\sigma,2\sigma,4\tau)$ of $L$. The coefficients $X=P_{l+v}$ and $Y=P_{l-v}$ are independent: $Z_+$ pairs nontrivially with $Y$ only of the two, and $Z_-$ with $X$ only. This follows since the two translates in (2) have different heights along $v$.

Suppose all six lines are present. Put $a=(4\sigma,4\sigma,0)$ and $A=P_a$. This nonzero coefficient annihilates both $Z_\pm$ by its height zero, so $A,X,Y$ are independent. But the three mixed sums of the frequencies $a,l+v,l-v$ are unique up to order even in the full low shell: each has absolute coordinates $8,4,4$ in some order, forcing the two summands. Hence $A,X,Y$ are pairwise perpendicular and individually isotropic. A totally isotropic space of dimension three is impossible in the complexification of the span of $P$, of dimension at most five. This excludes full support under interaction.

## 4. The box

### 4.1 A unit box cannot have rank five

This part uses only that the box has three independent axes and all eight vertices are occupied. Label the coefficients $X_\epsilon$ by $\epsilon\in\{\pm1\}^3$ in the basis of the three axes. Reality says $X_{-\epsilon}=\bar X_\epsilon$. Let
$$
              G_{\epsilon\delta}=X_\epsilon\cdot\bar X_\delta.
$$
This positive semidefinite Hermitian Gram matrix has rank equal to the real rank of $P$ since the coefficient span is closed under conjugation. Distinct vertices differing in two signs give zero entries: $\epsilon-\delta$ has two fixed doubled coordinates and the third zero, so $\epsilon,-\delta$ form the unique unordered pair. Differing in three signs gives a doubled term, also zero.

Write $\epsilon^i$ for flipping sign $i$. For $\epsilon_i=+1$ and the other indices $j,k$, we have
$$
                G_{\epsilon,\epsilon^i}=a_i\,\epsilon_j\epsilon_k
$$
for some complex $a_i$. Indeed these entries pair opposite vertices of the positive $i$-face. They agree when both other signs are flipped by symmetry of the bilinear product; the two unordered diagonal pairings sum to zero by the norm equation at twice the $i$th axis. The reverse entries are conjugate.

If some $a_i=0$, the entire positive $i$-face is totally isotropic: adjacent pairings and doubles vanish by uniqueness and the diagonals have just vanished. Its span has complex dimension at most two because $\operatorname{rank}P\le5$. The opposite face is conjugate, giving rank at most four.

Otherwise put $b_i=(1-\epsilon_i)/2$ and let the diagonal unitary matrix $U$ have entries
$$
        U_{\epsilon\epsilon}
          =(-1)^{b_1b_2+b_1b_3+b_2b_3}
                              \prod_i(-\bar a_i/|a_i|)^{b_i}.
$$
Then $U^\dagger G U$ is real symmetric with entries $-|a_i|$ on the edges in direction $i$, zero on all other off-diagonal positions: the change of the quadratic sign under an $i$-flip is $\epsilon_j\epsilon_k$. Such a positive semidefinite matrix on this connected cube has nullity at most one. Otherwise choose a nonzero real kernel vector zero at one vertex. Replacing its entries by absolute values can only decrease the quadratic form, so the resulting nonnegative vector also lies in the kernel by positive semidefiniteness. At any zero vertex the kernel equation forces every neighbor to be zero. Connectivity gives a contradiction. Rank at least seven is impossible here. Thus a box under our rank bound always has rank at most four.

### 4.2 The box cannot interact

Write the box as in (1), now without assuming the orientation chosen in §3. An interacting high edge has difference of squared length 32. In the box its half-difference must therefore be $\pm f$ or $\pm g$, since the three axes are perpendicular of squared lengths $16,8,8$. Call this half-difference $v$.

For any face normal to $v$ its coefficient span is either totally isotropic, or of dimension four: only the two opposite pairings may be nonzero and they sum to zero. If nonzero, the four-vector bilinear Gram matrix is nonsingular. If the positive face spans four, so does its conjugate; then the two extreme heights in the edge equation of §3 force $Z_+=Z_-=0$, since each annihilates its entire same-sign face. This contradicts interaction.

Otherwise the faces span totally isotropic spaces $E,\bar E$. Their sum is direct by positivity of the Hermitian norm. They have dimension two each, because together they span the coefficient space of rank at most four, and rank at most three is impossible for this nonsingleton. Thus each is its own perpendicular **within this complexified four-space**. The extreme heights again give $Z_+\in E,Z_-\in\bar E$.

On this four-space apply the operator multiplying $E$ by $e_{-v}$ and $\bar E$ by $e_v$. This is real and orthogonal pointwise: the conjugate factors are reciprocal and only cross pairings matter. The transformed $P$ is unit on the rectangle of the other two axes, with all four signed vertices still present because the two contributing spaces are disjoint. Its two antipodal pairs span the full real four-space by the nonrepetition argument in §2. But the transformed two-term edge with its center removed is the constant $Z_++Z_-$, which must annihilate the transformed field. This gives $Z_++Z_-=0$, impossible by disjointness and interaction.

## 5. Exact remaining alternative and converse

The two distinct low points $l\pm v$ in (2) are not opposite, and their dot product is $24-8=16$. Thus interaction requires two oblique pairs in the only remaining support sizes. Their real planes are perpendicular by §2, so rank is four.

Conversely, orient the representatives $p,r$ of two such pairs to have $p\cdot r=16$. Put $u=(p+r)/2,v=(p-r)/2$. These vectors are integral, perpendicular and of squared lengths 24 and 8. After a signed permutation $v=(2,-2,0)$, so take $w=(35,35,3)$ perpendicular to $v$ with $|w|^2=2459$. In fixed complex coordinates on the two real planes write
$$
          P=e_u(a e_v,b e_{-v}),\qquad a,b>0,\quad a^2+b^2=1 .
$$
This is possible by the orthogonal circle representation from isotropy. Then
$$
                         B=e_w(b e_v,-a e_{-v})
$$
in these planes and zero elsewhere is unit on shell 2467, perpendicular to $P$ and interacting with it. This proves the theorem. $\square$

## 6. Four-shell corollary

Suppose a frame as stated has $\operatorname{rank}P=5$. By the theorem its shell-2467 field $B$ lies in the fixed perpendicular three-space, hence is a singleton by §2. The three lower fields $P,D,Q$ on $32,33,2466$ lie in the fixed six-space perpendicular to its plane. Indeed any field on shell $m$ perpendicular to a singleton on $t$ projects into its plane as a scalar times the singleton's quarter turn; separating the plane components of the Laplace equation puts the multiplier on shell $m-t$, so it vanishes for $m<t$.

Neither $D$ nor $Q$ can be a singleton in this six-space: the same projection rule would put $P$ in four dimensions. They both have rank at least four. The [high-rank argument for the four-shell lower bound](https://github.com/blakestone-x/math/blob/12d0d423987bcc7b69404a42e31e55df68d2554e/stochastic-wall-transport/four-shell-seven-coordinates-2376/high-rank.md) therefore supplies an axial edge of $Q$ isolated for $P,D$, with two independent coefficients spanning a totally isotropic plane. Its hypotheses in that argument are precisely the orthonormal triple $P,D,Q$ in six-space, with ranks $5$ or $6$ for $P$ and at least four for $D,Q$. The first assertion of the [axial edge lemma, §3](https://github.com/blakestone-x/math/blob/12d0d423987bcc7b69404a42e31e55df68d2554e/stochastic-wall-transport/four-shell-seven-coordinates-2376/theorem.md) excludes that edge at rank at least five; this part uses no shell-441 field. This proves the corollary. $\square$

## Reproduction

The [integer checker](verify.py) restores all signed permutations of ordered absolute triples, enumerates all nonempty line subsets and all high-shell neighbors, and tests every orientation of the low triangle, box and converse. The cube sign check is an additional algebraic check, not a numerical eigenvalue calculation. Use Python 3.9+ with assertions enabled:

~~~bash
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

See the [expected output](replay.txt). No formal verification, external review or priority claim is made.
