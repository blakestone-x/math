# Infinite symbolic Hankel zeros in two recodings of the Shallit word

Let \(R(m)\), for positive \(m\), be 0 when the odd part of \(m\) is 1 modulo 4 and 1 when it is 3 modulo 4. The Rook relations are \(R(2j)=R(j)\) and \(R(2j+1)=j\bmod2\). In the notation of Cora Shallit and Jeffrey Shallit's [eight-letter construction](https://arxiv.org/abs/2612.10148), \(\lambda_j=1-2R(j+1)\). Consequently
\[
 b_j=1-R(j+2)-R(j+3),\qquad c_{2j}=(-1)^j,\quad c_{2j+1}=(-1)^j b_j,
 \qquad d_n=7c_n+3c_{n+1}.
\]
A color code gives the replacements, with digits 0, 1, 2, in increasing order of the signed alphabet \((-10,-7,-4,-3,3,4,7,10)\). The signed alphabet and its translation by 441 have the same partitions. Consider the two codes
\[
\mathcal A=00012221,\qquad\mathcal B=01202021.
\]
Each of their colors can be assigned any numerical value, and the same letter must always be assigned the same value. Shifts below start at zero.

## All-order result

For every power of two \(H\ge4\), these two recodings have symbolic Hankel zeros of order \(8H-1\), explicitly at shifts \(18H-2\) and \(18H-3\), respectively. In fact the fixed kernel polynomial is
\[
 Q_H(X)=(1-X^{4H})V_H(X),\qquad
 V_H(X)=\frac{1+X^{2H}+X^{4H}}{1-X+X^2}.
\]
The quotient is an integer polynomial of degree \(4H-2\): at a primitive sixth root \(\zeta\), \(\zeta^{2H}\) is a nontrivial cube root, so the numerator vanishes, and division by the monic denominator is integral. Thus \(\deg Q_H=8H-2\).

The shifts at which this particular polynomial is a symbolic kernel are exactly
\[
 s=2H(16j+9)-2\ \ (j\ge0,\ R(j+1)=0),
 \qquad
 s=2H(16j-1)-2\ \ (j\ge1,\ R(j)=1)
\]
for \(\mathcal A\), and the same shifts minus 1 for \(\mathcal B\). Their union has asymptotic density \(1/(32H)\) in the starting shifts: each progression has step \(32H\), and each prescribed Rook bit has density one half (split by the power of two dividing the index, and count each odd-part class). This characterizes the displayed kernel, not all singular cells at every large order.

### Proof of the filter identity

Write \(A_0,A_1,A_2\) for the formal color values of code \(\mathcal A\), and \(B_0,B_1,B_2\) for those of \(\mathcal B\). Put
\[
 \Delta(u)=R(u+3)+R(u+4)-R(u)-R(u+1).
\]
Let \(T\) be the forward shift. The detailed filter outputs are
\[
\begin{aligned}
 (Q_H(T)\mathcal A)(n)
 &= (A_2-A_1)\Delta(u) &&\text{if }n=2Hu-3,\\
 (Q_H(T)\mathcal B)(n)
 &= (B_1-B_2)\Delta(u) &&\text{if }n=2Hu-4,
\end{aligned}
\]
and zero at all other nonnegative indices.

To verify this, first apply \(1-T^{4H}\), which leaves the parity of the original index and of its half-index \(j\) unchanged and replaces each relevant Rook argument \(x\) by \(x+2H\). If \(H\nmid x\), the odd part is unchanged modulo 4, because \(2^{\nu_2(x)+2}\) divides \(2H\). Hence only \(x=Hu\) can change a Rook bit. Since consecutive indices cannot both be multiples of \(H\), each affected pair of bits is isolated. For such \(x\), the two relevant half-indices are \(j=x-3\) (odd) with \(b_j=-R(x)\), and \(j=x-2\) (even) with \(b_j=1-R(x)\), using \(R(x-1)=1\), \(R(x+1)=0\). The four possible affected positions have the following color values; the two entries shown in each cell correspond to \(R(x)=0,1\) respectively.

| Position | \(\mathcal A\) colors | \(\mathcal B\) colors |
|---|---|---|
| \(2x-6\) | 0, 0 | 1, 2 |
| \(2x-5\) | 2, 1 | 2, 1 |
| \(2x-4\) | 1, 2 | 1, 2 |
| \(2x-3\) | 2, 1 | 0, 0 |

Thus \((1-T^{4H})\mathcal A\) has a consecutive \((+,-,+)\) triple starting at \(2Hu-5\) with amplitude \((A_2-A_1)(R(u+2)-R(u))\), and \(\mathcal B\) has the same triple starting one position earlier with amplitude \((B_1-B_2)(R(u+2)-R(u))\). Everything else is zero. Extend the coefficient array \(v_i=[X^i]V_H\) by zero outside its range. Applying \(V_H(T)\) to a triple starting at \(t\) gives the coefficient
\[
 v_{t-n}-v_{t-n+1}+v_{t-n+2}
   = [X^{t-n+2}](1+X^{2H}+X^{4H}).
\]
For \(\mathcal A\) this restricts outputs to \(n=2Hu-3\), and for \(\mathcal B\) to \(n=2Hu-4\). Adding the three contributing amplitudes telescopes to the stated \(\Delta(u)\).

### Classifying the kernel windows

The Rook relations give
\[
\Delta(4m)=1+R(m+1)-R(m),\qquad
\Delta(4m+2)=-2R(2m+1),\qquad
\Delta(2m+1)=R(m+2)-R(m+1).
\]
Only positive-index expressions are needed. Three consecutive zeros cannot start at an odd index: for a start \(4m+1\), the middle zero requires \(m\) even, and the two odd-site expressions are \(R(m+1)\) and \(1-R(m+1)\). For a start \(4m-1\), the middle zero requires \(R(m)=1,R(m+1)=0\), and the two odd-site expressions are \((m\bmod2)-1\) and \(-(m\bmod2)\).

For a start \(4m-2\), the triple occurs precisely when \(m\equiv3\pmod4\) and \(R(m+1)=0\): the first zero requires \(m\) odd, the last requires \(R(m)=1,R(m+1)=0\), and the middle then holds. The fourth entry is \(-1\). Replacing \(m\) by \(4j+3\) gives start \(16j+10\) with \(R(j+1)=0\). For a start \(4m\), the triple occurs precisely when \(m\equiv0\pmod4\) and \(R(m)=1\): the last zero requires \(m\) even, the first requires \(R(m)=1,R(m+1)=0\), and then the middle holds; for even \(m\), \(R(m+1)=0\) is equivalent to \(m\equiv0\pmod4\). The fourth entry is 1. This gives start \(16j\) with \(R(j)=1\). Therefore no four consecutive outputs on the exceptional lattice can all vanish.

A window of length \(8H-1\) contains four points of its exceptional lattice of period \(2H\), unless it starts just after a lattice point, in which case it contains exactly three. Thus a kernel window must start just after the site immediately before one of the displayed triples. This is the claimed classification. In particular \(\Delta(10)=\Delta(11)=\Delta(12)=0\), giving the first start in each code. Since the \(i\)-th entry of \(M_{8H-1}(w;s)Q_H\) is \((Q_H(T)w)(s+i)\), each stated kernel window forces a zero determinant for all assignments.

## Exact scale-31 classification and certified factor bound

At order 31 the kernel family above exhausts the **symbolically** zero shifts of these two codes. All smaller orders are symbolically nonsingular at every shift. This assertion uses the companion verifier and the following basic uniform factor bound, not a sampled finite prefix treated as representative without proof.

For any largest order \(N\), choose a power of two \(h\ge N+2\). For factors of \(d\) of length at most \(2N-1\), reduce their start to \(s_0\bmod4h\), with \(0\le s_0<4h\). Their Rook arguments from the nearby odd positions of \(c\) lie in an interval of diameter at most \(N+1<h\) and are between 1 and \(3h-1\) at the representative. Thus at most one is a multiple of \(h\), either \(h\) or \(2h\). Adding \(4h\ell\) to the start preserves every other Rook bit, as all those arguments shift by \(2h\ell\). At the exceptional argument \(h\) the possible bits are \(R(1+2\ell)\), both seen for \(\ell=0,1\); at \(2h\) they are \(R(1+\ell)\), both seen for \(\ell=0,1,2\). Therefore every factor occurs with start less than \(12h\), entirely within the first \(12h+2N\) entries. This proves that the bounded checker covers all shifts at the claimed orders.

The script `verify_shallit_dyadic_recodings.js` evaluates the determinants with the assignment \((1,17012503,37947058)\) in the prime field modulo \(67108859\), using Desnanot–Jacobi condensation only when the denominator is invertible. A nonzero value proves the formal determinant is not identically zero. At order 31, each code gives exactly two distinct factor patterns where this value vanishes; the checker verifies the exact integer color-indicator kernel for both patterns, and tests that all zero residues are precisely the predicted shifts. These distinctions do not rule out extra zeros under special numerical assignments at other shifts.
