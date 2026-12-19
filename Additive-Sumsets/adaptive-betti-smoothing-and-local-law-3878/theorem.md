# Adaptive cusp smoothing and averaged Ramanujan discrepancy

Let \(\boldsymbol\beta_b\) be the ordinary Betti vector in the ordered primitive \((d+2)\)-mark fixed-degree ensemble; \(\boldsymbol\beta\) denotes its Haar limit. For \(d=2\), every \(\varepsilon>0\) gives
\[
\|\mathcal L(\boldsymbol\beta_b)-\mathcal L(\boldsymbol\beta)\|_{\rm TV}
 =O_\varepsilon(b^{-25/256+\varepsilon}).
\]
Hence for all integer degrees, \(N_b\to\infty\) and \(N_b\le b^{25/512-\varepsilon}\) with any fixed \(\varepsilon>0\) imply
\(\Pr(G_b=N_b)\sim12/(\pi^2 N_b^2)\) by 3866. In any fixed dimension \(d\ge3\) the same adaptive smoothing gives
\(\mathrm{TV}=O_d(b^{-1/[8(4d^3+1)]}\log(2b))\), using the existing EHL comparison. No middle-scale law outside these ranges, or median at every degree, is implied.

## Adaptive geometry and bad-wall mass

Use the exact lift and intrinsic finite displacement sign lemma of [3877](../quantitative-betti-and-moving-local-generator-law-3877/theorem.md), now retaining the two parameters independently. Let \(r=\min(1,\lambda_1(L))\) and \(\delta=\min(p_1/b,(p_2-p_1)/b,\ldots,1-p_d/b)\) (limit coordinates in place of \(p/b\)). The last successive minimum, covering radius in the active and lifted spaces, and all contributing heights respectively have bounds \(O_d(r^{-(d-1)})\), \(O_d(r^{-(d-1)})\), and \(O_d(r^{-(d-1)}\delta^{-1})\). This is exactly the 3877 proof with the two parameters separated: the Minkowski product uses only \(r\), and the height perturbation spends a covering-radius amount divided by the minimum mark gap \(\delta\). In the sign lemma use the common transported anchor and test sets at guard radius a fixed constant times \(M=r^{-(d-1)}\delta^{-1}\). For moves of size at most \(\rho\), the least length multiplies by \(1+O(\rho)\) and \(\delta\) changes by \(O_d(\rho)\); when \(\delta>C_d\rho\), both \(M\)'s are comparable with uniform constants. Thus the Betti event is stable off (i) torus/sorted-domain walls in width \(C_d\rho\), and (ii) existence of a nonzero lattice vector of norm \(\le C_d M\) with one lift form of absolute value \(\le C_d\rho M\). This applies to the finite arithmetic lattice via the 3877 sign reconstruction on its integer mesh. No separate cusp cutoff is needed. To majorize the bad set by smoothing, enlarge the strips by \(O_d(\rho)\) and multiply the two wall constants by a fixed factor: transport changes norm by \(1+O(\rho)\), lift form by \(O_d(\rho M)\), and \(M\) by a bounded factor outside the enlarged strips. All nearby points of a bad point then lie in the enlarged set.

Both wall sets have Haar measure \(O_d(\rho^{1/d}\log(2/\rho))\) for \(d\ge3\), and \(O(\sqrt\rho\log^2(2/\rho))\) for \(d=2\). For details, use dyadic ranges \(r\asymp R=2^{-a}\), \(\delta\asymp D=2^{-j}\), \(a,j\ge0\); the first range contains all raw shortest lengths \(>1\). Independence and the Haar short-ball count bound the mass in a bin by \(O_d(R^dD)\) (the first range has mass at most one). By Siegel's formula its wall mass is also bounded, omitting the shape restriction, by the integral of \(O_d(\rho(R^{-(d-1)}/D)^d/\|F_i\|)\) over the weight band. Active form norms equal one. For each of the endpoint forms the weight integral of its reciprocal norm is \(O_d(D)\) if \(d\ge3\), and \(O(D\log(2/D))\) if \(d=2\). To prove this for \(F_{\rm end}=-x\cdot z\), use \(\|x\|\ge x_d=t\) on the ordered simplex. For \(t\le2D\), all the other \(x_i\) lie in \([0,t]\), contributing \(O(D^{d-1})\) after integration of \(t^{-1}t^{d-1}\). For \(t>2D\), a gap \(x_1\le C D\) or \(x_{i+1}-x_i\le C D\) restricts one of the \(d-1\) variables to a slice of length \(O(D)\); other variables cost \(O(t^{d-2})\). This includes the final internal gap \(x_d-x_{d-1}\) by slicing \(x_{d-1}\). Integrating the reciprocal norm costs \(O(D\int_{2D}^1 t^{d-3}dt)\). Gap \(1-t=O(D)\) costs \(O(D)\) separately. The other endpoint is a reflected copy. All these bounds hold for fixed-factor enlarged bins.

With \(k=da+j\), each bin is therefore bounded by \(C_d\min(2^{-k},\rho\,2^{(d-1)k})\), with an extra factor \(1+k\) inside the second term only for \(d=2\). There are at most \(1+k\) bins of a given \(k\). Split the sum at \(\lfloor\log_2(1/\rho)/d\rfloor\); the geometric series on both sides give the asserted bounds. The strip contribution \(O(\rho)\) is smaller. Give the raw sorted Betti event value zero outside the ordered simplex and regard it as a full-torus event. Its smoothing agrees with it outside these bad sets. Smoothing the enlarged bad set majorizes the original one pointwise; thus the Haar mass plus any smooth-test discrepancy bound controls the error on the finite population too.

## Smooth-test discrepancy in rank two without shape truncation

Smooth with the same nonnegative integral-one shape and torus kernel at radius \(\rho\) as in 3877. Derivative bounds are uniform in the event and in all lattices, including the cusp. The estimating function, after Fourier expansion in its torus variable, satisfies
\[
 \sup_L|\widehat f_h(L)|\ll_J(1+\rho\|h\|)^{-J}
\]
by bounded derivatives and repeated integration by parts in a coordinate of maximum \(|h_i|\). Keep the Hecke shape discrepancy \(O(\tau(b)b^{-25/64}\rho^{-3/2})\) from 3877: integrate first over weights, use bounded \(L^2\) derivatives through order two, apply cyclic Hecke spectral norm and the radius-\(\rho\) dimension-three \(H^2\) local evaluation. No compact support is used in that argument; smooth bounded functions with these bounded derivatives are \(L^2\) on the finite-volume quotient.

For the weight discrepancy average the absolute size of each conditional mode over the entire cyclic shape ensemble before summing. Each shape is represented by exactly \(\varphi(b)\) primitive vectors, all unit multiples of any representative. Its conditional Fourier average at \(h\) is \(c_b(h\cdot p)/\varphi(b)\); its absolute value is \(\le\gcd(h\cdot p,b)/\varphi(b)\). The numerator bound follows multiplicatively from \(c_{p^v}(a)\in\{0,-p^{v-1},p^{v-1}(p-1)\}\) according as \(\nu_p(a)<v-1\), equals \(v-1\), or is at least \(v\). Since the gcd is invariant on each unit orbit, its shape average is its average over primitive \(p\). For any divisor \(a\mid b\), the linear map on \((\mathbb Z/a)^2\) with row \(h\) has image size \(a/\gcd(a,h_1,h_2)\); propagation to the grid modulo \(b\), then conditioning on a primitive fraction at least \(1/\zeta(2)\), gives
\[
 {\mathbb E}_{p\ {\rm primitive}}\gcd(h\cdot p,b)
 \le \zeta(2)\sum_{a\mid b}\varphi(a)\frac{\gcd(a,h_1,h_2)}a
 \le \zeta(2)\tau(b)\gcd(b,h_1,h_2).
\]
For \(J>2\) estimate the remaining expected Fourier sum via the divisor expansion once more:
\[
\sum_{h\ne0}\gcd(b,h_1,h_2)(1+\rho\|h\|)^{-J}
 \ll_J \rho^{-2}\sum_{a\mid b}\frac{\varphi(a)}{a^2}
 \ll_J \rho^{-2}\log(2b).
\]
The lattice sum over \(h=ak\ne0\) costs \(O_J((a\rho)^{-2})\) for every \(a\rho\): integral counting for \(a\rho\le1\), direct absolutely summable decay for \(a\rho\ge1\). Use \(b/\varphi(b)\ll\log(2b)\); thus total weight discrepancy is \(O_J(b^{-1}\tau(b)\log^2(2b)\rho^{-2})\). This does not require shape-uniform conditional equidistribution, which generally fails in the cusp. Apply this and the shape estimate to the smoothed event and to the smoothed bad-set majorant.

Uniform preconditioning error is
\[
 O\left(\sqrt\rho\log^2(2/\rho)+\tau(b)b^{-25/64}\rho^{-3/2}
          +b^{-1}\tau(b)\log^2(2b)\rho^{-2}\right).
\]
At \(\rho=b^{-25/128}\) the first two exponents equal \(-25/256\), the third is \(-39/64\). The divisor function costs \(b^{o(1)}\). Conditioning on the sorted region uses Haar probability \(1/2\) and finite probability \(1/2+O(b^{-1})\), as before. For general dimension the EHL estimate in 3877 gives discrepancy \(O_d(b^{-1/8}\rho^{-4d^2})\); choose \(\rho=b^{-d/[8(4d^3+1)]}\) and use the higher-dimensional wall bound. All fixed constants may depend on \(d\), not \(b\) or the event.

## Prior work and exact replay

Credits: [Roberts’s 2015 outline](https://mast.queensu.ca/~ggsmith/Seminar/Winter2015/roberts.pdf) for the original distribution and continued-fraction conjectural picture; [Li–Patil–Roberts](https://doi.org/10.1080/00927872.2010.526678) for finite generating equations; [Siegel](https://doi.org/10.2307/1969027) and [El-Baz–Huang–Lee](https://arxiv.org/abs/1811.04019) for the mean-value and Hecke/quadrature inputs. This proof extends the existing 3877 range, not the classification of the exact finite local atoms. Targeted searches of primary references did not locate this adaptive smoothing rate; no priority or external peer review is asserted.

The exact regression (`node check.cjs`) replays the integer gcd-average inequality on every \(2\le b\le55\) and \(h_1,h_2\in[-8,8]\), \(h\ne0\), by explicitly enumerating primitive torus pairs (15,552 cases). This tests the arithmetic step only; the proof gives the general inequality. Independent internal audit checked the duality and weight normalizations, the compact and noncompact smoothing arguments, and the relative local limit. This is not external peer review.
