# An entropy bound and a counterexample for measured packet currents

Use the launch and causal readout of [the packet model](packets.md). Keep the sine window of length $\ell$ and use physical time. Let the finitely many terminals have arbitrary continuous periodic histories $(\mu_i(t),T_i(t))$ with $T_i>0$. The full past is periodic too. For a time-independent causal unitary frequency multiplier, write $J_i^n,J_i^e$ for the measured outgoing particle and energy currents in (1) of that model. Define
$$
   \Sigma=-\sum_i\left\langle
                \frac{J_i^e-\mu_i J_i^n}{T_i}
                         \right\rangle,\qquad c=\pi^2/3 ,
$$
where brackets are averages over a common period.

**Proposed result.** The measured Clausius expression has the bound
$$
 \begin{split}
 \Sigma\ge-\sum_i \left\langle
    \frac1{4\ell^2 T_i(t)}+
    \int_0^{2\ell} h(s)
    \frac{|\mu_i(t-s)-\mu_i(t)|^2+
              c |T_i(t-s)-T_i(t)|^2}{2T_i(t)}
         \,ds\right\rangle,
 \end{split}\tag{1}
$$
where $h=w^2*w^2$ is a probability density. In particular for temperatures bounded below and state rates bounded by $C/N$, the possible deficit per terminal is $O(\ell^{-2}+\ell^2/N^2)$. The bound applies to periodic autonomous operation as well as to prescribed periodic inputs.

For prescribed histories $\Sigma$ can be **strictly negative even for a constant two-port swap**. More strikingly, Section 4 gives a static example with two constant nominal reservoirs and a passive single-pole filter. The measured cooling ratio there exceeds the ordinary Carnot value because packet preparation changes the incoming energy occupations. This concerns the use of delayed measured fluxes with the present thermodynamic forces. It does not contradict the positive entropy check on the autonomous pulse orbit or imply a source of free work. Any account of a driven experiment would need to include the resources used to prepare and modulate those inputs.

## 1. A relative entropy identity

Use labels $x=(i,t,\omega)$ and $y=(j,a,E)$, with times taken modulo the period. Use time integration over the period and Lebesgue energy measure, summing channel indices. Periodize the nonnegative overlap kernel of the packet proof over nonnegative delays congruent to $t-a$. Denote the resulting kernel for operator $V$ by $K^V(x,y)$, where $V=I,\mathcal S$. It is doubly stochastic. The integral over $y$ is one by the launch resolution and row unitarity. The integral over $x$ is one by the readout resolution and column unitarity. Periodization causes no factors of the period, since integration over one period unfolds the sum.

Write $f(x)=F(z(x))$ with $z(x)=(\omega-\mu_i(t))/T_i(t)$. For $H(b)=-b\log b-(1-b)\log(1-b)$ on $(0,1)$, Bernoulli relative entropy satisfies
$$
 D(f(y)\Vert f(x))
    = H(f(x))-H(f(y))+(f(y)-f(x))z(x).
$$
Integrate with $K^V(x,y)$ and divide by the period. The entropies cancel by double stochasticity, since $H(f)$ is integrable. Consequently the nonnegative result is
$$
         \mathcal D_V=
            \sum_i\left\langle\int
               (p_i^V(t,\omega)-f_i(t,\omega))
                   \frac{\omega-\mu_i(t)}{T_i(t)}\,d\omega
              \right\rangle .                                   \tag{2}
$$
It follows that $\Sigma=\mathcal D_{\mathcal S}-\mathcal D_I\ge-\mathcal D_I$.

### Infinite-sea justification

First truncate only the readout label to $|\omega|\le R$ and apply the identity there, keeping $y$ unrestricted. The nonnegative relative entropy integral increases to its full value. The entropy terms converge separately by integrability. For the last term, decompose $f$ as the fixed negative-energy step plus $g$ with uniform exponential tails. The $g$ terms and their transforms are integrable with the first absolute energy weight. Indeed integrating over readout time and summing over destination channels in (2) of the packet proof gives the output energy kernel
$$
                      (\kappa*\kappa)(\omega-E),
               \qquad \kappa=|\widehat w|^2 ,
$$
a probability density with second moment $1/(2\ell^2)$. A fixed common step transforms, by integration over launch time and source channels, to that same convolution of the step. Its difference from the original step is integrable with the first energy weight, since translating a step by $u$ costs $|u|+u^2/2$ in this norm. This proves convergence in (2) without treating the total sea population as finite.

## 2. Evaluating the reference cost

For the identity operator the frequency kernel at delay $s$ is
$$
                 k_s(u)=\left|
           \int w(s-r)w(r)e^{2\pi i u r}\,dr\right|^2,
              \qquad u=\omega-E .
$$
It is even and has mass $h(s)$ by Parseval. Its integral over $s$ is $\kappa*\kappa$, so
$$
      \int_0^{2\ell}\!\!\int u^2 k_s(u)\,du\,ds
                     =\frac1{2\ell^2}.
$$
The particle and energy moments of $F((\omega-\mu)/T)$ relative to the negative-energy step are $\mu$ and $W=(\mu^2+cT^2)/2$. Thus translating it by $u$ gives the new moments $\mu+u$ and $W+\mu u+u^2/2$. Evenness and the second moment show that $p_i^I$ has particle moment $(h*\mu_i)(t)$ and energy moment $(h*W_i)(t)+1/(4\ell^2)$ relative to the same step. All integrations are justified by the finite second moment and bounded states.

In (2) this gives
$$
 \mathcal D_I=
 \sum_i\left\langle
 \frac{(h*W_i)(t)-W_i(t)-\mu_i(t)((h*\mu_i)(t)-\mu_i(t))
                              +1/(4\ell^2)}{T_i(t)}
             \right\rangle .
$$
Use $T_i(t-s)^2-T_i(t)^2=2T_i(t)(T_i(t-s)-T_i(t))+(T_i(t-s)-T_i(t))^2$. The linear term has zero mean by periodicity. The particle terms give the corresponding squared difference of potentials. This proves (1).

## 3. Exact sign reversal under external driving

Use two ports, no probes, the constant reciprocal swap and equal fixed temperatures $T>0$. Prescribe
$$
            \mu_1(t)=a\cos(\pi t/\ell),\qquad
            \mu_2(t)=0,\qquad a>0 .
$$
The swap interchanges the identity readouts. Hence the measured energy currents sum to zero at all times, and the measured particle currents satisfy
$$
                 J_1^n=h*\mu_1,\qquad J_2^n=-J_1^n.
$$
The complex gain of the identity readout at this frequency is
$$
   \int h(s)e^{-i\pi s/\ell}ds
      =\left(\int_0^1(1-\cos(2\pi x)) e^{-i\pi x}\,dx\right)^2
      =\left(-\frac{8i}{3\pi}\right)^2=-\frac{64}{9\pi^2}.
$$
It follows that
$$
             \Sigma=\langle\mu_1 J_1^n\rangle/T
                      =-\frac{32a^2}{9\pi^2T}.
$$
The period is twice the packet duration. This example lies outside the slowly varying regime of the autonomous pulse result. It identifies a precise limitation of assigning present thermodynamic forces to measured currents for arbitrary inputs.


## 4. Static reservoirs and a single passive pole

There is also a strictly negative example with **constant histories**. Two fixed reservoirs with $T_H=2,T_C=1$, $\mu_H=0,\mu_C=v>0$ and one passive reciprocal resonance suffice. No internal probe is needed. The result concerns only the packet model and its measured currents. It shows that a conventional thermodynamic interpretation for arbitrary filters would require additional accounting even in the absence of modulation.

By the constant-history formula of the packet proof the measured hot moments are
$$
                 \int (1,E)\,t(E) d_\ell(E)\,dE,
 \qquad d_\ell=\kappa_\ell*(f_H-f_C),\qquad
                 \kappa_\ell=|\widehat w|^2 .
$$
Here $t$ is the transmission probability. The cold moments have the opposite signs. Write $g=F(1-F)$ and put
$$
        a=\frac{3}{32}(1-2F(v))>0,\qquad E_*=2v+a/\ell^2.
$$
For all sufficiently large finite $\ell$,
$$
                     d_\ell(E_*)<0.
$$
To check this, set $f(E)=F(E/2)-F(E-v)$. Then $f(2v)=0$, $f'(2v)=g(v)/2$ and $f''(2v)=-3F''(v)/4$. The window scaling is $\kappa_\ell(u)=\ell\kappa_1(\ell u)$ with $\kappa_1$ even and of second moment $1/4$. Hence
$$
 \ell^2 d_\ell(E_*)\ \longrightarrow\
        a\,g(v)/2 -3 F''(v)/32=-3 F''(v)/64<0 .
$$
Indeed expand the convolution about $E_*$ and use dominated convergence on the second-order remainder, bounded after rescaling by a constant times $u^2\kappa_1(u)$ in the unit-window variable. No higher moment is needed.

At such a fixed $\ell$ take the symmetric rational inner two-port
$$
            S(z)=\frac1{z-E_*+i\epsilon}
              \begin{pmatrix}z-E_*&-i\epsilon\\
                              -i\epsilon&z-E_*\end{pmatrix},
                        \qquad\epsilon>0.
$$
Its eigenvalues are one and $(z-E_*-i\epsilon)/(z-E_*+i\epsilon)$. Its transmission $t(E)=\epsilon^2/((E-E_*)^2+\epsilon^2)$ divided by $\pi\epsilon$ is a Cauchy probability density converging to the point mass at $E_*$. Both $d_\ell(E)$ and $E d_\ell(E)$ are bounded continuous, since $f$ and $Ef$ are so and $\kappa_\ell$ has finite first absolute moment. Consequently
$$
 \begin{split}
      P/(\pi\epsilon)&\to v d_\ell(E_*)<0,\\
      Q_C/(\pi\epsilon)&\to -(E_*-v)d_\ell(E_*)>0,\\
      \Sigma/(\pi\epsilon)&\to (E_*/2-v)d_\ell(E_*)<0.
 \end{split}
$$
Here $P=v J_H^n$ and $Q_C=J_C^e-vJ_C^n$. The limits are as $\epsilon\downarrow0$ after fixing the duration. Thus at some finite positive widths the measured coefficient of performance $Q_C/(-P)$ exceeds the ordinary refrigerator Carnot value one. Its narrow-width limit is $1+a/(v\ell^2)$.

This gives a diagnostic of the modeling assumptions, not a thermodynamic device proposal. Although the launch labels use Fermi probabilities, the static incoming frequency occupation is their **smoothed** profile. It need not be a Fermi state at the nominal temperature and potential. Unitary scattering and Pauli bounds alone do not justify using those nominal parameters in an exact reservoir entropy inequality. Either the cost of preparing these states or a different physical injection model must enter such an interpretation.


## 5. Exact static criterion for terminal-dependent packet durations

In a static experiment let each terminal $j$ use its own fixed sine launch duration $\ell_j>0$. The readout can keep any common sine window. These fixed launch families still resolve the identity separately on each channel. The static occupation incident at energy $E$ from terminal $j$ is
$$
     G_{\ell_j T_j}(z_j(E)),\qquad
     G_\lambda(z)=\int \kappa_1(u)F(z-u/\lambda)\,du .
$$
The readout smoothing preserves the integrated particle and energy differences because its spectrum is centered. Thus for reciprocal transmissions the measured entropy expression is a sum over unordered pairs of integrals of
$$
       T_{ij}(E)\,[z_j(E)-z_i(E)]
                [G_{\ell_i T_i}(z_i(E))-G_{\ell_j T_j}(z_j(E))].
$$
This follows also by summing the outgoing-minus-incoming occupation differences before integrating in energy. Those differences have finite first absolute moment by the step estimate of Section 1.

For fixed positive temperatures and durations, nonnegativity for **all** potential choices and reciprocal filters holds if and only if
$$
                           \ell_j T_j\ \text{is common to all terminals}.
$$
Sufficiency follows from the common strictly decreasing function $G_\lambda$. For necessity, at each $z>0$ the function $G_\lambda(z)$ is strictly decreasing in $\lambda$. Indeed $\kappa_1$ is even and
$$
      \frac{d}{dr}\big[F(z+r)+F(z-r)\big]
                   = g(z-r)-g(z+r)>0\qquad (z,r>0)
$$
by evenness and strict decrease of $g$ on the positive ray. At unequal scaled durations set two nominal logits equal at a positive value and perturb one potential just enough to make their logit difference have the wrong sign for the strictly unequal occupations. A sufficiently narrow single pole between those two ports as above, with reflection elsewhere, makes the entropy strictly negative.

In particular with equal physical durations and $T_H=2,T_C=1$, the static sign reversal in Section 4 occurs for **every** finite duration. At $E=2v$ the two nominal logits coincide at $v>0$ and the smoothed hot occupation is strictly smaller. Move the pole slightly above $2v$ by continuity, then take it sufficiently narrow. The large-duration calculation quantifies one possible displacement.

Choosing $\ell_j$ inversely proportional to $T_j$ restores the static inequality within this family. It does not make the occupations exactly thermal. Nor does this prescription directly solve the moving-temperature problem. Changing the duration at each launch according to the instantaneous temperature need not preserve the resolution of the identity used to prove the Pauli bound.


## 6. General static windows

The criterion has a form independent of the sine profile. Use any real normalized launch windows $w_j$ in $H^1(\mathbb R)$ supported on bounded time intervals and keep the common sine readout. The static inequality for all potentials and reciprocal filters holds exactly when the probability measures with densities
$$
                        T_j |\widehat w_j(T_j u)|^2
$$
are identical. Thus temperature-scaled **spectral shape** is the relevant condition. These measures are even and have finite second moments. Their convolution with $F$ gives the incoming occupations as functions of the nominal logit, as in Section 5.

Indeed, the pole argument forces all such convolutions to be identical. Any unequal values at a common logit can be perturbed to yield a strict sign reversal. Conversely a common convolution is strictly decreasing and suffices. To see that equality of convolutions forces equality of the measures, differentiate and take Fourier transforms. The transform of $g=-F'$ never vanishes. With $\xi$ the angular frequency, the substitution $s=e^z$ gives the beta integral
$$
        \int_{\mathbb R} g(z)e^{i\xi z}\,dz
         = \int_0^\infty\frac{s^{i\xi}}{(1+s)^2}\,ds
         = \Gamma(1+i\xi)\Gamma(1-i\xi)
         = \frac{\pi\xi}{\sinh(\pi\xi)}
$$
with continuous value one at zero. Uniqueness of Fourier transforms of finite measures proves the assertion.

The criterion extends to all static unitary filters, including nonreciprocal ones. Necessity already follows from the reciprocal example. For sufficiency at each energy sort the nominal logits in increasing order. The common smoothed occupations then decrease, so the rearrangement inequality makes their original dot product with the logits minimal over all permutations. The outgoing occupations are a doubly stochastic mixture of these permutations by the finite Birkhoff theorem. Their dot product can only increase, which gives the claimed entropy sign on integration.

The same argument shows that no such window gives an exact unsmoothed Fermi occupation at the nominal temperature. Its scaled spectral probability would have to be a point mass, impossible for a density. In fact even a different positive Fermi temperature is impossible. The transform of the derivative of the smoothed profile has compact support because the transform of $|\widehat w_j|^2$ is the autocorrelation of a compactly supported function. Every translated, rescaled Fermi profile has derivative transform nonzero everywhere by the displayed identity.


## 7. Explicit finite example

Take the two-port of Section 4 with $\ell=v=1$, $E_*=2.001$ and $\epsilon=10^{-9}$. We show directly that $P<0$ and the measured $Q_C/(-P)>1.0008$.

At unit duration,
$$
           \kappa_1(u)=\frac{8\cos^2(\pi u)}
                           {\pi^2(1-4u^2)^2}
$$
with removable singularities. On $[0,3/4]$ the Fourier transform of the centered window is decreasing and positive. Indeed it is an integral against $\cos(2\pi u r)$ over $|r|\le1/2$ with nonnegative even weight and is positive at $3/4$ by direct integration. Hence $\kappa_1\ge \kappa_1(3/4)=64/(25\pi^2)>1/4$ there. Put $B(r)=(F(1+r)+F(1-r))/2$. Direct bounds give $B(1/2)>.2799$ and $B(3/8)<.2753$. For example enclose each exponential by its degree-16 Taylor sum with upper remainder $5(3/2)^{17}/17!$, since the arguments lie in $[0,3/2]$.

By Section 5 the difference $B(|u|)-B(|u|/2)$ is nonnegative and exceeds $.004$ on $1/2\le|u|\le3/4$. Thus
$$
                -d_1(2)>\tfrac12\cdot\tfrac14\cdot.004=.0005,
           \qquad d_1(E_*)<-.000125
$$
since $d_1$ has Lipschitz constant at most $3/8$.

Write $L=t/(\pi\epsilon)$, the normalized Cauchy kernel centered at $E_*$. On $|E-E_*|\le1$ the absolute centered first moment is
$$
       \frac\epsilon\pi \log(1+\epsilon^{-2})<14\cdot10^{-9}.
$$
Outside this interval $L$ has mass at most $2\epsilon/\pi$ and $|E-E_*|L\le\epsilon/\pi$. The difference $d_1$ has absolute value at most one and integral norm at most $1+6\log2<7$ by comparing the two Fermi functions with their own zero-temperature steps before convolution. Consequently
$$
          X=\int L d_1<-.00012,\qquad
          |Y|=\left|\int(E-E_*)L d_1\right|<17\cdot10^{-9}.
$$
The first estimate uses the Lipschitz bound inside and the maximum difference two outside. Thus $P=\pi\epsilon X<0$ and the ratio is $E_*-1+Y/X>1.0008$. These are analytic bounds for the measured model only.

This is an AI-assisted mathematical derivation for independent review.
