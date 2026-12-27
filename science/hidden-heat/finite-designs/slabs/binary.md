# Two materials with different ends can often be reconstructed at every length

**27 December 2026 · Analytic supplement to [Six pieces](README.md).** Use the same exchange experiment. The standard transfer-matrix context and its reference are in the main note. This is a proposed proof, pending independent review.

## Result

Suppose the pieces have a common known optical length $\tau$, the count $N$ is known and the only labels are $a$ and $b=ra$ with $r>1$. In particular a fixed inventory of either material suffices to know $\tau$ in the unit slab. The physical conductivities are $a^2,b^2$. Suppose the two ends use different labels.

If

$$
 r \left(\frac{4r}{(1+r)^2}\right)^k\ne1
 \qquad\text{for every integer }1\le k \le \lfloor(N-1)/2\rfloor,
 \tag{1}
$$

then the common-temperature summed-current response determines the entire word up to reversal. This holds for every $N$ whenever the conductivity ratio $r^2$ is rational. Thus for distinct end materials and rational conductivity ratios the three materials in the second example of the main note are minimal among **rearrangements of a fixed inventory**, even if one allows more equal-optical pieces.

The exceptions in (1) are possible failures of the argument. No ambiguity is claimed there. The proof concerns exact data with access to arbitrarily high Laplace frequency.

## Proof

Use $s>0$, $u=\tau\sqrt{s}$, $x=e^{-u}$ and $z=x^2$. The transfer matrix of a piece from the main note is

$$
 M_p=\frac{1}{2x}
 \begin{pmatrix}
 1+z & (1-z)/p\\ p(1-z)&1+z
 \end{pmatrix}.
$$

Write $M=M_{p_N}\cdots M_{p_1}$. Every entry is $x^{-N}$ times a polynomial in $z$ with a strictly positive constant term. The measured function is

$$
 \frac{Y(s)}{\sqrt s}=\frac{M_{11}}{M_{12}}+\frac{M_{22}}{M_{12}}-\frac{2}{M_{12}}.
$$

The last term is $O(x^N)$. The first quotient is the left inward admittance divided by $\sqrt{s}$ with unit left temperature and zero right temperature. The second is the corresponding admittance for the reversed word. Both quotients are analytic at $z=0$. Thus the observed response determines the sum of their coefficients of $z^j$ for every $0\le j<N/2$, by reading the coefficient of $x^{2j}$. In particular the limiting value is the sum of the two end labels. In a binary model this identifies the unordered pair, so orient the word with $a$ first and $b$ last.

Let $Y_i$ be the normalized left admittance of the suffix starting at $p_i$ with the far end held at zero, and set

$$
 R_i=\frac{Y_i-p_i}{Y_i+p_i},\qquad
 \rho_i=\frac{p_{i+1}-p_i}{p_{i+1}+p_i}.
$$

A single transfer gives $Y_i=p_i(Y_{i+1}+p_i\tanh u)/(p_i+Y_{i+1}\tanh u)$. Substitution yields

$$
 R_N=z,\qquad R_i=z\,\frac{\rho_i+R_{i+1}}{1+\rho_i R_{i+1}},\qquad
 Y_1=p_1\frac{1+R_1}{1-R_1}.
$$

Suppose the first $j$ labels are known, with $1\le j<N/2$. The coefficient of $z^j$ in $Y_1$ is a known term plus

$$
 2p_1 \rho_j\prod_{i<j}(1-\rho_i^2).
$$

Indeed the leading contribution of the next interface is $R_j=z\rho_j+O(z^2)$. To propagate a first difference of order $z^m$ one layer to the left, multiply by $z(1-\rho_i^2)$ to leading order. The final derivative for $Y_1$ at $R_1=0$ is $2p_1$. This proves the formula and permits the known term to be computed by setting $R_j=0$.

Now use the same argument from both ends. At either end the next coefficient is a choice between leaving the known term alone and adding a signed nonzero increment. Put $\rho=(r-1)/(r+1)$ and $q=1-\rho^2=4r/(1+r)^2$. The signs are known from the current labels. If $n_L,n_R$ denote the numbers of changes in the respective known prefixes, the magnitudes are

$$
 2a\rho q^{n_L},\qquad 2b\rho q^{n_R}.
$$

They are different by (1), since equality would require $r q^{n_R-n_L}=1$ with $1\le n_R-n_L\le j-1$. Consequently the four possible sums are distinct, regardless of the signs. Reading the observed coefficient recovers both next labels. Iteration reaches all pieces, including the shared center when $N$ is odd. This proves uniqueness.

## Arithmetic of the exceptions

Equality in (1) would imply

$$
 (1+r)^{2k}=4^k r^{k+1}.
$$

For positive rational $r=m/n$ in lowest terms this reads $(m+n)^{2k}=4^k m^{k+1}n^{k-1}$. As $m$ is coprime to $m+n$, it must be one, impossible for $r>1$. If $r$ is irrational and $r^2$ is rational, algebraic conjugation sends $r$ to $-r$. Taking absolute values of the conjugate equality would give $|1-r|^{2k}=4^k r^{k+1}=(1+r)^{2k}$, again impossible. This establishes the claim about rational conductivity ratios.
