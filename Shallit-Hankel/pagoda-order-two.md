# Exact order-two zeros in all three-symbol Pagoda lifts

Use the [existing integer-lift construction](integer-lifts.md). Let \(R_0=0\), \(R_{-n}=1-R_n\), and for \(n>0\) let \(R_n\) be 0 or 1 according as the odd part of \(n\) is 1 or 3 modulo 4. Set \(P_n=R_{n+1}-R_{n-1}\pmod3\). For any prescribed anchor \(s_0\ge0\) and any initial \(y_0,y_1\in\{0,1,2\}\), consider
\[
 \Delta^2 y_n\equiv P_{n+2-s_0}\pmod3,\qquad y_n\in\{0,1,2\},
 \qquad w_n=1+3y_n.
\]
The previous all-odd-order valuation is unaffected by the initial residues, but no member of this family works at every order and shift. In fact the actual order-two zeros have a positive density, explicitly described below. Every fixed recoding of the three letters preserves these zeros, including recodings not given by an affine polynomial.

## Classification

There is a unique residue \(c\pmod3\), fixed by the initial choices, such that
\[
 \Delta y_s \equiv R_{s+1-s_0}+R_{s+2-s_0}+c \pmod3
\]
throughout the word. This follows by taking first differences on both sides and using the defining equation. For \(s+1-s_0>0\), all order-two zeros lie at \(s=s_0-1+2k\), and exactly the following \(k>0\) occur:

| Integration slope \(c\) mod 3 | Condition on \(k\) | Density among shifts \(s\) |
|---:|:---|---:|
| 0 | \(k=4j,\ R_j=0\) | \(1/16\) |
| 1 | \(k=4j-1,\ R_j=1\) | \(1/16\) |
| 2 | \(k\equiv1\) or \(6\pmod8\) | \(1/8\) |

For \(w\) the equation \(w_s w_{s+2}=w_{s+1}^2\) on \(\{1,4,7\}\) is possible only for a constant triple: the three squares \(1,16,49\) do not equal any product of distinct letters \(4,7,28\). The triple is constant if and only if both successive differences of \(y\) are zero modulo 3. Set \(n=s+1-s_0\); the difference formula then says \(R_n=R_{n+2}\) and \(R_n+R_{n+1}+c=0\bmod3\). If \(n\) is odd, the successive odd-indexed Rook bits are opposite, ruling it out.

If \(n=2k\), use \(R_{2k}=R_k\) and \(R_{2k+1}=k\bmod2\). For \(k=2j\) we require \(R_j=j\bmod2\). If \(j\) is even this says \(k=4\ell,\ R_\ell=0\), with \(c=0\). If \(j\) is odd, the odd-index formula gives \(j\equiv3\bmod4\), hence \(k\equiv6\bmod8\) with \(c=2\). For \(k=2j+1\), equality requires \(R_{j+1}=j\bmod2\). An even \(j=2\ell\) therefore has even \(\ell\), giving \(k\equiv1\bmod8\) with \(c=2\). An odd \(j=2\ell+1\) instead needs \(R_{\ell+1}=1\), so \(k=4(\ell+1)-1\) with \(c=1\).

The Rook bits have density \(1/2\) for each symbol: in each valuation class the two odd-part residues occupy equal proportions, and the uncounted high-valuation tail has density going to zero. The table now follows, including the factor \(1/2\) from \(s=s_0-1+2k\). Since constant triples survive any fixed map of the three letters, changing the alphabet or either integration constant cannot remove this obstruction while retaining this underlying word. It does not rule out other words on three integers.

In particular the first zero at or after the anchor is at \(s_0+7,s_0+21,s_0+1\), respectively for \(c=0,1,2\). Thus the failure is witnessed within a uniformly bounded distance of each anchor, regardless of the initial residues.
