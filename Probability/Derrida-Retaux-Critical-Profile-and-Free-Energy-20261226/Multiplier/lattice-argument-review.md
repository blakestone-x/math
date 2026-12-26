# Adversarial review of lattice phase rigidity

26 December 2026. I reviewed scratch/lattice-rigidity.tex at SHA-256 e2664c761eeca419f9d859da53b0e17153f92b4c7c85896f2cbcaf100892e2d3 against large.tex, outgoing.tex and analytic.tex. I found no substantive gap.

## Entire functions and the escape potential

The limiting map is polynomial since \(\ell\) is a positive integer. The negative-time trial construction uses only a local analytic map and bounded complex time. In \(X=x/2,Y=y/2\), its required linear coefficient is two. Real agreement follows by backward uniqueness and normalized time. Each bounded time disk admits an early enough common index and finite forward continuation. Unit shifts of a bounded rectangle give the past limit with bounded imaginary part.

Multiplication by \(q>0\) preserves the principal argument in the slit plane. The equations \(v_{j-1}=u_j-u_{j-1}\) and \(v_j=(u_j-u_{j-1})u_j^{q-1}\) yield exactly \(u_{j+1}=u_j^q-u_{j-1}u_j^{q-1}+u_j\). At the last index \(i<j\) with \(|u_i|\le M\), the sum of \(|v_k|\) over \(i\le k\le j-2\) is at most \(|v_{j-1}|/(M^{q-1}-1)\). This includes the empty sum. Thus
\[
 |u_{j-1}|\le\frac{(M^{q-1}-1)M+|u_j|}{M^{q-1}-2}.
\]
The ratio bound \(1/4\) holds above a sufficiently large threshold when \(M^{q-1}>10\). The recurrence then gives the claimed two growth bounds, which also show that a coordinate below threshold has predecessor below threshold. The resulting global logarithmic error telescopes to \(C_1 q^{-n}/(q-1)\), giving continuity and subharmonicity of \(W\). On compact subsets of \(\{W>0\}\) positive logs eventually equal ordinary harmonic logs.

Under the proposed exponential \(G\), \(W(w)=w\) on the positive ray. Symmetry forces the normal derivative of \(W-\Re w\) to vanish there as well. Its holomorphic complex derivative vanishes on this interior real interval, so the difference is zero throughout the component. There is no relative boundary inside the right half-plane by positivity of \(\Re w\) and continuity. Thus \(W=\Re w\) on the right and \(W=0\) on the nonzero imaginary axis.

## Imaginary-axis limit in the original proof

On the comparison rectangle the proposed barrier is positive harmonic. On the left side its first term is one, and on the horizontal sides the corresponding pole term is \(1/(-x)\ge1\). On the right side \(W=0\), also at the two right corners, where continuity and nonnegativity of the barrier suffice for the boundary limsup. Thus a suitable multiple dominates throughout by the subharmonic maximum principle. On the shorter interval \(1\le y\le q\) both denominators are bounded away from zero, giving \(W(x+iy)\le C(-x)\). The limiting upper ratio \(A\) is finite and nonnegative.

For \(z\) in a fixed compact disk take an integer \(N=N(z,n)\) carrying \(q^{-N}(T_n+\Im z)\) to \([1,q]\). Then \(q^{-N}\le q/(T_n-\sup|\Im z|)\to0\) uniformly. For \(\Re z<0\),
\[
 \frac{W(z+iT_n)}{-\Re z}
   =\frac{W(q^{-N}(z+iT_n))}{-q^{-N}\Re z}.
\]
The nested suprema give \(A+o(1)\) as a uniform upper bound, including for real parts arbitrarily close to zero. On the axis use \(W=0\) directly. No left derivative is assumed.

For each fixed integer \(j\), every fixed compact disk is eventually taken by \(z\mapsto q^j(z+iT_n)\) into the upper half-plane, avoiding both slit and zero. The inequality \(\log^+|U(q^j(z+iT_n))|\le q^j W(z+iT_n)+C_1/(q-1)\) gives local uniform boundedness. Diagonal selection over integer indices and disks gives entire limits \(U_j\) and limiting unit phases \(c_j\) satisfying \(c_{j+1}=c_j^q\). For the potentials use the same uniform truncation error \(C_1 q^{-j}/(q-1)\) with \(j\to+\infty\) after taking limits at each fixed \(j\). This gives local uniform convergence to a continuous subharmonic limit, including at the moving points \(-q^{k_n}a_n\to-a\). There \(W(-q^{k_n}a_n+iT_n)=q^{k_n}a_n W(-a_n+i b_n)/a_n\to Aa\). The point \(-a\) is strictly inside the left half-plane. The subharmonic difference \(W_0(z)-A(-\Re z)\le0\) attains zero there, giving the two exact slopes.

## Stronger local coordinate proof

I also reviewed scratch/lattice-upgrade.tex at SHA-256 b163714dc6de9eb4d211474bbc853bdde559b333d4ec4a7935f5399d3cb909bf. The argument is valid. Here the potential lives directly on the time plane and the relation is \(W(t+1)=qW(t)\). Composition with a local inverse chart preserves subharmonicity, and the same barrier on the smaller rectangle has boundary lower bounds \(h\) and \(1/h\) on its left and horizontal sides. Thus the cutoff ratio defining \(A_*\) is finite. When \(A_*>0\) the maximizing sequence stays away from the cutoff endpoints, because the unweighted ratios are uniformly bounded. When \(A_*=0\) the choice \(b_n=0\) attains the limiting value by nonnegativity. In either case \(\chi(b)>0\).

On a fixed compact disk the new imaginary arguments \(b_n+q^{-k_n}\Im z\) converge uniformly to \(b\). Dividing the weighted upper bound by \(\chi(b)+o(1)\) is therefore legitimate. This gives \(W_n(z)\le(A+o(1))(-\Re z)\) throughout the left part of that disk, and exactly \(\Re z\) on its right. The normalized contact values converge to \(Aa\) by the same division at \(b_n\). Adding the integer \(k_n\) after the local inverse chart provides exactly the required multiplication of the potential. All the rescaled coordinate functions are holomorphic eventually on every compact disk. The uniform truncation, diagonal selection and maximum principle from the original argument apply without a global slit-plane chart. In particular no linear approximation of the inverse near the line or exchange of unbounded time limits is used.

## Contradictions for the two slopes

If \(A>0\), a zero of \(U_0\) forces \(U_1=0\). The region \(|u|+2|v|<1/2\) is forward invariant since
\[
 |u+v|+2|v||u+v|^{q-1}\le |u|+|v|+2^{2-q}|v|\le |u|+2|v|.
\]
A neighborhood of bounded future states would imply \(W_0=0\) there, impossible for positive slopes on the two open sides. Thus \(U_0\) is zero-free entire of at most exponential growth. Hadamard factorization gives an exponential of an affine function, with bounded positive log on at least one real ray.

If \(A=0\), all \(U_j\) are bounded on the left. Put \(x=q^j\Re z\). The log error gives \(|U_j|\asymp e^x\) when \(x\) is large with constants independent of \(j\). Thus \(D_j=-U_{j-1}/U_j+U_j^{1-q}=O(e^{-\alpha_0x})\), \(\alpha_0=1-1/q\), and the forward analogues have the same constants at \(q^k x\). All logarithms in the correction are on a fixed disk about one. The corrected function \(B_j\) has log modulus \(x\) by telescoping, and \(B_{j+1}=B_j^q\) by the recurrence. Thus \(B_j=c_j e^{q^j z}\) with \(|c_j|=1\) and \(c_{j+1}=c_j^q\). The correction beyond \(D_j/q\) is \(O(e^{-2\alpha_0x})\), whose product with \(U_j\) is bounded even at \(q=2\). The first correction contributes \(-U_{j-1}/q+U_j^{2-q}/q\), giving the positive sign after rearranging. In the original proof the same computation first holds on the right half-plane of the slit variable, with constant one by positivity. The asymptotic then passes through the translations by its uniform error. In both proofs the residual \(U_j-c_j e^{q^jz}-U_{j-1}/q\) is bounded far right, in intermediate strips and on the left. Liouville gives the constants \(d_j\).

At \(q>2\), dividing the polynomial equality by \(E^{q-1}\) gives \(q d_0=0\) since \(|B|^2=o(|E|)\). With \(d_0=0\) the coefficient of \(B^2 E^{q-2}\) is \(\binom{q}{2}/q^2-(q-1)/q=-(q-1)/(2q)\). Higher powers of \(B/E\) are negligible. The growth exponent \(q-2+2/q>1\) dominates the remaining order \(e^z\). At \(q=2\) direct expansion gives
\((2d_0+1/2)E-B^2/4+B/4+d_0^2+d_0/2-d_1=0\).
Since \(B^2/E\to1\), \(d_0=-1/8\). The equality would imply \(B^2-E=B+O(1)\), whereas the next scale gives \(B^2-E\sim c_{-1}c_{-2}e^{3z/4}\) with nonzero coefficient.

## Taylor radii and strip in the upgrade

A disk in the positive component admits a harmonic conjugate normalized on the real axis. A strictly larger Taylor radius than the distance to the boundary would continue the real part harmonically through the nearest contact. Factoring the zero and using the connected positive sector works as stated. Alternatively Harnack in the tangent disk centered at \(s\) of radius \(R\) gives
\[
 W(s+r e^{i\theta})\ge W(s)(R-r)/(R+r).
\]
Hence the inward derivative of the continuation at a zero contact is positive, and the required nonzero gradient holds at the contact itself. On the positive side of the local coordinate the equality propagates by uniqueness and continuity, since exit from the positive set is impossible where the continued value stays positive. This contradicts the forbidden coordinate. The domain is proper by Liouville for positive entire harmonic functions. A constant-radius segment would force a horizontal segment of boundary zeros with a positive harmonic function immediately below, where odd reflection gives the same contradiction.

The extension of \(G\) on the maximal symmetric strip has real part \(W>0\). Integration of \(D\) on the translated period agrees with the integral on the real period, so the weighted integral of \(W\) equals \(\cos(y\log q)\int_0^1D(x)\,dx\). At equality in the strip bound, continuity and nonnegativity would force a complete horizontal line of zeros, again impossible. The maximal strip yields the Fourier exponent by the Laurent radius formula and conjugation symmetry. If all profiles agreed then \(G'(t)/G(t)\) would be constant by differentiating their ratios at zero. This forces \(G(t)=G(0)q^t\), now excluded by the finite radius.
