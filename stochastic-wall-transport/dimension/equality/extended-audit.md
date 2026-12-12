# Fresh audit of the extended equality interval

**Files checked**

- \`extended_interval.py\`, SHA-256
  \`2bc56e8187fc420d19d3c562fe3303d4d77b4e2e53a4ba59f0e6fbfa8f47784f\`
- \`extended-interval.md\`, SHA-256
  \`d21e8474931853d9aa57cd3e6d0071938779dcc6c5daf170954215760ab6bd0c\`
- current \`stochastic-wall-transport/dimension/equality/reunion.py\`,
  Git blob \`26b762a7b940540d63d62596228006d178ba604c\`

The two local copies of \`reunion.py\` are byte-identical to the current file
on \`main\`.

## Verdict

The certified interval

\[
 |b-72|\le \frac1{160},\qquad b=B^2/2,
\]

is valid conditional on the published quadratic-form certificate in
\`reunion.py\` and the two analytic stability inequalities in \`Return.tex\`.
I independently reconstructed the transfer inequality and reran both exact
programs. All directed comparisons have the correct sign.

An earlier draft required one statement correction. The second step function proves

\[
 D_{72}(h)\le U:=\frac{J+72}{I^2},
\]

and the reviewed note now uses this inequality rather than equality. Equality would require one separately
proves \(M_{25}(g)=1\). The certificate proves only \(M_{25}(g)\le1\).
The checker and interval proof use the safe upper bound \(U\), so this
wording error does not affect the conclusion.

## Independent extraction of the exact data

Running the current \`reunion.py\` on \`1200.json\` reproduced the second
certificate:

\[
\begin{aligned}
 I&=\frac{388923826872660301862651943}
 {32000000000000000000000000},\\
 J&=\frac{27952852037939551517196693296569358314419}
 {160000000000000000000000000000000000000},\\
 L&=\frac{1670126548991}{10^{12}}.
\end{aligned}
\]

The amplitude integer is \(20298500357826\). The direct call to \`dual\`
regenerated exactly the \(I,J\) fractions copied into
\`extended_interval.py\`. The full certificate again proved the radius-25
form, the omitted-radius forms through cutoff 412, and the mass-term tail
above 412. The compressed-potential argument gives \(M_t(g)\le0.9996\) for
every positive integer \(t\ne25\).

## Reconstruction of the transfer

Let \(h_0=g/I\), so \(\int h_0=1\). Let \(h_{72}\) and \(h_c\) be the
restricted dual optimizers at parameters 72 and \(c\). Put

\[
 U=\frac{J+72}{I^2},\quad
 \epsilon=\frac{279}{20\,000\,000},\quad
 \omega=\frac{171}{400},\quad
 \Delta=\frac1{160}.
\]

The exact first comparison in the script is

\[
 0<U-L<\epsilon^2.
\]

The quadratic stability identity at parameter 72 therefore gives

\[
 \|h_{72}-h_0\|_2<\epsilon.
\]

Since \(\int h_0=1\),

\[
 \|h_0-1\|_2^2=J/I^2-1.
\]

The second exact comparison is

\[
 0<J/I^2-1<(\omega-\epsilon)^2.
\]

It follows that \(\|h_{72}-1\|_2<\omega\). The parameter stability
inequality from \`Return.tex\` now gives, whenever \(|c-72|\le\Delta\),

\[
 \|h_c-h_0\|_2
 <r:=\epsilon+\omega\Delta/72
 =\frac{16339}{320000000}.
\]

No differentiability of the optimizing eigenfunction is used.

For \(t\ge21,\ t\ne25\), the \(1/4\)-Lipschitz estimate for
\(\sqrt{M_t}\) yields

\[
 \sqrt{M_t(h_c)}
 \le \frac{\sqrt{0.9996}}{I}+\frac r4
 <\frac{0.9998}{I}+\frac r4,
\]

where the script verifies \(0.9998^2>0.9996\) exactly. Because
\(\int(h_c-h_0)=0\),

\[
 \|h_c\|_2^2
 \le \frac J{I^2}+2\omega r+r^2.
\]

Thus

\[
 \|h_c\|_2^2+72M_t(h_c)
 \le
 \frac J{I^2}+2\omega r+r^2+
 72\left(\frac{0.9998}{I}+\frac r4\right)^2.
\]

The final rational quantity is approximately \(1.6701264794052162\), while
\(L=1.670126548991\). The strict margin is approximately
\(6.95858\cdot10^{-8}\). On the other hand every mean-one \(h_c\)
satisfies

\[
 D_{72,25}(h_c)\ge S_{72}\ge L.
\]

Cancelling the common \(\|h_c\|_2^2\) term proves
\(M_t(h_c)<M_{25}(h_c)\).

For \(t\le20\), the budget-independent curvature comparison gives
\(E_t(f)>E_{25}(f)\) for nonzero clamped \(f\), hence the same strict
ordering. Therefore the restricted optimizer is the full optimizer in every
dimension throughout the interval.

## Directed rounding checks

All numerical surrogates in \`extended_interval.py\` are rational and point
outward:

1. \(\epsilon\) is an upper bound for \(\sqrt{U-L}\). The squared-margin
   check leaves about \(5.25\cdot10^{-13}\).
2. \(\omega-\epsilon\) is an upper bound for
   \(\sqrt{J/I^2-1}\). The squared margin is about
   \(3.78\cdot10^{-5}\).
3. \(\omega\) is then a strict upper bound for
   \(\|h_{72}-1\|_2\).
4. \(0.9998\) is a strict upper bound for \(\sqrt{0.9996}\).
5. The final omitted-shell objective is compared to \(L\) as an exact
   fraction, with the positive margin reported above.

No floating-point value enters an assertion.

## Conversion to the budget variable

Since \(b=B^2/2\),

\[
 |b-72|\le1/160
 \quad\Longleftrightarrow\quad
 144-\frac1{80}\le B^2\le144+\frac1{80}.
\]

The square-root endpoints quoted in the note are correct:

\[
 11.999479155363369\ldots\le B
 \le12.000520822031017\ldots.
\]

## Changes applied before publication

1. Replaced \(D_{72}(h)=(J+72)/I^2\) by
   \(D_{72}(h)\le (J+72)/I^2=:U\).
2. Added \`assert I > 0\` for clarity, although positivity is immediate from
   the copied positive numerator and denominator.
3. The note states that the new checker transfers the already certified
   \(M_t(g)\le0.9996\) bound. It does not recheck the quadratic forms by
   itself.

Apart from the equality-versus-upper-bound wording, I found no defect in the
claim or its exact arithmetic.

