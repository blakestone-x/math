# Rate reconstruction audit

26 December 2026. I reviewed the 20:09 UTC version of inverse.tex and found no substantive gap.

* The reversed clock is \(\Theta(y)=-v_0(\sigma-y)\), hence \(\Theta'(y)=v_0'(\sigma-y)>0\). The original ordinate is \(w(-y)G(y)\). This verifies the factor and sign in \(\alpha L(\sigma-y)=w(-y)G(y)\Theta'(y)\). Every input sufficiently close to \(\sigma\) from below is interior because activation one crosses \(\sigma\) in one step.
* In the divided invariant graph equation the coefficient of \(G_{n+1}\) is \(n+1\), coming solely from \(G'\). The Abel increment coefficient for \(b_k\) is \(k\alpha\) at order \(k+1\). The pole and logarithm first cancel the residual at degree one. The original reversed trial parameter is shifted by \(-\chi\log\alpha\) relative to \(-v_0\), in accordance with the normalization in charts.tex.
* Truncating both equations with residual \(O(y^N)\) gives one-step errors \(O(j^{-N})\) or better. The inverse clock improves the first-coordinate residual by two powers. The refined trials remain inside the original unit balls since their coordinate differences from the original trials are \(O(j^{-3}),O(j^{-4})\). The weighted error tail is \(O(\sum_{i\ge j}i^{3-N})=O(j^{4-N})\), uniformly in a complex time neighborhood. Cauchy estimates then give first-coordinate derivative error \(O(j^{2-N})\). The true time derivative is comparable to \(j^{-2}\) on the real end, so inversion costs at most four powers. Taking \(N\) arbitrarily large proves the asymptotic expansions with derivatives. There is no assumption of convergence of a formal series.
* For a first change \(b x^j\) of \(w\), the changed reversed graph begins with \(-(-1)^j b y^{j+1}/(j+1)\). In the Taylor-expanded Abel equation, terms indexed by \(\ell\ge2\) have order \(\ell-1\) or higher. The relative change in \(G\) has order \(j-1\), so only \(\ell=2\) can contribute in degree \(j\). This gives \(\Delta(G\Theta')=(\Delta G)'/2+O(y^{j+1})\). Multiplication by \(w(-y)\) restores half the original coefficient, with positive sign in \(x=-y\). Analyticity of the transform near the positive argument \(r^*\) and uniqueness of Laplace transforms finish the proof.

## Independent formal computation

Run the following in the directory containing the two files. I tested Python 3.12.14 with no third-party modules.

    python3 jet_check.py > actual.txt
    diff -u jet_check.txt actual.txt
    python3 -O jet_check.py 16 6

The default checks degree 12 and prints both directions through degree 6. The additional degree-16 check also passed. This is a finite symbolic test, independent of the analytic error estimates. It uses rational coefficients and formal indeterminates at all tested degrees. Two different free coefficients are inserted at the first omitted graph order to verify that neither affects the answer.

With \(X=\alpha(s-\sigma)\), let
\[
 W(X)=w(X/\alpha)=1+2X+\sum_{j\ge2} a_j X^j,\qquad
 \widehat L(X)=\alpha L(\sigma+X/\alpha)=1+X+\sum_{j\ge2} l_j X^j .
\]
The program first uses the original forward graph \(T=X+H\), \(H(T)=H W(T)\), \(H=X^2+O(X^3)\). If \(\Delta f=f(T)-f\), put \(V=\log(1+\Delta)X\). Then \(\widehat L=H/V\). Indeed \((1+\Delta)^t\) has coefficients polynomial in \(t\) at each order and is substitution by \((1+\Delta)^t X\) for nonnegative integer \(t\), hence formally for all \(t\). This works also on the Abel clock with its pole and \(\log(-X)\), expanding the logarithm of the quotient of the substituted variable by \(X\). Differentiation at \(t=0\) gives \(V\partial_X\), and applying it to the unit-increment clock gives one. Independently the program computes the reversed graph using the undivided invariance identity, solves the reversed Abel equation and uses the formula of inverse.tex. It also tests the exact quadratic flow \(T=X/(1-X)\), for which \(W=(1+X)/(1-X)\), \(\widehat L=1/(1-X)\).

The first inverse formulas are
\[
 a_2=2l_2,\qquad
 a_3=2l_3-\tfrac49l_2+\tfrac49,\qquad
 a_4=2l_4-l_3-\tfrac29l_2^2+\tfrac{20}{9}l_2-1 .
\]
After determining \(\alpha=1/\lim L(s_n)\), take \(X_n=\alpha(s_n-\sigma)\). Each \(l_j\) is recovered by subtracting the lower orders of \(\widehat L\) and dividing by \(X_n^j\) before taking the limit. To recover the Laplace transform locally use \(Q(r)=W(\alpha(s_d(r)-\sigma))/m\) with \(s_d(r)=d/(1-e^{-dr})\) or \(1/r\) at \(d=0\). The reconstruction is an identification result. It makes no stability assertion about noisy rates.
