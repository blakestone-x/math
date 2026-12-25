# Deciding whether CP rank equals ordinary rank: exact real and rational hardness of square nonnegative Gram factorization

**Independently audited mathematical manuscript, 25 December 2026.** We isolate an exact complexity result about the rank-equality problem, not a first result on general CP rank. Berman–Dür–Shaked-Monderer's survey *Open Problems in the Theory of Completely Positive and Copositive Matrices* (ELA 29, 2015, 46–58, [doi:10.13001/1081-3810.2943](https://doi.org/10.13001/1081-3810.2943)), §4.2 printed p.54, asks for conditions for equality of ordinary rank and cp-rank. So–Xu [arXiv:1308.3193v2](https://arxiv.org/abs/1308.3193) give sufficient conditions and an algorithm under such conditions. The present contribution answers the exact recognition-complexity question, not their geometric classification of all possible sufficient conditions. We build on Shitov's general NMF and CP-rank hardness and the linear-order marker reduction proved in the companion manuscript [1]. The new ingredient is a Gram completion which transfers an arbitrary width query to the fixed excess zero, i.e. square factor existence. The construction works over the reals and, with a rational orthogonal-completion lemma, over the rationals as well.

**Review record.** The exact 29,938-byte candidate (SHA-256 `3cd7b6512dae41582a629fb38d8f082cd21d65241149e96e9564dcce3667a310`) received two independent internal mathematical PASS reviews. This reviewed revision changes status, adds the immediately equivalent orthogonal-rotation formulation below, and retains the complete construction and prior scope. These are internal mathematical audits, not external expert peer review or formal Lean verification.

- [Director independent cold audit](audit-director.md), 2,452 bytes SHA-256 `67d3732279fe285accc76b8e4f3eefd2cd624709de4efb34c2345fec0c153ce7`.
- [Predual2 independent cold audit](audit-predual2.md), 7,925 bytes SHA-256 `1cfc4b13fe425fe1303f5a0e247e001ed19589a38af29338984ebea6a511ac6e`.

## 1. Statements

Let \(\operatorname{cp}_F(S)\) be the least width of an entrywise nonnegative \(F\)-matrix \(X\) satisfying \(XX^{\mathsf T}=S\), with \(F=\mathbb R\) or \(\mathbb Q\); let \(\operatorname{rank}_{+,F}(A)\) be the nonnegative factorization rank of a rectangular nonnegative \(A\) over \(F\). Every CP factor has width at least the ordinary rank of its Gram matrix. For a positive definite matrix of order \(n\), therefore, \(\operatorname{cp}_F(S)=\operatorname{rank}(S)\) means precisely that \(S\) has a square nonnegative \(F\)-factor \(XX^{\mathsf T}\).

**Theorem 1.** Given a positive definite rational symmetric matrix \(S\) of order \(n\) and a valid explicitly supplied nonnegative rational Gram factor \(W\) with \(WW^{\mathsf T}=S\) (of arbitrary width), deciding whether \(\operatorname{cp}_{\mathbb R}(S)=n\) is \(\exists\mathbb R\)-complete. In particular the rank-excess parameter does not yield a tractable slice at excess zero unless \(\mathrm P=\exists\mathbb R\).

**Theorem 2.** Given the same type of input, deciding whether \(\operatorname{cp}_{\mathbb Q}(S)=n\) is decidable if and only if rational polynomial solvability (Hilbert's tenth problem over \(\mathbb Q\)) is decidable. The latter asks whether an explicitly given integer-coefficient polynomial has a rational zero. More precisely, there is one polynomial-time rational matrix construction from arbitrary nonnegative rational rectangular \(A\) and width query \(k\) which gives \(S_*(A,k)\) of order \(24(p+q)+k\) and a rational CP certificate, and simultaneously
\[
 \operatorname{cp}_{F}(S_*(A,k))=\operatorname{rank}(S_*(A,k))
 \iff \operatorname{rank}_{+,F}(A)\le k,\qquad F\in\{\mathbb Q,\mathbb R\}. \tag{1}
\]
Here \(0\le k\le\min(p,q)\), \(p,q\ge1\). For the Diophantine decision equivalence, the forward reduction from rational Diophantine solvability to computing rational NMF rank is the credited Shitov universality result (Theorem 17 and its proof in the extended [viXra:2101.0167v1](https://vixra.org/pdf/2101.0167v1.pdf)); we explicitly separate that source result from ours. Our matrix reduction (1) is polynomial-time; no stronger H10(Q) time-complexity statement is needed.

A consequence of (1) and Shitov's field-dependence results is that there exist positive definite rational matrices with some supplied rational nonnegative rectangular Gram factor, but having a nonnegative square real Gram factor and **no nonnegative square rational Gram factor**. The same construction also provides a rational unrestricted square Gram factor (with signs permitted) for these matrices, as shown below. Thus a rational obstruction remains even after excluding irrationality of every square Gram factor as an explanation.

For the fixed-field real result alone, the smaller \(\ell=1\) predecessor gives order \(6(p+q)+k\). We present the common-field version as well, since it provides a uniform proof concentrating both reductions in the same fixed-zero slice.

## 2. Normalized exact marker reduction, recalled with the required factor properties

We recall the full-rank marker calculation from the companion manuscript [1], including the explicit factors on which the completion depends. Shitov's extended universality manuscript §4, Theorem 24, already converts NMF width to CP width using quadratically many four-cycle marker gadgets. The following weighted full-rank marker and collective residual are the linear-order improvement from [1]; no novelty is claimed here for its already proved interface.

Put \(s=p+q\), \(r_0=\min(p,q)\), choose a known rational trivial NMF \(A=U_0V_0^{\mathsf T}\) of width \(r_0\), using an identity factor on the smaller side, and write \(W_0=\binom{U_0}{V_0}\). All entries in these two matrices are at most \(L=\max(1,\max_{ij} A_{ij})\). Set \(m_0=1+sL\), \(M=m_0^2\) and \(c=M+r_0 L^2+1\). Define
\[
 B=\begin{pmatrix}2&1&1&0&0&0\\0&0&0&1&1&1\\
 1&0&0&1&0&0\\0&1&0&0&1&0\\0&0&1&0&0&1\end{pmatrix},\qquad
 w=(0,1,-1,0,-1,1)^{\mathsf T}.
\]
Then \(B\) has row rank five, \(Bw=0\), \(w^{\mathsf T}{\bf1}_6=0\), and \(\|w\|^2=4\). Indeed, the three last rows imply that kernel coordinates occur in three opposite pairs; the first two rows then force the first and fourth coordinates to vanish and the other two free first-half coordinates to be opposite. Hence the kernel is exactly the line spanned by \(w\). The Gram \(H=BB^{\mathsf T}\) has its offdiagonal support the triangle-free \(K_{2,3}\). Every nonnegative factor of \(H\) needs at least six columns, since every positive edge must occur in a column whose support is a clique (of size at most two), and there are six different positive edges. The displayed \(B\) attains six.

For an integer \(\ell\ge1\), construct \(S_\ell(A)\) with base rows divided into left \(p\) and right \(q\) rows and \(\ell p\), \(\ell q\) marker groups on their respective sides, each group of order five. Its base submatrix is
\[
 \begin{pmatrix}
 6\ell p c^2 J_p+M I_p+U_0U_0^{\mathsf T}&A\\
 A^{\mathsf T}&6\ell q c^2 J_q+M I_q+V_0V_0^{\mathsf T}
 \end{pmatrix}. \tag{2}
\]
Here \(J_t\) is the all-one \(t\times t\) matrix. Each group has diagonal block \(H\); different groups have cross block zero, and the cross block of each group with any base row on the opposite side is zero. The cross block with any base row on its own side is \(c{\bf 1}_6^{\mathsf T} B^{\mathsf T}\).

The explicit nonnegative factor construction uses six private columns per marker group. In those columns the group has rows \(B\), all other markers and opposite-side base rows are zero, and the own-side base row \(i\) is \(c{\bf 1}_6^{\mathsf T}+t_i w^{\mathsf T}\). Its base Gram contribution is \(6c^2J+4tt^{\mathsf T}\); the cross terms vanish because \(w^{\mathsf T}{\bf1}_6=0\), and base-marker entries stay fixed because \(Bw=0\). The factor is entrywise nonnegative when \(|t_i|\le c\).

For any width-\(j\) NMF \(A=UV^{\mathsf T}\) using \(j\le r_0\) nonzero terms, normalize each column of \(U\) by dividing by its positive maximum and multiply the matching column of \(V\) by the same maximum; then \(0\le U_{ih}\le1\) with some entry equal to 1 in each column, and \(V_{jh}\le L\) by the corresponding nonnegative entry of \(A\). The two symmetric residuals
\[
 P_L=M I_p+U_0U_0^{\mathsf T}-UU^{\mathsf T},\qquad
 P_R=M I_q+V_0V_0^{\mathsf T}-VV^{\mathsf T}
\]
are positive definite: the operator norms of the subtracted terms are at most \(s^2 L^2 < M\). Their diagonal entries are at most \(M+r_0L^2\). For real matrices one writes \(P_L=4TT^{\mathsf T}\) with \(p\) columns, and \(P_R\) similarly with \(q\) columns, for example by Cholesky. For rational matrices an exact rational \(LDL^{\mathsf T}\) factorization has positive rational pivots and each pivot is a sum of four rational squares by Lagrange: write a positive rational \(a/b=(ab)/b^2\) and use four integer squares for \(ab\). Thus there are rational \(T\) of width \(4p\), respectively \(4q\), satisfying the same Gram identities. Each entry in these factors has magnitude at most \(\sqrt{M+r_0L^2}/2<c\), by the diagonal bound. Allocate one column of \(T\) to each corresponding marker group (with additional zero columns if needed). Finally use \(j\) unmarked columns \(W=\binom UV\), zero on marker rows, to supply the remaining Gram terms and the cross block \(A\). This constructs a factor of width \(6\ell s+j\) with \(\ell=1\) for reals and \(\ell=4\) for both fields.

For the reverse bound, any nonnegative Gram factorization must use at least six distinct columns touching each marker group. Different groups use disjoint column sets by their pairwise zero inner products. A column touching one side's marker vanishes on all opposite-side base rows. All these \(6\ell s\) or more columns therefore make no contribution to the left-right block \(A\). The remaining columns form some NMF of \(A\), so at least \(\operatorname{rank}_{+,F}(A)\) additional columns are needed.

Since \({\bf1}_6\) lies in the row span of \(B\), the Schur complement after eliminating all positive definite \(H\)-blocks subtracts exactly \(6\ell p c^2 J_p\), \(6\ell q c^2 J_q\). The resulting \(MI_s+W_0W_0^{\mathsf T}\) is positive definite. Thus
\[
 \operatorname{rank}(S_\ell(A))=(1+5\ell)s,\qquad
 \operatorname{cp}_F(S_\ell(A))=6\ell s+\operatorname{rank}_{+,F}(A), \tag{3}
\]
where the second identity applies for real \(\ell\ge1\), rational \(\ell\ge4\).

There is always an explicit rational nonnegative factor of width \(6\ell s+r_0\), constructible in polynomial bit time even for \(\ell=1\): use the known NMF \(U_0,V_0\), so \(P_L=MI_p\), \(P_R=MI_q\); assign \(t=(m_0/2)e_i\) at one marker group per base coordinate and zero at the remainder. All numbers in this factor are rational.

**Uniform column guard.** The particular factor constructed above from any normalized minimal NMF has each of its \(6\ell s+j\) columns nonzero, with column sum at least 1. This is because every marker-private column contains a positive integer entry in \(B\), while each normalized NMF column contains a base entry equal to 1 from \(U\). A zero matrix \(A\) uses the empty NMF and needs only the marker columns. The guard holds for both real and rational constructions and needs no bound on the rational or algebraic complexity of a solution.

## 3. Gram dilation to ordinary-rank equality

Fix \(0\le k\le r_0\). Let \(S=S_\ell(A)\), where \(\ell=1\) for the smaller real reduction or \(\ell=4\) for the common-field reduction. Write
\[
 d=(1+5\ell)s,\quad r=6\ell s+k,\quad h=r-d=(\ell-1)s+k,\quad a=2^r.
\]
Let \(e={\bf1}_d\), \(f={\bf1}_h\); for \(h=0\) all corresponding blocks are empty. Define the rational matrix of order \(r\)
\[
 \boxed{Z=\begin{pmatrix}
 S & a\,Se f^{\mathsf T}\\
 a\,f e^{\mathsf T}S & a^2(e^{\mathsf T}Se)ff^{\mathsf T}+I_h
 \end{pmatrix}.} \tag{4}
\]
Its Schur complement with respect to \(S\) is \(I_h\), so \(Z\) is positive definite and its ordinary rank is exactly \(r\). All entries are nonnegative. Its explicit rational nonnegative certificate is, from the known rational certificate \(W_S\) of \(S\),
\[
 \begin{pmatrix}W_S&0\\ a f e^{\mathsf T}W_S&I_h\end{pmatrix}. \tag{5}
\]
Its Gram is exactly (4), including the cross block. This witness has width \((6\ell s+r_0)+h\); it need not be square. Positivity and rational CP membership therefore hold even on no-instances. The width of the *minimum* factor is the issue.

Any \(F\)-factor of \(Z\) with at most \(r\) columns, upon restriction to its first \(d\) rows, gives an \(F\)-factor of \(S\) of width at most \(r\). Equation (3) then gives \(\operatorname{rank}_{+,F}(A)\le k\). This proves necessity without any assumptions about the minimizing factor.

For sufficiency, assume \(\operatorname{rank}_{+,F}(A)=j\le k\), and take the explicit factor of \(S\) given in §2. It has width \(6\ell s+j\) and column sums at least 1. Pad to exactly \(r=6\ell s+k\) nonzero columns by repeatedly replacing a column \(b\) by two columns \((3/5)b,(4/5)b\). This preserves its Gram since \((3/5)^2+(4/5)^2=1\), and works equally over both fields. At most \(r\) splittings are needed; every final column sum is at least \((3/5)^r\), regardless of which columns are split. Denote the resulting matrix \(X\in F_+^{d\times r}\), so
\[
 XX^{\mathsf T}=S,\qquad t=e^{\mathsf T}X\ \text{ has }\
 t_i\ge (3/5)^r,\quad at_i\ge (6/5)^r\ge1. \tag{6}
\]

Over \(\mathbb R\), the kernel of \(X\) has dimension \(h=r-d\) and hence an orthonormal basis. Let \(K\) be the \(h\times r\) matrix formed by these basis rows. Then
\[
 XK^{\mathsf T}=0,\qquad KK^{\mathsf T}=I_h,\qquad |K_{ij}|\le1.
\]
Consequently the new rows \(Y=af t+K\) are entrywise nonnegative by (6). Their Gram has cross terms zero because \(t K^{\mathsf T}=e^{\mathsf T}XK^{\mathsf T}=0\) and \(t t^{\mathsf T}=e^{\mathsf T}Se\). Direct multiplication gives
\[
 \binom XY\binom XY^{\mathsf T}=Z.
\]
This is a square nonnegative factor of size \(r\), proving sufficiency for the reals. Over the rationals we cannot simply choose an orthonormal basis of an arbitrary rational kernel; it need not exist rationally. The next section addresses this exactly.

## 4. Rational kernel completion and a fixed rational unrestricted reference

We use two simple elementary facts with explicit rational construction.

**Equal-Gram rational frames.** If \(P,Q\in\mathbb Q^{d\times r}\) satisfy \(PP^{\mathsf T}=QQ^{\mathsf T}\), with this common Gram positive definite, then there exists an orthogonal \(O\in\mathbb Q^{r\times r}\) such that \(PO=Q\). To prove this, align the rows one at a time with rational Householder reflections. Suppose the rows of \(P\) have been made equal to those of \(Q\) through row \(i-1\). Let \(u,v\) be the current \(i\)-th row of transformed \(P\) and the \(i\)-th row of \(Q\), respectively, viewed as column vectors. They have the same length and the same inner products against previously matched rows by equality of the Grams. If \(u=v\), use identity. Otherwise
\[
 R=I-\frac{2(u-v)(u-v)^{\mathsf T}}{\|u-v\|^2}
\]
is a rational orthogonal matrix fixing all prior rows, and it maps \(u\) to \(v\): using \(\|u\|^2=\|v\|^2\), the scalar \(2\langle u-v,u\rangle/\|u-v\|^2\) equals 1. Apply this on the right to each row (the reflection is symmetric). After finitely many steps the product is the required rational \(O\). Only existence is needed, not an algorithm that computes it from an unknown rational NMF witness.

**Reference width and rational kernel metric.** Instead of assuming a rational orthonormal kernel basis exists, choose an unrestricted rational Gram factor \(P\in\mathbb Q^{d\times r}\) of \(S\), and preserve the Gram of an explicitly computed rational kernel basis when extending to square size. We now construct the reference factor.

Every marker has six columns and rational unit kernel vector \(w/2\). A rational Householder matrix aligns this vector with a coordinate axis, by the same calculation as above. In the resulting six coordinates the marker's rows and the fixed base vector \(c{\bf1}_6^{\mathsf T}\) have last coordinate zero. We can therefore isolate five columns for its fixed Gram contribution and leave the last coordinate free. Across \(4s\) markers, the five-coordinate blocks use \(20s\) columns. Their rational rows produce precisely \(H\), the prescribed base-marker cross block, and \(6\ell p c^2J_p\), \(6\ell q c^2J_q\), with nothing else. The remaining part of the desired base submatrix is \(MI_s+W_0W_0^{\mathsf T}\), and its unrestricted rational Gram factor \([m_0 I_s,W_0]\) has width \(s+r_0\). Extend these columns by zeros on marker rows.

This gives a rational unrestricted Gram factor \(P\) of width \(20s+s+r_0=d+r_0\) (for \(\ell=4\)), padded by zeros to \(r=24s+k\). This by itself is not enough to give a rational orthonormal kernel, because the \(d\times d\) Gram \(S\) need not be a rational square Gram. Instead, we use a modified dilation in which the new-row Gram is the restriction of the standard Euclidean form to the kernel of this fixed reference. Importantly, the reference has an explicitly rational basis for its kernel. We can choose a rational basis with uniformly bounded coordinates, simply by choosing a free-coordinate pivot basis and dividing by a rational bound for its entries.

Let \(K_0\in\mathbb Q^{h\times r}\) be any rational full row rank kernel basis of \(P\) with entries bounded in absolute value by \(1/r\). Compute it by exact rational elimination (polynomial bit complexity) followed by scaling by a common positive rational. Put \(G=K_0K_0^{\mathsf T}\succ0\) (empty for \(h=0\)); it is rational. If \(X\) is the padded rational yes factor from (6), the equal-Gram rational frame lemma yields rational orthogonal \(O\) with \(PO=X\). Then \(K=K_0O\) has
\[
 XK^{\mathsf T}=0,\quad KK^{\mathsf T}=G,\quad |K_{ij}|\le \| (K_0)_{i,:}\|_2\le r^{-1/2}\le1. \tag{7}
\]
Thus for the rational theorem, replace lower right \(I_h\) in (4) by this fixed \(G\). The same argument proves equivalence over either field: for a real yes factor use the real version of the equal-Gram frame lemma. The matrix still has positive definite Schur complement \(G\). However, to preserve the supplied rational nonnegative certificate one must realize \(G\) using explicit rational nonnegative rows or a signed Gram correction with nonnegative baseline. \(G\) need not be entrywise nonnegative, so directly replacing \(I_h\) in (5) by \(K_0\) is invalid. We supply a robust certificate in §5 which also gives the final precise common-field construction.

## 5. Uniform supplied rational nonnegative certificate for the modified rational dilation

The known rational CP factor \(W_S\) from §2 has width \(m=24s+r_0\), possibly larger than \(r=24s+k\). Its original column sums are at least 1. Pad by zeros only if \(m<r\); in fact \(m\ge r\) under \(k\le r_0\). Append no zero columns. The padded reference \(P\) of §4 can be extended by zeros from width \(r\) to width \(m\), and call the result \(P'\); then \(P'P'^{\mathsf T}=S=W_SW_S^{\mathsf T}\). Extend \(K_0\) by zeros correspondingly to a rational \(K_0'\). By the equal-Gram frame lemma there exists rational orthogonal \(O'\) with \(P'O'=W_S\). Put \(K'=K_0'O'\). It has \(W_SK'^{\mathsf T}=0\), \(K'K'^{\mathsf T}=G\), \(|K'_{ij}|\le1\). Therefore 
\[
 W_Z=\binom{W_S}{a f e^{\mathsf T}W_S+K'} \tag{8}
\]
is a rational nonnegative certificate for the modified \(Z\) and has no more than \(m\) columns. Its Gram is the target matrix because the cross terms with the kernel vanish. In particular every entry of the target is nonnegative, even though some entries of \(G\) itself could have been negative.

For polynomial-time construction of the certificate, we should not rely on a sequence of rational Householder reflections without a bit-size bound. Here there is an explicit single block-orthogonal construction avoiding any growth. We choose the unrestricted reference \(P\) and \(K_0\) in a way that transfers directly to \(W_S\).

Start from the known rational nonnegative certificate in §2, which consists of \(4s\) six-column groups, plus \(r_0\) unmarked columns. For each group choose the rational Householder \(H_0\) which sends \(w/2\) to the sixth coordinate, and apply it on the right on that group to the known certificate. Its first five coordinates now have marker rows \(B H_0\) and base contribution \(c{\bf1}_6^{\mathsf T}H_0\) with sixth coordinate zero. The vector \(t_i w^{\mathsf T}\) transfers only to the sixth coordinate, with entry \(2t_i\) (the chosen reflection is symmetric and sends \(w/2\) to the sixth coordinate). In the known certificate \(t=(m_0/2)e_i\) at one group per base coordinate \(i\). Thus its sixth coordinate in that group is precisely the column \(m_0 e_i\) on the base, zero elsewhere; at the remaining \(3s\) groups the sixth coordinate is identically zero. The unmarked \(W_0\)-columns are unchanged. Consequently the transformed certificate consists of \(20s+s+r_0=d+r_0\) possibly nonzero columns and exactly \(3s\) prescribed zero columns. Relabel these columns by a fixed rational permutation so the latter zero columns are last.

The reference \(P\) is obtained by dropping \(m-r=r_0-k\) of these prescribed zero columns; there are \(3s\) available, and \(r_0\le s\). Thus \(P\) has width \(r\), Gram \(S\), and is exactly the explicit reference already constructed. Choose \(K_0\) by rational kernel elimination in this \(P\), scale its coordinates to magnitude at most \(1/r\), then insert zeros in the deleted slots to obtain \(K_0'\). This aligns with the transformed certificate \(P'\). The block reflection and permutation that transformed \(W_S\) into \(P'\) are explicitly known, have rational entries of polynomial bit length and form a rational orthogonal matrix \(R_0\) with \(W_S R_0=P'\). We can take \(K'=K_0'R_0^{\mathsf T}\) in (8), computed by block operations and permutation. This supplies the promised rational nonnegative certificate **in polynomial bit time**, without seeking an arbitrary solution to an arithmetic feasibility problem.

The final common-field target is therefore (4) with \(I_h\) replaced by this rational \(G=K_0 K_0^{\mathsf T}\), and certificate (8). Over either field the lower bound from restricting to \(S\) remains valid, and the sufficiency proof uses (7) and (6). The matrix's Schur complement is \(G\succ0\). This proves (1).

The strong rational square-completion property over the *unrestricted* signed field also follows: use \(\binom P{a f e^{\mathsf T}P+K_0}\) of order \(r\) as a rational square Gram factor. It need not be nonnegative. This verifies the distinguishing statement following Theorem 2.

**Important distinction.** The identity Schur complement in the real-only dilation is sufficient for its real result. For the rational extension we do not claim that \(S_4\) necessarily has a rational square Gram factor or that its kernel has a rational orthonormal basis. The kernel metric \(G\) is essential. This is why the proof uses a fixed rational reference of width \(r\) and transfers its entire selected kernel basis via equal-Gram rational orthogonal maps.

All construction costs are polynomial in the input length: \(s,r,d,m\) are \(O(p+q)\), the original certificate uses rational arithmetic of polynomial bit size, \(2^r\) has \(r+1\) binary bits, and rational elimination and fixed block rotations are polynomial-time operations. The scale in choosing \(K_0\) can be, for example, \(r(1+\max |K_{0,ij}^{\rm raw}|)\), rational with polynomial bit length, ensuring the bound in (7). Square Gram products and the block formula produce only polynomial bit growth.

## 6. Complexity consequences

For real input encoded by rational entries, checking a supplied certificate and positive definiteness is polynomial, and the equality of CP rank with matrix order \(r\) is a single existential real formula requiring a square entrywise nonnegative \(X\) and \(XX^{\mathsf T}=Z\). Hardness follows from Shitov's general NMF decision completeness [2], via §3 for \(\ell=1\) or the common-field form for \(\ell=4\). This proves Theorem 1. Notice the target query has no factor-width parameter other than its matrix order. Fixed-excess zero remains hard.

For the rational decision problem, the same polynomial-bit reduction from rational NMF width with \(\ell=4\) gives the reverse direction of Theorem 2. The equivalence of rational NMF rank computability and rational Diophantine solvability is Shitov's extended [2], §3.3, Theorem 17. An algorithm for rational width queries computes this rank by finitely many queries, since the trivial rational factor gives the known upper bound. Conversely rational square factor feasibility is itself rational Diophantine feasibility: encode nonnegativity \(X_{ij}\ge0\) by \(X_{ij}=\sum_{v=1}^4 y_{ijv}^2\), use the Gram equalities and clear the input denominators, then take the sum of squares of the integer-coefficient equality polynomials. This is one integer-coefficient polynomial of degree at most four in polynomially many rational unknowns. Thus the exact equivalence of decidability holds unconditionally, independently of polynomial encoding conventions. Our explicit matrix transformation and its inverse decision implication (1) are polynomial-time, as is the reverse polynomial encoding just given. No claim that NMF field-dependence or the general H10(Q) reduction is new.

For an arbitrary rational polynomial query, a Shitov reduction to the relevant rational NMF width \(k\) can be normalized so \(k\le\min(p,q)\) without changing its answer: if the threshold is at least this trivial rank bound, return a fixed yes-instance (the \(1\times1\) identity with its factor); if a negative threshold is supplied, return the fixed no-instance obtained, for example, by the same construction with \(A=(1)\) and \(k=0\). The cases \(k=0\) and \(A=0\) in the construction itself are legal. The known source result includes rational-vs-real rank gaps; choosing such \(A\) and \(k=\operatorname{rank}_{+,\mathbb R}(A)<\operatorname{rank}_{+,\mathbb Q}(A)\) gives the same-input square-factor separation.

For context, OpenAI's [October 6, 2026 preprint](https://github.com/openai/math/tree/main/preprints/Hilberts-tenth-problem-over-the-rational-numbers-October-6-2026) claims a negative resolution of H10(Q), and [arXiv:2610.20691](https://arxiv.org/abs/2610.20691) builds on its claim. We have not independently verified these number-theoretic manuscripts or their external review status. We report the unconditional equivalence of decision problems, not an unconditional new claim of undecidability.

### 6.1 Equivalent orthogonal-rotation recognition

An equivalent geometric decision problem has a rational invertible \(r\times r\) matrix \(B_*\) as input, with a supplied rational rectangular nonnegative Gram factor of \(B_*B_*^{\mathsf T}\), and asks whether there exists \(O\in F^{r\times r}\) orthogonal with \(B_*O\ge0\) entrywise. Equivalence of square Gram factors and orthogonal rotations is classical (compare So–Xu [4]); the new conclusion is its complexity on this explicit input class. In the common-field construction use the rational unrestricted square factor
\[
 B_*=\binom{P}{a f e^{\mathsf T}P+K_0}
\]
from §5. Its Gram is \(Z\), so it is rational, nonsingular by positive definiteness of \(Z\), and polynomial-bit constructible. The supplied certificate of \(Z\) is (8). For any square factor \(X_*\) of \(Z\) over \(F\), \(O=B_*^{-1}X_*\) satisfies \(OO^{\mathsf T}=I\), hence is orthogonal; conversely \(B_*O\) is a square Gram factor. Thus over the reals this rotation problem is \(\exists\mathbb R\)-complete, and over the rationals its decidability is equivalent to H10(Q). The witnesses explicitly give an unrestricted signed basis whose rows have nonnegative pairwise inner products, but whose simultaneous rotation into the nonnegative orthant is difficult. This is a reformulation of the same theorem, not a separate hardness reduction or independent problem count.

## 7. Sources, scope and priority record

[1] Companion manuscript, *Linear-order exact reduction from nonnegative rank to completely positive rank excess: positive definite inputs with supplied rational Gram factors, and real/rational rank transfer*, reviewed v2, 30,139 bytes SHA-256 \`771e41999913453bb7e7b8807831b8b0824b7e7a64517b7643b31b09661230c0\`. The normalized marker calculation is reproduced in §2. Both independent internal mathematical receipts on this predecessor passed; the audit status does not extend automatically to the present new square-completion argument.

[2] Y. Shitov, *A universality theorem for nonnegative matrix factorizations*, [arXiv:1606.09068](https://arxiv.org/abs/1606.09068); extended version [viXra:2101.0167v1](https://vixra.org/pdf/2101.0167v1.pdf), §§3,4, especially Theorems 7 (NMF complexity), 10 (CP-rank complexity), 13 (field dependence), 17 (rational NMF and H10(Q)), 24 (exact CP-width reduction from NMF with quadratically many markers), and Example 21 / Lemma 22 (four-cycle marker). The precise earlier CP-rank theorem is fully credited. We do not claim first CP-rank hardness, or the first rational nonnegative rank obstruction.

[3] A. Berman, M. Dür, N. Shaked-Monderer, *Open problems in the theory of completely positive and copositive matrices*, ELA 29 (2015),46–58, [doi](https://doi.org/10.13001/1081-3810.2943), [primary PDF](https://journals.uwyo.edu/index.php/ela/article/download/1477/1477/1477), §4.2 printed p.54. This explicitly poses the equality-condition problem, mentioning known small-order, low-rank and graph classes. Our result assigns exact computational complexity to unrestricted recognition of the equality even on a narrower PD/certificate family; it is not a classification of graphs with equality for every matrix realization.

[4] W. So, C. Xu, *When does cp-rank equal rank?*, [arXiv:1308.3193v2](https://arxiv.org/abs/1308.3193), revised 10 September 2013. The primary source gives easy-to-check sufficient conditions and an algorithm and reformulates equal-rank Gram factors via orthogonal geometry. We do not claim novelty for that geometric reformulation. No NP-hardness result is stated in that source.

[5] V. Kalofolias, E. Gallopoulos, *Computing symmetric nonnegative rank factorizations*, LAA 436 (2012),421–435, [doi:10.1016/j.laa.2011.03.016](https://doi.org/10.1016/j.laa.2011.03.016), special case with a diagonal principal submatrix whose order equals rank. This is not unrestricted recognition.

Direct prior check 25 December 2026: the World Research State catalog of 12,447 works and 12,637 versions returned zero for exact source ID 1308.3193, “cp rank equal rank complexity,” “completely positive rank equal rank hardness.” The broader “nonnegative square Gram factor complexity” returned three unrelated results, concerning self-polar polytopes, coupled spectrahedra certificate bounds, and photonic estimators. Internal repository code search returned zero for 1308.3193 and cp-rank; “square factor nonnegative Gram” returned unrelated terms. Conventional searches targeting equality, exact square factors, fixed excess and rational feasibility found the credited survey and sufficient-condition literature, plus Shitov's general CP/NMF rank hardness, but not this recognition theorem. Hexagon/EvidencePress indexed searches revealed maximal-rank extremal constructions rather than square-factor decision complexity; direct complete alternate-catalog coverage is not asserted. Priority remains provisional.

All target matrices are positive definite and have explicitly supplied rational nonnegative rectangular Gram factors. Offdiagonal zeros in the upper-left marker construction remain: strictly entrywise-positive matrices and the interior of the completely positive cone are not asserted. The certificate need not achieve the target square width. No claim is made about rational CP membership in the absence of a width bound or about the graph-uniform rank-equality problem. The mathematical construction has passed the two independent internal audits identified above. Priority remains provisional; no external referee acceptance or formal certification is claimed.
