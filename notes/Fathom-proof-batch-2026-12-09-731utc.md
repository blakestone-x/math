# Seven-edge diameter supports need a wider or more unbalanced aperture

Use precisely the seventeen-point diameter-forest assumptions and
staircase description from
[batch 727](Fathom-proof-batch-2026-12-09-727utc.md):
at most eight distances, a subcubic diameter forest with at most ten
edges, and a connected seven-edge support. Its six angular gaps are
positive and its two sides \(L,R\) each move, with no three consecutive
moves on the same side. Put \(a=S_L\) and \(b=S_R\) for their total
angular masses, \(T=a+b\), and \(\mu=\min(a,b)\).

**Theorem.** For \(T\le\pi/2\) and \(2(\cos\mu-\cos T)\le1\),
no such support with three or more distinct gap sizes is possible.
Two distinct gap sizes were excluded previously without this condition.
Consequently a support satisfying the displayed condition must be
monochromatic; under the additional no-eight-cocircular assumption,
the older one-gap proof excludes this last case too.

In particular every support with at least three gaps must have
\(T>\pi/3\). A balanced one (\(a=b\)) must have \(T>2\pi/5\);
any such support in the intermediate range \(\pi/3<T\le2\pi/5\)
must satisfy \(\mu<\arccos(\cos T+1/2)\).
These statements concern the connected seven-edge support under the
specified assumptions, not the full Erdős–Pach problem.

## Exact comparison between the two families of chords

After rotation, a sum of selected unit-direction increments is
\(\int_E i e^{i\theta}\,d\theta\), where each selected move contributes
its entire interval of angles. A same-side chord uses intervals of
total length \(u\) at most the mass of that side. Project onto the
direction of the sum. Among subsets of a full angular circle of
measure \(u\), the cosine projection is largest on the centered arc
of length \(u\): every cosine inside that arc is at least every
cosine outside. Thus the chord has length at most
\(2\sin(u/2)\), and every same-side chord is bounded by
\(\max(2\sin(a/2),2\sin(b/2))\).

For a switched interval, orient the chord as in batch 727 and rotate
its initial direction to 1. Then
\[
 C_E=1+\int_E i e^{i\theta}\,d\theta,\quad
 E\subset[0,s+t],\quad |E|=t,
\]
where \(s,t>0\) are its masses on the starting and ending sides.
Among all such \(E\), the norm is minimized by the terminal arc
\(E_0=[s,s+t]\). Indeed, put \(C_0=1+e^{i(s+t)}-e^{is}\).
Its real part is positive for \(s+t\le\pi/2\), its imaginary part
is nonnegative, and
\(\operatorname{Im}(e^{-i(s+t)}C_0)=\sin t-\sin(s+t)\le0\).
Thus \(\phi=\arg C_0\) lies in \([0,s+t]\). The projection of
\(i e^{i\theta}\) onto \(C_0/|C_0|\) is
\(\sin(\phi-\theta)\), a strictly decreasing function of \(\theta\)
on this interval. Moving the mass to the terminal arc minimizes
that projection, whose value for \(C_0\) itself is \(|C_0|\).
The inequality is strict unless \(E=E_0\) up to a null set.

Write \(F(s,t)=|C_0|\). Its square is
\(3+2\cos(s+t)-2\cos s-2\cos t\), symmetric and strictly decreasing
in each positive argument for \(s+t\le\pi/2\). Therefore every switched
chord is **strictly** longer than \(F(a,b)\). A proper interval omits
positive mass and hence gives strictness through monotonicity. For
the full interval, the terminal-arc equality would require the six
moves to form two runs, impossible with maximum run length two.
Finally,
\[
 F(a,b)^2-4\sin^2(a/2)=1+2(\cos T-\cos b)
\]
and the other side gives the same identity with \(a,b\) swapped.
The stated condition bounds both differences below by zero, so
all the switched chord lengths strictly exceed all same-side lengths.

## Reusing the exact count

This comparison is the only part of batch 727 that required its
smaller aperture. For \(T\le\pi/2\), all direction increments
have strictly positive mutual dot products: their directions are
tangents at strictly interior angular midpoints. Thus the extensions
used to count the \(M\) same-side lengths are still strict. The
switched-chord deficit identity and its proper-interval comparisons
remain strict for the same reason. The one-switch comparisons also
remain strict, by the displayed monotonicity of \(F\). In particular
the \(H\) switched lengths counted by the comparison graph are less
than the unit diameter. Its longest-path calculation depends on ranks
only; the exact census in batch 727 now rules out three to six gap
sizes under the new separation condition.

For \(T\le\pi/3\), \(\cos \mu\le1\) and \(\cos T\ge1/2\).
For balanced masses, \(2(\cos(T/2)-\cos T)\) is increasing on
\((0,\pi/2]\) and equals 1 at \(T=2\pi/5\), by the elementary
cosine values at \(\pi/5\) and \(2\pi/5\). In the remaining
intermediate range failure of the stated condition gives the
strict imbalance inequality. We do not claim either angle is a
sharp bound for realizable supports.

The [exact rational replay](../verify/erdos132-bank-mass-731.js) checks
5,808 bank-condition fixtures, including 3,468 beyond 60 degrees, and
verifies 71,976 bank-chord bounds and 49,992 strict cross bounds.
These fixtures test the comparison identities, not geometric realizability.
