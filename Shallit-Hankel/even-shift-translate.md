# A ternary translation theorem for the Shallit precursor at every even shift

Let \(\lambda_{2j}=(-1)^j\), \(\lambda_{2j+1}=\lambda_j\),
\[
b_j=(\lambda_{j+1}+\lambda_{j+2})/2,\qquad
c_{2j}=(-1)^j,\qquad c_{2j+1}=(-1)^j b_j.
\]
These are the sequences of Cora Shallit and Jeffrey Shallit, [*A sequence over an integer alphabet of size 8 with all nonzero shifted Hankel determinants*](https://arxiv.org/abs/2612.10148). Put \(P_j=(\lambda_j-\lambda_{j+2})/2\), using the paper's indexing, so \((T-1)b=-TP\) for the forward shift \(T\). Let \(M_r(x;s)=(x_{s+i+j})_{0\le i,j<r}\), and write \(H_r=\det M_r\).

**Theorem.** Fix a prime \(p\equiv3\pmod4\) and integer \(A\) with positive odd \(\nu_p(A)\). For every even shift \(s=2k\):
* All even-order Hankel determinants of the ternary word \(A+c\) are nonzero modulo \(p\).
* If \(H_{2m+1}(c;2k)\ne0\), then \(H_{2m+1}(A+c;2k)\ne0\).
* If \(H_{2m+1}(c;2k)=0\), then \(M_m(P;k+1)\) has a one-dimensional kernel over the rationals, and \(H_{2m+1}(A+c;2k)=0\) if and only if its kernel polynomial \(V(X)=\sum_{j=0}^{m-1}v_j X^j\) satisfies \(V(-1)=0\).

Thus at even shifts the problem for \(3+c\), on the positive alphabet \(\{2,3,4\}\), reduces exactly to excluding Pagoda kernel polynomials with a root at \(-1\) at singular minors. If this root occurs, it defeats every constant translation at that coordinate; if not, every eligible translate works at that coordinate. This theorem does not prove the remaining Pagoda exclusion or handle odd shifts.

**Concrete corollary.** At every even shift \(2k\), the word \(3+c\) has no zero of order \(1\), \(3\), or any order other than \(3\pmod4\). More generally, at odd order \(2m+1\) it is nonzero whenever
\[
\nu_2(k+m+2)\ge\nu_2(m+1).
\]
Indeed, in the paper's notation \(P_j=R_{j+3}-R_{j+1}\), so it is Lunnon's Pagoda sequence at index \(j+2\). The first entry of \(M_m(P;k+1)\) is therefore at Lunnon index \(k+3\), its center at \(k+m+2\), and its wall row is \(m-1\). [Lunnon's ternary wall theorem](https://arxiv.org/abs/0906.3286) (p. 145) rules out a zero modulo 3 at this cell under the stated inequality. In particular this always applies for even \(m\). The signed-square identity of the Shallits then yields \(H_{2m+1}(c;2k)\ne0\). For the exceptional small order 3, a singular Pagoda matrix has size 1, whose nonzero kernel polynomial is constant and so never vanishes at \(-1\). The case of order 1 follows directly from \(c_{2k}=\pm1\).

## Proof

Even orders follow from Proposition 4 of the cited paper, because \(A\equiv0\pmod p\). For order \(2m+1\), simultaneously reorder rows and columns by index parity, multiply local index \(j\) on each side in each group by \((-1)^j\), and remove the overall scalar \((-1)^k\). The matrix of \(c\) now becomes
\[
N=\begin{pmatrix}J_{m+1}&B\\B^{\mathsf T}&-J_m\end{pmatrix},
\qquad B_{ij}=b_{k+i+j}\quad(0\le i\le m,\ 0\le j<m).
\]
Here \(J_d\) is the \(d\)-dimensional all-ones matrix. Write \(K=[\,\mathbf 1\mid B\,]\), \(U=\operatorname{diag}(K,I_m)\), and
\[
R=\begin{pmatrix}1&0&0\\0&0&I_m\\0&I_m&-J_m\end{pmatrix}.
\]
As in the paper's proof of Proposition 4, \(N=URU^{\mathsf T}\). In the same basis the constant perturbation is \((-1)^k A zz^{\mathsf T}\) with \(z=(e,f)^{\mathsf T}\), \(e_i=(-1)^i\) for \(0\le i\le m\) and \(f_j=(-1)^j\) for \(0\le j<m\).

Assume first \(N\) is nonsingular. Write \((u_0,u)^{\mathsf T}=K^{-1}e\), where \(u\) has length \(m\). By the determinant lemma the only way to introduce a zero is
\[
1+(-1)^kA\rho=0,\qquad
\rho=z^{\mathsf T}N^{-1}z
=u_0^2+(\mathbf1^{\mathsf T}u)^2+2u^{\mathsf T}f;
\]
the last identity follows by inverting \(R\), whose lower two-by-two block inverse is \(\begin{pmatrix}J_m&I_m\\I_m&0\end{pmatrix}\).

If \(u_0,u\) are all \(p\)-integral, so is \(\rho\). Otherwise let \(r<0\) be their least valuation and scale \((u_0,u)\) by \(p^{-r}\) before reducing modulo \(p\). This gives a nonzero kernel vector of \(K\bmod p\). It is impossible that both the first coordinate and the sum in the remaining coordinates vanish: in that case the reduced remaining vector \(v\ne0\) satisfies \(Bv=0\) and \(\sum_jv_j=0\). The nonzero polynomial \((1+X)\sum_jv_jX^j\), of degree at most \(m\) and divisible by \(X^2-1\), would annihilate \(\lambda\) at \(m\) consecutive places beginning at \(k+1\ge1\), contradicting Lemma 3 of the same paper. It follows that at least one of \(u_0\), \(\mathbf1^{\mathsf T}u\) has valuation \(r\). Since \(-1\) is nonsquare modulo \(p\), the two squares together have valuation exactly \(2r\); the cross term has valuation at least \(r>2r\). Hence \(\nu_p(\rho)=2r\) whenever \(\rho\) is nonintegral. In either case \((-1)^k A\rho\) cannot have valuation zero, proving the second assertion (including \(m=0\)).

Now suppose \(N\) is singular, so \(m\ge1\). By the even-order claim for \(c\), its leading original minor of order \(2m\) is nonsingular; thus \(N\) has corank one. Since \(N=URU^{\mathsf T}\) and \(K\) is singular, \(K\) has corank one too. Choose a nonzero \(q\in\ker K^{\mathsf T}\). The kernel of \(N\) is spanned by \((q,0)^{\mathsf T}\); consequently its adjugate is a nonzero scalar multiple of \((q,0)^{\mathsf T}(q,0)\). The coefficient of \(A\) in the determinant is zero exactly when \(q^{\mathsf T}e=0\). In polynomial notation \(Q(X)=\sum_{i=0}^m q_iX^i\), the left-kernel equations are \(Q(1)=0\) and \((Q(T)b)_{k+j}=0\) for \(0\le j<m\). Writing \(Q=(X-1)V\) and using \((T-1)b=-TP\), these say precisely that the coefficient vector of \(V\) is in \(\ker M_m(P;k+1)\). This correspondence is bijective and \(q^{\mathsf T}e=Q(-1)=-2V(-1)\). This proves the asserted equivalence.

The companion `verify_shallit_even_shift_translate.js` is a bounded exact replay of the signed-square identity, the valuation statement and the kernel-root criterion; the argument above supplies the infinite scope.
