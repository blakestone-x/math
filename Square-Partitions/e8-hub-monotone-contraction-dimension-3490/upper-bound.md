# Explicit rank-22 monotone contraction of E8 plus unit-radius hub
December 17, 2026. This upper-bound companion gives a nontrivial monotone contraction of the 240 unit-normalized E8 roots and their labeled hub into affine dimension 22. The companion lower bound gives dimension at least 14; neither proof determines the least dimension. These are geometric distance statements, not Gaussian perimeter claims.

In a signed orthonormal frame \(e_1,\ldots,e_8\), the 240 normalized E8 roots consist of the 16 vectors \(\pm e_i\) and the 224 vectors \(\frac12\sum_{i\in I}\sigma_i e_i\), with all 16 signs on each of 14 supports \(I\) of size four. For example, obtain the frame by \((\widehat e_{2j-1}\pm\widehat e_{2j})/\sqrt2\) from the usual D8-plus-parity-halves model. The supports are the six choices of two complete two-index blocks, and eight choices of one index from each block with even minus-basis parity. Distinct supports intersect in two indices or are complementary (seven complement classes \(g\)). The zero hub remains fixed.

In seven additional coordinates take vectors \(U_g\) with Gram \(\gamma^2(I+2J)\), and in another orthogonal seven-space take orthonormal \(f_g\). Both are perpendicular to the eight frame directions. Put
\[
 e_0=\frac{\sum_g U_g}{\|\sum_g U_g\|},\qquad
 A=e_0\cdot U_g=\gamma\sqrt{15/7},\qquad
 B=\sqrt{1/4-\gamma^2}.
\]
For small \(\gamma>0\), there are \(a,b>0\) with \(a^2+b^2=1\) and \(aA+bB=1/2\), choosing the solution with \(a=O(\gamma)\). Indeed the form takes value \(B<1/2\) at \((0,1)\), and \(\sqrt{A^2+B^2}>1/2\) at its normalized nonnegative maximizer, whose first coordinate is \(O(\gamma)\). Set
\[
 p^\pm_i=a e_0\pm b e_i,\qquad
 p_{I,\sigma}=U_{g(I)}+B\sum_{i\in I}\sigma_i e_i+
                  \gamma \Big(\prod_{i\in I}\sigma_i\Big) f_{g(I)}.
\]
Axis norms are one, and mixed norms are \(3\gamma^2+4B^2+\gamma^2=1\).

The dot products are nondecreasing for **every** original pair, with equality for every old unit-distance pair:
* Two axis images with distinct coordinate labels have new dot \(a^2\), versus old 0; an opposite axis pair has new dot \(2a^2-1\), versus \(-1\).
* An axis and a half-support root have dot \(aA\) for an absent coordinate, and \(aA\pm bB\) for a present coordinate, so the old matching contact \(1/2\) is preserved and the old opposite dot \(-1/2\) increases by \(2aA\).
* In the same support with \(h\) sign differences the dot increment is \((2h-1+(-1)^h)\gamma^2\), for \(h=1,2,3,4\). It is zero exactly at the unit case \(h=1\).
* Distinct complementary supports have new dot \(3\gamma^2\pm\gamma^2\), versus old zero.
* For distinct noncomplement supports, put \(s=\sum_{i\in I\cap J}\sigma_i\tau_i\in\{-2,0,2\}\). The new dot \(2\gamma^2+B^2s\) exceeds or equals the old \(s/4\), preserving the contacts at \(s=2\).

All long pairs remain above distance one for sufficiently small \(\gamma\) by finiteness and strict baseline margin. This is nontrivial by the axis pairs and tends to the original as \(\gamma\downarrow0\). Its affine rank is exactly 22: differences of axis pairs give all eight old directions, uniform sign averages of the mixed rows give the seven independent \(U_g\), and parity-weighted averages give the seven orthonormal \(f_g\). The zero hub controls affine versus linear rank. On this particular Fourier degree-four ansatz the rank cost is real: when two noncomplement supports intersect, their independent exterior signs vary the two parities independently even in unit-contact rows, forcing separate feature directions between the seven complement classes and the prescribed cross-center dot. A different construction is needed to approach the lower endpoint of the interval.
