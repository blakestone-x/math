# Local return to equilibrium with fixed transmission

**19 December 2026 · Proposed computer-assisted result under an explicit dynamical law**

The [fixed-design proof](fixed.md) constructs an equilibrium by iteration. Convergence of that iteration does not by itself imply stability in time. Here the unmodified particle and energy currents give a separate dissipation estimate. Every spectrum and thermal conductance choice in the paper has a locally exponentially attracting equilibrium under the storage model below. This includes the stated finite rational example.

## A sign check on the physical Jacobian

Use exactly the coordinates, energy units, uncertainty ranges and box of the paper. For each probe $y_i=(-a_i,-b_i)$, let its inventory consist of particle number and energy relative to $E=2v$, the shift used by the outgoing currents $F_i$. All norms here are Euclidean in these coordinates. The four by four Jacobian of the raw outgoing probe currents satisfies

$$
 \frac{F'(y)+F'(y)^\top}{2}\succ \lambda I,\qquad \lambda=4/25
$$

throughout the closed box. This statement does not use the inverse Jacobian approximation in the contraction argument.

To check it, apply the derivative enclosures in [fixed_heat.py](fixed_heat.py) to the four unit rows selecting the raw currents, with no identity subtraction. Write the resulting entry bounds as $L_{ij},U_{ij}$. For each sign vector $s\in\{-1,1\}^4$, set $W_{ij}=L_{ij}$ if $s_i=s_j$ and $W_{ij}=U_{ij}$ otherwise. For any vector $z$ with those signs, including zero components,

$$
 z^\top F'(y)z\ \ge\ z^\top Wz .
$$

Simultaneous sign reversal leaves $W$ fixed. The [rational checker](stability.py) verifies positive definiteness of $(W+W^\top)/2-\lambda I$ by four positive elimination pivots in each of eight cases. The enclosure assumes that the spectra and conductances are fixed while the states vary. A response of the spectrum to voltage or temperature would add terms to the derivative.

## Storage and time evolution

Assume each reservoir stays in local Fermi equilibrium with an inventory vector $n(y)=\nabla\Phi(y)$, in total four components. Let $\Phi$ be smooth on a neighborhood of the box with $m I\preceq \nabla^2\Phi\preceq M I$ there on the box, $0<m\le M$. Assume instantaneous quasi-static currents with no delay or memory, so that

$$
 \frac{d}{dt}\nabla\Phi(y)=-F(y).
$$

For instance, for any fixed nonnegative compactly supported density of states $\nu_i$ giving positive weight at more than one distinct energy, take the sum over probes of

$$
 \int\log(1+\exp(y_{i,1}+x y_{i,2}))\,d\nu_i(x).
$$

The gradient yields particle number and shifted energy. The Hessian of each block is a positive definite weighted Gram matrix of $(1,x)$ with weight $f_i(1-f_i)$. Continuity on the compact box gives $m,M$. They depend on the probe sizes and internal spectra, which the scattering data alone do not determine.

Let $y_*$ be the certified root, $e=y-y_*$ and use the convex divergence with the evolving point as the **second** argument,

$$
 B(y)=\Phi(y_*)-\Phi(y)-\nabla\Phi(y)\cdot(y_*-y).
$$

On the box, $m\|e\|^2/2\le B\le M\|e\|^2/2$. The segment between $y_*$ and $y$ stays in the box. Integrating the symmetric Jacobian bound on that segment gives

$$
 \dot B=e^\top\nabla^2\Phi(y)\dot y
 =-e^\top(F(y)-F(y_*))\le-\lambda\|e\|^2\le -2\lambda B/M.
$$

The fixed point lies within 0.96 of every coordinate radius about the box center. Thus its distance from the boundary exceeds $r=0.04\min_i h_i=0.0000732$. Starting with $\|e(0)\|<r\sqrt{m/M}$ ensures $B(0)<mr^2/2$. A first exit is impossible, and smoothness with compact containment gives existence for all future time. In particular

$$
 \|e(t)\|\le\sqrt{M/m}\,e^{-\lambda t/M}\|e(0)\|.
$$

The small sufficient radius is conservative. This gives no global basin or guaranteed startup from the lead temperatures.

## A test with a persistent current error

If the inventory equation has an additional continuous forcing $b(t)$ with $\|b(t)\|\le b_0$, the same calculation and Young's inequality give

$$
 \dot B\le-\lambda B/M+b_0^2/(2\lambda).
$$

For the same initial condition and $b_0<\lambda r\sqrt{m/M}$ the trajectory remains inside, with $\limsup\|e(t)\|\le b_0\sqrt{M/m}/\lambda$. This covers an additive disturbance to the inventory dynamics. The original power and heat bounds concern exact equilibrium. They do not automatically extend to this driven state.

To falsify the model, first estimate the storage matrix and the dependence of each scattering probability on probe state. A delayed response, an extra slow variable, or sustained growth of the stated divergence after a sufficiently small unforced perturbation calls the dynamical assumptions into question. No laboratory relaxation time or independent physical validation is available.

Run both the base proof and the additional check with Python 3.11 or later, assertions enabled.

~~~sh
python3 fixed_heat.py
python3 stability.py
~~~
