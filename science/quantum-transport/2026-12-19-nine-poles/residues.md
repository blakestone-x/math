# A second certificate by exact partial fractions

The independent [checker](exact.py) uses the same integer design files and no sampled energy grid. It certifies both the moving-origin interpretation and, when the fixed inverse is provided, each fixed physical scattering matrix. The [record](exact.txt) gives the intervals for the three examples. In particular both interpretations of the degree-nine device give power between $0.37042612$ and $0.37042614$ at the exact reference heat. The [multiprecision calculation](digest.py) gives supplementary decimal estimates for the moving-origin convention. It is not used to verify an inequality.

Run from the directory containing the integer design files with assertions enabled.

~~~sh
python3 -B exact.py degree9.json degree11.json degree13.json
python3 -B digest.py degree9.json degree11.json degree13.json
~~~

Only the second command requires mpmath. The independent steps below use just the Python standard library.

## Matrix and moments

Use $x=E-2v_0$ where $v_0$ is either the variable bias $v$ or the central bias from the fixed device file. In terminal order $H,A,B,C$, write the logits $r_i+s_ix$ with
$$
 r=(v_0,a,d,2v_0-v),\qquad s=(1/2,b,e,1).
$$
Take the background $(I-K)^{-1}(I+K)P$ with $P$ selecting columns $B,C,H,A$ in that order. Starting from the background, left multiply successively in file order by
$$
 I+\frac{-2i\gamma_j}{x-z_j}\frac{u_j u_j^*}{u_j^*u_j},\qquad
 z_j=c_j-i\gamma_j .
$$
Here the Cayley entries, centers $c_j$ and widths $\gamma_j$ use the indicated integer scale. The vectors use pairs of integers without rescaling. The positive widths and skew-Hermitian $K$ are checked. The factors act by a scalar inner function on one line and by the identity on its complement. The determinant therefore has exactly one simple pole at each of the distinct $z_j$.

For real $x$ let $T(x)$ consist of entrywise squared amplitudes. Its rational extension is the entrywise product of $S(z)$ and $\overline{S(\bar z)}$. Hence
$$
 T(x)=T_0+2\Re\sum_j\frac{R_j}{x-z_j},
$$
where $T_0$ is the background probability matrix. Each $R_j$ is obtained by substituting the factor residue for that factor at $z_j$, keeping every other factor at $z_j$ and multiplying the result entrywise by $\overline{S(\bar z_j)}$. By the rational row-sum identity every $R_j$ annihilates constant vectors.

Let $M,W$ be the vectors of real-line Fermi integrals in moments $1,x$ relative to the filled sea $\mathbf1_{x<0}$. The usual logistic moments give
$$
 M_i=-r_i/s_i,\qquad W_i=(r_i^2+\pi^2/3)/(2s_i^2).
$$
For a lower pole $z$ set
$$
 A_i(z)=\tfrac12+i_{\rm imag}(r_i+s_i z)/(2\pi),\qquad
 F_i(z)=\psi(A_i(z))-\log s_i,
$$
where $i_{\rm imag}=\sqrt{-1}$ and $\psi$ denotes the digamma function. For any two occupations $f_i,f_k$,
$$
 \int_{\mathbb R}\frac{f_i(x)-f_k(x)}{x-z}\,dx=F_i(z)-F_k(z).
$$
To see this, close the interval $[-R,R]$ by a rectangle above it of height $R$, taking a sequence of heights uniformly separated from the two arithmetic progressions of Fermi pole heights. Such a sequence exists by excluding short fixed intervals of total upper density below one. The vertical sides have exponentially small occupation differences. The top edge has bounded integrated absolute occupation difference by the same exponential tails and separation from singularities, and $|x-z|^{-1}=O(1/R)$ there. The enclosed poles for occupation $i$ contribute $-\sum_{n=0}^{N_i-1}(n+A_i)^{-1}$ by residues, with $N_i=s_i R/(2\pi)+O(1)$. Subtract the corresponding sum for $k$ and use the defining series for $\psi$, retaining the difference of the two logarithmic cutoffs. This proves the formula.

The particle and first-moment vectors are consequently
$$
 U=(I-T_0)M-2\Re\sum_j R_j F(z_j),\qquad
 V=(I-T_0)W-2\Re\sum_j R_j(M+z_j F(z_j)).
$$
The second identity uses $x/(x-z)=1+z/(x-z)$. The script can subtract $\log 64$ from all components of $F$ since the residues annihilate constants. The five residuals are $U_A,V_A,U_B,V_B,V_H+2v_0 U_H-Q_*$ and the power is $vU_H$. Ordinary derivatives of these formulas in $v,a,b,d,e$ give the Jacobian. At fixed $v_0$ only the cold logit changes with $v$.

## Enclosing the special functions

All complex arithmetic uses rectangles with endpoints rounded outwards on the grid $10^{-50}$. Products bound the four real interval corners. Reciprocals use conjugation divided by squared modulus and require a strictly positive lower bound. The norm bound sums the two coordinate maxima. The constant $\pi$ uses Machin's identity with 40 alternating terms and the next-term bound. The logarithm near one uses $w=(z-1)/(z+1)$, $|w|\le2/5$, and the odd series through power 241 with tail at most $4(2/5)^{243}$.

For $A=A_i(z_j)$ the real part exceeds $1/2$. Translate to $Z=A+64$ by the digamma recurrence. Euler–Maclaurin gives
$$
 \psi(Z)=\log Z-\frac1{2Z}-\sum_{k=1}^{10}\frac{B_{2k}}{2k Z^{2k}}+R(Z),\qquad
 |R(Z)|\le\frac{530}{20\cdot64^{20}},\qquad
 |R'(Z)|\le\frac{530}{64^{21}} .
$$
Indeed apply Euler–Maclaurin with ten even corrections to the defining sum of reciprocal linear factors. The remainder for $\psi$ is up to sign the integral of the periodic Bernoulli polynomial $B_{20}(\{t\})$ times $(Z+t)^{-21}$ from zero to infinity. Its numerator has absolute value bounded by $|B_{20}|=174611/330<530$ by the Fourier series. Use $|Z+t|\ge64+t$, also after differentiating the remainder. The script evaluates $\log(Z/64)$ in place of $\log Z$. All arguments of the logarithm series are checked.

For $Q_*$ we isolate the root of $\log(1+e^{-u})=u/(1+e^u)$ within $10^{-32}$ of the displayed rational center in the code, and use $Q_*=2u\log(1+e^{-u})-3\operatorname{Li}_2(-e^{-u})$. The root is unique by the direct theorem. For $1<u<2$ the positive exponential sum through term 80 has tail below $10^{-60}$ by a geometric majorant beginning at $2^{81}/81!$. The dilogarithm through term 120 has tail at most $2(1/3)^{121}$ since $e^{-u}<1/3$ is checked on this interval box.

## Exact balance

For the residual vector $f$, let $A$ now denote the matrix supplied under inverse or fixed inverse in the data file, scaled by $10^{-8}$. On a closed maximum-norm box of radius $10^{-11}$ at the supplied center $y_0$, the checker evaluates the entire Jacobian by intervals and verifies
$$
 \|A f(y_0)\|_\infty<\tfrac12\cdot10^{-11},\qquad
 \sup\|I-Af'(y)\|_\infty<1/10 .
$$
Thus $y\mapsto y-Af(y)$ is a contraction from the box to itself. The second bound forces $A$ invertible. The fixed point therefore supplies both probe balances and the exact target heat, while the interval power bound applies throughout the box. This is a local existence and value certificate. It does not identify the minimum possible degree.
