# Internal mathematical review of the interpolation operators

26 December 2026. This report concerns the analytic lemma in the Algorithms manuscript and its use in the reconstruction argument. I checked the versions with SHA-256 prefixes f74901b9747b for operators.tex, a253dae2c2a1 for paper.tex, a018964c03c7 for program.tex and ff2c7f9dac3b for proof.tex. Line numbers refer to these versions.

**Assessment.** The two conclusions of Lemma op hold with the stated choices of parameters. I found no mathematical gap in the construction or in its application to the exact program. The scalar Fejér–Riesz factor, the use of reciprocal weights for the witness, and deletion of each processed layer in the divided differences all withstand scrutiny. I give explicit bounds below because the witness constraint needs the specified effective constant, and because a loss depending on derivative order at every step would change the result.

The review is internal. I had independently worked on the discrete interpolation argument before reading this version. It does not certify priority, and it does not cover claims about bit implementation or minimax lower bounds beyond the applicability of this lemma to the upper estimates.

## Parameters and frequency budgets

**operators.tex 3–13, program.tex 5–13.** Let $\rho=(1-1/\kappa)/8$. Then $0<\rho<1/8$, $T\ge2/\rho>16$, $K=10^6/\rho>8\cdot10^6$ and
\[
   b\ge2,\quad b\ge\rho T/2,\quad
   2J+2>(1-4\rho)T,\quad
   T/2<2M+1\le T-3 .
\]
Indeed $M\le(1-2\rho)T/2$ and $M=J+b$ with $b\ge2$. Also $M+b\le T/2$,
\[
       m=rM+b\le f/2,\qquad
       d+m=2rM+b\le(1-2\rho+\rho/r)f\le(1-\rho)f .
\]
The last inequality uses the two different degrees $d$ and $m$. It remains strict relative to $f$ for $r=1$, when using $2m$ instead would not ensure a strict subband. All floors are harmless in this direction. The weight ratio for $w=w_a$ follows by taking $1+T$ times the distance in the triangle inequality in the form $1+T\mathrm{d}(y,a)\le(1+T\mathrm{d}(y,x))(1+T\mathrm{d}(x,a))$. Interchange $x,y$ for $w=w_a^{-1}$. Both signs of the exponent obey exactly the same ratio bound.

Here and below $\mathrm{d}$ denotes the shortest circle distance. For complex arguments distances are Euclidean to the nearest periodic copy of a real site, consistent with the manuscript. In expressions involving an empty layer the natural distance is infinity.

## One separated layer

**Lines 17–45.** The normalized evaluation vector has unit Hilbert norm on the real circle. For empty layers $q=1$ and $B_F=0$ satisfy the conclusions. For a singleton, the nonzero separation inequalities used in the frame argument are unnecessary. In particular the argument covers parameters for which no layer can contain two sites.

**Lines 46–66.** Multiplying the weighted cosine sum by $\cos(2\pi t)-\cos\alpha$ cancels the interior coefficients by the three-term cosine identity. The coefficients at frequencies $\pm(J+1)$ give $\sin\alpha\cos(2\pi(J+1)t)$. The singularities in the quotient are removable, and at zero its value is $\cot(\alpha/2)$. For an off-diagonal difference $t\in[\Delta_0,1-\Delta_0]$ the denominator has absolute value
\[
         2\sin(\pi t-\alpha/2)\sin(\pi t+\alpha/2).
\]
The bound by half the cotangent drop follows exactly. The drop intervals lie inside $(0,\pi)$ and are disjoint because $(2J+2)\Delta_0>(1-4\rho)\kappa=(\kappa+1)/2>1$. After summation the ratio to the diagonal is bounded by the displayed cotangent quotient. Its larger argument lies in $(\alpha/2,\pi/2)$, so monotonicity of $x\cot x$ gives the bound $1/(2(2J+2)\Delta_0-1)\le1/\kappa$. To check the absolute constant, $\cot(\alpha/2)\ge(2J+2)/\pi>T/(2\pi)$. Since $1-1/\kappa=8\rho$, the normalized lower bound from diagonal dominance is at least $4\rho/\pi>K^{-2}$. The cosine weights lie between zero and one, so the unweighted sum has the required lower bound too. This estimate also holds in the singleton case by retaining only the diagonal.

**Lines 66–70.** The fundamental theorem estimate integrated over the disjoint arcs gives
\[
     \sum_{x\in F}|p(x)|^2
       \le (T+4\pi M)\|p\|_2^2
       \le(1+2\pi)T\|p\|_2^2 .
\]
The derivative term has no factor $T$ after averaging because it already bounds the change uniformly on the arc. Divide by $2M+1>T/2$ and take the adjoint. The squared operator norm is at most $2+4\pi<15<K^2$. These estimates are independent of the number of sites.

**Lines 72–91.** Orthogonality gives $\|\Pi E(t)\|^2\ge3/4$ in the small-residual case, implying $\sum|c_x|^2\ge1/(4K^2)$. For $1\le l\le b$ both $j$ and $j+l$ are available since $|j|\le J$. The difference cancels the target and its squared norm on these indices is at most $4\|V(t)\|^2$, including when the two index sets overlap. If $bv\le1$, then for $l\le\lfloor b/2\rfloor$, $|e(lv)-1|\ge4lv$. Thus the average of the squares is at least $(16/81)b^2v^2$ by $\lfloor b/2\rfloor\ge b/3$ and the lower integral bound on the sum of squares. If $bv>1$, the geometric sum has modulus at most $1/(2v)<b/2$, giving a squared average of at least one. The stated $10^{-2}$ therefore suffices. Inserting this constant gives
\[
      \|V(t)\|\ge \frac1{40K^2}\min(1,b\operatorname{dist}(t,F))
       \ge \frac{\rho}{80K^2}\min(1,T\operatorname{dist}(t,F)).
\]
This implies the claimed $K^{-5}$ since $\rho K^3>80$. For residual norm greater than $1/2$ the estimate is immediate.

**Lines 93–111.** The squared vector norm is a nonnegative trigonometric polynomial of degree at most $2M$. It is not identically zero by the distance bound off the finite set. The scalar Fejér–Riesz factor has algebraic degree at most $2M$. Shifting by $e(-Mt)$ gives frequencies in $[-M,M]$ without changing the real modulus. Each real zero is simple since its modulus is bounded below by $K^{-5}T$ times the local distance. This also gives $|q'(x)|\ge K^{-5}T$. The maximum principle after shifting frequencies, applied to the derivatives after Bernstein on the real axis, gives bounds $\pi e^\pi T$ and $\pi^2 e^\pi T^2$ at heights at most $1/T$. Both are smaller than the stated $10^4$ multiples.

Inside radius $K^{-7}/T$ about a zero one has
\[
     |q(z)|\ge T|z-x|(K^{-5}-5000K^{-7})
                 \ge \tfrac12 K^{-5}T|z-x|.
\]
The disks are disjoint by separation. Outside them, for $z=t+iv$ with $|v|\le\lambda/T$, put $D_t=\min(1,T\operatorname{dist}(t,F))$. Then $D_t\ge K^{-7}/2$, $D_z\le D_t+\lambda\le2D_t$, and $|q(z)-q(t)|\le10^4\lambda\le K^{-5}D_t/2$. Hence $|q(z)|\ge K^{-5}D_z/4\ge K^{-8}D_z$. In particular there are no other zeros in the stipulated strip. This comparison to $D_z$ matters because a constant lower bound of order $K^{-12}$ alone away from the disks would not imply the displayed distance estimate everywhere.

**Lines 113–126.** The frame lower bound gives a left inverse of norm at most $K$, extended by orthogonal projection to the range. Thus the entire vector of cardinal coefficients has squared sum at most $K^2$. The value interpolant has degree at most $M+4n\le M+b$. With $v=\mathrm{d}(t,x)$,
\[
  \frac{|D_n(t-x)|}{2n+1}
    \le\min\{1,1/(2(2n+1)v)\}
    \le\frac{8/\rho}{1+Tv}.
\]
For the last bound use $2n+1\ge n+1\ge b/4\ge\rho T/8$, and split at $Tv=1$. This remains true for $n=0$ and the manuscript's $100/\rho$ is conservative. After raising to the fourth power and using the weight ratio, the remaining envelope is $(1+Tv)^{-2}$. There are at most four sites per distance shell of width $1/T$. Using $|\psi_x|\le K$ gives a constant at most $8K(100/\rho)^4<K^{10}$. Exact interpolation follows from the cardinal values and the normalized kernel at zero.

## Weighted bounds and discrete division

**Lines 128–147.** Write $L_0=\lfloor T\rfloor$ to distinguish the kernel index from the norm $L$. Since $2L_0+1\ge T$, the same elementary sine estimate gives
\[
 (1+T\mathrm{d}(t,x))^2
      \left|\frac{D_{L_0}(t-x)}{2L_0+1}\right|^4\le4
\]
by splitting at $T\mathrm{d}(t,x)=1$. The stated factor 100 is ample for either weight. For $|z-x|\le1/(100T)$ each exponential changes by at most $e^{2\pi/100}-1<0.065$, and the normalized kernel to the fourth power has modulus at least $0.935^4>1/2$. The enlarged degree adds at most the factor $e^{8\pi/100}$ in the growth bound. Hence $200e^{8\pi/100}<K^2$ suffices. Cauchy's inequality on this disk at degree at most $T$ gives the claimed $K^3(100T)^l$ bound, since $e^{2\pi/100}<K$.

**Lines 149–174.** The divided differences are taken on the real periodic lift, using distinct real nodes. Since only short spans are used, there is no ambiguity about repeating a single site across a full period. The knot insertion coefficients have the correct order. At the endpoints the barycentric factors reduce to the original ones, at the inserted point they cancel, and at an interior original point the weighted factor is
\[
 \frac{(v-x_0)(x_i-x_l)+(x_l-v)(x_i-x_0)}
      {(x_l-x_0)(x_i-v)}=1 .
\]
Induction on the number of grid steps in the span therefore gives a convex combination of consecutive differences of the same order on the original span. Multiplication by the weight at the first node costs at most $(1+\eta)^2\le2$ relative to any starting node of a consecutive sublist. The factor is paid once after the convex expansion. The consecutive divided difference is $N^l\Delta^l/l!$, proving the asserted one-sided comparison with the matrix $D$. Some rows of $D$ can have span larger than the short-list cutoff. The proof uses only the direction of comparison that remains valid in that case.

**Lines 176–189.** For a list with span between $\eta/T$ and $3\eta/T$, the usual difference recursion costs at most $3\gamma/\eta$ in the weighted scaled norm, since the first-node weight of the second sublist differs by a factor at most $(1+3\eta)^2\le2$. This is less than one, so induction on order gives the stated extension without increasing the constant. For $\deg B\le T$ the simplex integral estimate and the derivative bound give at most $2K^3(100\gamma)^l\sup w|B|$ on each short list. This is at most $K^4\sup w|B|$, uniformly in the order. The simplex formula applies to complex data without invoking a scalar real mean-value identity for complex divided differences.

**Lines 191–223.** Let a short-list interval avoid the processed layer at its nodes. If its distance to the layer is greater than $\eta/T$, the neighborhood of radius $\eta/(2T)$ lies at distance at least $\eta/(2T)$ from that layer and within the zero-controlled strip. Hence $1/q$ is holomorphic with norm at most $2K^8/\eta$. Otherwise there is a lifted site $x$ within $\eta/T$ of the interval. The whole neighborhood lies within $5\eta/(2T)$ of $x$, making it the uniquely nearest site by separation. The multiplier $T(z-x)/q(z)$ is holomorphic there by the simple zero and is bounded even by $K^8$. This case includes an interval straddling a deleted site.

For the quotient input $h(t)/(T(t-x))$ the enlarged list in the barycentric identity consists of distinct sites of the old domain, because every processed site has been removed from the new one. No derivative of unknown grid values is introduced. The identity holds in any ordering since divided differences are symmetric. Sorting the augmented list and comparing the first weight costs at most two. The additional order gives precisely the cost $1/\gamma$, since $(\gamma/T)^l/T=(\gamma/T)^{l+1}/\gamma$. The enlarged span is at most $3\eta/T$ and the preceding extension applies. For each analytic multiplier Cauchy's estimate followed by simplex integration gives at most $(2K^8/\eta)(2\gamma/\eta)^l$ for the unweighted scaled differences. In the product rule the first sublist begins at the original first point, so no further weight loss occurs. The total factor is bounded by
\[
       \frac{2}{\gamma}\frac{2K^8}{\eta}
                     \frac1{1-2\gamma/\eta}
              \le16K^{78}<K^{90},
\]
using $K^{-40}/2\le\gamma\le K^{-40}$. This bound dominates the far case as well. The constants are uniform over the order, including the transition from first-order input to values alone.

**Lines 225–245.** The current layer is a subset of the undeleted domain. Its value interpolant has degree at most $M+b\le T/2$. The bounds for the interpolant and the scaled polynomial seminorm cost $K^{10}K^4$. Subtraction followed by division thus costs at most $K^{90}(1+K^{14})\le K^{106}$. At $r=1$ no discrete division is needed. In general the final interpolant uses only values. Each operation is complex-linear in the data because the support partition, spectral factors, left inverse and interpolation formulas are fixed. The degree of summand $i$ in the substitution formula is at most $iM+b$, and the factors multiplying $B_i$ have real-circle modulus at most one. At a site of layer $i$ all preceding identities are valid and the factor $q_i$ kills every later term, proving exact interpolation.

For the row estimate, choose $w=1/w_x$ for the given output point $x$. Then $w(x)=1$ and the short-list comparison gives the factor
\[
                 2rK^{106r+10}\le (C_*/2)^r
\]
by $C_*\ge K^{200}$ and $2^{r+1}r\le4^r$. The map itself does not depend on $x$ or the chosen weight. This direction of the reciprocal is required for the weighted sum norm in the program.

## Division of high-frequency tests

**Lines 247–264.** For $u=H/f$ the real weighted bound on the initial test gives a weighted strip bound $K^2 e^{2\pi\lambda r}$ because $H/(uT)=r$. This is at most a fixed base to power $r$. If the current strip norm is $A$, real value interpolation and the weighted complex inequality give strip norm at most $K^{12}e^{2\pi\lambda}A$ for $B_i$. The quotient numerator vanishes on $F_i$ by exact value interpolation. The denominator has only simple site zeros throughout the strip, so those singularities are removable. On either boundary the distance to all real sites is at least $\lambda/(uT)$. Thus $|q_i|\ge K^{-8}\lambda/u$, giving a boundary quotient bound $C_\kappa uA$.

**Lines 265–280.** The weight itself is not holomorphic, so a maximum principle for the bare weighted expression would be unjustified. The stated multiplier resolves this correctly. Put $v=T\sin(\pi(x-a))$ for $x=\Re z$ and $e_0=T(\sin(\pi(z-a))-\sin(\pi(x-a)))$. Then $|e_0|\le4\lambda$ and
\[
       |1+(v+e_0)^2-(1+v^2)|
            \le(4\lambda+16\lambda^2)(1+v^2)
            \le(1+v^2)/2 .
\]
Also $2T\mathrm{d}(x,a)\le |v|\le\pi T\mathrm{d}(x,a)$, so
$w_a(x)/4\le|\Phi_a(z)|\le2\pi^2w_a(x)$.
The product of the quotient and $\Phi_a$ is periodic and holomorphic on the strip, allowing the maximum principle on its annulus quotient. The additional constant is absolute and no strip width is lost. Iterating $r$ times gives the claimed bound for $h_r$. Summing the $r$ interpolants on the real axis costs at most $r$ times the bound after $r-1$ divisions, absorbed in a new base. The degree of $B$ is at most $m$, while $P$ has degree at most $d$, modulus at most one and zeros on the whole support.

**Lines 281–289.** On a Cauchy circle of the stated radius, the real-part weight differs from that at the center by at most $(1+\lambda/(2u))^2<2$. On a consecutive grid list its span is less than $r/N<1/(2T)$, giving weight comparison at most $9/4$. The scaled divided difference is bounded by
\[
             C_\kappa^r u^r(2\gamma u/\lambda)^l
                  \le C_\kappa^r u^{2r-1}
                  \qquad (0\le l<r)
\]
since $2\gamma/\lambda<1$ and $u\ge1$. This uses a continuous function before grid restriction. The proof does not need the test frequency to lie below the grid Nyquist bound. This is important in the merged estimator, where the test degree can exceed $N$.

## Applicability to the reconstruction argument

**program.tex 15–33, 42–80, 90–137.** The strict degree budget established above is exactly the one needed for triangular preprocessing. The linear transition cutoff has only finitely many corners, so after division by the gain away from the edge the summed second differences remain $O_\kappa(1/f)$. The resulting kernel envelope has bounded grid average for $N>2f$. The complex Hahn–Banach extension of a row from the range of $D$ with maximum norm weighted by $1/w_x(t)$ gives the dual weighted sum norm with weights $w_x(t)$. The coordinate absolute-value convention contributes at most $\sqrt2$. This is covered by $(C_*/2)^r$ in the lemma for every $r\ge1$. Therefore the row bound really is $[U]_x\le C_*^r$. With $v=-Z$ and $W=-\operatorname{diag}(Z)U$ the two fitting identities hold, using bilinear pairings and the exact degree $d+m$ for the test product. The box absolute value is submultiplicative, giving $[W]_x\le |Z_x|_{\square}[U]_x$ and the claimed cost bound. The extra fit for degree $m$ independently controls the polynomial $B$, excluding the trivial zero-coefficient solution. In this formulation there is no need to require that the variable interpolation map preserve the constant function.

**proof.tex 3–24.** The unknown certificate $P$ vanishes at all true sites. Even though the computed map need not interpolate there, $P I(h)$ has an extension of degree at most $d+m$ and its grid values vanish on the true support. This justifies removal of the noiseless term. The grid row bounds combined with $w_a(x)\le w_x(t)w_a(t)$ give exactly the weighted norm of the two row actions needed in the pairing with $Z$ and the residual. The separate fit controls the degree-$m$ term against $Z+v$. The order $u^{r-1}$ for the latter is bounded by $u^{2r-1}$ since $u\ge1$.

**program.tex 139–160, proof.tex 26–86.** The nonnegative partition weights sum to one on the circle by discrete orthogonality since $2n<N$. The sine estimate for $K_n$ and $\int K_n^2\asymp n$ give the stated second-power weight decay. The translated-grid average of $K_H$ is one for $H<N$ and at most $1+2/(N+1)$ for $H=N$, so no positivity argument is spoiled by aliasing. For a cell test farther than $3/T$ from its center all distances to the cell are at least half the center distance. Summing $O(N/T)$ terms gives the weighted bound $O(T/H)$ there. For a single term the bound is $O(T^2/(NH))\le O(H/N)$, as needed for the endpoint supremum estimate. Near the cell the quoted grid mean and $K_H\le H+1$ suffice.

The product test $\theta_a g$ has degree at most $H+2n\le2H$. Applying the operator lemma with this larger degree costs at most $2^{2r-1}$, absorbed in a fixed exponential base. The reciprocal-weight convolution estimate uses the triangle inequality and the grid weight sum $O(N/T)$. Grouping into $\lfloor T\rfloor$ cells, each of at most $C N/T$ samples, gives the stated $\ell^p$ estimate by Hölder and summation of the cell kernel $(1+|j|)^{-2}$ in shortest cyclic distance. Interpolating the two within-cell bounds contributes $(H/N)^{1/p'}$. The product with $(N/T)^{1/p'}$ gives $(H/f)^{1/p'}r^{1/p'}$, and $r^{1/p'}\le2^r$. The same constants work for both endpoints of the $p$ range. The direct test using $K_{N-1}$ is exact on the grid. For the single-block $\ell^1$ version the entire proof of the lemma also applies to $w=1$, since only the ratio bound and the weighted strip maximum principle are used, the latter being ordinary maximum modulus for constant weight.

**proof.tex 89–115.** A set whose occupancy is bounded on all the stipulated half-open arcs can be lifted to a circle with grid size $rN$ by taking $r$ copies. An arc of length $\kappa/(rT)$ there maps injectively to an arc of length $\kappa/T<1$, so cyclic coloring by every $r$th site gives gaps at least $\kappa/(rT)$. Equality of the gap is consistent with the half-open convention. With cutoff $rf$ the scale becomes $rT$ and all estimates of operators.tex continue to hold. One must use the full flat subband through $\lfloor(1-\rho)f\rfloor$ in preprocessing, not just the potentially smaller degree $d+m$. The stated preprocessing indeed has this property. Under the lift all nonzero Fourier indices not divisible by $r$ disappear, so the changed integer floors in $J,b$ cannot cause a missing measurement. The norm factors $r^{-1/p'}$ on input and $r^{1/p'}$ on pushforward cancel. For $H<N$ the chosen index $r(H+1)-1$ is within the lifted grid size, and its triangular gain at $rj$ is exactly $1-|j|/(H+1)$, including periodic aliases. The remaining case $H=N$ follows by the direct bound and bounded kernel norm.

**paper.tex 125–144.** Parseval in the $1/N$ inverse convention converts additive coefficient errors $u$ to spatial noise norm $\|u\|_2/\sqrt N$. For direct error, multiplication by $(N/f)^{2r-1+1/2}$ then conversion to RMS on $2f+1$ samples gives exactly power $2r-1$ up to a fixed absolute factor. For frequency prediction through $H$, the gain at target $2H$ is at least $1/2$ on the requested frequencies, and aliasing adds nonnegative coefficients. At $2H=N$ counting one endpoint twice costs at most $\sqrt2$. Thus the same conversion gives the stated power of $H/f$.

**Interface with precision.tex.** I also checked the particular operator estimates used in lines 137–154 and 167–193 of the subsequently available file with prefix 1d9b6ff2aafb. The explicit row bound covers both possible witnesses, including the empty support. The matrix $D$ has norm at most $(2N)^r$ from the binomial coefficients and $\gamma/T<1$. The order-zero row bounds $\|h\|_\infty$ directly. Degrees up to $2N$ in the merged tests are allowed by the continuous construction. The $3N\epsilon\|h\|_\infty$ correction after projecting $I(h)$ suffices by summing at most $N$ coordinate errors each bounded by $2\sqrt2\epsilon$. The resulting test product is an exact low polynomial vanishing on the true sites, preventing an uncontrolled true mass from multiplying a rounding error. These are checks of the interface with the analytic lemma, not a separate full audit of the bit-complexity section.

## Minor presentation suggestions

State explicitly that $f,H,N$ are integers in the grid result and that $F=\varnothing$ has infinite distance. In the complex zero estimate, adding the inequality $D_z\le D_{\Re z}+\lambda$ makes the relative lower bound outside the disks immediate. In the discrete division estimate, recording the numerical factor $16K^{78}<K^{90}$ would make the effective parameter budget especially easy to verify. None of these points requires changing the theorem or the proof strategy.
