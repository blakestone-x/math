# Transition laws and the two-sided relative Cheeger cut of a convex circular sector

Let \(S_\beta\) be the unit circular sector of angle \(0<\beta\le\pi\), area \(T=\beta/2\). We count only perimeter inside the open sector. Use the exact profile of [2834][profile], with smaller phase area \(0<m\le\beta/4\):
\[
 F_\beta(m)=\min\{\sqrt{2\beta m},G(m)\},\qquad
 A(r)=\frac{\arctan r+r^2\arctan(1/r)-r}{2},\quad
 G(A(r))=r\arctan(1/r).
\]
Let \(R(m)=G(m)^2/(2m)\) on \(0<m\le\pi/4\), and let \(\beta_*\) be the unique angle in \((\pi/6,\pi/2)\) for which \(R(\beta_*/4)=\beta_*\).

## Transition kink and two asymptotic laws

For \(\beta_*<\beta<\pi/2\) the unique change of branch occurs at \(m_c(\beta)\), given by \(R(m_c)=\beta\). The kink is strictly downward: if \(m_c=A(r)\), the left derivative minus the right derivative of \(F_\beta\) there is
\[
            \frac{r-\arctan r}{2m_c r}>0.
\]
Furthermore
\[
 \begin{split}
 m_c(\beta)&=\frac{9\pi}{16}\,(\pi/2-\beta)^2+O((\pi/2-\beta)^3)
                        &&(\beta\uparrow\pi/2),\\
 \frac{\beta}{4}-m_c(\beta)
   &=\left(\frac14-\frac{1}{R'(\beta_*/4)}\right)(\beta-\beta_*)
     +O((\beta-\beta_*)^2) &&(\beta\downarrow\beta_*).
 \end{split}
\]
The derivative \(R'(\beta_*/4)\) is finite and negative, so the latter coefficient is positive.

**Proof.** At equality of the apex and lens costs, the derivative of the apex cost is \(G(m_c)/(2m_c)\). For the lens the derivative is \(1/r\), since \(A'(r)=r(G(A(r)))'\). The identity \(2A(r)-rG(A(r))=\arctan r-r\) yields the strict jump. The same identity implies \(R'(m)<0\) in the interior: writing \(g=G\), the numerator of \(R'(m)\) is \(g(2m g'-g)\) over \(2m^2\). For the first asymptotic, as \(r\downarrow0\),
\[
 A(r)=\frac{\pi r^2}{4}-\frac{2r^3}{3}+O(r^5),\qquad
 G(A(r))=\frac{\pi r}{2}-r^2+O(r^4),\qquad
 R(A(r))=\frac{\pi}{2}-\frac{2r}{3}+O(r^2).
\]
Thus \(r=\tfrac32(\pi/2-\beta)+O((\pi/2-\beta)^2)\); substitution gives the first law. For the second, \(A\) is analytic with positive derivative for finite \(r>0\), and \(R'(\beta_*/4)<0\). The inverse function theorem and first-order Taylor expansion of \(R^{-1}\) at \(\beta_*\) give the result. \(\square\)

## Exact two-sided relative Cheeger cut

Define the two-sided relative ratio as
\[
 h_\beta=\inf_{\substack{E\subset S_\beta\\0<|E|<T}}
 \frac{P(E;S_\beta)}{\min(|E|,T-|E|)}.
\]
Then \(h_\beta=4F_\beta(\beta/4)/\beta\), and every optimal cut bisects \(S_\beta\). For \(\beta<\beta_*\) the minimizer is the apex half-area sector, for \(\beta>\beta_*\) it is a half orthogonal lens at either outer corner, with the straight limiting cut at \(\beta=\pi\). At \(\beta=\beta_*\) both types attain equality. Choices are interpreted up to null sets and complement.

**Proof.** Strict concavity of \(F_\beta\) and \(F_\beta(0)=0\) imply \(F_\beta(u)/u>F_\beta(v)/v\) for \(0<u<v\le\beta/4\), by writing \(u\) as a strict convex combination of 0 and \(v\). Thus a ratio minimizer has \(m=\beta/4\), and the equality cases in [2834][profile] give the listed cuts. \(\square\)

In particular, \(h_\beta=2\sqrt2\) for \(0<\beta\le\beta_*\), and it then strictly decreases to \(4/\pi\) at \(\beta=\pi\). At the switch the left angle derivative is zero and the right angle derivative is strictly negative: on the lens side write \(m=\beta/4\), giving derivative \((m/r-G(m))/(4m^2)<0\) by \(2m<rG(m)\).

No claim about the absolute Cheeger ratio, larger sectors, or a ten-label minimizer follows from these calculations. The supplementary Python checker uses SymPy for the identities and transition coefficients; the arguments above identify the optimizer and prove the limits.

[profile]: https://github.com/blakestone-x/math/blob/569620978b97e89f15c08d14c03cbc54c51dce51/Square-Partitions/convex-circular-sector-relative-profile-2834/theorem.md
