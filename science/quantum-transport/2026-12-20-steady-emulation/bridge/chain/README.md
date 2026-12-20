# Four coupled sites per channel

## A smooth reciprocal filter with explicit hoppings

At $V=3.3$ use two probes, each having one full swap with its lead and six identical internal channels. Set $c=6.8854$, $w=0.14975$, $x=(E-c)/w$. The target transmission on each internal channel is

$$
 \tau=\frac1{1+(x^4-x^2+0.1)^2}.
$$

Here is an ideal wide-band realization. Use four sites in a row at onsite energy $c$ with real nearest-neighbor hoppings $w(a,b,a)$ and retarded endpoint self-energies $-iw\gamma$. Define

$$
 q=\sqrt{(0.1+\sqrt{1.01})/2},\quad a=\sqrt q,\quad
 p=1/(2q),\quad d=2q-1,\quad
 \gamma=\sqrt{(d+\sqrt{d^2+4p^2})/2},\quad b=p/\gamma .
$$

For a direct scattering check, let $K$ be the four-site hopping matrix divided by $w$ and $W=\sqrt\gamma[e_1,e_4]$ the endpoint coupling matrix. The symmetric scattering matrix $I-2iW^T(xI-K+iWW^T)^{-1}W$ has denominator

$$
 D=[x(x+i\gamma)-a^2]^2-b^2(x+i\gamma)^2.
$$

Expanding the endpoint cofactors gives transmission numerator $-2i\gamma a^2 b=-i$ and reflection numerator

$$
 B=(x^2-a^2)^2+\gamma^2x^2-b^2(x^2+\gamma^2)=x^4-x^2+0.1.
$$

Indeed $|D|^2=B^2+1$ on the real axis. All poles lie strictly below that axis since an eigenvector of $K-iWW^T$ with zero loss would vanish at both ends, hence everywhere by the chain recurrence. This is an explicit passive, lossless, reciprocal **model** with 24 internal resonant sites across the six channels. It assumes flat contacts and ignores propagation delay in probe dynamics. The site count does not include the probes or their lead contacts.

## Numerical tolerance and design comparison

Run `python3 -B check.py` with NumPy and SciPy. See [example output](results.txt). Compute the internal current and energy integral self-consistently, using the full lead swaps to infer temperatures and potentials at each trial power and heat. The quadrature uses 128 Gauss nodes on each of four pieces covering the real line, and an independent adaptive check at the nominal state. The nominal result is $P=0.02017520$, $Q=0.04246158$, efficiency $0.47514017$. In this normalization Carnot efficiency equals $0.5$.

The program changes four site energies by independent signs times the quoted absolute shift, and three hopping magnitudes and two endpoint widths by independent signs times the quoted relative change. The same perturbed chain is repeated six times. Each of the 512 corners is solved afresh at fixed voltage. A pass means power at least $0.02$ and efficiency at least $0.475$.

| Site shift | Coupling change | Passing corners |
|---|---|---|
| ±0.0005 | ±0.25% | 512 of 512 |
| ±0.001 | ±0.5% | 512 of 512 |
| ±0.002 | ±1% | 461 of 512 |

These samples cannot certify the interior, stability under mistuning, independent errors across the six channels, contact imperfections or experimental yield. Only about $1.25\times10^{-5}$ of extra heat input at unchanged power would consume the nominal efficiency margin. Parasitic heat paths deserve a separate measurement.

A local numerical search over center and width of $1/(1+x^{2n})$ at efficiency $0.475$ first passed at $n=5$ among the tested orders. The fourth-order candidate reached $0.019842$. Shaping its numerator of reflection with the two extra polynomial terms produced the four-site candidate above. The local search gives no proof that lower orders fail. Floating-point output can vary by version.
