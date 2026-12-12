# Six-chord one-contact crossings: no distinct double reveal at noncontact \(A_2\)

**Proposition.** In the seventeen-point six-chord degree-four crossing residual, orient a true crossing with exactly one extreme contact so that \(Q A_0=1\), with \(P\) noncontact. It is impossible for the endpoints to reveal the sole novel label at \(P A_2\) and at a different anchor from \(Q\). This treats both \(Q A_1\) and \(Q A_3\).

## 1. Exact angle-radius and geometric covers

Follow the [ten-chamber one-contact setup](diameter-degree-four-d6-one-contact-contact-only.md), and assign both endpoints one occurrence of the novel tag, at \(p_2\) and at \(q_j\), \(j=1\) or \(3\). Impose strict contraction/Fourier–Motzkin, rotor comparisons using old \(p_0\), and shared-span comparisons with \(n\) included as a shared tag. Contact dominance refines the \(r_Q\le r_P\) case. Equality phases use a checked closed \(r_Q\le r_P\) cover or explicit equality cell as in the [same-anchor proof](diameter-degree-four-d6-one-contact-double-same.md#1-profile-and-ratio-covers).

\(A_0\) and the unchanged member of \(\{A_1,A_3\}\) are the two completely known anchors in diameter coordinates. The unchanged noncontacted anchor has two nonunit old labels, so \(1<2\ell_\delta<2\delta\). The same closed scale cover \([1/2,22/21]\), clockwise arc reconstruction, redundant full-span test, and additional paired radial-label reconstruction are applied as in the [\(P A_1\) packet](diameter-degree-four-d6-one-contact-double-distinct-p-a1.md#arc-profiles-and-directed-geometry). In particular the horizontal sum, independent of the common novel squared distance, is
\[
  2\operatorname{Re}\bigl((VA_2+VA_j)\overline V\bigr)
  =|V|^2(2+S_{p_j}-S_{q_2}).
\]
Each cell is ultimately rejected by support geometry or one of two palette-size bounds below, never by an extension count.

## 2. Two palette-size bounds for the only boundary cases

If \(\ell_x,\ell_z\le1/4\) and all other possible lengths are at least \(3/4\), the ordinary two-small-label gate applies: clusters have size at most five by the exact six-point two-distance determinant certificate, and there are at most three clusters. The replay includes the [standalone two-distance proof check](diameter-degree-four-d6-one-contact-double-same.md#3-three-certified-palette-boundaries).

For the other gate, the arrays have \(p=(x,y,n,\text{old})\), \(q=(\pi/3,\delta,y+z,n)\). Require \(x,y\le10^{-4}\), \(\cos\delta\le0.5003\), and \(\ell_z,\ell_{y+z},\ell_\delta\ge3/4\). Put
\[
 a=\ell_x,\quad b=\ell_y,\quad c=\ell_{x+y},\quad d=\ell_n .
\]
The triangle through \(A_0\) gives \(d=P A_2\le a+c\le2x+y\le0.0003\). Thus all four \(a,b,c,d\) are short and all other lengths are large.

In \(O\)-centered counterclockwise coordinates, set \(A_0=1\) and \(q=Q\). The same rotor formula \(P=q+e^{-ix}(1-q)\) gives
\[
 R=b/a=\left|2\cos(x/2)-e^{-ix/2}q\right|,
 \qquad
 d/a=\left|e^{-ix/2}(1-q)+(c/a)e^{i(x+y)/2}\right|.
\]
Let \(R_0=|2-e^{i\delta}|\). The near \(Q\) incidence is \(d\), giving \(|q-e^{i\delta}|=d\le0.0003\). Hence
\[
 |R-R_0|\le x^2/4+x/2+0.0003<0.000351.
\]
Also \(R_0^2=5-4\cos\delta\in[2.9988,3]\). Thus \(|R^2-R_0^2|<0.001404\), using \(R+R_0<4\), and \(R^2\in[2.99,3.01]\). In particular \(|R-\sqrt 3|<0.001\), by factoring \(|R_0^2-3|\) and \(R_0+\sqrt 3>3\). Chord addition gives
\[
 0\le 1+R-c/a
 =(1-\cos(y/2))+R(1-\cos(x/2))<4\cdot 10^{-9},
\]
so \(|c/a-(1+\sqrt 3)|<0.00101\) and \((c/a)^2\in[7.45,7.48]\). For the last ratio, compare its displayed complex vector to \(Z_0=2+\sqrt 3-e^{i\delta}\). The first summand has error at most \(d+(x/2)|1-q|\le0.00035\) because \(|1-q|=1\); the second error is at most \(0.00101+3(x+y)/2\le0.00131\). So \(\bigl|d/a-|Z_0|\bigr|<0.00167\). Since \(|Z_0|^2\) lies between \(6+3\sqrt 3-0.00225\) and \(6+3\sqrt 3\), and \(d/a+|Z_0|<7\), this gives \((d/a)^2\in[11.17,11.22]\). The broad numerical comparisons follow already from \(1.73205<\sqrt 3<1.73206\).

The short-link equivalence relation again gives at most three primary classes. In any one class the squared palette after division by \(a^2\) is in the four bands
\[
 \{1\},\quad [2.99,3.01],\quad [7.45,7.48],\quad [11.17,11.22].
\]
A new robust Gram certificate excludes six points with these bands. Evaluate the doubled four-point Gram determinant by outward integer intervals on every \(4^6\) band assignment to a quadruple. Of these, 435 are not eliminated immediately. Starting with all sorted triples on the first triangle, add one vertex at a time and check all newly completed quadruples against the local table; no six-point assignment survives. Sorting the initial triangle's three labels is without loss, since all permutations of its edges are induced by its vertex permutations. The endpoints are scaled by \(10^5\); the determinant is homogeneous in squared distances. All of this is included in the standalone replay. Every class therefore has at most five points, giving at most fifteen in the entire set.

## Replay

| Novel slot at \(Q\) | Raw profiles | After rotor | Shared-span/radius exclusions | Exact interval closures |
|---|---:|---:|---:|---:|
| \(A_1\) | 212 | 164 | 73 | 91 |
| \(A_3\) | 91 | 53 | 0 | 53 |
| Total | 303 | 217 | 73 | 144 |

The 144 profiles use 170 radius covers (43 equality-only), 37,060 exact cells, and maximum depth 43. The ordinary two-length and robust four-band bounds close 25 and nine cells, respectively.

The fixed-point interval engine, exact rational polygon checks, and both standalone determinant certificates use only the Python 3 standard library. An unresolved depth or work limit is a hard failure.

`python diameter-degree-four-d6-one-contact-double-distinct-p-a2.py | diff -u diameter-degree-four-d6-one-contact-double-distinct-p-a2-replay.txt -`
