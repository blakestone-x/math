# The exact eventual diameter of five integers with distinct iterated sums

December 19, 2026. Independently internally audited; no external peer review or priority claim.

Let \(D_5(h)\) be the smallest diameter of five integers whose unordered sums of \(h\) terms, with repetition allowed, are all distinct. With \(H=h+1\),
\[
 \boxed{D_5(h)=\frac7{25}H^3+\frac6{25}H^2+O(H)
       =\frac7{25}h^3+\frac{27}{25}h^2+O(h).}
\]
The estimate covers all sufficiently large integer \(h\), not just a subsequence. In fact §3 determines the **exact eventual minimum at every integer** by a short table, including its linear and constant corrections. No explicit threshold for when the table begins to hold is asserted. The minimizing set is eventually unique up to translation and reflection. The proof combines the [global leading coefficient](../five-mark-exact-diameter-3954/theorem.md), the [classification of all critical lattices at the minimizing endpoint](../five-mark-full-critical-lattice-classification-3959/theorem.md), and two new finite arithmetic checks with matching bounds.

## 1. Lower bound: a quantized first-order cost

Consider an optimal ruler \(\{0,p_1,p_2,p_3,b\}\). The earlier upper bound gives \(b\le(7/25)H^3+O(H^2)\), and the leading lower bound gives the reverse at this accuracy. Put \(v=(p_1,p_2,p_3)/b\), \(\alpha=v_1,\ \delta=1-v_3,\ \ell=1-\alpha-\delta,\ s=(v_2-v_1)/\ell\). Let \(D_0=7/25\). The projected relation lattice after division by \(H\) has determinant \(b/H^3\): the index before scaling is \(b/\gcd(p_1,p_2,p_3,b)\), and the leading bound forces the gcd to be one for large \(h\). All its nonzero points have gauge \(N_v\ge1\), since otherwise an integer signed relation has order at most \(h\), and padding both multisets with zeros gives a forbidden equality.

Reflect so the compressed shape is near \(s=0\), and pass to its determinant-one sheared coordinates \(X=x_1+(1-s)x_2/2,\ Y=x_2,\ Z=x_3+s x_2/2\). The [localization proof for the sharp edge](../five-mark-sharp-collision-free-edge-3961/theorem.md) applies deterministically with scale \(H^{-1}\). A basis \(B\) lies in a small local chart about an endpoint critical representative \(B_*\), with six smooth physical compressed contact residuals \(h_j\ge0\) and free tangent coordinates \(w\). Uniformly across the finite charts,
\[
 s,\alpha,\delta,h_j=O(H^{-1}),\qquad
 w=O(H^{-1/2}),\qquad B-B_*=O(|w|+H^{-1}).
\]
Write \((a,\sigma,d)=H(\alpha,s,\delta)\), and denote the physical rows of \(B_*\) by \(X_*,Y_*,Z_*\), with \(P_*=X_*+Y_*/2\). For each current basis vector, its signed total multiplicity on the upper pair of marks is
\[
 n_i=H(x_{3,i}-v\cdot x_i)\in\mathbb Z
\]
in the unsheared scaled coordinates \(x\). This is an integer because \(Hx\) lies in the integer projected relation lattice and the coefficient on the last mark is \(-Hv\cdot x\). The row \(n\) is nonzero since the functional \(x\mapsto x_3-v\cdot x\) is nonzero on a full-rank basis. Its values are bounded, and
\[
 n=-aP_*-\sigma Y_*+d Z_*+O(|w|+H^{-1}).
\]
In fact \(x_3-v\cdot x=\delta x_3-\alpha(x_1+x_2)-\ell s x_2\); the factor \(\ell\) differs from one by \(O(H^{-1})\).

The map \(F(a,\sigma,d)=-aP_*-\sigma Y_*+d Z_*\) is invertible. Its exact inverse at the integer row \(n\), denoted \((a',\sigma',d')\), differs from \((a,\sigma,d)\) by \(O(|w|+H^{-1})\). It is nonnegative for all sufficiently large \(H\): the exact inverses belong to a finite set (or to a lattice of bounded fixed denominator), and the nonnegative approximate triples approach them. Its components are not all zero.

The determinant expansion in these charts is
\[
 |\det B|=D_0+\gamma s+\sum_j\mu_j h_j+Q(w)
          +O\big(|w|^3+|w|/H+H^{-2}\big),
\]
where \(\mu_j>0,\gamma>0\) and \(Q\) is positive definite. At a smooth contact of the endpoint basis set \(P_j=X_j+Y_j/2,\ T_j=Z_j\). Under the actual weights, the compression loss is \(\alpha|P_j|+\delta|T_j|\) at an opposing-sign contact to within \(O(|w|/H+H^{-2})\), and zero at an agreeing-sign contact to that precision. This follows by resolving the two nonzero absolute-value arguments of the gauge with their fixed signs; replacing the moving contact by its endpoint value costs \(O((\alpha+\delta)(|w|+H^{-1}))\). Actual admissibility therefore bounds \(h_j\) below by that loss minus the stated error. Set \(c_a=\sum_{P_jT_j<0}\mu_j|P_j|\), \(c_b=\sum_{P_jT_j<0}\mu_j|T_j|\). Then
\[
 \frac b{H^3}\ \ge\
 D_0+\frac{c_a a'+\gamma\sigma'+c_b d'}H+Q(w)
   -O\big(|w|^3+|w|/H+H^{-2}\big).
\]

The exact coefficient triples \((250c_a,250\gamma,250c_b)\), for the two [local normal forms](../five-mark-endpoint-equality-and-outward-slope-3941/theorem.md) and the four continuing \(Y,Z\) sign choices, are
\[
\begin{array}{c|rrrr}
 & +,+ & +,- & -,+ & -,-\\
 A_1&(48,24,30)&(48,24,40)&(46,24,40)&(46,24,30)\\
 A_2&(46,22,30)&(46,22,40)&(46,22,40)&(46,22,30).
\end{array}
\]
Coordinates are \(A=10B_*\); global negation does not change a lattice, so the \(X\) sign can be fixed. Redundant \(A_2\) reflections can safely be included. The chart cost is at least \(6/25\). Indeed at cost \(\le2/5\), the nonnegative coordinates and the entry bounds \(|P_*|,|Y_*|\le4/5\), \(|Z_*|\le2/5\) imply \(|n_i|<7\). Enumerate nonzero integers in \([-7,7]^3\), solve \(F^{-1}\) by Cramer's rule in integer units (coefficient rows \((-2X_i^A-Y_i^A,-2Y_i^A,2Z_i^A)\), right side \(20n_i\), determinant magnitude \(2240\)), and retain only nonnegative solutions. The eight exact minima are \((9,8,7,7)/25\) and \((8,6,6,8)/25\). This is the calculation in `check-lower.cjs`; the chart data themselves are independently tested in the [review packet](../five-mark-review-and-replay-3955/README.md).

For large \(H\), absorb the cubic error in half of the positive definite \(Q\). Completing the square in the remaining lower bound \(c|w|^2-C|w|/H\) costs only \(O(H^{-2})\). Thus
\[
 b\ge D_0H^3+(6/25)H^2-O(H).
\]
Keeping the quadratic term is essential: discarding it gives only an \(O(H^{3/2})\) error.

## 2. Matching upper bound in every residue class

Put \(H=10m+r\) with \(0\le r<10\). Use the unsheared endpoint integer matrix and row
\[
 A=\begin{pmatrix}-4&4&6\\8&2&-2\\2&4&-4\end{pmatrix},\qquad n=(-1,0,0).
\]
For each row below define \(M=mA+E\), where for small integers \(f,j,k\)
\[
 E=\begin{pmatrix}
 -f-2j+2k+r+1 & -f-4j+3k+3r+1 & k+r\\
 j-k & f+3j-3k-2r-1 & f\\
 -j+k+r & j & k
 \end{pmatrix}.
\]
Set \(b=\det M\) and \(c=(c_1,c_2,c_3)=M_{\bullet2}\times M_{\bullet3}\) (indices 1 through 3); the marks in increasing order are \(0,c_1,c_2,b+c_3,b\). Define the integer matrix of signed relations in the row order \(c_1,c_2,b+c_3,b,0\) by appending \(-M_{3,*}+n\) and \(-M_{1,*}-M_{2,*}-n\) below \(M\). Column sums vanish. The weighted sums vanish as well, since \(c\) dotted with the first column of \(M\) is \(b\), and with the other two it is zero. The three columns generate the full integer relation lattice when \(\gcd(c_1,c_2,c_3)=1\). Indeed the rank drop modulo a prime of the completed matrix is equivalent to that of \([M;n]\); the row \(n=(-1,0,0)\) makes the latter equivalent to the vanishing of all \(2\times2\) minors of the last two columns. These minors are the components of \(c\). The integer saturation criterion follows, for example, by Smith normal form. The rational kernel of the two relation equations has dimension three, so saturation gives all integral relations.

Choose any listed triple for which the displayed exception does not hold. Each row has some choice for every \(m\). For \(m\ge1000\), all resulting marks are strictly ordered and the construction has collision order at least \(H\).

| \(r\) | First \((f,j,k)\); excluded \(m\) | Second \((f,j,k)\); excluded \(m\) |
|:--|:--|:--|
|0| \((1,-1,0)\); \(4\bmod5\) | \((-1,1,1)\); \(1\bmod5\) |
|1| \((-1,0,0)\); none | |
|2| \((-1,1,-1)\); none | |
|3| \((-1,0,-1)\); none | |
|4| \((-3,-1,0)\); \(10\bmod17\) | \((-1,0,-3)\); \(7\bmod17\) |
|5| \((-1,0,2)\); none | |
|6| \((-1,-1,-2)\); \(1,2\bmod3\) | \((0,-1,-3)\); \(0\bmod3\) |
|7| \((-1,0,-2)\); \(1\bmod5\) | \((-3,0,-1)\); \(3\bmod5\) |
|8| \((1,1,-3)\); \(3\bmod7\) | \((0,-5,-1)\); \(1\bmod7\) |
|9| \((0,-1,0)\); \(0\bmod3\) | \((-1,-1,-2)\); \(1,2\bmod3\) |

The certificate `check-upper.cjs` checks these modular exclusions exactly. Its first cofactor is \(am+c\); for a quadratic \(um^2+vm+w\), a common zero modulo a prime implies divisibility of \(uc^2-vac+wa^2\), even when that prime divides \(a\). Factor the gcd of these two nonzero resultants taken with the other cofactors, and test all possible common-root residues for each prime (a single candidate if \(a\) is a unit). Each displayed pair has disjoint exceptional residues, so this is an all-\(m\) assertion, not a large finite sample.

For the collision test let \(z\in\mathbb Z^3\setminus\{0\}\) be a column combination. Its collision order is half the absolute sum of its completed five-vector. If its order is at most \(H\), each component of \(Mz\) has magnitude at most \(H\), since the positive and negative completed masses both equal the collision order. The bound \(\|A^{-1}\|_\infty=23/70\) and the Neumann perturbation estimate for \(M^{-1}\) give \(H\|M^{-1}\|_\infty<4\) for every listed branch when \(m\ge1000\). Thus \(z\in[-3,3]^3\). For each of these finitely many directions the order becomes exactly affine in \(m\) once the nonzero leading coefficient signs have stabilized. The checker verifies the signs at \(m=1000\), slope at least 10, and order at least \(10m+r\) there, hence for all larger \(m\). The six smooth contact directions \(e_3,e_2,e_1-e_2,e_1-e_2+e_3,e_1,e_1+e_3\) in fact have order exactly \(H\); the seventh has order at least \(H\). No relation can collide at order \(h=H-1\).

Finally the exact determinant coefficients on every branch are
\[
 b=280m^3+(84r+24)m^2+O(m)
   =\frac7{25}H^3+\frac6{25}H^2+O(H).
\]
There are only sixteen fixed branches, so the error is uniform. This proves the upper bound and the claimed two-term expansion.

## 3. The smallest polynomial in each eventual class

The two-term bounds force every sufficiently large optimal ruler into the preceding canonical family. In §1 retain the actual integer slacks
\[
 k_j=H(N_v(x(m_j))-1)\in\mathbb Z_{\ge0}
\]
at the six smooth \(B\)-basis contacts; \(x(m_j)\) means the unsheared scaled vector for the indicated coefficient. In the compressed residual estimate the \(j\)-th bound is in fact \(h_j\ge k_j/H+L_j-O(|w|/H+H^{-2})\), where \(L_j\) is its smooth compression loss to first order. Hence the completed-square inequality, keeping half of the positive tangent quadratic form, is
\[
 \frac b{H^3}\ge D_0+\frac{6}{25H}
   +\frac{\big(c_a a'+\gamma\sigma'+c_b d'-6/25\big)+\sum_j\mu_j k_j}{H}
   + c|w|^2-O(H^{-2}),\qquad c>0.
\]
The matching upper bound makes all nonnegative terms after \(6/(25H)\) of size \(O(H^{-2})\). The \(k_j\) are integers and the feasible exact triples are in a bounded discrete set. Therefore, eventually, all \(k_j=0\), exact cost is \(6/25\), and \(w=O(H^{-1})\). In particular the integer unsheared basis \(M\) is \(mA+O(1)\).

The lower checker tests equality as well as cost: the only minimizing integer normals are class \(A_2\), signs \((+,-)\) with \(n=(-1,0,0)\) and signs \((-,+)\) with \(n=(1,0,0)\). Those two oriented bases represent the same physical lattice. The second equals the first times
\[
 U=\begin{pmatrix}-1&0&0\\0&0&1\\0&1&0\end{pmatrix};
\]
switching to the first basis transforms the normal row to \((-1,0,0)\). Thus after the initial possible reflection use exactly the \(A,n\) of §2. All six raw contact orders equal \(H\). Their signs at large \(m\) are fixed by \(A\); solving the six affine equations on the nine entries of \(E=M-mA\) gives exactly the displayed \(E(f,j,k)\), with integer free entries \(f=E_{23}\), \(j=E_{32}\), \(k=E_{33}\), using one-based indices. Conversely, in any fixed such family with eventually ordered marks, its six contacts have order \(H\); only the seventh needs a separate nonnegative-slack test because all other possible directions have endpoint order strictly above 10 before multiplying by \(m\). Saturation is the same cofactor test as before.

Every optimum now belongs to one of finitely many fixed integer triples for each \(r\). Compute the linear coefficient of \(\det(mA+E)\) by expansion. For \(x=j-k,\ y=j+k,\ Z=2f+3x\), it is
\[
 L_r(f,j,k)=16r^2+18r+4+
 \frac32 Z^2-\frac{10+12r}{2}Z+\frac52 x^2-4(r+1)x+4y^2+y .
\]
The all-residue construction supplies an upper cap on \(L_r\) for eventual minima, given by the largest \(L_r\) among its one or two covering triples at this \(r\). A fixed candidate above that cap eventually loses regardless of its constant term, and the already established boundedness of \(E\) makes this exclusion uniform. Completing squares bounds \((Z,x,y)\), so enumerate that finite ellipsoid with parity conditions \(Z-3x\) and \(x+y\) even. Discard candidates with an eventually nonpositive first mark, a negative seventh slack, or no primitive residues. The other mark-order inequalities hold automatically for large \(m\) because \(c_2,b-p_3,b\) have positive leading terms of sizes \(m^2,m^2,m^3\), respectively. The first cofactor is affine in \(m\), so the same resultant-and-modular test gives the exceptional residues. In the zero-resultant case with positive linear first cofactor, a common primitive linear factor divides all three integral cofactor polynomials (Gauss's lemma); its values grow and the family is never primitive for large \(m\). A positive constant first cofactor has nonzero resultant here. For the remaining candidates choose the lexicographically least pair \((L_r,K_r)\), with \(K_r=\det E\), not excluded at \(m\).

This gives the following exact formula for all sufficiently large \(h\):
\[
 D_5(h)=280m^3+(84r+24)m^2+L m+K,\qquad h+1=10m+r.
\]
Conditions on \(m\) in a row are tested in the order displayed. The last alternative in each row covers all remaining cases.

| \(r\) | Condition and \((L,K)\) |
|:--|:--|
| 0 | \((18,1)\) |
| 1 | \((18,1)\) |
| 2 | \((46,4)\) |
| 3 | \((94,11)\) |
| 4 | \(m\equiv2\pmod3:\ (170,27)\); else \(m\equiv3\pmod{13}:\ (168,28)\); else \((166,38)\) |
| 5 | \(m\not\equiv12\pmod{23}:\ (246,53)\); else \(m\not\equiv2\pmod3:\ (248,48)\); else \((252,51)\) |
| 6 | \((336,72)\) |
| 7 | \((448,110)\) |
| 8 | \(m\equiv1\pmod7:\ (588,170)\); else \((582,164)\) |
| 9 | \((730,229)\) |

Every winning coefficient pair belongs to just one canonical triple in its row, as checked by retaining all ties before selecting the winner. Together with the global canonical reduction this proves eventual uniqueness up to translation and reflection.

For reproduction, the checker evaluates the ellipsoid exactly (multiply by 480 after completing the squares), verifies the determinant coefficients of retained candidates and their modular exclusions, sorts their coefficient pairs, and checks each necessary residue against the table. The only nontrivial residue periods in \(m\) are \(39,69,7\), respectively for \(r=4,5,8\), so \(62{,}790\) is a period of the polynomial coefficient functions in \(h\). This period is minimal. To see this, express the polynomials in the variable \(H\). Their linear coefficient multiplied by 50 is \(5L-24r-42r^2\). Its value 20 occurs exactly when \(r=3\), so a quasiperiod in \(H\) must be divisible by 10. After that reduction, row 8 forces its shift in \(m\) to be a multiple of 7. In row 4 the exceptional coefficient 82 first forces a multiple of 3, and then coefficient 72 forces a multiple of 13. Row 5 forces a multiple of 23 because its coefficient differs from 60 exactly at one residue modulo 23. The coefficient functions are intrinsic: any two eventual polynomial descriptions agree coefficientwise on each infinite progression in their common refinement. Thus \(10\cdot3\cdot7\cdot13\cdot23=62{,}790\) is minimal. This is an eventual result; the cutoff for the universal construction in §2 is not a cutoff for global optimality in this table.

## Reproduction and status

Run `node check-lower.cjs` and `node check-upper.cjs`. The second checker also verifies the eventual polynomial table. These are exact BigInt finite certificates supplementing the analytical local estimates and the earlier global critical-lattice proof. The relation signs, canonical minimizer reduction, saturation coverage and eventual polynomial table were independently reconstructed. In the related literature, see [Shin, §10](https://arxiv.org/html/2609.01690v1) for the four-mark leading constant and [Lam–Duan](https://doi.org/10.1049/el:19890328) for finite-search context. A targeted search did not locate a matching eventual five-mark formula. This is not a priority claim, a formal proof, or an externally refereed result.
