# Review of effective bounds for ties on quadrics

13 December 2026 · Independent internal mathematical review

**Pass.** I found no blocking mathematical error in either theorem. The height bound replaces the second use of Schmidt's Subspace Theorem in the tie argument. A finite family of unknown rational quadrics from the first application still lacks an effective height bound. The result therefore controls all sufficiently small relations and the number of widely separated scales, while the full list of ties remains open.

## Cutoffs, cubic and leading relation

At a tie with $n\ge1024$ the preceding strip gives $16<k$ and $3k^2/2<n<4k^2$. The contradiction hypothesis gives $K=2k\le n-4$ and $k>2^{32}$. On inserting the strip, the errors in the three candidate squared roots have modulus below seven. The two bounds on $U$ intersect in a half-width $(1-|d-1/\sqrt3|)/2+7/k$. The integer assertion uses $5k-6k^2=K(5-3K)/2$. The errors in $3L+12U-16P$ above the rounding contributions are at most $(60+84+112)/k$. This gives the asserted 21 and 23 shifts in each parity.

I expanded the two rounded terms and the central-leaf term in the earlier score equation for all four choices of $e,d$. Substituting $3n=6k^2+h-5k-12u+16p$ gives exactly the displayed $F=9D$. Dividing a vanishing relation by $K^a$ gives the leading-part error bound by $|J/K-r|,|N/K-s|<4/K$. The three other conjugates have modulus at most $32H$. The integer norm excludes a nonzero leading value. The four independent basis elements then force precisely the indicated pure-square leading part. A constant or linear nonzero relation cannot survive this step at the assumed size.

## Geometry and the 88 resultants

In the chart $k\ne0$ the vanishing $k$ derivative on the leading cubic forces $4p=3u$, and the cubic then forces $p=u=0$. The $p$ derivative is nonzero there. At $k=0$ the other two derivatives cannot both vanish. Smoothness gives irreducibility of this plane cubic. Its intersection with the leading quadric is finite, so the two projective surfaces meet properly in degree six with no curve at infinity. The four distinguished points are transverse, have unique components through them and contribute one apiece even on the reduced union $C$.

Off those four points the two leading equations are a singular homogeneous system in $p^2-2k^2,u^2-3k^2$, with determinant $2Bp+Au$. A direction with $k=0$ would require a rational square of a cube root of two, impossible here. The line of residual directions cuts the plane cubic at $O$ and the two stated points, with triple contact at $O$ for $w=4/3$. Direct restriction at $p=0$ gives $3v^2=1$ in the infinite-slope case.

If $\deg C=4$ the residual degree-two cycle is either a conic or two lines with multiplicities. In the conic case its plane intersects infinity along the line through the two distinct directions, or along the tangent to the smooth cubic at $O$ for a double intersection. The plane section of the cubic contains the conic, so its remaining linear factor gives a line with direction $O$ in both cases. The two-line alternative needs either this same direction or both signs of $v$ at one slope. The tests must exclude pairs of lines, since a single residual line is compatible with $\deg C=5$.

I reproduced the author checker byte for byte. I independently built the score polynomial and used Cramer's rule on the two intercepts for direction $O$. Its remaining constant was nonzero throughout. In the two other charts I expanded in the direction parameter and intercept, cleared the squared denominator, and evaluated the quadratic/cubic Sylvester determinant directly by signed permutations of five columns. For every one of the 88 triples the finite determinant has degree 17 in $v$ and its even and odd reduced polynomials have degrees 25 and 24 in $w$. Their primitive gcd was precisely $(3w-4)^6(w^3-2)^2$ every time. For the infinite slope I reduced the determinant to $a+bv$ modulo $3v^2-1$ and obtained $a^2-b^2/3\ne0$ in all 88 cases. The common-root implication stays valid even if an input loses degree upon specialization. This proves the extra point on $C$ required by the construction.

## Integral series and the sextic

The normalizing factors are $t=l/(6k)$ and $\tau=t/M^2$, so at the integer point $\tau=1/(3KM^2)$. The Jacobian has determinant $2\Delta$ with the manuscript's half-adjugate and $M=24(8B^2-3A^2)$. Irrationality rules out $M=0$ and gives $1/H\le|\Delta|\le24H$ at every embedding. In degree $j$ each nonlinear product before inversion has denominator exponent at most $2j-2$, because $b+2a\ge2$. Inversion adds at most one. Multiplication by $M^{2j}$ clears all denominators over $\mathbb Z[r,s]$ at once.

For the leading remainder the quadratic and cubic bounds are $6\sqrt2+3\sqrt3+3/5<15$ after factoring out $\rho^2$, and $12\sqrt2+6\sqrt3+9/5<30$ for the gradient after factoring out $\rho$. The remaining terms cost at most $551+4677/64+9036/4096<630$ and $464+2049/64<500$. The ball map and Lipschitz bounds reduce respectively to $635/1024$ and $41/64$. Since $24^2 2^{19}<2^{29}$ the common closed disc is strictly inside the analytic range. The actual point is within the uniqueness ball.

The 24 columns from $1,x,y,xy$ have a triangular minor with unit diagonal. The unused row orders are $5,6,6,6$. I checked the possible selected row sets directly. After appending the $R$ columns from highest order down, the five worst row-minus-column weights before deleting one column are $-4,-1,3,8,13$. Deleting the column of order $j$ adds $j$. This gives the stated cofactor height and the coefficient estimate since $29\cdot4\cdot28!\,4^{28}<2^{167}$.

A rational polynomial identically zero on one analytic branch would contain its whole irreducible component and all conjugates. Since no component is at infinity, one can remove the smallest power of $\tau$ and still have vanishing on all of $C$. On restriction to infinity the four signed evaluations are independent on $1,x,y,xy$, and the fifth point detects $R$. This contradicts a nonzero cofactor vector. Thus the sextic contains no component of $C$. The four orders of vanishing are equal, with $\tau$ a local parameter, giving $7\le q\le9$ by $4q\le6\deg C\le36$. The same Bézout reasoning on the full cubic at infinity forces divisibility by $F_3$ for vanishing order greater than the degree. Subtracting a multiple of $F$ and dividing by $l$ gives the claimed induction.

## Height cutoff and census

The nonzero leading coefficient has norm of absolute value at least one. The scaled tail is dominated once
$$
 K>2^{168+3\cdot167}B_*^{23+3\cdot22}
   =2^{3250}H^{356}.
$$
The separate upper bound after clearing degree six requires only $K>2^{168}B_*^{20}$. Both follow under the contradiction hypothesis. The denominator $3KM^2$ clears $J/K,N/K,\tau$ simultaneously, making $\tau^{-6}W$ an integer. Its strict nonvanishing and modulus less than one prove $K\le2^{3300}H^{356}$.

Beyond the census, $n<K^2$ gives $K>2^{16384}$. The exponents obey $3300+36\cdot356=16116<16384$ and $3300/16384+356/450<1$. Thus every relation satisfies both strict lower bounds on $H$. The known placements use $K=9,14$, respectively, so both meet the small-height requirement.

I checked that the localization and arithmetic sources and the prior census code and transcript match the pinned repository version. Independently accumulating the arm increments and sorting the transmissions gave 260,609 direct comparisons for $5\le n<1024$. The only ties were $(27,4)$ and $(86,7)$ with scores 21,246 and 2,267,292. I also checked the parity sieve's necessary bounds. With $a=pi-qj$ and $g=Aq-Wp$, the identity $Wa+qB_e=qE-gi$ gives the inclusive limits used by the enumeration. The inverse of $p$ modulo $q$ is the preceding denominator times the signed determinant. Taking both integer floors in the fast filter loses less than $i+1$, so the skip tests cannot reject a tie. The earlier long-range census supplies the exclusion through $2^{32768}$.

## Quantitative theorem and limitation

I checked [Evertse and Ferretti, pp. 523–525, Theorem 3.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf). The system takes conjugates of the input vector, which is rational here. Direct symbolic expansion on the ten quadratic monomials gave determinant $-1/32$, common denominator 324 and an upper bound $155257/81$ for each conjugate coefficient by the triangle inequality. These bounds imply the asserted inhomogeneous height limit. The local determinant factor is $2^{-1/2}$. The exponent sum is $-52/5$, and all exponents are nonpositive. For a negative exponent the conversion from $K$ to $\sqrt Y$ costs at most four. In particular $Y^{1/90}>2^{15}$ more than covers all losses.

The interval count uses $n=R=10$, field degree bound 4 and $\varepsilon=2/5$. The small-height threshold is below the census scale and the interval power is $75\log(120)<375$. The inequalities $K_j^2\le Y_j\le4K_j^2$ and $K_{j+1}\ge K_j^{400}$ force $Y_{j+1}>Y_j^{375}$. Inside the one proper subspace, any first dependence among alternate terms of its subsequence supplies a nonzero polynomial by maximal minors of height below $K_{\rm prev}^{19}$. This contradicts $H>K^{1/450}$ since $400^2>19\cdot450$. There are at most nine terms in each alternating list. Even replacing $\log(300)$ by six gives fewer than $4\cdot10^{31}$ terms after summing over all triples.

The quantitative theorem supplies an effective exceptional subspace but does not locate its exceptional height intervals. Nor does the qualitative first Schmidt application control the heights of its covering equations. Neither result bounds the last tie. This review does not claim formal verification or a solution of that remaining issue.
