# A five-phase Sidon counterexample to the universal diagonal-entropy correction, with an exact rational certificate and exponentially large effective dimension

Two independent cold mathematical, exact certificate and source audits passed on the exact frozen proof. T. N. Ikeda, N. Sakumichi, A. Polkovnikov, M. Ueda, The Second Law of Thermodynamics under Unitary Evolution and External Operations, Annals of Physics 354 (2015) 338–352, DOI10.1016/j.aop.2015.01.003, latest arXiv v2 https://arxiv.org/pdf/1303.5471v2. Section II p2 Assumption1(A) requires nondegenerate spectra before/after operation, (B) all ordered nonzero energy differences distinct. Section IV p3 Assumption2 requires exponentially large effective dimension D_eff=(Σ(ρ^0_nn)^2)^−1 in system size N, local Hilbert dimensions equal d≥2, D=d^N. Section VI p4 Eq9 explicitly conjectures the *time averaged* diagonal-entropy deficit lies in [0,1−γ_E] (Euler constant), tighter than their rigorous inequality Eq4. The published journal HTML section repeats the same conjecture https://www.sciencedirect.com/science/article/pii/S0003491615000068. The source further conjectures scalar moment bound for 0≤ε≤1 implying Eq9 by derivative at zero. Our counterexample refutes both upper bounds under literal Assumptions1 and2. No claim against second law at extensive order, source Theorems1/2, or a physically local Hamiltonian version. Source uses arbitrary time-independent Hamiltonians and arbitrary unitary operation, no finite interaction-range restriction in this conjecture.

Direct source prior checks: title/author and exact Eq9/Euler gap searches found original, same authors' dissertation App.C.3 deriving exponential distribution under extra higher-order resonance Assumption4 (not Assumption1 alone), and related thermalization literature. Dissertation explicitly assumes all k-fold energy sums equal only for permutations for k≥3; our five integer energies satisfy pair gaps but not higher-order condition. Do not claim refuting that stronger hypothesis or the Gaussian limit under independent random phases. Broad current indexed repo bd61e387188fda47e4d56f2d99f252f1899c54ae exact 1303.5471 and authors returned zero, generic diagonal entropy Euler search gave unrelated ellipsoids and other physics. Direct exact ID registry searches and title/conjecture queries as parent; priority provisional. No external publication.

## 1. The theorem and the polynomial

Take a=(0,1,3,7,12), c=(1,1,−1,−1,1), and the real-coefficient polynomial
 P(z)=1+z−z³−z⁷+z¹².
Let q(θ)=|P(e^{iθ})|²/5. Write E_θ for normalized Lebesgue integration over a period. Orthogonality gives E_θ q=1, and 0≤q≤5 by triangle inequality. The ten positive pair differences among a are
 1,3,7,12,2,6,11,4,9,5,
all distinct. Thus the support has exactly the pair nonresonance property needed in the source. We prove with rational arithmetic
  E_θ[q log q] > 262479/610000 > 43/100 > 1−γ_E.          (1)
The first number is about .4302934. Numerical quadrature suggests .43624, but is not used in proof.

## 2. A fully exact positive lower certificate

For any q∈[0,5] put y=1−q/5∈[0,1]. The power series log q=log5−Σ_{k≥1} y^k/k for q>0 yields
 q log q ≥ q log5 − q Σ_{k=1}^{60} y^k/k − 5 y^{61}/61,
because q Σ_{k≥61} y^k/k ≤ q y^{61}/(61(1−y))=5 y^{61}/61. It holds at q=0 by continuity of qlogq (convention 0log0=0). Integrating and using 0≤y≤1,
 E(qlogq)≥log5 −Σ_{k=1}^{60} E(q y^k)/k −(5/61) E(y^{60}).   (2)

Define the integer Laurent polynomial A(z)=P(z)P(z^{-1}) and Y(z)=25−A(z). On the circle q=A/5 and y=Y/25. Hence
 E(qy^k)=[z^0](A Y^k)/(5·25^k),
 E(y^{60})=[z^0]Y^{60}/25^{60}.
The finite coefficient certificate establishes
 Σ_{k=1}^{60} [z^0](A Y^k)/(5 k 25^k) < 11685/10000,
 [z^0]Y^{60}/25^{60} < 1294/10000.                         (3)
For full reproducibility, the independent integer recurrence is in companion file Ikeda-Sakumichi-Polkovnikov-Ueda-DiagonalEntropy-Exact-IntegerSidon-FivePhase-LaurentCertificate-20261228.js (Node BigInt, no floating point comparisons or libraries beyond assert). In prose: set B_{0,0}=1 and other B_{0,j}=0; for k=1,...,60 set B_{k,j}=Σ_{h=−12}^{12}Y_h B_{k−1,j−h}, absent entries zero. Let C_k=Σ_h A_h B_{k,−h}; accumulate C_k/(5 k 25^k) exactly as reduced rational. Compare final rationals to the two thresholds (3) by integer cross multiplication. The checker replays this using finite maps; verified PASS. In particular this is a finite, auditable exact certificate, not interval floating arithmetic or a numerical integration.

For log5>16094/10000, use the first twenty positive terms of the convergent series 2Σ_{j≥0}(2/3)^{2j+1}/(2j+1), whose rational sum exceeds that lower bound. To show γ_E>.57 without relying on a decimal constant, standard integral comparison gives γ_E>H_100−log101. H_100>5187/1000 by exact rational sum, and log101<4616/1000 since the first 31 nonnegative terms Σ_{j=0}^{30}(4.616)^j/j! already exceed101. These rational tests are also in the checker. Combining (2) and (3) yields strictly
 E(qlogq)>16094/10000−11685/10000−5·1294/(61·10000)
         =262479/610000 >43/100.
Since γ_E>5.187−4.616=.571>.57, we obtain (1).

## 3. Exact source model and thermodynamic-size extension

We give finite-dimensional examples at every N≥8 with local dimension d=2, and effective dimension exponentially large as source Assumption2 specifies. Set L=2^{floor(N/2)}, B=2^{ceil(N/2)}, D=L B=2^N. Identify the Hilbert space with (C²)^{⊗N} and an orthonormal basis |b,j⟩ with b=1,...,B and j=0,...,L−1. The active column labels in each block are j∈a. Choose all α_b,β_b positive and jointly rationally independent, together with all extra positive energies η_{b,j} for j∉a. Existence is elementary (e.g. distinct square roots of distinct primes: sign-flip automorphisms of the multiquadratic number field prove rational independence). Define the diagonal Hamiltonian H by
 E_{b,j}=α_b+β_b j,   j∈a,
 E_{b,j}=η_{b,j},     j∉a.
Use H′=H, cyclic external operation. Set ℏ=1, or scale time.

Check Assumption1 carefully. Each energy is represented by a distinct coefficient vector in a rationally independent list. Within an active block the α coefficient cancels in differences and the ten positive, ten negative β multiples are distinct. For active states from distinct blocks, coefficients +α_b and −α_{b′} determine the ordered blocks; the β coefficients then recover each j. Differences between such pairs, within-block differences, and differences involving unused energies cannot coincide: extra η appears only for its own energy, and identifies which endpoint and sign. If a difference involves two unused energies they both identify the ordered pair; if one, the remaining energy vector uniquely identifies the other endpoint. Therefore every nonzero ordered difference is unique; eigenvalues themselves distinct. Same H′, so both spectra satisfy all Assumption1 requirements.

Take the initial pure state
 |ψ⟩ = (5B)^−1/2 Σ_b Σ_{i=0}^4 c_i |b,a_i⟩.
It is normalized, with eigenbasis populations 1/(5B) on the 5B active states, zero else. Thus D_eff=5B, which grows exponentially with N, initial diagonal entropy log(5B) extensive. The external unitary V is direct sum of B standard L×L Fourier transforms, U_{j,k}=L^−1/2 exp(2πi jk/L). It is unitary by finite root-of-unity orthogonality, and each initially active energy state makes L transitions, which grow exponentially in N; no assertion of all-to-all across blocks or local realizability.

After waiting time τ then applying V, amplitude in output state |b,j⟩ is
 (5BL)^−1/2 e^{−i α_b τ} Σ_i c_i exp[i a_i(2πj/L−β_b τ)].
Therefore output diagonal population p_{b,j}(τ)=q(2πj/L−β_b τ)/(BL)=q(2πj/L−β_b τ)/D. This formula uses the actual energy eigenbasis before and after operation, as H′=H. Its time mean is μ_{b,j}=1/D, since β_b≠0, and the diagonal ensemble of the initial state transformed by V has precisely those μ; thus S′_DE=log D. At every τ the probabilities sum to one by unitarity (also Fourier orthogonality). Using p log p, the exact long-time averaged entropy deficit is
 S′_DE − overline{S′(τ)} = (1/D) Σ_{b,j} overline{q(2πj/L−β_b τ) log q(2πj/L−β_b τ)}
 = E_θ[q log q].
Each summand has the same full-period average individually, regardless of any interblock temporal dependence. Hence by (1) Eq9 is false at every N≥8 under literal Assumptions1 and2. In particular no thermodynamic-limit escape: gap stays bounded strictly above proposed constant. This still respects the original proved upper bound Eq4 and extensive second law, since the gap is O(1). The same example works as a finite counterexample even without Assumption2, choosing one Fourier block of size≥13. Upper bound and claimed universal equality are thus both false under the literal assumptions.

## 4. Scalar fractional-moment conjecture and precise boundaries

Since q≤5, the derivative of E q^{1+ε} at ε=0 is E qlog q by dominated differentiation. Γ(2+ε) similarly has derivative 1−γ_E. Both values at0 equal1. By (1), for all sufficiently small positive ε the scalar conjecture E q^{1+ε}≤Γ(2+ε) fails, equivalently overline{p_{b,j}^{1+ε}}≤Γ(2+ε) μ_{b,j}^{1+ε} fails for each output. The source's proved second moment does remain correct: for these five equal-amplitude Sidon terms E q²=2−1/5=9/5. Pair nonresonance alone does not force Gaussian higher moments. The higher-order nonresonant independent-phase case, and Gaussian approximation under diffuse effective amplitude within each output, are different assumptions; no counterexample to those is claimed. The construction is an abstract finite-dimensional unitary dynamics family, not a thermal experiment or a failure of extensive thermodynamic entropy. Two independent cold source and certificate reviews passed; independent root Node replay passed the exact BigInt certificate. No external review asserted.
