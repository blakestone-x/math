# AP4 crossings: five two-old-hit profiles at an arbitrary endpoint

Normalize the diameter to one. Let \(O\) be a degree-four diameter vertex, with four equally spaced unit neighbors on an open arc of angular length less than \(\pi/3\). Write \(2u\) for the angular step, \(0<u<\pi/18\), and \(S_j=4\sin^2(ju)\) for the three squared nonunit chord levels \(j=1,2,3\). Let \(P\) be one endpoint of a true crossing, written in its own **near-to-far** anchor order, and number those four slots \(i=0,1,2,3\). There is no reflection assumption.

**Proposition.** There are at most two old nonunit hits \(PA_i^2=S_j\). When there are two, their possible slot placements are contained in this table:
\[
\begin{array}{c|l}
\text{ordered old labels}& (i,l)\\ \hline
(S_1,S_2)&(0,2)\\
(S_1,S_3)&(0,3)\\
(S_2,S_3)&(0,2),\ (0,3),\ (1,3).
\end{array}
\]
If \(P\) also contacts the far anchor, only \((S_2,S_3)\) at slots \((0,2)\) remains, and necessarily \(u>\pi/24\). These are necessary profiles; the table does not assert that all rows are attained.

**Proof.** The point \(P\) lies strictly beyond the near end of the arc, and has radius \(0<r<1\). Let \(\theta\) be the increasing angular deviation from its ray to an anchor as we traverse the arc. Distance at most one gives \(0<\theta<\pi/2\). The virtual unit chord angle \(\lambda=2\arcsin(|P-A|/2)\) satisfies
\[
 \cos\lambda=\tfrac{1-r^2}{2}+r\cos\theta=A+r\cos\theta,
 \qquad
 \lambda'=\frac{r\sin\theta}{\sin\lambda}.
\]
In particular
\[
 \sin^2\lambda-r^2\sin^2\theta
 =2A(1-\cos\lambda)+A^2>0.
\]
The ambient arc between the anchors also gives \(0<\theta<\pi/2\) and positive \(\lambda<\pi\), since the same expression increases monotonically along that arc between the feasible endpoint values. Thus \(0<\lambda'<1\) there. If \(S_j\) and \(S_k\) occur in slots \(i<l\), respectively, then \(k>j\) and integration yields
\[
 2u(k-j)<2u(l-i).
\]
Three old nonunit hits would require two slot gaps each at least two, but the whole slot span is three.

To discard additional placements, use
\[
 |P-A|^2=(r-\cos\theta)^2+\sin^2\theta.
\]
At slot \(i\), \(\theta>2iu\). For \(i\ge2\), this gives \(|P-A|>\sin4u>2\sin u\), since \(\cos u,\cos2u>1/\sqrt2\). So \(S_1\) cannot occur at slots two or three. At slot three we also have \(|P-A|>\sin6u>2\sin2u\), because writing \(s=\sin2u<1/2\) gives \(\sin6u=3s-4s^3>2s\). Thus \(S_2\) cannot occur at slot three. Combining these restrictions with \(k-j<l-i\) gives exactly the five retained patterns.

For a far contact the last virtual chord angle is \(\pi/3\), and an old nonunit hit \(S_j\) at slot \(i\) must satisfy
\[
 \pi/3-2ju<2u(3-i).
\]
Since \(u<\pi/18\), this implies \(j>i\). Slot three is already occupied by the unit contact, so only the first and third rows' \((0,2)\) possibilities could have survived; \(j>i\) at slot two removes \(S_2\) there. Finally with \(i=2,j=3\), the displayed inequality gives \(u>\pi/24\). \(\square\)
