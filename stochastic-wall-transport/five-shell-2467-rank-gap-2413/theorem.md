# A rank gap for unit torus eigenfields on shell 2467

On $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$ write $e_x(t)=\exp(i x\cdot t)$ and $S=\{x\in\mathbb Z^3:|x|^2=2467\}$. Rank means the dimension of the fixed real span of the values, equivalently the real span of the real and imaginary parts of the Fourier coefficients.

**Theorem.** A real unit field with Fourier support in $S$ cannot have rank five. In particular every such field in $\mathbb R^5$ lies in a fixed real subspace of dimension at most four.

The conclusion concerns one field on the specified shell, not the number of coordinates required by a multi-column frame. We use the maximal active face idea from the [four-coordinate support lemma](https://github.com/blakestone-x/math/blob/8adbe4bd568067d88e451a38f747c9cf1cdbe076/stochastic-wall-transport/five-shell-rectangular-2467-2350/theorem.md) and the box argument of [§4.1 of the low-shell interaction proof](https://github.com/blakestone-x/math/blob/7dd384df92766eb65bfa2706faa440d1a968c9d4/stochastic-wall-transport/five-shell-oblique-interaction-2390/theorem.md). The proof here includes both arguments. The extra dimension is handled by a test for isotropic projections onto a nondegenerate complex four-space.

## 1. A nondegenerate face

Assume rank five and work in the real five-space spanned by the field. Write it as $\sum_{x\in S}B_x e_x$, where $B_{-x}=\bar B_x$. Use the **bilinear** dot product on the complexification. Each $B_x$ is isotropic: the norm equation at $2x$ has only its doubled term by strict convexity. A nonzero coefficient and its conjugate thus span a real plane after complexification. If every pairing between distinct nonopposite frequencies vanished, these real planes would be mutually perpendicular and the rank even.

Choose a nonzero sum $n=a_1+a_2$ of largest Euclidean length among those with $B_{a_1}\cdot B_{a_2}\ne0$. Cancellation in the norm requires a different unordered pair $a_3+a_4=n$ with nonzero product. Put $A_i=B_{a_i}$ and $L=|n|^2$. The four distinct points are on the plane $x\cdot n=L/2$. Every cross sum other than $n$ on that plane has projection $n$ onto its normal line but is not $n$, so it is strictly longer. Thus the four-vector bilinear Gram matrix has two blocks
$$
 \begin{pmatrix}0&\lambda\\ \lambda&0\end{pmatrix},\qquad
 \begin{pmatrix}0&\mu\\ \mu&0\end{pmatrix},
 \qquad \lambda\mu\ne0,
$$
on indices $1,2$ and $3,4$. Hence $E=\operatorname{span}_{\mathbb C}(A_1,A_2,A_3,A_4)$ is nondegenerate of dimension four. Its perpendicular in $\mathbb C^5$ is a nondegenerate line, containing no nonzero isotropic vector. Any further point $x$ with $x\cdot n\ge L/2$ would have all four products zero by the same longer-sum rule (equality $x+a_i=n$ would put $x$ among the four). So its coefficient vanishes. By conjugation the opposite cap is likewise excluded.

Call $C=\{\pm a_1,\ldots,\pm a_4\}$ the core. It has eight points. They are exactly the vertices of a box with independent signs on the three half-axes
$$
                  n/2,\quad (a_1-a_4)/2,\quad (a_1-a_3)/2.
$$
Indeed the common midpoint gives the four combinations on the positive face; equal lengths give perpendicularity, and the points are distinct so the axes are nonzero. All are integral since points of $S$ have three odd coordinates by reduction modulo eight. Every extra supported point must lie in the open strip $2|x\cdot n|<L$.

## 2. Necessary pairings and the one-dimensional remainder

Start with $U$ equal to the core plus all shell points in the strip. In what follows $U$ always contains the true signed support if the chosen face occurs. For distinct nonopposite $x,y\in U$ say their pairing is **possible** if

* $|x+y|^2\le L$, and
* a different unordered pair of distinct points in $U$ also sums to $x+y$.

Both conditions are necessary for a nonzero product, by maximality and cancellation in the norm equation. A doubled term cannot help. No multiplicity-two assumption is made. For $x\in U\setminus C$ put
$$
                I_U(x)=\{i: (x,a_i)\text{ is possible}\}.
$$
An occupied extra has $I_U(x)\ne\varnothing$: otherwise $B_x$ would be isotropic in $E^\perp$. Delete both $x,-x$ whenever either list is empty, and repeat simultaneously until stable. This preserves every actual support with this face, since the negative point of an occupied point is occupied too.

The [integer check](verify.py) gives the following fact on every stable set, still denoted $U$:

**Diagonal test.** For each $x\in U\setminus C$, the list $I_U(x)$ contains neither both indices $1,2$ nor both indices $3,4$.

This forces every actual extra coefficient to lie in $E$. Indeed, write $v_i=B_x\cdot A_i$. The bilinear projection onto $E$ exists by nondegeneracy and has square
$$
                 2v_1v_2/\lambda+2v_3v_4/\mu=0
$$
by the inverse Gram matrix and the diagonal test. Since $B_x$ itself is isotropic, its remainder in the nondegenerate line $E^\perp$ is isotropic, hence zero. The same applies to $B_{-x}$, so $B_x\in E\cap\bar E$.

If $E=\bar E$, all core coefficients and all extras lie in $E$, contrary to rank five. Otherwise $E$ and $\bar E$ are distinct hyperplanes in $\mathbb C^5$, so $J=E\cap\bar E$ has complex dimension three. It is invariant under conjugation and nondegenerate: a vector annihilating $J$ and belonging to $J$ would annihilate its own conjugate. Therefore in $J$ two nonzero isotropic vectors with zero product must be proportional. Otherwise they would span a totally isotropic two-plane contained in its own perpendicular in dimension three.

## 3. One extra at a time

For each pair of possible extras $\pm x$ in the stable set, suppose it is occupied. Keep the core and $\pm x$. For every other possible extra pair $\pm y$, test **all four** choices $p=\pm x,q=\pm y$. Delete $\pm y$ if any choice satisfies both
$$
        (p,q)\text{ is not possible in }U,\qquad
                          I_U(p)\cap I_U(q)=\varnothing .
$$
Use the same stable $U$ for this whole round, and denote the resulting set by $V_x$.

Indeed, if both signed points were present, the first failure forces their product zero. Their coefficients belong to $J$ and so are proportional by §2. But then their actual sets of nonzero products against the four $A_i$ are identical and nonempty, contradicting the disjoint lists. Thus $V_x$ still contains every true support for which $\pm x$ occurs.

The second finite check is that **both** $I_{V_x}(x)$ and $I_{V_x}(-x)$ are empty in every trial, now recomputing possible pairings within $V_x$. By §2 this rules out the hypothesized extra. Every extra pair is tried, without assuming any of the other extras present or absent. Hence only the box remains.

## 4. A unit box cannot have rank five

Label its coefficients by $\epsilon\in\{\pm1\}^3$ in the basis of the three half-axes, writing $X_{-\epsilon}=\bar X_\epsilon$. The Hermitian Gram matrix
$$
                       G_{\epsilon\delta}=X_\epsilon\cdot\bar X_\delta
$$
is positive semidefinite and has rank five under our assumption. Its off-diagonal entries vanish except along single-sign flips: two signs changed give a unique unordered pair at the corresponding nonzero sum, three give a doubled term. For a flip $i$ starting at $\epsilon_i=1$, the entries are
$$
                  G_{\epsilon,\epsilon^i}=c_i\,\epsilon_j\epsilon_k,
                            \qquad \{i,j,k\}=\{1,2,3\}.
$$
These are the two opposite-corner products on the positive $i$-face. They are equal under simultaneously flipping the other two signs by symmetry of the bilinear form, and opposite under a single such flip by cancellation at twice the $i$th half-axis.

If some $c_i=0$, the positive $i$-face is totally isotropic: adjacent products and doubles vanish by uniqueness and its diagonal products are zero. Its span has dimension at most two, since a totally isotropic space in five dimensions lies in its perpendicular. The conjugate face adds at most two, impossible.

If every $c_i\ne0$, put $b_i=(1-\epsilon_i)/2$ and use the diagonal unitary
$$
       U_{\epsilon\epsilon}
          =(-1)^{b_1b_2+b_1b_3+b_2b_3}
                         \prod_i(-\bar c_i/|c_i|)^{b_i}.
$$
The matrix $U^\dagger G U$ is real symmetric with negative entries $-|c_i|$ on direction-$i$ edges and all other off-diagonal entries zero: the ratio of the quadratic signs across an edge is $\epsilon_j\epsilon_k$. On the connected cube such a positive semidefinite matrix has nullity at most one. Otherwise a nonzero real kernel vector could be chosen zero at one vertex. Taking entrywise absolute values cannot increase the quadratic form, so the resulting nonnegative vector also lies in the kernel by positive semidefiniteness. At each zero the kernel equation forces all neighbors zero, impossible by connectivity. This gives rank at least seven, the final contradiction. $\square$

## 5. Census and reproduction

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The checker scans both signs of the first two coordinates up to the integer square-root bound, keeping both signs of every exact remaining square root. On the 168 shell points it groups all unordered pairs of distinct nonopposite points by sum. For each sum take every two different pairs. This gives 2,358 rows before normalizing the sum to sorted nonnegative coordinates, and 172 after. Signed coordinate permutations preserve the shell and all tests. Within each normalized sum every unordered choice of two pairs is retained: the criteria are unchanged by interchanging pairs or reversing their endpoint orders. The checker uses zero-based indices internally.

The initial simultaneous deletions take zero, one or two strict rounds in 6, 123 and 43 rows respectively.

| Stable signed size | 8 | 12 | 16 | 20 | 24 | 28 | 32 | 36 | 40 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Rows | 94 | 18 | 25 | 7 | 14 | 3 | 7 | 1 | 3 |

All 932 signed extras across the rows pass the diagonal test. All 466 antipodal trials fail the recomputed pairing test in §3. The replay includes the signed-size histogram after the trial deletions and a digest of the normalized sums, faces, stable extras and surviving extras for each trial. These exact arithmetic checks supplement the analytic argument; they are not formal verification.
