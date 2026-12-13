# 2151 V2 independent technical review: PASS

Scope: doubly rich top subdiameter ranks, simple odd diameter cycle of length at least seven with no attached edges. Only exclusion of the strict alternating alternative, plus unit-component propagation at the surviving level. Not a rarity theorem.

SHA-256 (the manifest hash below is on the LF-terminated output of sha256sum in this order):

    cbcd740b8cc61fe03bf4ae683a281d6253ccc9f85b380d781b52e8b193e29fc3  theorem.md
    23666bb65288a24becbca7c83a025ddb825dbb71b03121d77af434bd8b2ec9fb  verify.py
    135b0ab424b0f218a4800bb04fcfc5d058559918bbd0287be7393ce33d78a29f  replay.txt
    manifest e8cf2bc40cc8a8b869b0531f195284ab2b80480f9634e32b7c0e5cf0f575610c

The former version failed my direct residual tests for (10). V2 differs only by the needed extra factor $a$ in that bracket, its code counterpart, and updated box counts. I rechecked all three files.

* 2107 §§3–4 gives strict monotonicity at opposite endpoints and the unique ordered triple, with two opposite junction contacts. The hypotheses, including the **whole** diameter graph, agree with 2124. Its theorem items 1–3 supply a common surviving boundary with the required extra angle budget only when $\gamma\ne\lambda$. I did not apply the stronger budget in A. The $h\ge9$ scale estimate in 2117 follows from 2095 without the special missing-join assumption. I checked the ray convention against 2117 (6)–(7). At value one the only possibilities are the unit side's opposite junction or one interior double contact. The endpoint comparison for $\gamma=\lambda$ has the correct strict sign. The two equal flanks of the outer arc in B each require displacement $f$; in C only the $\lambda$ flank requires it. The other two cases require (2); C does not.
* Re-expanding $J_x(f)$ with $D\sin x=\sin(x+\epsilon)$ gives (1). The sine difference in B uses $\sin(2y-\epsilon)\cos(x+2y-\epsilon)-\sin y\cos(x+y)=\sin(y-\epsilon)\cos(x+3y-\epsilon)$. Division in (3) is legitimate by $\delta>0$. The $e_0$ normalization follows from $D\rho=c_e-EY/q$; rationalizing $XR-Q$ uses $X^2R^2-Q^2=R^2-1$. The constants 147/1000 and 618/1000 round outward from $\sin^2(\pi/8)$ and $\pi^2/16$. Positive cosines follow from the half-plus-full angle bound.
* Subtracting $J_s(b-t)$ from $J_s(b)$ gives the sign and half-angle term of (8). Applying this to C gives $\sin(\gamma/2+\zeta)/u=r+2C/V$ and (9). In (10), $\sin(y+\lambda)=uB$ and $\sin t/u=raqM_g$, so the product is $Ba^2rqM_g$, as now written. In (11) the corresponding product is $BaL$. Independently evaluating the original trigonometric residuals of (5),(9),(10),(11) at $a=i/256$, $q=j/32$, $1\le i\le23$, $1\le j\le29$, retaining scale-admissible points with positive deficit and valid inverse sines, gave agreement on all 482 samples (1,928 comparisons, tolerance $10^{-8}$). These floating checks diagnose formulas, not box exclusions.
* All fixed-point operations enclose true values, including negative endpoint products. Divisors crossing zero and inconclusive boxes request refinement. A negative upper radicand eliminates only the branch where used. In particular C must be closed before the A/B shortcuts, B's endpoint must close whenever both its space and midpoint guards survive, and a possible A still undergoes the single test. The root rectangle covers the open physical range with no reliance on attainability at either zero face. The exact Python isolated-mode replay matched bytewise: 513 terminals (20 scale, 78 angle, 375 midpoint, 40 final contact), depth 15. I also reversed the splitting order and reran at 40 and 72 bits: both closed 428 terminals, depth 15.
* With strictness excluded, the positive square root in $2\cos\theta_*-1=1/D$ and propagation by strict monotonicity hold exactly in the indicated components. No restriction on other components is implied.

Independent internal mathematical review, not external peer review.
