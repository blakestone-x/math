# Parity-dependent height bounds for positive Hankel alphabets

Let \(c\) be the paperfolding-derived sequence from
[Cora and Jeffrey Shallit's construction](https://arxiv.org/html/2612.10148v1).
Their eight-letter existence theorem and the constant-coefficient
height refinement in [batch 738](Fathom-proof-batch-2026-12-09-738utc.md)
are the starting points.

In the parity-dependent lift family defined below, the optimal
largest positive letter is **334 at eight letters**, **232 at ten**,
and **229 at twelve**. The minimum unrestricted alphabet size is not
settled here. The new constructions trade more letters for smaller
positive integers.

## The all-order lift

Take distinct primes \(p,q\equiv3\bmod4\), let \(M=p^2q^2\), and
write \(E,O\) for index parity. Start with
\[
 d_j=u_{\operatorname{par}(j)}c_j+
     v_{\operatorname{par}(j)}c_{j+1}.
\]
Both \(u\)'s are \(p\)-units and multiples of \(q\); both \(v\)'s
are \(q\)-units and multiples of \(p\). Additionally require
\(v_p(v_E)=1\) and \(v_q(u_O)=1\). Independently replacing every entry
by a positive representative modulo \(M\) preserves nonvanishing
of every shifted Hankel determinant.

To prove this, first take the auxiliary \(x_j=A c_j\) for even
\(j\), \(x_j=B c_j\) for odd \(j\), with \(A,B\) units at the prime
under consideration. At an even shift, carry out the parity
permutation and alternating sign changes of the Shallits'
Proposition 4. For even order the blocks are
\[
 \begin{pmatrix}A J&B N\\ B N&-A J\end{pmatrix}.
\]
Here \(J\) is all ones and \(N\) is the paper's auxiliary Hankel
matrix. As in that proposition, \(\det(N+zJ)\) is a nonzero
polynomial of degree at most one over the prime field.
Switching the two block columns and using \(\omega^2=-1\)
gives factors proportional to its values at \(\pm\omega A/B\),
which lie outside the prime field. Thus all even orders are units.

For odd order \(2m+1\), the same transformation replaces \(N\)
by a rectangular \((m+1)\)-by-\(m\) block. Put \(K=[\mathbf1\mid N]\).
The matrix factors through \(\operatorname{diag}(K,I_m)\)
and its transpose, with middle matrix
\[
 \begin{pmatrix}A&0&0\\0&0&B I_m\\0&B I_m&-A J\end{pmatrix}.
\]
Up to sign its determinant is \(A B^{2m}(\det K)^2\).
If singular modulo the prime, the determinant is divisible by
its square. The leading even-order minor makes the kernel
one-dimensional. A vector in \(\ker K^\mathsf{T}\) gives a
kernel vector supported only on the larger parity block.
The permutation and signs used above do not change this support.

For even shift \(s\) modulo \(p^2\), take \(x_j=u_{\operatorname{par}(j)}c_j\)
as the dominant word. If its matrix is singular modulo \(p\),
a nonzero kernel vector \(w\) is supported on even row indices.
Within \(w^\mathsf T P w\), the perturbation \(P\) after removing
\(p\) is therefore the forward-shifted matrix of \(x\), multiplied
by the nonzero scalar \((v_E/p)/u_O\) modulo \(p\).
The forward argument in Lemma 5 of the preprint gives a nonzero
quadratic form: it is the product of the last entry of \(w\)
and the next row applied to \(w\), both nonzero by the neighboring
even-order minors. For odd \(s\) modulo \(q^2\), use
\(x_j=v_{\operatorname{par}(j-1)}c_j\) at even shift \(s+1\).
The original indices in the supported perturbation block are
odd. Its perturbation after removing \(q\) agrees on the kernel
quadratic form with the backward shift of \(x\), scaled by the
nonzero \((u_O/q)/v_E\). Lemma 5's backward argument uses the first
entry and the preceding row, again both nonzero. Its required
even shifts are \(s+3,s-1\), valid also when \(s=1\).

For either prime, the adjugate in the singular case is a nonzero
multiple of \(ww^\mathsf T\). Since the dominant determinant is
zero modulo the prime square, the first-order determinant
expansion gives exactly one prime factor. The nonsingular cases
stay units. These are congruences for all orders and shifts,
not claims inferred from the finite replay.

## Exact optimum in this family

The even index pair types are \((\pm1,0),(\pm1,\pm1)\); the odd
ones are \((0,\pm1),(\pm1,\pm1)\), with independent signs in
the two-coordinate pairs. Each type occurs and no other type
is possible by the source recursion. Thus least positive codes
are the sets
\[
 E=\{\pm u_E,\ \pm(u_E+v_E),\ \pm(u_E-v_E)\},\qquad
 O=\{\pm v_O,\ \pm(u_O+v_O),\ \pm(u_O-v_O)\}\pmod M.
\]
Reducing modulo \(p\) and \(q\) separately distinguishes the
coordinate values \(-1,0,1\) in each code, so each set has six
distinct nonzero residues. The four one-coordinate codes
cannot overlap across the sets or with two-coordinate codes.
An eight-letter union forces all four two-coordinate codes to
overlap. Independently flipping the signs of \(u_O,v_O\) does
not affect \(O\); do so to match \(u_E\bmod p,v_E\bmod q\).
Now code equality matches signs separately in each coordinate,
so equality for the sum and difference codes gives \(u_O=u_E\)
and \(v_O=v_E\) modulo \(M\) (2 is invertible). This reduces the
eight-letter case to batch 738.

Every alphabet here contains a nonzero signed residue pair,
forcing a largest positive representative at least \((M+1)/2\).
For prime pairs other than \(3,7\), \(M\ge1089\), so none can
beat the stated minima. With \(p=3,q=7\), reducing coefficient
pairs modulo 441 leaves 3,528 even pairs yielding 882 distinct
sets, and 4,536 odd pairs yielding 1,134 distinct sets.
The [finite verifier](../verify/hankel-parity-height-744.js)
checks all 1,000,188 unions of distinct sets.

| Size | \(u_E,v_E,u_O,v_O\) | Least positive alphabet |
|---:|:---|:---|
| 8 | \(112,219,112,219\) | \(107,110,112,219,222,329,331,334\) |
| 10 | \(217,6,7,216\) | \(209,211,216,217,218,223,224,225,230,232\) |
| 12 | \(217,3,7,219\) | \(212,214,215,217,219,220,221,222,224,226,227,229\) |

Least positive representatives minimize height for any chosen
coefficient tuple. Because additional representatives can only increase
the number of distinct positive values or the height, the optimization
also bounds arbitrary choices at these alphabet-size budgets: an
alphabet with \(k\) values maps to at most \(k\) least residues.
The verifier separately tests 32,400 prime-square determinants and
compares 1,260 of them with exact integer Bareiss determinants.
