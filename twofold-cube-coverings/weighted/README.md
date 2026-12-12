# Weighted excess bounds for multiple coverings

[Three-page manuscript](Weighted.pdf) · [LaTeX](Weighted.tex) · [Exact calculation](uniform.py) · [Independent check](audit.md) · [Prior work](prior-art.md)

**Proof proposal for review, 12 December 2026.** The problem is to choose as few distinct binary strings as possible so that every string is within one bit flip of at least $h$ chosen strings, counting itself. The key observation is that a site covered far more than necessary forces many nearby codewords to share that excess. Lowering the weights of those codewords before the spectral test penalizes concentration.

For each fixed even $h\ge2$, with $N=2^n$ and $n$ even, the proposed bound is

$$
K(n,1,h)\ge\frac{hN}{n+1-1/(h+1)}
+\left[h\left(3-\frac{2-\sigma}{h+1}\right)-O_h(n^{-1})\right]\frac{N}{n^3},
$$

where $\sigma=1$ for $n\equiv2\bmod4$ and $\sigma=-1$ for $4\mid n$. The first term is the [parity baseline](https://github.com/SeverinVisionary/oeis-a004045/blob/main/PAPER.md). At $h=2$, the coefficients of the guaranteed improvement are $4$ and $16/3$ in the two residue classes, up from the companion [unweighted analysis](../extensions/proof.md) giving $8/3$ and $32/9$.

The finite version improves 14 of the 17 entries from lengths 8 through 40 in the earlier twofold table. At 8 and 12 the unweighted argument remains stronger. The two agree at 10. At 42 the new test gives 206,427,694,706. The [combined table](../README.md) retains the stronger result in each row.

~~~sh
python3 uniform.py
python3 independent.py < uniform.txt
~~~

Both scripts use the Python standard library with assertions enabled. The [exact table](uniform.txt) includes 54 entries for multiplicities two, four and six. The [second implementation](independent.py) solves the integer allocation problem with the original odd and even charges and reconstructs the polynomial slope by a finite difference. All 54 exclusion margins agree exactly. See the [audit output](audit.txt). The proof of the asymptotic result uses no numerical premise.

These lower bounds leave the minima open. The new weighting and the earlier polynomial tests extract different information. Combining their constraints in one argument or showing that their equality conditions cannot coexist could improve both. External review and complete priority checks are pending.
