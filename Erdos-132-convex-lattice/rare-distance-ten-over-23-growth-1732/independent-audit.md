# Independent transfer check: 69/158

Internal mathematical review of the transfer to the new power, not external peer review or formal verification. I checked the following hashes; the underlying two-pin estimate was reviewed separately.

    5715bf631606bc7b1284fa212e416a0e16ff154c361c6d255bd3a206f12c4ccf  theorem.md
    379bd5bdbdcbd2ce13f8b10d6db19266c237e5a183ed84d41b5c6c9c66993501  verify.py
    411e4e7655f964dc858fedaf15db715ba9b3d94be9d03306c5c3c35b48af50e0  replay.txt

**Verdict: pass.** No blocker found in the change of scale or power under the cited estimates of 1712, 1717 and the two-pin theorem.

* The predecessor prefix statement is needed only below $n^{1/4}$. Above that scale the common pool uses the hereditary edge bound, original witnesses and the uniform circle deletion; it does not require the new exponent to lie below the old power. Rebuilding groups in a shell is permissible: $B=o(m)$ and the full and restricted part sizes have powers strictly below $1/4$, whereas $B\gg n^{1/4}$.
* The two support estimates have different jobs. In the collinear case the consecutive-triple width argument uses steepness only at the endpoints and yields the narrower rank scale. In the noncollinear case $M\asymp ms^2$, the common order is relative to each placement's circumcenter, and the selection bound is unchanged. The critical fourth conic term reduces to $Xs^{2/3}/\sqrt{qn}$; the power is zero and the logarithm contributes $-7/2+10/3=-1/6$. On the normalized common oriented triangle, the three-point bound applied block by block gives the logarithmic power $2/7+2(5/14)=1$ on $\eta$. Repeated anchor owners do not identify the direct frames.
* For the shell argument I substituted $k\le m/T$ in the radial lift and the nonradial weighted estimate before varying $T$. The lower-range size $n^{1/9}$ satisfies the local conditions and the telescoping selection condition. The maximal powers in the two ranges are respectively $-11/948,-21/1580$ for the radial bounds and $-5453/3555000,-43/790$ for the nonradial bounds, with $\varepsilon=1/5000$. In particular the lower-range first radial exponent is negative with this changed size. The total ellipse weight bound uses $2+\zeta-\rho_-<2$; the factor $T$ in the curve cap is not an extra total-weight loss. Polylogarithmic losses are harmless in both ranges.
* The shell estimate gives $1+\sup_v|Y_v|=o(m/L)$ on the full pool. The initial frame count is at most $n^2$ eventually and $1/m\le X/(ns)$ by $s\le B$. The six two-pin powers are $-5/158,-49/948,-59/316,0,-29/632,-5/158$. At the single zero, using $B=X/q^4$, the remaining factors are at most $q^{-9/8}L^{15/8-9/2-15/4+7/8}\le L^{-11/2}$. No extra dyadic logarithm is needed.
* The growing prefix in the contradiction for $K=O(f(n))$ exists since $f(n)=o(\sqrt n)$ and two distinct fixed sites bound the total population by $2b^2+2$ for $b$ positive distances. The claim is about asymptotic growth and provides no finite cutoff.

The exact rational diagnostic replay matched the supplied transcript. The power improvement over $317/734$ is $140/28993$ and the margin over $10/23$ is $7/3634$.
