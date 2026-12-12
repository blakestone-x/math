# A block first-jet theorem and the depth-two odd-character Franel transfer

Fix a prime \(p\ge5\), \(1\le a<p\), and an odd class \(e\bmod(p-1)\). Set \(P=p^q,\ U=P/p,\ N=aP,\ b_{q,k}=\binom{N-1}{k}\), and \(L=\log R_q\), where \(R_q=2^{a(P-U)}\). Write \(\ell(x)=\log\langle x\rangle\) for the log of the principal part of a unit. Define
\[
 H_{q,b}(z)=\sum_{v=0}^{P-1}\omega(b_{q,bP+v})^e\exp(z\ell(b_{q,bP+v})),\qquad 0\le b<a.
\]
The usual interpolant \(H_q\) is the sum of these blocks. Let \(D_{q,b}=H_{q,b}-\exp(zL)H_{q-1,b}\) and \(D_q=\sum_bD_{q,b}\) in \(\mathbb Z_p\langle z\rangle\).

**Theorem.** For every \(q\ge1\), each \(D_{q,b}(0)=0\) exactly and \(D'_{q,b}(0)\in p^{3q}\mathbb Z_p\). For \(q=2\), each entire series \(D_{2,b}\) lies in \(p^6\mathbb Z_p\langle z\rangle\), as does \(D_2\). The already established full-series bound at \(q=1\) is \(p^3\); the general \(p^{3q}\) full-series bound at \(q\ge3\) does not follow here.

**Block first jet.** Let \(A_b=\omega(\binom{a-1}b)^e\). Lucas gives the Teichmüller factor to the power \(e\) at index \(bP+v\) as \(A_b(-1)^v\). The exact splitting
\[
 b_{q,pi+j}=(-1)^j b_{q-1,i}\prod_{t\le pi+j,\;p\nmid t}(1-N/t)
\]
comes by splitting \((-1)^{pi+j}\prod_{t\le pi+j}(1-N/t)\); all products below start at \(t=1\). Let \(g_{ij}\) be the log of the unit product and \(\lambda_i=\ell(b_{q-1,i})\). Summing the child signs gives the constant-term equality. Dividing the derivative by \(A_b\), the parent logs cancel and the remaining expression is
\[
 \sum_{w=0}^{U-1}\sum_{j=0}^{p-1}(-1)^{w+j}g_{bU+w,j}-L.
\]
In the resulting alternating sum over a full \(P\)-block, the factor indexed by \(t\le bP\) occurs with total weight one, and for \(t=bP+v\), \(1\le v<P\), the weight is one when \(v\) is even and zero otherwise. Only units \(t\) occur. Put \(E=\sum_{0<v<P,\;2\mid v,\;p\nmid v}v^{-1}\). The full unit inverse-square sum vanishes mod \(P\) by multiplication by a unit whose square is not one mod \(p\). Its even-residue half vanishes mod \(P\) by pairing \(v,P-v\). For any aligned complete interval of length \(P\), the reciprocal sum therefore vanishes mod \(P^2\): first pair \(v,P-v\), then expand any aligned shift to first order. On the even half of the final interval the sum of reciprocal squares is again zero mod \(P\), and the reciprocal sum is \(E\bmod P^2\). Expanding \(\log(1-N/t)\) consequently gives
\[
 D'_{q,b}(0)/A_b\equiv-aPE-L\pmod{P^3}.
\]
Terms of degree at least three in the logarithm have valuation at least \(3q\) since \(p\ge5\).

To compute \(-PE\), specialize to \(a=1\). For odd \(P=2m+1\) the alternating binomial product is
\[
 \prod_{k=0}^{P-1}\binom{P-1}k^{(-1)^k}
 =\prod_{s=1}^m\frac{P-2s}{2s}=\binom{2m}m/4^m .
\]
Taking its log and subtracting the corresponding one for \(U\) gives \(-PE\bmod P^3\) by the calculation before subtracting \(L\). Cai's [Theorem 2](https://www.impan.pl/shop/en/publication/transaction/download/product/83800), applied at \(n=P\), gives the ratio of those central binomials up to sign as \(4^{P-U}\bmod P^3\). Hence \(-PE\equiv\ell(2^{P-U})\bmod P^3\), and multiplication by \(a\) proves the block theorem.

**Depth two.** Now \(N=ap^2,\ i=bp+v,\ 0\le v<p\); set \(\epsilon_j=(-1)^j\). Let
\[
 M_i=\sum_j\epsilon_jg_{ij}-L,\qquad V_i=\sum_j\epsilon_jg_{ij}^2-L^2,\qquad
 B_{ij}^{(h)}=\sum_{t\le pi+j,\ p\nmid t}t^{-h},\quad S_i=\sum_j\epsilon_j B_{ij}^{(1)}.
\]
Use the periodic-prefix lemma of [batch 706](deeper-precision.md), \(S_{i+p^{s-1}}\equiv S_i\bmod p^{s+1}\), at \(s=1,2\). Mod \(p\) the complete blocks of inverse squares disappear, and \(\sum_j\epsilon_j B_{ij}^{(2)}\equiv0\) by the even half inverse-square identity. Thus
\[
 M_i\equiv -N S_i-L\pmod{p^5}.
\]
It is constant mod \(p^4\) and depends only on \(v\) mod \(p^5\). In every top block \(\sum_v\epsilon_v M_{bp+v}\equiv0\bmod p^6\) by the first jet. Since the signs sum to one, \(M_i\in p^4\mathbb Z_p\). In particular \(L\equiv-NC\bmod p^3\), where \(C=\sum_{0<j<p,\;2\mid j}j^{-1}\).

Since \(g_{ij}\equiv-N B_{ij}^{(1)}\bmod p^4\),
\[
 V_i\equiv N^2\sum_j\epsilon_j (B_{ij}^{(1)})^2-L^2\pmod {p^6}.
\]
The full aligned length-\(p\) reciprocal blocks vanish mod \(p^2\); the terminal partial block depends only on \(i\bmod p\) at that precision. Therefore \(V_i\bmod p^6\) depends only on \(v\). The signed square identity \(\sum_j\epsilon_j(\sum_{t=1}^j t^{-1})^2\equiv C^2\bmod p\) in the [base proof](README.md) implies \(V_i\in p^5\mathbb Z_p\). Finally the parent splitting at \(q=1\) gives
\[
 \lambda_{bp+v}\equiv\ell(\binom{a-1}b)-ap\sum_{t=1}^v t^{-1}\pmod {p^2},
\]
again because the full preceding unit blocks have zero reciprocal sum mod \(p\).

Expand the transfer at fixed \(i\) as \(\exp(z\lambda_i)(\sum_j\epsilon_j\exp(zg_{ij})-\exp(zL))\). Since \(g_{ij},L\in p^2\mathbb Z_p\), all terms of the bracket from cubic up vanish coefficientwise mod \(p^6\), including the factorial denominators. Since \(\lambda_i\in p\mathbb Z_p,\ M_i\in p^4,\ V_i\in p^5\), after multiplication the only terms remaining mod \(p^6\) are \(zM_i+z^2(\lambda_i M_i+V_i/2)\). The linear coefficient vanishes on signed block summation. The quadratic block coefficient after division by \(A_b\) is independent of \(b\): \(V_i\bmod p^6\) is periodic as above, the constant \(\ell(\binom{a-1}b)\) multiplies the vanishing alternating sum of \(M_i\), and multiplying by the remaining multiple of \(p\) needs only \(M_i\bmod p^5\), periodic too. Call the common coefficient \(K\). It is independent of \(e\). At \(e=1,z=1\), the literal binomial theorem gives \(D_2(1)=0\); hence \(K\sum_b\omega(\binom{a-1}b)\equiv0\bmod p^6\). The latter sum reduces to \(2^{a-1}\ne0\bmod p\). Thus \(K\equiv0\bmod p^6\), proving the claimed blockwise and full-series precision. ∎

## Exact checks

Run `python3 verify-first-jet-depth-two.py` and `python3 verify-first-jet-depth-two-independent.py`. These independently construct the child and parent rows and directly compare block coefficients. Neither script assumes the transfer. The finite checks corroborate but do not replace the proof. No priority claim is made.
