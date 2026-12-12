# The equality case for Wiesner's exponents

Let \(F_q(r)=\sum_k\binom{2^q-1}{k}^r\). This is an addendum to the [dyadic transfer manuscript](README.md). Its theorem (1) determines the valuation of \(F_q(r)-F_q(1)\) for all odd exponents \(r>1\). The following settles the only remaining comparison case for Wiesner's original exponents.

**Theorem.** For \(q\ge2,\ m\ge1\), write \(e=2^q-1\) and \(a=3q+m-3\). Then
\[
v_2(F_q(2^m+1))=
\begin{cases}
\min(e,a),&e\ne a,\\
e+2,&e=a.
\end{cases}
\]
For \(q=1\) the valuation is \(1\) for every \(m\). At equality in the displayed formula, \(m=2^q-3q+2\), possible exactly for \(q\ge3\). For example, the tied example \(q=5,m=19\) has valuation \(33\), not \(31\).

## Proof of the equality clause

Use the main manuscript's notation \(\mathcal C^-, L_s^r,G_q^r,B_s,C_s^r\), and put \(W=S/4\). From (3), \(W(y)=y\) and \(Wg\equiv\lambda(g)y\pmod{2\mathcal C}\) for \(g\in\mathcal C^-\). We will show that the odd unit
\[
U_q(r)=\frac{F_q(r)-F_q(1)}{2^{3q-3+m}},
\quad r=2^m+1,\quad m=2^q-3q+2
\]
is \(3\bmod8\). At equality \(F_q(1)=2^{3q-3+m}\), so \(F_q(r)=2^e(1+U_q(r))\) and the result follows.

1. For \(s\ge5\), the \(B\)-correction in the recursion for \(C_s^r\) from Section 4 of the main proof vanishes modulo 8. Its input is in \(2^{s-3}\mathcal C^-\) by (6), and \(B_{s-1}\) has even integral values. For \(s\ge7\) the bound on the error of \(L_s^r-W\) in Section 3 is at least \(2^{s-4}\mathcal C^-\); thus
\[
C_s^r(g)\equiv C_{s-1}^r(Wg)\pmod8\qquad(s\ge7).
\tag{A}
\]
The stronger version of (7) in its proof is \(G_q^r\equiv r/y\bmod 2^{q-2}\mathcal C\). At the equality case for \(q\ge10\), we have \(r\equiv1\pmod8\). The \(B_{q-1}\)-term in \(U_q\) also vanishes modulo 8: for any \(s\ge5\) the finite-difference argument for the first-power row gives \(B_s(g)\in2^{2^{s-1}-2s}\mathbf Z_2\) on all \(\mathcal C\). Indeed only polynomial degrees at least \(2^s-1\) survive, where each coefficient is divisible by \(2^{2^{s-1}}\); division by \(4^s\) gives the bound, at least \(2^6\). The argument passed to \(B_{q-1}\) is integral in the filtration by (7). Repeated use of (A) now shows
\[
U_q(r)\equiv C_6^r\bigl(W^{q-7}(1/y)\bigr)\pmod8
\qquad(q\ge10).
\tag{B}
\]

2. The odd-power normalized weights appearing in the finite functional \(C_6^r\) do not change modulo its needed precision once \(m\ge15\). For each odd integer \(b=\binom{63}{k}\), set
\[
b_j^*=(b^{2^j}-1)/2^{j-1},\qquad j\ge1.
\]
All \(b_j^*\) are divisible by \(8\), by \(b^2\equiv1\bmod8\) and the identity
\[
b_{j+1}^*=b_j^*+2^{j-2}(b_j^*)^2.
\]
At \(j=1\) the last term is the integer \((b_j^*)^2/2\). Thus each increment has valuation at least \(j+4\). The weights \(b_j^*\) are constant modulo \(2^{15}\) from \(j=15\) onward, and the formula for \(C_6^{2^m+1}\) multiplies each \(b_m^*\) by the signed coefficient \((-1)^k b\), then divides by \(4^6=2^{12}\). The argument \(g\) takes integral values at all the summation points; therefore the finite functionals agree modulo \(8\) on all \(\mathcal C^-\) as \(m\) ranges over \(m\ge15\).

3. The functions \(W^j g\) are constant modulo \(8\mathcal C\) from \(j=3\) onward for any odd \(g\in\mathcal C\). Inductively write \(W^j g=c_j y+2^j h_j\) with \(c_j\in\mathbf Z_2\) and \(h_j\in\mathcal C^-\); start with \(c_0=0,h_0=g\), then apply \(W\) and use (3) on \(h_j\). Thus \(W^{j+1}g-W^j g=2^j(Wh_j-h_j)\), in \(2^j\mathcal C\). In (B) the power is at least three and the finite functional is integral on \(\mathcal C^-\). By steps 2 and 3 the right side of (B) is independent of \(q\ge10\).

It therefore suffices to compute \(U_q(2^m+1)\bmod8\) for the eight integer rows \(q=3,\ldots,10\), including the stabilization point. For such a row set \(s=2^{m-1}\), \(z_k=\binom{2^q-1}{k}^2-1\) and \(P=2^{3q+1}\). Compute
\[
T_q=\sum_k \binom{2^q-1}{k}
\frac{(1+z_k)^s-1}{2^{m-1}}\pmod{P}.
\]
In all eight rows \(T_q=3\cdot 2^{3q-2}\pmod{P}\). The eight input values of \(m\) are \(1,6,19,48,109,234,487,996\). The companion exact checker obtains each residue both by the doubling rule of step 2 and by the finite expansion \(\sum_{h\ge1}\binom{s-1}{h-1}z_k^h/h\); its discarded terms have valuation at least \(3h-v_2(h)\), beyond the working precision. Use `python3 -B verify_tie.py`; it prints residue 3 for all eight rows. This is a finite arithmetic replay, not a Lean proof of the infinite transfer.
