# Testing for a real potential with two energies

## 1. A sharp distinction between detection and reconstruction

Is a real potential as hard to distinguish from zero as it is to distinguish from a second unknown potential? For boundary measurements on an energy interval our proposed answer is **no**. With zero as the reference, the exact worst-case modulus is a power, even using a fixed finite list of scalar measurements. No sign assumption on the perturbation is needed.

Fix a bounded connected smooth domain $\Omega\subset\mathbb R^d$, $d\ge1$, and a nondegenerate compact interval $I$ in a gap of the free Dirichlet spectrum. Take any two $E_1<E_2$ in $I$. Write
$$
        H=-\Delta_D+q,\qquad
        R_q(E)=\Lambda_q(E)-\Lambda_0(E)
$$
for the Dirichlet realization and the difference of outward Dirichlet-to-Neumann maps. Use the bilinear boundary pairing without conjugation. Let $p^2=-E$ and $e$ be a real unit vector. Define
$$
        M_e(E)=\int_{\partial\Omega}
                  e^{-p e\cdot x}R_q(E)[e^{p e\cdot x}]\,dS .
$$
For $E>0$ this is a plane wave paired with its conjugate. The number is real and independent of the choice of square root by reciprocity. One can use the sum of the cosine and sine quadratic measurements. Write $e_j$ for the coordinate directions.

**Proposed Theorem A.** Assume $q$ is real, $\|q\|_\infty\le M$, $H\ge\kappa>0$ and $I$ is disjoint from the Dirichlet spectrum of $H$. No smallness is needed under these conditions.

1. For **one** fixed $e$, $M_e(E_1)>M_e(E_2)$ unless $q=0$ almost everywhere. Thus two scalar readings test the empty medium exactly.
2. If $q$ is supported in a fixed compact subset of the interior and $\|q\|_{C^m}\le L$ for $m>0$, then
$$
 \begin{aligned}
        S(q)&=\sum_{j=1}^d\big(M_{e_j}(E_1)-M_{e_j}(E_2)\big),\\
        \|q\|_\infty&\le C S(q)^{m/(2m+d+4)}.
 \end{aligned}  \tag{1}
$$
Constants are uniform under the stated bounds with fixed energies and domain. For integral $m$ use bounded continuous derivatives through order $m$, otherwise use the ordinary Hölder scale. The $2d$ real pairings can be fixed before seeing $q$.

**Proposed Theorem B.** The exponent in (1) cannot be increased even if one observes **the whole boundary map on the entire interval**. In any fixed interior ball and for every sufficiently small $h>0$ there are smooth real $q_h$ supported there with bounded $C^m$ norm such that, for every fixed finite $s\ge0$,
$$
 \begin{aligned}
        c h^m\le \|q_h\|_\infty&\le C h^m,\\
        \sup_{E\in I}\|R_{q_h}(E)\|_{H^{-s}\to H^s}
                         &\le C_s h^{2m+d+4}.
 \end{aligned}  \tag{2}
$$
In particular both bounds apply on the same class with sufficiently small sup norm and fixed positive regularity budget. The latter budget can be made arbitrarily small. The constants may depend on it.

The largest amplitude compatible with empty data to tolerance $\delta$ has order $\delta^{m/(2m+d+4)}$ as $\delta\downarrow0$. The upper bound uses (1) and bounded norms of the test traces. The converse follows by choosing $h$ in (2). When $d=3$ and $m=2$ the power is $2/11$. This gives a detection threshold. It need not locate a perturbation or distinguish two nonzero ones. The two-unknown exponential comparison below concerns $d\ge2$.

## 2. An exact positive expression

Let $V=H^1_0(\Omega)$ with norm from the quadratic form of $H$, equivalent to its usual norm with constants controlled by $M,\kappa,\Omega$. Use the real Hilbert space and its complexification. Define
$$
       g=H^{-1/2}q,\qquad
       K=H^{-1/2}\partial_e H^{-1/2},\qquad A=K^*K=-K^2 .
$$
The inverse square root carries $L^2$ isometrically onto $V$ in the form norm. The derivative maps $V$ to $L^2$. Integration by parts gives $K^*=-K$, and $K$ is bounded, real and compact. In particular $A$ is positive semidefinite, with uniformly bounded norm.

Put $f=e^{p e\cdot x}$. The perturbed solution with trace $f$ is $f-(H-E)^{-1}(qf)$. Pair with the free solution $f^{-1}$. Green's formula and conjugation give
$$
 \begin{aligned}
       M_e(E)&=\int_\Omega q-\int_\Omega q f^{-1}(H-E)^{-1}(q f),\\
       f^{-1}(H-E)f&=H-2p\partial_e .
 \end{aligned}
$$
Multiplication by $f^{\pm1}$ preserves $V$. Thus $1-2p K$ and $1+2p K$ are invertible, by the variational factorization through $H^{1/2}$ and absence of a Dirichlet pole. Averaging the two expressions at $p,-p$ yields
$$
        M_e(E)=\int_\Omega q-\langle g,(1-4EA)^{-1}g\rangle .    \tag{3}
$$
The last pairing is real. This identity is nonlinear in $q$. The linear term cancels from every difference in energy.

For each $a\in\sigma(A)$, $(1-4E_1 a)(1-4E_2 a)$ is strictly positive since neither factor can vanish as the energy runs across the interval. Its upper bound is uniform. Subtract (3) and apply spectral calculus to obtain
$$
 \begin{aligned}
  M_e(E_1)-M_e(E_2)
    &=4(E_2-E_1)\langle Kg,
         [(1-4E_1 A)(1-4E_2 A)]^{-1} Kg\rangle\\
    &\ge c\|\partial_e w\|_{H^{-1}(\Omega)}^2,\qquad w=H^{-1}q.
 \end{aligned}  \tag{4}
$$
Here $H^{-1}(\Omega)$ as a norm subscript denotes the dual of $H^1_0$, and $Kg=H^{-1/2}\partial_e w$. If the difference vanishes then $\partial_e w=0$. The zero extension of $w\in H^1_0$ has the same vanishing derivative on all of Euclidean space and compact support. Hence $w=0$, giving $q=0$. This proves the first assertion. The interval need not lie below the first eigenvalue. The two energies must be in a common gap for the two media, with no intervening pole.

The derivative version follows at every common regular energy by differentiating (3). It gives $-M'_e(E)=4\|(1-4EA)^{-1}Kg\|_2^2$. Data at a single energy without energy differentiation are a different question.

## 3. From the positive quantity to amplitude

The function $u=1-w$ has boundary trace one and satisfies $(-\Delta+q)u=0$. It has a uniform positive lower bound. Indeed $v=\exp(\sqrt M(x_1-\sup_\Omega x_1))$ is a subsolution with boundary trace at most one. Testing the difference by its negative part and using coercivity gives $u\ge v$.

Write $\epsilon=\|q\|_\infty>0$. In a ball of radius $r=c_0\epsilon^{1/m}$ about a point attaining this value, $q$ has one sign and $|q|\ge\epsilon/2$. Choose $c_0$ small depending on the priors. For $m\le1$ this follows from the modulus of continuity. For $m>1$ use $\|\nabla q\|_\infty\le C L^{1/m}\epsilon^{1-1/m}$ after extension by zero. For instance mollify at scale $(\epsilon/L)^{1/m}$ with a smooth compactly supported kernel of integral one and higher moments vanishing through order $\lfloor m\rfloor$. The smoothed gradient is bounded by $C\epsilon$ divided by the scale, and Taylor expansion bounds the difference by $CL$ times the scale to power $m-1$.

Take a nonnegative fixed nonzero smooth bump rescaled to this ball, denoted by $\varphi_r$. Since $-\Delta w=q(1-w)$,
$$
       c\epsilon r^d\le\left|\int q(1-w)\varphi_r\right|
        =\left|\sum_j\langle\partial_j w,\partial_j\varphi_r\rangle\right|
        \le C S(q)^{1/2} r^{d/2-2}.
$$
The last estimate uses (4) on each coordinate. Substitution proves (1).

## 4. A family saturating the bound on all data at once

Choose a nonzero real $\psi\in C_c^\infty(B_1)$ orthogonal to every polynomial of degree below an integer $J\ge m+2$. A derivative of order $J$ of a suitable bump suffices. With $x_0$ interior and $b>0$ fixed set
$$
 \begin{aligned}
    \eta_h&=b h^{m+2}\psi((x-x_0)/h),\qquad \gamma_h=1+\eta_h,\\
    a_h&=\sqrt{\gamma_h},\qquad q_h=\Delta a_h/a_h .
 \end{aligned}
$$
For small $h$ these are well-defined. The leading term of $q_h$ in rescaled coordinates is $b h^m\Delta\psi/2$ with remainder $O(h^{2m+2})$ in each fixed rescaled smooth norm. As $\Delta\psi$ cannot vanish identically, this proves the amplitude and regularity bounds. The choice of $a_h$ cancels a potentially larger nonlinear response.

Writing $u=a_h v$ changes the Schrödinger equation to
$$
          -\operatorname{div}(\gamma_h\nabla v)-E\gamma_h v=0
$$
with identical boundary data and normal flux because $a_h=1$ near the wall. Let $U,F$ be free solutions at energy $E$ with smooth traces $f,g$. Take $v$ with trace $f$. Then
$$
       \langle R_{q_h}(E) f,g\rangle
             =\int \eta_h (\nabla v\cdot\nabla F-Ev F).          \tag{5}
$$
All fixed interior derivatives of $U,F$ near $x_0$ are bounded by $C_{s,j}$ times their respective $H^{-s}$ trace norms, uniformly on $I$. For a direct justification use the free Dirichlet Green kernel with one point in a compact interior neighborhood and the other at the boundary. Off the diagonal it and all the required derivatives are smooth and uniformly bounded by elliptic regularity and the spectral gap. Pair the normal derivative of that kernel with the trace. The free inverse from the dual of $H^1_0$ to $H^1_0$ is uniformly bounded on $I$. The perturbing form has norm at most $C\|\eta_h\|_\infty$, so the inverse stays bounded. Applying it to the perturbation acting on $U$ yields
$$
               \|v-U\|_{H^1}\le C_s\|\eta_h\|_2\|f\|_{H^{-s}} .
$$
The part of (5) with $v-U$ therefore costs at most $C_s\|\eta_h\|_2^2=O(h^{2m+d+4})$ for unit trace norms. In the part with $U$, Taylor-expand the smooth factor multiplying $\eta_h$ at $x_0$ through degree $J-1$. All terms vanish and the remainder costs $O(h^{m+2+d+J})$. This proves (2) by duality. The proof uses the full equation, including terms quadratic and higher in the perturbation.

## 5. Limits of the inference

The [real pair on an interval](rotation.md) and the [radial example at one energy](radial.md) exhibit two ways to lose this detection bound. Reality, the known reference and energy diversity all matter. In particular [Isaev's complex example](https://arxiv.org/pdf/1012.2193#page=4) cannot have a real analogue against zero on an interval under the same smallness, support and regularity conditions. The proof of (4) uses reality to convert a quadratic term into a positive spectral measure. No result on recovering two arbitrary coefficients from finitely many measurements is implied. For comparison [Alberti and Santacesaria](https://arxiv.org/abs/1803.04224) study full recovery under a finite-dimensional prior.

A [one-dimensional transfer calculation](zero_check.py) tests the sharpness mechanism for $m=1$. A compact $C^1$ example constructed by differentiating a polynomial bump uses four vanishing moments. At the last two widths the fitted powers of the width were $7.0000063$ for the two-energy difference and $7.0005199$ for the largest boundary matrix entry at the two test energies. The predicted power is seven. This is a numerical check of the mechanism, without a rigorous error enclosure.
