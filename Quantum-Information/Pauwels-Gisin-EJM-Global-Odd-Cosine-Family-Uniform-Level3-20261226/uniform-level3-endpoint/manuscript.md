# EJM global cosine families with Clifford-level-three endpoint for every n≥5

Independently internally audited addendum to the global odd-order family. Exact underlying full proof: *Global odd-qubit elegant joint measurement tuning by parity-code and finite nonlinear phase supports*. This short addendum improves the five-qubit witness and notes the same parity-code construction works in the even cases too. It does not constitute another named open-problem resolution.

## 1. Five-qubit multiplexer support

Use the phase normalization, EJM polynomial f_EJM=|z|−1+1_{z=0}, and sufficient Boolean support criterion proved in the main manuscript. The criterion for the cosine deformation f_τ=f_EJM+τ1_A is: for each pulled-back Pauli i^k X^aZ^b with c=a⊕b, s=1_A and s(0)=0, require odd k+|a| rows to have s(a)=1 and Σ_{z∈A}χ_c(z)=−1; even rows require s(a)=0 and Σ_z χ_c(z)1{s(z⊕a)≠s(z)}=−2. All signed Bloch coordinates then scale by cos(π τ/2).

For n=5 choose instead the Boolean switch

    h(z)=1−z_2+z_2 z_4−z_3 z_4
        = (1−z_4)(1−z_2)+z_4(1−z_3),
    s(z)=h(z)−Π_{j=1}^5(1−z_j).

Since h selects 1−z_2 if z_4=0, and 1−z_3 if z_4=1, it is Boolean and h(0)=1. Thus s is Boolean excluding the origin. In the same bit convention as the main manuscript its support is

    A={1,4,5,8,9,10,11,16,17,20,21,24,25,26,27}.

This is a distinct valid support from the earlier eleven-string witness, with a simpler polynomial description and lower endpoint phase-gate level. The full exact criterion table is below, where the final column is the relevant character sum (odd) or signed crossing sum (even).

    P    a    c  type  s(a)  sum
    X1   1    1    O      1    −1
    Z1  16   31    O      1    −1
    Y1  17   30    O      1    −1
    X2   3    3    E      0    −2
    Z2  16   30    O      1    −1
    Y2  19   29    E      0    −2
    X3   6    6    E      0    −2
    Z3  16   28    O      1    −1
    Y3  22   26    E      0    −2
    X4  12   12    E      0    −2
    Z4  16   24    O      1    −1
    Y4  28   20    E      0    −2
    X5   8   24    O      1    −1
    Z5  16   16    O      1    −1
    Y5  24    8    O      1    −1

This table is checked by exactly the Python checker in the main manuscript replacing only A by the fifteen strings shown here; exact integer JavaScript evaluation gave all fifteen equalities independently during this derivation. Hence the five-qubit global cosine tuning family is still explicit and all properties proved in the main paper hold.

At the endpoint τ=1 the all-zero indicators cancel:

    g=f_EJM+s=|z|−1+h
      =z_1+z_3+z_4+z_5+z_2z_4−z_3z_4  mod4.

The only quadratic coefficients are odd, and there are no higher terms. Cui–Gottesman–Krishna's diagonal Clifford hierarchy criterion (Phys. Rev. A 95, 012329 (2017), source Eq. (4)) therefore gives phase gate exactly at level three. This improves the level-four endpoint of the earlier support, and makes the endpoint level uniform for the entire odd n≥5 portfolio.

## 2. Parity code for all n≥6, including even cases

For arbitrary integer n≥6, define E={even indices in [2,n−2]} and O={odd indices in [2,n−2]}. Both sets are nonempty, disjoint, with union of size n−3≥3; previously we used the odd-specific notation where they have equal size. Let L be the common kernel of the two corresponding binary parity checks and use A=L\{0}. The proof in the main manuscript §4 applies unchanged except for the following explicit size observation. For an interior X row, c=e_{j−1}⊕e_j is a two-element adjacent-pair support. It cannot be E or O: a parity class of size one has the wrong size; one of size two has nonadjacent elements; larger classes have the wrong size. It cannot be E∪O because its size is n−3≥3. This proves c∉L^⊥ without the earlier assumption that both classes have size at least two. All other parts of the character criterion rely only on the parity classes being nonempty, labels alternating and the three boundary qubits being free, which remain true. Therefore the same global exact signed cosine law, orthonormal orbit basis and one-uniform endpoint hold for every n≥6. Exact support-criterion integer tests independently passed for each 6≤n≤12 during the extension. The all-n proof is the parity argument, not those finite tests.

The endpoint phase function is again g=|z|−1+1_L. Its mod-four polynomial has degree ≤3 with even cubic coefficients and at least one odd cross quadratic between E and O, so the gate has level exactly three as proved before. Thus every n≥5 (all odd and even) admits a global EJM cosine-shrinking family to a one-uniform endpoint of phase-gate level three.

The source's even-family result is still prior and already solves the even existence problem; for even n≥8 this distinct parity-code endpoint lowers the phase-gate level from the source endpoint max(2,n/2) to three. We do not assert that level three is optimal among all possible families, or any exact physical resource comparison. Nor do we assert a new independent named resolution. The new main result is the missing odd family; this addendum supplies a uniform low-level endpoint and particularly simple n=5 formula. Priority provisional, no external review or experiment.
