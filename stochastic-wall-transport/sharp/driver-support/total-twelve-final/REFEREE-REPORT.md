# Fresh referee reconstruction: final rank-six role

**Date:** 13 December 2026 (Central)  
**Scope:** `README.md`, reconstructed without
assuming its conclusion.  
**Verdict: PASS**, subject to the explicitly stated hypotheses: exact nonzero
line energies, five pointwise orthonormal real eigenfields, and total real
coefficient rank at most six. No counterexample was found. This is internal
review, not external or proof-assistant verification.

## 1. Exact statement and independent finite replay

The role consists of

\[
\begin{array}{c|c|l}
 &\text{shell}&\text{antipodal representatives}\\ \hline
P&32&(0,4,4)\\
Q&2466&(0,21,45)\\
D&33&(1,-4,-4),(1,4,4)\\
A&441&(11,-16,8),(11,-8,16),(11,8,-16),(11,16,-8)\\
B&2467&(1,-45,-21),(1,-21,-45),(1,21,45),(1,45,21).
\end{array}
\]

I transcribed these supports independently in
`check_referee.py`. The script imports no project module. It
checks every squared norm, sign-distinctness, complete oriented differences,
cross-sum uniqueness, two-pair internal frequencies, all scalar factor modes
permitted by the exact supports, and all 192 integer frequencies on shell 409
against shell 1 in the final sum-of-squares argument.

## 2. Coefficient-space decomposition

For signed supports `S,T`, equality of two cross sums is equivalent to

\[
 r+s=r'+s'\quad\Longleftrightarrow\quad r-r'=s'-s.
\]

Thus disjoint complete nonzero difference sets make every cross sum unique.
The Fourier coefficient of `F_S dot F_T=0` at that sum contains one complex
bilinear pairing, so it vanishes. Including both signs kills both conjugacy
types and hence every real sine/cosine coefficient pairing.

The independent replay obtains

\[
 Q\perp D,\qquad Q\perp A,\qquad P\perp B,
 \qquad P\perp Q.
\]

The last relation is implicit but essential in the proposed proof; I checked
it explicitly. The corresponding unique signed cross-sum counts are 8, 16,
16, and 4.

A normalized single-pair field has a two-dimensional coefficient plane:
the coefficient at twice its frequency gives equal nonzero sine/cosine norms
and zero mutual product. For `D`, the modes `2p`, `2q`, `p+q`, and `p-q` and
their negatives are all distinct. The first two give two nondegenerate real
planes and the latter two make the planes mutually orthogonal. Hence

\[
 \dim P=\dim Q=2,\qquad \dim D=4.
\]

If total coefficient rank is at most six, `Q perpendicular D` forces equality:

\[
 V=Q\oplus D,\qquad D=Q^\perp,\qquad \dim V=6.
\]

Since `P perpendicular Q`, `P` lies in `D`. Defining
`R=(P plus Q)^perp` gives `dim R=2` and

\[
 D=P\oplus R.
\]

Likewise `Q perpendicular A` places all coefficients and values of `A` in
`D=P plus R`, while `P perpendicular B` places `B` in
`P^perp=Q plus R`. Every inference is dimensionally sound.

## 3. Single-plane factorization and shell shift

Let `H` be a normalized single-pair field with frequency `p` and coefficient
plane `E`. In an oriented orthonormal basis of `E`, its complex coordinate is
a unit monomial `c exp(i p dot x)`. If a trigonometric field `G` is pointwise
orthogonal to `H`, then its `E`-projection is uniquely

\[
 \operatorname{proj}_E G=\alpha JH,
\]

where `alpha=(G dot JH)` is real and trigonometric.

Suppose `G` is a shell-`s` eigenfield and `H` is on shell `t<s`. A nonzero
Fourier mode `u` of the real scalar `alpha` occurs together with `-u`.
Multiplication by the monomial for `H` puts nonzero projected modes at both
`p+u` and `p-u`. Both must lie on shell `s`; therefore

\[
 |p+u|^2=|p-u|^2=s.
\]

Subtracting and adding yield

\[
 p\cdot u=0,\qquad |u|^2=s-t.
\]

There is no cancellation loophole: multiplication by a monomial translates
Fourier support injectively. This proves the shell-shift lemma, including when
`alpha` has several modes. The scalar can of course be identically zero.

### Exact-support counterexample search

Rather than relying only on the general argument, the checker intersects the
translated target support with its reflection, which is exactly the set of
real factor modes `u` for which both `p+u` and `p-u` occur. It finds

\[
\begin{array}{c|c|c}
\text{scalar}&\text{admissible modes}&|u|^2\\ \hline
d&\pm(1,0,0)&1\\
a&\pm(11,12,-12),\ \pm(11,-12,12)&409\\
b&\pm(1,0,0)&1.
\end{array}
\]

Here each `plus/minus` means the mode and its negative; the displayed four
`a` modes agree with the script's signed listing. No off-shell factor mode
survives. Consequently

\[
 -\Delta d=d,qquad -\Delta a=409a

\]

whenever the corresponding scalar is nonzero, with the zero case included
trivially.

## 4. Why the residual `t` cannot vanish

With the fixed orthogonal splitting `V=P plus Q plus R`, the decompositions

\[
 F_D=dJ_PH_P+r,quad F_A=aJ_PH_P+s,quad
 F_B=bJ_QH_Q+t
\]

are valid with `r,s,t` taking values in `R`.

If `t=0`, the unit field `F_B` would take all values in the fixed plane `Q`.
Identifying `Q` with the complex numbers produces a Laurent polynomial `f`
with `f f^*=1`. Units of the Laurent ring are monomials, so a positive-shell
constant-norm planar field has exactly one antipodal pair. This contradicts
the exact four-pair support of `B`. The nonzero-energy hypothesis on every
advertised line is essential here.

## 5. Determinant and pointwise identity

Pointwise orthogonality of `B` to `D` and `A`, together with the fixed
splitting, gives

\[
 t\cdot r=t\cdot s=0.
\]

Writing these `R`-valued trigonometric polynomials in a fixed orthonormal
basis,

\[
 t_1\det(r,s)=(t\cdot r)s_2-r_2(t\cdot s)=0,
\]

and analogously `t_2 det(r,s)=0`. Since `t` is not the zero polynomial, one
component is nonzero. The finite Laurent-polynomial ring over the reals is an
integral domain, so `det(r,s)=0`. This uses no division by `t` and is valid at
its zero set.

Since `F_D,F_A` are unit and pointwise orthogonal,

\[
 |r|^2=1-d^2,\quad |s|^2=1-a^2,\quad r\cdot s=-da.
\]

Lagrange's identity in the two-dimensional real space `R` now gives

\[
 0=\det(r,s)^2=(1-d^2)(1-a^2)-d^2a^2
  =1-d^2-a^2.
\]

Thus `d^2+a^2=1` pointwise. All signs and cross terms check.

## 6. Distinct-shell sum-of-squares lemma

This was the most plausible place for a counterexample, because different
Fourier pairs can cancel at an ordinary frequency. They cannot cancel the
doubled frequency of the largest shell.

Let `g` be a nonzero scalar polynomial on the largest positive shell `S`, and
choose a signed frequency `q` with coefficient `c_q != 0`. In the Fourier
coefficient of `g^2` at `2q`, any decomposition `r+s=2q` with
`|r|^2=|s|^2=S` has equality in the triangle inequality. Strict convexity of
the Euclidean sphere forces `r=s=q`. Hence that coefficient is `c_q^2`, which
is nonzero. A square from a strictly lower shell cannot reach `2q`, because
its sum frequency has length at most `2 sqrt(S_low) < 2 sqrt(S)`.

Therefore a sum of squares from pairwise distinct positive shells cannot be
constant unless the highest-shell polynomial vanishes. Descending through
the shells makes every polynomial vanish.

### Exhaustive check for the actual shells

There are 6 integer frequencies on shell 1 and 192 on shell 409. For each of
the 192 top frequencies `q`, the checker exhausts all ordered decompositions:

- `q+q` is the sole shell-409 decomposition of `2q`;
- no two shell-1 frequencies sum to `2q`.

Thus no special lattice coincidence defeats the general argument. Applied to
`d^2+a^2=1`, the lemma first forces `a=0`, then would require the positive-
shell scalar `d` to have constant square one, which is impossible. This is the
desired contradiction.

## 7. Counterexample ledger

| Attempted loophole | Outcome |
|---|---|
| Cross-frequency cancellations invalidate fixed coefficient orthogonality | Excluded by complete oriented differences and unique cross sums |
| `P` is not contained in `D` | Excluded by the explicitly checked `P perpendicular Q` relation and `D=Q^perp` |
| A scalar factor contains an off-shell mode canceled after multiplication by `H` | Impossible because multiplication by the single monomial translates support injectively; exhaustive support intersection agrees |
| `t` vanishes while `B` retains four pairs | Contradicts the Laurent-unit classification and exact positive line energies |
| Determinant argument divides at zeros of `t` | It does not divide; it uses the integral-domain identities `t_i det=0` |
| Shell-1 square cancels a doubled shell-409 coefficient | Length obstruction, independently exhausted over all 192 top modes |
| Complex coefficient `c_q^2` might vanish | Impossible over `C` unless `c_q=0` |

No counterexample survives.

## 8. Verdict and scope

**PASS.** The proof in `FORMAL-PROOF.md` correctly eliminates the displayed
final total-support-12 role in coefficient rank at most six. Two expository
repairs would improve it:

1. state `P perpendicular Q` explicitly before concluding `D=P plus R`;
2. in the shell-shift lemma, say “supported on the Laplace shell `s-t`” rather
   than “the single shell,” which could be misread as a single antipodal pair.

Neither is a mathematical gap. The proof does not eliminate support patterns
with more than twelve antipodal pairs and does not by itself prove a global
seven-driver lower bound.

## 9. Reproduction

```bash
python3 -B run14/private/rank-referee/check_final_role_independent.py
```

Expected terminator: `PASS finite premises for final-role proof`.
