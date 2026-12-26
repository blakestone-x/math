# Independent audit of the lattice rigidity and strip argument

26 December 2026

I checked both the radial proof and the stronger 309-line proof of a local boundary obstruction. My own version uses harmonic straightening and an unweighted upper slope at a single point of an arc. I found no mathematical gap in the escape estimates, the rescaling, the entire-function argument or the conclusions about radii and Fourier coefficients.

## Uniform escape

The analytic trial construction applies in coordinates \(X_\infty/2,Y_\infty/2\) with analytic factor \((1+2X/\ell)^\ell\). Each bounded complex time disk requires only a sufficiently remote tail and a fixed number of polynomial steps. The resulting holomorphic states agree on the real line and hence glue. Negative shifts of a bounded rectangle give convergence to the fixed point whenever the real part tends to negative infinity and the imaginary part stays bounded.

In \(u=1+X_\infty/\ell,v=Y_\infty/\ell\), the exact equations are \(u(t+1)=u(t)+v(t)\), \(v(t+1)=v(t)u(t+1)^{q-1}\). Put \(K=M^{q-1}>10\). For \(|u_j|>M\) the last \(i<j\) with \(|u_i|\le M\) exists. The intervening growth gives
\[
 |u_{j-1}-u_i|\le \sum_{k=i}^{j-2}|v_k|
               \le |v_{j-1}|\sum_{r\ge1}K^{-r}
               =\frac{|v_{j-1}|}{K-1}.
\]
This includes empty sums and zeros. Since \(v_{j-1}=u_j-u_{j-1}\), one has
\[
 |u_{j-1}|\le \frac{M(K-1)+|u_j|}{K-2}.
\]
The coefficient of \(|u_j|\) is less than \(1/8\), so the claimed \(1/4\) comparison is uniform for large \(|u_j|\). The recurrence gives
\[
 \left|\frac{u_{j+1}}{u_j^q}-1\right|
                  \le\frac14+|u_j|^{1-q}\le\frac12
\]
after enlarging the threshold. A point below the threshold therefore has a predecessor below the threshold, hence a bounded successor.

The single-step logarithmic defect is uniformly bounded on the plane. Its geometric error sum is at most \(C_1 q^{-n}/(q-1)\). With \(\log^+0=0\) the approximants are continuous subharmonic functions. On compact subsets of \(\{W>0\}\) the same bound makes them eventually harmonic. The shift gives
\[
 |\log^+|u(t+j)|-q^jW(t)|\le C_1/(q-1)
\]
for every integer \(j\). Positive potential is equivalent to forward escape. The affine change from \(X_\infty\) to \(u\) leaves the real scaled logarithmic limit unchanged. Symmetry gives zero normal derivative on the real axis, so a local harmonic conjugate may be chosen to vanish there. This proves the analyticity of \(G\).

In the first version, assuming \(G(t)=C_0q^t\) gives \(W(w)=\Re w\) near the positive ray in the slit coordinate by harmonic uniqueness. The positive component containing the ray cannot have a boundary in the right half-plane since \(\Re w>0\) there. Thus \(W\) vanishes on the positive imaginary axis. The height in the upper half-plane can be rescaled into \([1,q]\) by powers of \(q\), leaving the ratio of potential to negative real part unchanged. This verifies the original slit-plane estimate. The local proof avoids any assumption of an exact exponential.

## Local comparison and extraction of entire limits

In a chart where the potential equals \(\Re w\) on the right it vanishes on the intervening vertical segment. The barrier terms \((-x)/|w\mp ih|^2\) are positive harmonic on the left rectangle, as real parts of \(-1/(w\mp ih)\). Together with \(-x\) they give a positive lower bound on the left, top and bottom edges. At the right corners the upper limit of the difference is nonpositive by continuity and positivity, even if the barrier blows up. This proves the linear estimate by the maximum principle.

For \(A_*>0\) the linear bound forces the optimizing vertical coordinates \(b_n\) to stay a fixed distance from the cutoff endpoints. After extraction, \(\chi(b_n+q^{-k_n}\Im z)\to\chi(b)>0\) uniformly on each compact set, so the left slope is bounded there by \(A_*/\chi(b)+o(1)\). For \(A_*=0\) one may use \(b_n=0\) by nonnegativity. In both cases the values at \(-q^{k_n}a_n\) tend to \(Aa\).

An independent simpler selection is \(A=\limsup_{w\to0,\ \Re w<0}F_0(w)/(-\Re w)\). Choose \(-a_n+i b_n\to0\) attaining that ratio in the limit. The same scaling gives the compact upper bound and contact without weights. Both choices work.

For every fixed integer \(j\), the scaled functions \(u(t_n(z)+k_n+j)\) are eventually defined on each compact disk. The uniform estimate for their logarithms gives local boundedness, so exhaustion and diagonal extraction give entire limits simultaneously for all integers \(j\). For each fixed \(j\ge0\) the scaled logarithms converge locally uniformly and their errors relative to the scaled potentials are \(O(q^{-j})\), independent of \(n\). Sending \(j\) to infinity proves local uniform convergence of the potentials. This justifies using the varying contact point \(-q^{k_n}a_n\to-a\). The subharmonic difference \(W_0(z)-A(-\Re z)\) is nonpositive on the left half-plane with maximum zero at the interior point \(-a\), so the strong maximum principle gives equality throughout.

## The two slope cases

If \(A>0\) and \(U_0\) has a zero, then \(U_1\) vanishes there since \(q\ge2\). The pair \(u=U_0,\ v=U_1-U_0\) has \(|u|+2|v|<1/2\) on a neighborhood. This region is invariant since \(|u+v|+2|v||u+v|^{q-1}\le |u|+2|v|\). The limiting recurrence supplies the same pair recursion at later indices. Uniform boundedness there forces \(W_0=0\) throughout an open set, impossible with both slopes positive. Thus \(U_0\) is zero-free. Its growth is at most \(C\exp(C|z|)\) by the potential estimate, so Hadamard factorization makes it the exponential of an affine function. Its positive-part log cannot grow linearly with positive rates on both real rays.

For \(A=0\) and fixed \(j\), put \(x=q^j\Re z\) and \(\alpha_0=1-1/q\). For large \(x\) the estimate for the log gives \(|U_{j+k}|\asymp e^{q^k x}\) for all \(k\ge0\), with uniform constants, and \(|U_{j-1}|\le C e^{x/q}\). Thus \(|D_{j+k}|\le C e^{-\alpha_0 q^k x}\). The principal log series converges uniformly on a sufficiently far right half-plane. The finite sum gives exactly the log modulus \(q^{-N}\log|U_{j+N}|\) by the recurrence \(U_{j+1}=U_j^q(1+D_j)\). Its limit is \(x\). The same series gives \(B_{j+1}=B_j^q\) by exponentiation, with no choice of a log of \(U_j\) required. Dividing by \(e^{q^j z}\) gives a holomorphic function of constant modulus one, hence a constant \(c_j\), and \(c_{j+1}=c_j^q\).

The series equals \(D_j/q+O(e^{-2\alpha_0x})\), because all \(k\ge1\) have \(q^k\ge2\). Expanding the exponential yields
\[
 c_j e^{q^jz}=U_j-q^{-1}U_{j-1}+q^{-1}U_j^{2-q}
                             +O(e^{(1-2\alpha_0)x}).
\]
The last two terms are uniformly bounded, including \(q=2\). The difference \(U_j-c_j e^{q^jz}-q^{-1}U_{j-1}\) is entire and bounded on the rest of the plane as well. Indeed each of its terms is bounded on every half-plane \(\Re z\le C\) by the potential bound with zero left slope. Liouville's theorem therefore applies separately for each fixed \(j\).

For \(q>2\), substitute \(U_0=E+B/q+d_0\) into \(U_0^q-BU_0^{q-1}-E^q\). The coefficient of \(E^{q-1}\) is \(q d_0\). The remaining terms are \(O((1+|B|)^2|E|^{q-2})=o(|E|^{q-1})\), since \(|B|\asymp |E|^{1/q}\). This forces \(d_0=0\). The next coefficient is exactly \(-\frac{q-1}{2q}B^2\) at \(E^{q-2}\), and higher powers of \(B/E\) are lower order. The exponent \(q-2+2/q>1\) gives the contradiction. For \(q=2\) the difference is \(2d_0 E+d_0^2-B^2/4\). Since \(B^2/E\to c_{-1}^2/c_0=1\), the extra term \(U_0/2-d_1\) gives \(d_0=-1/8\) and \(B^2-E=B+O(1)\). But \(B=c_{-1}e^{z/2}+\tfrac12 c_{-2}e^{z/4}(1+o(1))\) as real \(z\to\infty\), so \(B^2-E\sim c_{-1}c_{-2}e^{3z/4}\), impossible.

## Harmonic continuation, radii and strip width

The component \(\Omega\) containing the real line is proper because a positive entire harmonic function would be constant, incompatible with the shift and \(G>0\). A centered disk contained in \(\Omega\) has a harmonic conjugate, normalized to give a holomorphic extension of \(G\) by real symmetry. Multiplication by the entire nowhere-zero factor \(q^{-t}\) does not change any radius. Conversely an extension across a nearest boundary point would give a harmonic continuation from the tangent disk, zero at the contact. Locally a nonconstant harmonic function vanishing there is the real part of a positive integer power of a conformal coordinate. This follows by factoring the zero of its associated holomorphic function after subtracting a pure imaginary constant. A positive sector meeting the tangent disk has agreement on an open part, then everywhere by harmonic uniqueness and continuity at any putative first exit from the positive set. A nonvertex point on either sector boundary has nonzero gradient and gives exactly the excluded chart. This proves the Taylor distance formula without requiring that \(\Omega\) be simply connected.

Constant radius on an interval would force the real part of every nearest boundary point at an interior center to equal that center, by moving toward any different real projection. Symmetry and continuity put a full horizontal segment of zeros above the interval, with a positive harmonic rectangle immediately below. Odd harmonic reflection across the segment and the sector argument give a contradiction. The positive minimum radius \(\rho\) exists by compactness and periodicity. On the simply connected strip of that width the holomorphic extension of \(G\) gives a periodic \(D=q^{-t}G\) by uniqueness. Integrating over a shifted period gives
\[
 \int_0^1 q^{-x}W(x+iy)\,dx
     =\Re\left(q^{iy}\int_0^1 D(x)\,dx\right).
\]
The strictly positive left side forces \(\rho\le\pi/(2\log q)\). At equality, continuity of \(W\) would give zero integral of a continuous nonnegative function on the boundary, hence another forbidden line segment. Finally any larger symmetric strip would contradict the minimal Taylor radius. The Fourier limsup follows by the Laurent series on the corresponding annulus and conjugation symmetry. If all normalized profiles coincided then \(G'/G\) would be constant by differentiation in the phase increment, contradicting the finite strip. In particular \(\alpha_s=G'(s)/(\ell G(s))\) also varies with phase.
