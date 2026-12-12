# Two prime-square bounds for the seven-letter Shallit–Shallit word

**12 December 2026 · Blake Stone with OpenAI Codex**

Cora Shallit and Jeffrey Shallit solved [Problem 43](https://ems.press/content/serial-article-files/46296) with an eight-letter integer word. Section 6 of [their December 2026 preprint, version 2](https://arxiv.org/abs/2612.10148v2) also gives a seven-letter word and announces its nonvanishing property, deferring details. The word and that assertion are theirs. We supply a [proof with explicit local bounds](proof.pdf) · [editable LaTeX](proof.tex).

For $r\ge0$ put $e_r=(-1)^r$, $\lambda_{2r}=e_r$, $\lambda_{2r+1}=\lambda_r$. Use the following table.

| $e_r$ | $\lambda_{r+1}$ | $w_{4r}$ | $w_{4r+1}$ | $w_{4r+2}$ | $w_{4r+3}$ |
|---|---|---|---|---|---|
| 1 | 1 | 169 | 169 | 117 | 32 |
| 1 | −1 | 323 | 271 | 326 | 326 |
| −1 | 1 | 169 | 169 | 271 | 323 |
| −1 | −1 | 323 | 271 | 117 | 23 |

**Theorem.** For every $s\ge0$, $n\ge1$, let $d=\det(w_{s+i+j})_{0\le i,j<n}$. Then

- $121\nmid d$ at even shifts and $9\nmid d$ at odd shifts.
- For even $n$ the corresponding primes $11$ and $3$ do not divide $d$.

In particular $1089\nmid d$ always. This yields a single modulus contradicting Conjecture 45, as the eight-letter solution already does with modulus 441. The specific four-letter morphism in Problem 44 and the minimum possible alphabet size are separate questions.

## Proof method

We use [Shallit and Shallit's paperfolding lemma](https://arxiv.org/pdf/2612.10148), based on [Adiceam and Badziahin](https://arxiv.org/abs/2509.12826). For $U^a_{2r}=\lambda_{r+1}$ and $U^a_{2r+1}=\lambda_{r+1}+ae_r$, a parity decomposition proves that the first difference of $U^a$ has invertible even orders at even shifts over each relevant field. Every Hankel rectangle with one more row than columns then has full column rank. This permits a second parity decomposition. It gives a signed square determinant at odd orders and locates the possible kernel on just one parity of indices.

The delicate step is at even shifts. The base matrix uses $U^2$, whereas the perturbation on the kernel uses $U^{-1}$. A direct shift of the base sequence would give the wrong perturbation. After two differences, the correction vanishes on one kernel type. On the other type, the determinant's first-order term reduces up to a unit to

$$
\pm 2(X^2+Y^2)-12XY
$$

for alternating sums $X,Y$ of the two halves of a kernel vector. The rank argument rules out $X=Y=0$. The discriminant is $7$ modulo $11$, a nonsquare. Thus every singular base matrix lifts to a determinant divisible by $11$ exactly once. At odd shifts the backward lift modulo $9$ suffices.

## Reproduction and scope

Run `python3 -B check.py` with Python 3.9 or later and assertions enabled. The [checker](check.py) and [reference output](verification.txt) verify the residue table and all 120 nonzero pairs in the field calculation. An independent integer determinant check covers all starting positions through order 24. It evaluates 2,587 distinct factors counted by order and shift parity. Of these, 38 even-shift and 92 odd-shift cases require the prime-square bound.

To see why the finite check covers all shifts, the state $(e_r,\lambda_r,\lambda_{r+1})=(e,x,y)$ has children $(1,e,x),(-1,x,-e)$ at $2r,2r+1$. The initial state is its own first child. Closing the reachable states under both children, then closing sibling pairs under the operation that takes the right child of one state and the left child of the next, gives the adjacent pair language. Substitute down to blocks of length at least $2n-1$ including the final four-letter output. Every tested window fits in two consecutive blocks, and its offset gives its parity since each block length is even. The all-order proof in the manuscript is independent of the program. A natural next question is whether six positive integer letters suffice.
