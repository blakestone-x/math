# Independent audit: centered short distances 2084

**PASS**, for Theorem A and Theorem B as stated. This is not an assertion for $u=m$ or the entire three-circle problem. I treated the published earlier packets, including 2037, as inputs and independently reviewed the new centered argument. I checked the roles of the order and center hypotheses in the 2037 and 2077 transfers.

SHA-256 of the reviewed files, in order:

* theorem.md: adb927f910798857be1f5633640435ff3c07f0dc0fe4c0a32f398c770359cbdf
* verify.py: 370da59f45125db9f1510a28e039c360e0fafbf19609d8c5c95e497b8c893bb9
* replay.txt: 18c5248ea26d037c599385469aab9c8856e289456003e12f8b5b98db96a9be26
* Concatenation: fc0100e2e8b00933a3945b49603ea766a0b2cedb0b0d4c234caf2921abc68dad

### Counting and endpoint checks

Normalize $m=1$. For $\eta<30^\circ$, 2037 §§1–4 use $n\ge12$ only for separating the diameter; $u>1$ removes center contacts at one. In the new regime $v>h$ follows by comparison from equality at $u=1$, with strictly larger derivative for the lower bound on $v$. Below $h$, all own pairs cost one gap each on their own circle; the center contributes only $b$ possible pairs at $u$. Thus a triple of low labels with mixed angles in one positive window of width $<\eta$ has at most $s+b+2a\le3s$ pairs even if $u$ is realized only by center edges. For radial mixed units or the exceptional strict-angle case with $2\gamma<\alpha$, the two other labels use at most $2a$ mixed slots and $Q\le b$, giving the adjusted bound $3s$. The strict-case forced equality $\eta=\alpha+2\gamma$ yields $V-U=1$, $L(\sigma)^2=2$; at $u^2=2$ the added label has square $2+\sqrt7/2<7/2=h^2$ as needed.

At the outer equality, $\eta-\gamma$ if realized as a mixed angle differs from $\gamma$ by less than $\alpha$ and forces the center tie. On the other branch the only possible residual same-sign overlap before forcing $y_+=u$ is $\theta_u(y_+)=4\gamma$, hence $\gamma=6^\circ$, outside the radius range. The strict majority of unit gaps then supplies the actual two-step chord, not a formal value.

At the inner equality, the nonmixed possibility for $u$ is harmless by the triple test. The case with a shared outer unit contact forces $\alpha=60^\circ-2\gamma$, hence $\cos(2\gamma)-1/2=\sin\gamma$ and $\gamma=18^\circ$. Otherwise the $p$ doubles inject into inner unit gaps by the unique midpoint on the short arc. The inequality $p>g_B$ gives the actual two-step $h$. For $v\ne Y$, simultaneous same-sign own incidences at $h,Y$ are impossible on $B$ by the angular gap, and on $A$ by the displayed decreasing chord expression; $3\gamma-\sigma<\alpha$ independently bounds the mixed total. The contamination $v=Y$ is exactly $2(v/u)\cos(3\gamma)=1$ from the mixed cosine rule. Monotonicity gives $\gamma=24^\circ$ and requires testing $h$, not $Y$, in row IV.

### Certificate and transfer

I reproduced all four rows byte-for-byte with Python in isolated mode. Rows I and II use strictly increasing signed residuals: the inner required step has derivative greater than two with respect to $\gamma$, and $u/v$ decreases. The alternating bounds on arctangents, degree-15/17 sine bounds and positive-interval operations enclose the root endpoints and all subsequent chord comparisons in the actual embedding. Each final $z$ satisfies $u<z<\min(v,2)$, so the signed test has no center cost. In I the inner difference is strictly above $\eta-\gamma$ and below $3\gamma=\alpha+\gamma$, so (4) keeps its length low. In II it is strictly interior to the excluded mixed window, and in III–IV strictly below $\omega$ but above $\gamma$. Thus the endpoint rows are exhaustive.

The staggered example adds 12 center edges at $h=u$ and no others below two, confirming necessity of the parameter exception. For Theorem B the global minimum is either already rare or forced on a mixed pair of the two smaller circles. No detached mixed contact has length strictly below two, even when $R-v=2$, and the own addition is at most the outer population. The exceptional profile is exactly that of 2077's proposition with its optional center included. It supplies two labels without claiming the local short-label property.
