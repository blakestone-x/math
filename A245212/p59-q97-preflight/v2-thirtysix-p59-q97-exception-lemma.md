# Analytical last-prime divisibility exception in the \((59,97)\) positive-near family

**Scope.** Conditional extension of the uniform two-free-exponent argument to a last prime dividing a fixed prefix's target integer. No numerical nonfixed window or terminal check is run here.

Let \(A=37,\ t=2^{37},\ G=36t+1,\ J=t-1\). In either thin orientation of the ordered pair \((59,97)\), fix one base \(u\) at exponent \(e\ge1\), leave the other base \(v\) at exponent \(f\ge1\), and let \(r\ge101\) be a distinct last prime with exponent \(d\ge1\). Write
\[
 H=G H(u^e),\quad S=J\sigma(u^e),\quad W=A t U(u^e)=A t(e+1)u^e,\quad
 C=f+1,\ D=d+1,\ w=v-1,\ z=r-1.
\]
The selected cap pair \(b<511\) or \(b\ge511,\ c<423\) (provided separately by the A37 H-only cut) gives \(e\le510\) or \(422\), respectively. Since \(r>A,u\), the exceptional \(r\mid W\) is equivalent to \(r\mid e+1\). There is at most one such prime in a given prefix since \(e+1\le511\) and \(101^2>511\). The following argument in fact does not use an upper bound on \(e\).

The strict bound
\[
 \frac{H(u^e)}{\sigma(u^e)}>e+1-\frac1{u-1}>e
\]
follows from \(\sigma(u^e)<u^{e+1}/(u-1)\) and \(H(u^e)=(u U(u^e)-\sigma(u^e))/(u-1)\). Since \(G/J>1\) and \(r\mid e+1\), one has
\[
 H/S> e\ge r-1 > v-1 .
\]
For \(X=v^f,\ Y=r^d\), use the exact expansion of the [uniform last-two-exponent proof](https://github.com/blakestone-x/math/blob/f503bbf3ba09553a738000ac2dcc6dd1dbb25c63/A245212/uniform-last-two.md):
\[
 IXY+LX+NY+E=0,\quad
 L=v\bigl(H(wC-1)-Swz\bigr),\quad
 N=r\bigl(H(zD-1)-Swz\bigr),\quad E=H+Swz.
\]
Here \(wC-1>w\), \(zD-1>z\) since \(C,D\ge2\), \(r>v\ge3\). Consequently **both \(L,N>0\)** and \(E>0\). Thus \(I<0\) at any hypothetical solution, without invoking reduction of \(I\bmod r\), which does require \(r\nmid W\) in its generic version.

The other nonvanishing inputs are the mutual ray divisibilities. For example \(Y\mid z\,S\sigma(v^f)-H H(v^f)\), and this quotient bracket is strictly negative as \(H/S>z\) and \(H(v^f)/\sigma(v^f)>1\). Symmetrically \(X\mid w\,S\sigma(r^d)-H H(r^d)\) with strictly negative bracket. These facts follow directly by clearing a last local-factor denominator and reducing modulo its prime power; they require no \(r\nmid W\) assumption. In the exceptional branch they even give
\[
 Y\le H H(v^f)<2H(f+1)X,\qquad
 X\le H H(r^d)<2H(d+1)Y.
\]
The looser mutual bounds used in the linked uniform theorem still follow. Thus its numerical min-exponent cutoff and other mutual caps apply unchanged to exceptional last primes on a bounded \(r\)-range. The signed positive-tail proof also applies unchanged for these primes: \(H>Sw\), the one-tail error has its required sign, and the both-frozen integer \(I\) is proved nonzero above.

One can keep two **proof branches** rather than two computational searches: for \(r\nmid W\), apply the published uniform nonvanishing and ray arguments; for \(r\mid W\), substitute the elementary positivity argument above and the same or stronger ray bounds. Then the **same** analytic exponent envelopes apply to the union, with no separately enumerated exceptional fixed support. This extension does not by itself assert that the late negative branch is absent, or certify any numerical bounds for \((59,97)\); those statements still need their own fresh exact inequalities. Alternatively any checker that does not adopt the extension must not silently discard \(r\mid W\): factor \(e+1\) and route the (at most one) exceptional prime per prefix to a separately certified fixed-support cutoff.
