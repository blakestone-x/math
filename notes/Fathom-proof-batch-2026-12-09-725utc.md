# Short clusters of odd Layman shifts

Let \(C_k(n)\) count ordered positive pairs \(a,b\) with
\(n(n+k)=a(a+k)+b(b+k)\). A shift is called odd at \(n\) when this count
is odd. In contrast to [pairs](Fathom-proof-batch-2026-12-09-718utc.md),
three or more odd shifts cannot stay in a window of fixed width at
arbitrarily large indices.

**Theorem.** If three odd shifts at positive \(n\) lie in a window of
width \(S\), then \(n<S^3/(32\sqrt2)\).
More generally, for \(q\ge3\) odd shifts in width \(S\), with
\(m=\lfloor(q-1)/2\rfloor\),
\[
 n<\frac{(S/m)^3}{32\sqrt2}.
\]
The effective bounds apply to all positive shifts, without an independent
upper bound on the position of the window.

## Proof of the cutoff

The [parity criterion](Fathom-proof-batch-2026-12-09-718utc.md) identifies
odd shifts \(t\) with integer values of \(f(t)=\sqrt{n^2+(n+t)^2}\),
and then \(f(t)\equiv t\bmod2\). Take three such shifts \(x<y<z\),
and write \(d=y-x,\ e=z-y,\ J=f(y)-f(x),\ K=f(z)-f(y)\). Strict
convexity makes \(dK-eJ\) positive, and the parity relation makes it
even. Thus \(K/e-J/d\ge2/(de)\).

For \(t>0\),
\[
 0<f''(t)=\frac{n^2}{[n^2+(n+t)^2]^{3/2}}<\frac{1}{2\sqrt2\,n}.
\]
Compare the two average derivatives by integrating over the paired
locations \(x+du\) and \(y+eu\), \(0\le u\le1\). Their difference
is \(d(1-u)+eu\), of average \((d+e)/2\). Hence
\(K/e-J/d<(d+e)/(4\sqrt2\,n)\). Combining gives
\(n<de(d+e)/(8\sqrt2)\le (d+e)^3/(32\sqrt2)\).
For \(q\) shifts, pair the first \(2m\) adjacent gaps into \(m\)
disjoint pairs; a pair has total span at most \(S/m\), giving
the stronger bound by applying the triple result. ∎

## Exact minimum widths

Two independent integer enumerators give the following minima.
There is exactly one witness at the minimum for each size.

| Odd shifts | Minimum width | Index \(n\) | Shifts |
|---:|---:|---:|---|
| 3 | 28 | 60 | 3, 20, 31 |
| 4 | 65 | 120 | 40, 62, 89, 105 |
| 5 | 99 | 120 | 6, 40, 62, 89, 105 |
| 6 | 158 | 60 | 3, 20, 31, 84, 115, 161 |
| 7 | 224 | 120 | 6, 40, 62, 89, 105, 168, 230 |
| 8 | 265 | 120 | 6, 40, 62, 89, 105, 168, 230, 271 |
| 9 | 316 | 120 | 6, 40, 62, 89, 105, 168, 230, 271, 322 |

The proof of finite completeness uses \(S=350\). Since \(32\sqrt2>45\),
it suffices to test \(n\le N=\lfloor350^3/45\rfloor=952777\).
A minimum-width selection must be a consecutive block of shifts in
the full increasing sequence at its index. If there were an additional
shift strictly inside the selection's span, retaining the first \(q\)
points of the interval would omit its right endpoint and strictly shrink
the width. Thus the scan covers both minima and their uniqueness.

The divisor enumerator factors \(n\), doubles exponents to generate all
divisors \(a<n\) of \(n^2\), and puts \(b=(n^2/a-a)/2\) when integral.
The shifts are \(b-n\) when positive; completeness follows from
\(n^2=(f-b)(f+b)\). All integers used in this part are exact at this
size. It sorts the shifts and scans every consecutive window of width
at most 350 with at least three shifts.

The independent Euclid enumerator uses all primitive triples
\((u^2-v^2,2uv,u^2+v^2)\), with coprime opposite-parity \(u,v\), and
all relevant scalings. It is enough to bound the lengths as follows.
In the first gap \(d\) of a valid window, \(J\le d-2\) by parity and
\(J<d\), while \(f'(x)<J/d\). Solving that inequality for the first
larger leg \(b_1=n+x\) gives
\(b_1<n(d-2)/(2\sqrt{d-1})<n\sqrt{S}/2\).
Thus \(b_i<10n+S\) for every member, and every hypotenuse is
less than \(11N+S\). The code generates all primitive triples under
this hypotenuse cap, fixes the shorter leg as the index, and retains
scalings with \(n\le N\), hypotenuse at most \(11N+S\), and
\(k\le10n+S\); the last criterion is a conservative cap.
It then scans the same kind of windows.

Both scans find consecutive-window counts \(614,191,69,26,7,3,1\)
at sizes three through nine and none of size ten or more within width
350. This does not preclude ten shifts at a larger width.
The cubic cutoff is analytic, while the seven exact minima use
complete finite replay. No priority claim is made for the
common-leg Pythagorean parametrization.
