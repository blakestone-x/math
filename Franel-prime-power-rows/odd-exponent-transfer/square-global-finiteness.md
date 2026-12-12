# A smaller signed-parent bound; only finitely many square exceptions at positive parent depth

Use \(2\le a<p\), odd prime \(p\), \(q\ge2\), \(U=p^{q-1},\ P=pU\), with the [full-row Franel transfer](all-full-row-prime-isolation-775.md). For each \(\epsilon>0\) and all sufficiently large \(p\), uniform in \(a,q,e,m\), a higher integer root \(m\ge2\) must satisfy
\[
         p<(1+\epsilon)\,am\log(2\cos(\pi/(2m))).                 \tag{1}
\]
Thus **\(m=2\) is excluded at every eligible multiplier and every \(q\ge2\) for every sufficiently large prime**, since \(2\log(2\cos(\pi/4))=\log2<1\) whereas \(p>a\). Combining this with the [explicit depth cutoff](uniform-polynomial-depth.md), there are globally only **finitely many possible** exceptional \((a,p,q,e)\) with \(q\ge2,\ m=2\), not just finitely many per fixed multiplier. This does not enumerate those remaining possibilities or assert they are empty. For \(m=3\), the coefficient before \(a\) in (1) is \((1+\epsilon)(3/2)\log3\). This result does not include depth one.

## The sharper parent height

Let \(H_U\) be the unnormalized signed numerator of the [prime-product argument](quadratic-prime-region.md). At a hypothetical higher transfer root [805](uniform-integer-depth-two-805.md) and [807](odd-signs-parity.md) force odd multiplier, signed parity, and real symmetric phases, so \(H_U\) is an **ordinary integer**. Let \(j\) be the last equal adjacent pair, \(R=a/[2j^{j/a}(a-j)^{(a-j)/a}]\), \(G=\cos(\pi/(2m))\), \(\lambda=m\log(R/G)>0\) by [809](tilted-entropy-ceiling.md). Set \(n=aU-1\). Compare the normalized parent with its central sign times the matching globally alternating profile. The ordinary moment is at most \(G^{mn}\) by Fourier log concavity. Matching the center and pairing reflection leaves outer signed block moments through \(j\), each with coefficient of modulus at most 4. Each is bounded in modulus by the \(m\)-th power of its last entry; consecutive tips decrease outwards by a factor \(<e^{-2}\) at \(U\ge p>a\). The final tip is at most \(x_U R^{aU}\le R^{aU}\) by the exact relative-entropy tip bound, with \(x_U\) the peak normalized probability. Therefore
\[
 2^{-mn}|H_U|\le G^{mn}+\frac{4}{1-e^{-2m}}R^{maU}
                  <7 R^{maU}.
\]
Indeed \(G^{-m}\le2\): log concavity of cosine interpolates between 0 and \(\pi/4\) to give \(\log G\ge(2/m)\log\cos(\pi/4)\). The first term is thus \(\le2R^{maU}\), and \(4/(1-e^{-4})<5\). The [two-sided resonance bound](resonance-third-depth.md) supplies \(e^{\lambda aU}<5000\sqrt{aU/m}\). Dropping \(2^{-m}\le1\), we obtain the explicitly uniform bound
\[
             |H_U|<35000\,(2G)^{maU}\sqrt{aU/m}.                  \tag{2}
\]
No logarithm of a possibly zero value is involved.

## Applying the product without assuming a nonzero parent

As in the [quadratic prime-region theorem](quadratic-prime-region.md), every rational prime \((a-1)P<\ell<aP\) divides \(H_U\) at a transfer root. Write \(D\) for their product. If \(D\) exceeds the right side of (2), then divisibility in the ordinary integers immediately gives \(H_U=0\), even if it was zero from the start. The transfer equality forces \(H_P=0\). The child comparison in the same theorem then requires \(p<40m\) whenever \(U\ge2^{24}\). This yields a finite criterion: if \(U\ge2^{24},\ p\ge40m\) and \(D>35000(2G)^{maU}\sqrt{aU/m}\), no higher root exists at \(m\). For \(m=2,3\) the [exact edge-derivative theorem](edge-derivatives.md) also contradicts \(H_P=0\) directly if any prime in this interval satisfies its valuation conditions.

Finally suppose \(p\ge(1+\epsilon)am\log(2G)\). Since \(\log(2G)\ge(\log2)/2\) and \(m<2a\), we have \(p/m\gg_\epsilon\sqrt p\), so \(p\ge40m\) and \(U\ge2^{24}\) uniformly for large enough \(p\). The logarithm of the positive height bound in (2) is at most \(P/(1+\epsilon)+O(\log(aU)+1)\), with an absolute error constant independent of \(m\). Here \(\log(aU)\le\log P\). The [Guth–Maynard product asymptotic](quadratic-prime-region.md) gives \(\log D\ge(1-o(1))P\) uniformly, so the finite criterion applies, proving (1). The asymptotic slack in (1) is relative, not a uniform additive \(\epsilon a\) when \(m\) grows: the product estimate is only used to \(o(P)\). For fixed \(m\) the coefficient can of course be stated additively with an arbitrary tolerance. For the global square finiteness, after excluding large \(p\) there are finitely many \(p,a\), and each has no higher root at \(q\ge2a^2+4\).

[Optional exact verification](verify-square-global-finiteness.cjs) / [replay](square-global-finiteness.out).