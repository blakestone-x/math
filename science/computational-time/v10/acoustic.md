# Two forward measurements for a real acoustic contrast

## 1. A concrete measurement prescription

Consider the three-dimensional scalar wave equation at wavenumber $k>0$,
$$
       -\Delta u=k^2(1+a(x))u,\qquad
       u=e^{ik\theta\cdot x}+u^{\rm out}.
$$
The real contrast $a$ is independent of frequency and supported in a known ball. Translate and scale the ball to the unit ball $B$. Thus $k$ below is the physical wavenumber times the support radius. The far-field coefficient in these coordinates is $k^2 M(k,\omega,\theta)/(4\pi)$, where
$$
       M(k,\omega,\theta)=\int_B a(x)e^{-ik\omega\cdot x}u(x)\,dx .
$$
If using physical coordinates, divide the physical amplitude by the support radius before this normalization. In the **forward** direction $\omega=\theta$ there is no phase from translating the ball. We measure the scattered amplitude, with the known incident field removed. Let
$$
       X^2=\iint\frac{a(x)a(y)}{4\pi |x-y|}\,dx\,dy
             =\|a\|_{\dot H^{-1}(\mathbb R^3)}^2 .
$$
This is finite for bounded compactly supported $a$, and strictly positive for every nonzero such $a$. The identity follows by the Newton potential or Plancherel with Fourier multiplier $|\xi|^{-2}$.

**Proposed theorem.** Suppose $\|a\|_\infty\le b$. Fix any one incident direction $\theta$. Choose
$$
        0<k_2\le\frac{1}{40\sqrt{1+b}},\qquad k_1=k_2/2 .
$$
Write $M_i=M(k_i,\theta,\theta)$. Then
$$
        \frac12 X^2\le
         \frac{\operatorname{Re}(M_2-M_1)}{k_2^2-k_1^2}
                    \le\frac32 X^2 .                              \tag{1}
$$
In particular $\max(|M_1|,|M_2|)\ge 3 k_2^2 X^2/16$. In the dimensionless far-field convention above this gives a lower bound $3 k_2^4 X^2/(256\pi)$ on the larger of the two raw scattered magnitudes, using $k_1^2=k_2^2/4$. The numerical constant in the frequency condition is conservative. No small contrast or sign restriction is imposed. In particular this includes positive squared refractive indices with departures from one of either sign.

With just two **magnitudes** let $\delta=\max(|M_1|,|M_2|)$. On any prescribed $C^m$ ball, $m>0$, this gives
$$
        \|a\|_\infty\le C\delta^{m/(2m+5)}.                        \tag{2}
$$
The constant depends on the chosen frequencies and the budget. The exponent cannot be increased even with complex data for all directions throughout a fixed positive compact frequency band containing both frequencies. With only one frequency even the full far field permits superexponentially small signals in inverse spatial scale. All these conclusions concern testing a medium against the homogeneous one. They do not reconstruct a medium or compare two unknown ones.

## 2. Explicit control of the nonlinear terms

Let $f=e^{ik\theta\cdot x}$ and $G_k$ denote convolution with $e^{ik|x|}/(4\pi |x|)$. The outgoing equation on $B$ is $u=f+k^2G_k(au)$. Schur's test gives $\|G_k\|_{L^2(B)\to L^2(B)}\le2$ by integrating over $|x-y|\le2$. For the incident and conjugate incident fields we have
$$
              \|G_k(af^{\pm1})\|_{L^2(B)}\le 8 X .             \tag{3}
$$
Indeed test against $g\in L^2(B)$ of norm one and transpose the kernel. To use homogeneous duality multiply $f^{\pm1}G_k g$ by the Lipschitz cutoff which equals one on $B$, then decreases linearly to zero at radius two. The gradient is bounded in $L^2$ by the $L^1$ norm of
$$
            (r^{-2}+(1+2k)r^{-1})/(4\pi),\qquad 0<r\le3,
$$
by the convolution inequality. This norm is $3+(1+2k)9/2\le8$ for $k\le1/40$. This proves (3).

The inverse in the volume equation has norm at most two because $2k^2 b\le1/2$. Hence $\|u-f\|_{L^2(B)}\le16 k^2 X$. Substitute the equation once into the amplitude and use symmetry of the Green kernel under transpose. For $M=M(k,\theta,\theta)$ this gives
$$
 \left|M-\int a-k^2\int a f^{-1}G_k(af)\right|
                      \le 128 b k^4 X^2 .                         \tag{4}
$$
Indeed the remainder pairs $G_k(af^{-1})$ with $a(u-f)$ and has prefactor $k^2$. The bound holds without differentiating $a$.

## 3. Comparing the quadratic term with the Newton energy

By reality, taking the real part and interchanging $x,y$ symmetrizes the kernel to
$$
       \frac{\cos(kr)\cos(k\theta\cdot z)}{4\pi r},
       \qquad z=x-y,\quad r=|z| .
$$
We claim
$$
         \left|\operatorname{Re}\int a f^{-1}G_k(af)-X^2\right|
                          \le 400 k^2 X^2 .                       \tag{5}
$$
Put $A=\cos(kr)\cos(k\theta\cdot z)-1$. Then $|A|\le k^2r^2$, $|\nabla A|\le2k^2r$, $|\Delta A|\le6k^2$ by direct differentiation. Choose a radial cutoff $\chi$ equal to one up to radius two, equal to $(1+\cos(\pi(r-2)/2))/2$ from two to four, zero beyond. Then $|\chi'|\le1$, $|\Delta\chi|\le3$ almost everywhere with no singular part. For $F=\chi A/(4\pi r)$ the product rule gives
$$
          \|\Delta F\|_1\le k^2\int_0^4
                    (10/r+6+3r)r^2\,dr=400 k^2 .
$$
No point mass appears at zero since $A=O(r^2)$ and the gradient of $A/r$ is bounded. The Fourier multiplier for convolution by $F$ thus has modulus at most $400 k^2/|\xi|^2$. Pairing with $a$ on both sides proves (5).

Combining (4) and (5),
$$
      \left|\operatorname{Re}M-\int a-k^2 X^2\right|
                    \le (400+128b) k^4 X^2 .
$$
Subtract and divide by $k_2^2-k_1^2$. The relative error is at most
$$
         \frac{17}{12}(400+128b) k_2^2
             \le\frac{17(400+128b)}{19200(1+b)}<\frac12 ,
$$
which proves (1). For exact amplitudes one also gets the limit of $(\operatorname{Re}M(k,\theta,\theta)-\int a)/k^2$ at zero, exactly $X^2$. The two finite readings eliminate the unknown integral.

## 4. Sharpness

If $\epsilon=\|a\|_\infty>0$, the interpolation argument in Section 3 of the [boundary proof](zero.md) gives a ball of radius $h=c\epsilon^{1/m}$ on which the sign is constant and the absolute value at least $\epsilon/2$. Pairing with a positive rescaled test bump there gives $c'\epsilon h^3\le C X h^{1/2}$ because its gradient norm scales as $h^{1/2}$. Using (1) and $|\operatorname{Re}(M_2-M_1)|\le2\delta$ proves (2).

To see that the power is best possible, let $a_h(x)=c_0 h^m\psi((x-x_0)/h)$ for a nonzero smooth real bump of compact support in the unit ball with vanishing moments of degree below an integer $J\ge m+2$. Pick $x_0$ interior and $c_0>0$ small. These examples have a bounded $C^m$ norm, eventually positive $1+a_h$, and $X_h^2=C_\psi c_0^2 h^{2m+5}$. For any fixed positive compact frequency band and arbitrary directions, the linear integral with $e^{ik(\theta-\omega)\cdot x}$ is $O(h^{m+3+J})$ by Taylor expansion. The nonlinear correction is $O(h^{2m+5})$. In detail $G_k(a_h f)$ has local $L^2$ norm $O(X_h)$ by (3) with a band-dependent constant. The correction after the quadratic term obeys (4) with a changed constant by smallness and the same argument for the outgoing test direction. The quadratic integral is bounded directly by integrating the absolute Newton kernel against the two rescaled absolute bumps. This gives the required order uniformly and proves sharpness.

At any one positive $k$ take the [single-energy radial examples](radial.md) and put $a_N=-q_N/k^2$. They satisfy the same regularity and smallness bounds up to fixed factors. Section 5 of the [scattering proof](scattering.md) gives a uniform signal at most $(C/N)^{2N}$ with sup norm contrast comparable to $N^{-m}$. A different example is used at each chosen $k$. Conversely the [opposite real pair](rotation.md), with potentials $-k^2 a_\pm$ at frequency $k$, retains the exact angular selection rule across a compact band, with uniform constants because $k$ is bounded. Thus the reference medium is essential.

## 5. Arbitrary positive frequency pair with more directions

There is also a version without the small-frequency assumption. Fix any two distinct positive frequencies, a nonempty open common angular window and a $C^m$ budget. A finite list of pairs of incident and observation directions in this window at the two frequencies suffices for (2), with $\delta$ the largest normalized magnitude on the list. This list need not consist of two forward readings. We spell out the changes to the [Schrödinger proof](scattering.md).

First assume $b=\|a\|_\infty$ is small. Use $Y=\|a\|_{H^{-1}(\mathbb R^3)}$. The proof of (3) also bounds the localized outputs by $C Y$, adding the cutoff test's $L^2$ norm. Thus a general reading differs from its linear Fourier sample by at most $CbY$, and (4) holds with error $CbY^2$ for the fixed frequencies. Take one direction in the window and the real forward difference, higher frequency minus lower. Its kernel is
$$
  \frac{k_2^2\cos(k_2r)\cos(k_2\theta\cdot z)
       -k_1^2\cos(k_1r)\cos(k_1\theta\cdot z)}{4\pi r}.
$$
Subtract $(k_2^2-k_1^2)e^{-r}/(4\pi r)$, whose pairing gives $(k_2^2-k_1^2)Y^2$. After a constant term the remainder has derivatives through order two bounded by $C r^{1-j}$ for order $j$. In particular the second derivatives are locally square integrable. With smooth cutoffs on both variables it belongs to $H^1_x H^1_y$. The finite Fourier approximation of Section 3 of the scattering proof applies in this tensor norm. Approximate to error less than half $k_2^2-k_1^2$ and add the finitely many directional readings realizing these Fourier frequencies. It gives
$$
      \tfrac12(k_2^2-k_1^2)Y^2\le C\delta+C'(\delta+CbY)^2+CbY^2 .
$$
Absorb for sufficiently small $b$. Testing a bump as before with $H^1$ norm $O(h^{1/2})$ proves (2). Finally apply the compactness argument in Section 6 of the scattering proof at $k_1$, with potential $-k_1^2 a$, to remove smallness. This extension is existential. Formula (1) is the explicit version.

## 6. A consequence at zero frequency and a numerical check

For every fixed nonzero bounded real $a$ there is a neighborhood of zero in which **no** incident plane wave has zero forward amplitude. The neighborhood may depend on $a$ but is uniform over incident directions. Indeed the expansion in Section 3 begins with $\int a$, or, if this vanishes, with the strictly positive $k^2 X^2$. Thus even allowing the direction to vary cannot give a sequence of such zeros approaching zero. At fixed direction the zeros have no finite positive accumulation either, by real analyticity in $k$ of the free kernel and the inverse on each positive compact interval, using the uniqueness argument of Section 6 of the [scattering proof](scattering.md).

[Bonnet-Ben Dhia, Chesnel and Nazarov, Sections 3.3 and 4](https://arxiv.org/pdf/1410.8382#page=8) discuss low-frequency accumulation and finite-direction invisibility. Their matrix problem allows superpositions of incoming waves and different observation configurations. Our conclusion applies to one forward pair in the scalar model above. It leaves the general matrix question open. Low-frequency expansions and the cancellation of the leading term for neutral inclusions have a substantial history, for example [Norris on acoustic integrated extinction](https://pmc.ncbi.nlm.nih.gov/articles/PMC4985038/). The point to examine here is the **uniform relative remainder** in terms of the Newton energy, followed by the matching detection exponent. A bound on the absolute remainder depending only on $b$ would not suffice, since $X$ can be arbitrarily small.

[The independent calculation](acoustic_check.py) matches ordinary and outgoing spherical waves at two interfaces. For a ball with $a=1$ inside radius $5^{-1/3}$ and $a=-1/4$ outside that core up to radius one, $\int a=0$. At the upper allowed frequency pair the middle quantity of (1) divided by $X^2$ was $1.00006525$. Across four test balls the largest absolute departure from one was below $0.00023$. These examples test (1), which permits interfaces. They do not test the smooth-class exponent in (2).

The forward direction requires separating a weak scattered field from the incident field. For zero mean the raw forward amplitude begins at order $k^4$, and the normalization magnifies measurement errors. Neither a laboratory signal floor nor an experimental demonstration is provided. Loss, dispersion and variable density require separate models.
