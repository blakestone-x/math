# A264947: the explicit weighted four-variable rational function

This concerns a separate obstacle in [Kauers–Koutschan, §3.4, p. 15](https://cs.uwaterloo.ca/journals/JIS/VOL26/Koutschan/kout4.pdf#page=15): the authors could not compute the rational expression before taking the diagonal. The prior [batch 1110](https://github.com/blakestone-x/math/blob/6ccbc63d7b938dfd19a1d37d4d7430e226eb2be2/A264947/determinant-recurrence-1110/theorem.md) gives a period proof of an unexpanded balanced recurrence and two practical term engines. Below is the explicit compact rational input, not a smaller recurrence for the balanced sequence.

Let e_i be the elementary symmetric polynomials in the four color weights x_i. Set a=-e_2, b=2e_3, c=-3e_4. Let R_n enumerate one proper row by weight. Compute R_0 through R_35 from
`(1-e_2 s^2-2e_3 s^3-3e_4 s^4) Σ R_n s^n = 1+e_1 s+e_2 s^2+e_3 s^3+e_4 s^4`.
The weighted four-row generating function is W(t)=Σ R_n^4 t^n.

## Formula using five factors of degrees 4, 12, 6, 12, 1

For any tuple of elementary symmetric functions, compute power sums by ordinary Newton identities. Compute p_k to k=48 from elementary tuple (0,a,b,c), and q_k to k=12 from (b,ac,0,c^3). For the five factors, use these power sums of their respective root-products:

| Degree | Power sum P_k |
|---:|---|
| 4 | p_(4k) |
| 12 | p_(3k) p_k - p_(4k) |
| 6 | (p_(2k)^2 - p_(4k))/2 |
| 12 | p_k q_k - 4 c^k |
| 1 | c^k |

For each row, d is its degree. Start f_0=1 and compute `f_j=-(Σ_(k=1)^j f_(j-k) P_k)/j` for 1≤j≤d. Multiply the five polynomials Σ f_j t^j to give D(t)=Σ D_j t^j. Then
`W(t)=N(t)/D(t),  N(t)=Σ_(j=0)^35 t^j Σ_(i=0)^j D_i R_(j-i)^4`.
This consists only of bounded arithmetic in e_1,e_2,e_3,e_4, with no unknown terms, unspecified choices, or transfer determinants. Set x_4=1 to obtain the literal generating function in x,y,z,t in §3.4. For n≥1, the corresponding coefficient of x^n y^n z^n t^n divided by 24 is A264947(n). Equivalently use CT of R_n^4/e_4^n with four weights.

## Proof and optimal weighted denominator

Write l_i for the four roots of z^4+a z^2 - b z + c. The one-row generating function denominator is ∏(1-l_i s). The numerator and denominator both have degree four; the polynomial part is -1/3 and the partial-fraction amplitudes A_i therefore sum to 4/3. Thus R_n=Σ A_i l_i^n for n≥1, while R_0=1. W(t) equals -175/81 plus a sum of 35 proper simple fractions, one for each exponent tuple r_i≥0 with Σ r_i=4. Its pole product for such a tuple is ∏ l_i^r_i and its fraction numerator is multinomial(4;r) ∏ A_i^r_i. Group by partitions 4,31,22,211,1111 to get the table. In the fourth row the products are c l_i/l_j for i≠j; the four numbers c/l_j have elementary tuple (b,ac,0,c^3) since e_1(l)=0. This also proves the identities as polynomials, so specializations with c=0 are covered. The polynomial term shows N_35=(-175/81)D_35=(175/81)c^35. The Q-valued formulas in fact give integer coefficients before specializing, since the factors are symmetric polynomials in the roots.

The degree 35 of D cannot be reduced over the generic field of the weighted model. To see distinctness, specialize the l's to (1,2,5,-8). The 5-adic valuation of each nonzero product gives the exponent of 5. Its sign gives the parity of the exponent of -8, and its 2-adic valuation is r_2+3 r_4. Two different same-parity r_4 would change the latter by at least 6, while r_2 can change by at most 4. The remaining exponent follows from the total 4. Each generic A_i is nonzero: the numerator of its spectral residue is affine in e_1 with nonzero coefficient for nonzero l_i, and e_1 can vary independently from the e's that determine l. Hence all 35 simple poles actually occur generically. Homogeneous scaling of the colors preserves distinctness and nonvanishing, so the statement also applies generically with x_4=1. This is minimality of a rational denominator **before extracting the diagonal**, not minimality of the scalar recurrence for A264947.

## Checks

Run `node verify.cjs` for the [standalone exact check](verify.cjs): 315 exact factor comparisons with literal 35-root enumeration, 2,400 one-row recurrence checks against the direct last-symbol transition, 1,625 exact weighted numerator-tail checks at 25 signed integer color specializations, and 25 checks of N_35. All passed. Run `python3 audit.py` for the independent, standard-library rational residue reconstruction at two fully split spectra. It separately checks all 35 poles, the top coefficient and 51 coefficients per spectrum. The general identities do not rely on either test.

## Review use

Useful alongside (not instead of) the three-row order-nine result and the four-row determinantal recurrence. This permits review or a new creative-telescoping attempt without computing any 256×256 determinants; it does not promise that creative telescoping from this input is now cheap. Setting one color weight to 1 leaves the three catalytic variables x, y, z and the width variable t. Targeted source check found no published formula for this weighted rational function, but not an exhaustive priority search. Credit Hardin, Kauers–Koutschan, and the classical Smirnov-word formula; avoid claiming the generic weighting trick is novel.
