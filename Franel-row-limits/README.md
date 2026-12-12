# One more stable bit at each binary Franel row

**12 December 2026.** A [higher-order expansion](../Franel-higher-limits/README.md) gives $v_2(2U_q-U_{q+1}-L)=2q-4$ for odd pairs and $q\ge5$, with expansions to arbitrary fixed order for both parities.

*Blake Stone math project · 12 December 2026 · AI-assisted proof draft awaiting independent review*

[Five-page manuscript](proof.pdf) · [TeX source](proof.tex) · [Exact checks](verify.py) · [Recorded output](verification.txt)

For two distinct nonnegative integers $r,t$ of the same parity, put

$$
F_q(e)=\sum_{k=0}^{2^q-1}\binom{2^q-1}{k}^{e},\qquad
U_q(r,t)=\frac{F_q(r)-F_q(t)}{2^{h(q)}(r-t)}.
$$

Take $h(q)=3q-3$ for odd exponents and $h(q)=q+1$ for even exponents.

**Proposed theorem.** For $q>p\ge5$,

$$
v_2(U_q(r,t)-U_p(r,t))=p-1.
$$

Thus the normalized differences converge to a two-adic unit. Row $2^p-1$ has exactly $p-1$ low bits in common with the limit. This holds uniformly even when the exponents differ by a large power of two. For example, for $r=1,t=3$ the residues at $p=10,11$ modulo $2^{14}$ are $9801,8265$. Their difference is $1536=3\cdot2^9$.

The [even case](../Franel-even-differences/README.md) holds from $p=1$ and follows by counting odd reciprocals on aligned blocks. The manuscript proves the odd case. It sharpens the [earlier one-row difference theorem](../Franel-dyadic-differences/README.md) motivated by [Wiesner's question](https://mathoverflow.net/q/496222). Tracking signed moments through one more cancellation yields the first bit that changes between rows. A [separate odd-prime argument](../Franel-prime-limits/README.md) gives a quadratic law for changes in the normalized signed rows.

Run `python3 verify.py` and compare with the recorded output. The script reconstructs the initial coefficient table with exact arithmetic and tests 9,450 odd-exponent comparisons through $q=14$, with gaps as large as $2^{72}$. These tests check the bases and examples. The induction on pages 2–4 is the part that requires mathematical review, especially the precision of the third-moment recurrence. No formal certification or priority claim is made.
