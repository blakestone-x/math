# A positive-unit Hankel alphabet and the mod-3 norm criterion

Let $d_s$ be Fred Lunnon's Dakota sequence on $\{-1,0,1\}$. For $\phi=(1+\sqrt5)/2$, the infinite word $a_s=\phi+d_s$ has all shifted Hankel determinants nonzero. Its alphabet is exactly
$$
                  \{\phi^{-1},\phi,\phi^2\},
$$
three positive algebraic units in arithmetic progression. More strongly, every shifted Hankel determinant is an algebraic integer of norm relatively prime to 3. This construction uses [Claudemir Cavalcante's certified Dakota word](https://zenodo.org/records/22253667); irrational offsets were already covered there. The new scope here is the explicit unit alphabet, the norm condition, and the classifications below, not an integer-alphabet solution.

## Exact norm criterion over number fields

For each shift $s$ and order $n$, write
$$
 P_{s,n}(X)=\det(X+d_{s+i+j})_{0\le i,j<n}\in\mathbb Z[X].
$$
The all-ones part of the matrix has rank one, so multilinearity in columns gives degree at most one. Cavalcante's F9 certificate implies that $P_{s,n}$ is a nonzero polynomial modulo 3: it takes a nonzero value at the certified parameter outside $\mathbb F_3$. A nonzero linear or constant polynomial over $\mathbb F_3$ cannot vanish away from $\mathbb F_3$ in any finite extension.

For a number field $K$ and $\alpha\in\mathcal O_K$, **all** the determinants $P_{s,n}(\alpha)$ have norm relatively prime to 3 if and only if the residue of $\alpha$ at **each** prime ideal above 3 lies outside the prime subfield $\mathbb F_3$. Indeed the forward necessity follows at order one: each of $-1,0,1$ occurs as a Dakota digit, so a residue in $\mathbb F_3$ makes some $\alpha+d_s$ zero at that prime. Sufficiency follows from the preceding polynomial fact at every prime above 3. An algebraic integer has norm divisible by 3 exactly when it lies in some prime above 3. Such an $\alpha$ exists exactly when every prime above 3 has residue degree at least two, by the Chinese remainder theorem on the distinct prime ideals. If $K$ has a real embedding, adding a sufficiently large ordinary integer makes all three letters positive in that embedding while preserving the residue condition. One may do this simultaneously at all real embeddings.

For real quadratic $K$, the condition on the field is exactly that 3 is inert. In $\mathbb Q(\sqrt5)$, the minimal polynomial $X^2-X-1$ of $\phi$ is irreducible modulo 3, and $\mathcal O_K=\mathbb Z[\phi]$. Hence the offsets $u+v\phi$ with the norm property are exactly those with $3\nmid v$. In particular $\alpha=\phi$ gives the displayed unit alphabet, using $\phi-1=\phi^{-1}$ and $\phi+1=\phi^2$. For a determinant $A+B\phi$, its norm is $A^2+AB-B^2$.

## Classification of positive-unit arithmetic progressions in real quadratic fields

Take any nonconstant three-term arithmetic progression of units in the ring of integers of a real quadratic field, all positive at the chosen embedding. Divide by its smallest term and order it as $(1,t,2t-1)$ with $t>1$. If $\epsilon=N(t)=\pm1$ and $\delta=N(2t-1)=\pm1$, then
$$
 2\operatorname{Tr}(t)=4\epsilon+1-\delta .
$$
When $\epsilon=-1$, $\operatorname{Tr}(t)=t-1/t>0$, contrary to the right-hand side. When $\epsilon=1$, the trace is $t+1/t>2$, so necessarily $\delta=-1$ and $\operatorname{Tr}(t)=3$. Hence $t$ is the greater root of $X^2-3X+1$, namely $\phi^2$, and $2t-1=\phi^3$. Thus **only** $\mathbb Q(\sqrt5)$ admits a positive-unit arithmetic progression of three distinct terms, and up to scaling by a positive unit it is the displayed alphabet. Four terms are impossible: extending the normalized progression forces $3\phi^2-2=1+3\phi$ of norm $-5$. This is a classification of arithmetic progressions of units, not of general Hankel alphabets or words.

In a totally real field, a nonconstant progression cannot consist of totally positive units: applying the arithmetic–geometric mean inequality at every embedding gives $N((u+w)/2)>\sqrt{N(u)N(w)}=1$ for distinct endpoints $u,w$. The golden-ratio example is positive at one embedding, not at both.

## Exact finite replay

The [standalone checker](verify-dakota-golden-units-784.cjs) expands the eight allowed pair buffers from [batch 756](https://github.com/blakestone-x/math/blob/9edb84f693e928df86857dbd372fc65d2013835d/notes/Fathom-proof-batch-2026-12-09-756utc.md) and computes the integer pairs in $\mathbb Z[\phi]$ via exact condensation, with division checked on both coordinates. Through order 128 it gives 394,240 checked cells including repeated buffer positions. Every norm has residue 1 or 2 modulo 3, with the counts in the [replay](dakota-golden-units-784.out). Direct pivoted elimination at a subset of cells in the separate model $\mathbb F_3[j]/(j^2+1)$ verifies the reduction by $\phi\mapsto 2+2j$. These tests illustrate the theorem; the all-order guarantee comes from Cavalcante's certificate and the residue argument.
