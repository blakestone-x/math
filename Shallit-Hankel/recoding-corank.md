# Uniform Hankel rank bounds for recodings of the Shallit eight-letter word

Let \(R(x)\), for positive integers \(x\), be the Rook bit: 0 or 1 according as the odd part of \(x\) is 1 or 3 modulo 4. Let \(d_n=7c_n+3c_{n+1}\) be the signed sequence of Cora Shallit and Jeffrey Shallit's [eight-letter construction](https://arxiv.org/abs/2612.10148). Its alphabet is \((-10,-7,-4,-3,3,4,7,10)\). Any recoding of their positive word \(441+d_n\) is equivalently a pointwise assignment \(w_n=f(d_n)\).

**Theorem.** Let the numerical values of \(f\) lie in a characteristic-zero field, or in \(\mathbb F_p\) for a prime \(p\equiv3\pmod4\). If the recoded word is not periodic, then every shifted Hankel matrix of order \(8m\) has corank at most 16. At arbitrary order \(n\), the bound is \(16+(n\bmod8)\le23\). More precisely, at orders divisible by 8 the 16 functionals consisting of the ordinary sum and the alternating sum on each modulo-8 column class jointly detect every nonzero kernel vector. This applies to all 40 unresolved ternary recoding codes when their three assigned values are distinct over characteristic zero, and in characteristic \(p\equiv3\pmod4\) when the three residues are distinct. It bounds rank deficiency uniformly, but does not assert determinant nonvanishing.

## The block model

From \(\lambda_j=1-2R(j+1)\), one has \(b_j=1-R(j+2)-R(j+3)\), \(c_{2j}=(-1)^j\), \(c_{2j+1}=(-1)^j b_j\). For \(n=8q+u\), set \(e=q\bmod2\), \(r=R(q+1)\). Substitution gives this exact row as \(u\) ranges from 0 to 7:
\[
(d_{8q},\ldots,d_{8q+7})
=(7-3e,-3-7e,-7+3r,3+7r,10-3r,4-7r,-7-3e,3-7e).
\]
Thus \(w_{8q+u}=P_{u,e}+\kappa_u R(q+1)\), where \(P\) is a function of the indicated periodic data, and \(\kappa\) is supported in \(\{2,3,4,5\}\). Its four possibly nonzero entries are
\[
 f(-4)-f(-7),\quad f(10)-f(3),\quad
 f(7)-f(10),\quad f(-3)-f(4).
\]
This stencil vanishes exactly when the recoding identifies within each of the four groups \(\{-7,-4\},\{3,7,10\},\{-3,4\},\{-10\}\), in which case the word is periodic of period dividing 16. Conversely, if a stencil entry is nonzero then its modulo-8 subsequence contains a nonzero affine image of \(R\) and is not eventually periodic. Indeed, for any proposed positive period \(P\), choose a large power of two \(2^a\) divisible by \(2^{\nu_2(P)+2}\); the Rook bit at \(2^a+P\) and \(3\cdot 2^a+P\) is \(R(P)\), while the bits at \(2^a\) and \(3\cdot2^a\) are different. In particular the periodic partitions are exactly the 15 partitions of the four displayed groups, out of all 4,140 partitions of the eight letters.

## Rook annihilator lemma

A nonzero polynomial \(G(X)\) over any of the stated fields, divisible by \(X^2-1\), cannot have \(G(T)R\) vanish at \(\deg G\) successive positive indices. In characteristic \(p\equiv3\pmod4\), this is Lemma 3 of [the Shallits' paper](https://arxiv.org/html/2612.10148v1), on writing \(R(j)=(1-\lambda_{j-1})/2\) and using \(G(1)=0\). Their paperfolding lemma starts at index at least 1. If needed, translate the finite set of positive Rook arguments forward by a power of two divisible by \(2^{\nu_2(x)+2}\) for each argument \(x\), preserving all its Rook bits and ensuring the required starting index. Over characteristic zero, the equations on the coefficients of \(G\), including vanishing at 1 and \(-1\), are rational linear equations. Any nonzero solution therefore gives a nonzero rational solution, which can be taken primitive integral and reduced modulo 3; the degree may only decrease. This contradicts the finite-field conclusion.

## Proof of the rank bound

Take order \(8m\), shift \(s=8S+t\) with \(0\le t<8\), and a kernel vector \(v\) over the chosen field \(K\). Write its eight column-class polynomials as \(Q_a(X)=\sum_{\ell=0}^{m-1}v_{8\ell+a}X^\ell\) for \(0\le a<8\). Suppose all \(Q_a(1),Q_a(-1)\) vanish. For a fixed row class \(b\), the periodic part of each column class depends only on the parity of \(\ell\), so its contribution vanishes. The remaining equations, for rows \(8k+b\), \(0\le k<m\), amount to
\[
 (\widetilde P_b(T)R)(S+k+1+\lfloor(t+b)/8\rfloor)=0,
\]
where
\[
 \widetilde P_b(X)=
 \sum_{a=0}^7\kappa_{(t+a+b)\bmod8}
 X^{\lfloor(((t+b)\bmod8)+a)/8\rfloor}Q_a(X).
\]
Each carry exponent is 0 or 1. Thus \(\widetilde P_b\) has degree at most \(m\) and is divisible by \(X^2-1\). The Rook annihilator lemma forces all eight \(\widetilde P_b\) to be zero.

To uncouple the polynomial equations, let \(F=K(X)[Y]/(Y^8-X^{-1})\). This is a field: put \(Z=X^{-1}\) and apply Eisenstein to \(Y^8-Z\) in \(K[Z][Y]\). Put \(\mathcal K(Y)=\sum_{u=0}^7\kappa_uY^u\ne0\). Since \(Y^{-8}=X\), multiplying in \(F\) gives
\[
 \mathcal K(Y)\sum_{a=0}^7Q_a(X)Y^{-a}
  =\sum_{b=0}^7Y^{t+b}X^{\lfloor(t+b)/8\rfloor}\widetilde P_b(X)=0.
\]
Indeed the summand with \(u=(t+b+a)\bmod8\) has exponent \(u-a=t+b-8\lfloor(t+b+a)/8\rfloor\). Multiplication by the nonzero \(\mathcal K\) is invertible, and the eight powers \(Y^{-a}\) are linearly independent over \(K(X)\). All \(Q_a\) vanish and hence \(v=0\). This is injectivity of the 16 moment functionals on the kernel. At order \(8m+r\), the leading principal matrix of order \(8m\) gives corank at most \(16+r\). For orders below 8 the bound is immediate.

## No single-residue kernel for the residual positive codes

Suppose the recoding has both an active Rook phase in \(\{2,3,4,5\}\) and a nonconstant periodic phase in \(\{0,1,6,7\}\) with values \(a,b\) satisfying \(a^2\ne b^2\). This holds for every one of the residual 40 codes when their assigned values are distinct positive numbers; the companion verifier checks both purely combinatorial conditions on the codes.

Then no nonzero kernel vector at any shift and any order \(n\ge16\) can be supported in a single residue class modulo 8. If a kernel vector has that support, choose two consecutive rows in the row class selecting the nonconstant periodic phase. The corresponding pairs of periodic values alternate \((a,b)\) and \((b,a)\) as the within-class column index changes parity. The two equations force its coefficient sum on each parity to be zero because \(a^2-b^2\ne0\). In the row class selecting an active Rook phase the resulting polynomial annihilates at least \(\lfloor n/8\rfloor\) consecutive Rook entries, but has degree at most \(\lceil n/8\rceil-1\le\lfloor n/8\rfloor\) and roots at 1 and \(-1\). The Rook lemma then forces the vector to be zero.
