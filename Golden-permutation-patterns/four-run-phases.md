# Eventual optimum phases for four increasing runs

A phase \(\pi\) means the length-\(n\) prefix of the periodic word \(\pi\pi\pi\ldots\) on colors 1 through 4. Read the colors in numeric value order, then recover the ordinary permutation by listing the values colored 1, then those colored 2, then 3, then 4, each list increasing. Write \(n=4m+d\). The exact optimal phases for sufficiently large \(m\) are:

| \(d\) | Optimal phase or phases |
|---:|:---|
| 0 | **4321** |
| 1 | **2413** and **3241** |
| 2 | **3241** |
| 3 | **1324** and **3241** |

By the eventual-cycle theorem for every fixed number of increasing runs, this is also the complete eventual optimizer classification among permutations with at most four increasing runs. We do not identify the first size where each ranking applies. Finite rankings need not agree with the eventual ones.

## Period budgets

Let \(r(i)\) be color \(i\)'s position in the phase. A nonempty color word \(w\) is a subsequence of the \(4m+d\)-letter host exactly when
\[
 \operatorname{wd}_r(w)+[r(w_{\rm last})>d]\le m.
\]
Here \(\operatorname{wd}\) counts weak descents of consecutive phase ranks: the earliest end index is \(4\operatorname{wd}_r(w)+r(w_{\rm last})\), since the positive cyclic phase-distance increments telescope.

Let \(D\) count all distinct host subsequences, including empty. It is phase-independent. Let \(B_i\) count the words lacking \(i+1\cdots i\), \(1\le i\le3\), including empty, and let \(B\) count their union. Precisely the other subsequences encode canonical four-run patterns, injectively. Indeed, reading a pattern's values in numeric order and coloring them by their maximal increasing runs gives its unique run-color word. Let \(R_j\) count the distinct patterns with exactly \(j\) maximal runs. The total score is \(D-B+R_3+R_2+R_1\).

We calculate the first-order loss from \(D\). Let \(t>1\) solve \(t^3=t^2+t+1\), put \(\rho=t^{-3}\), and let \(\beta=\rho^{-1}\). For an order \(o\) on three colors, let \(D_o(i,j)\) be its weak-descent flag from \(i\) to \(j\), and let \(M_o(z)_{ij}=z^{D_o(i,j)}\). At \(z=\rho\), this positive matrix has eigenvalue 1 with right vector \(u_i=t^{-(r_o(i)-1)}\) and left vector \(v_i=1/u_i\), where \(r_o(i)\) is the rank within the three colors. This follows by comparing consecutive rows and using \(2-\rho=t\). The matrix \(P_o(i,j)=M_o(\rho)_{ij}u_j/u_i\) is stochastic with uniform stationary measure. Put
\[
 \mu=\tfrac13\sum_{i,j}P_o(i,j)D_o(i,j)>0.
\]
It is independent of the order \(o\). Differentiating the simple Perron eigenvalue, with \(v^Tu=3\), gives coefficient \(u_i v_j/(3\mu)\) for \((1-z/\rho)^{-1}\) in \((I-M_o(z))^{-1}_{ij}\). There is no other singularity on \(|z|=\rho\): equality in the entrywise triangle bound requires all terms in each row to align, and a diagonal entry already forces the argument of \(z\) to be zero. One-stage transfer coefficients are thus \(O(\beta^m)\). Restricted to at most two colors, the transfer is subcritical at \(\rho\) (the two-color determinant is \(1-3z+z^2\), whose smaller root exceeds \(\rho\)).

All leading constants below use the common factor
\[
 C=\frac1{9\mu^2(1-\rho)}.
\]
The final factor converts exact budgets into budgets at most \(m\). A double pole contributes its \((1-z/\rho)^{-2}\) coefficient times \(m\beta^m\), to first order.

## Four-run deficit

For \(B_i\), let \(a=i,b=i+1\), and split a word at its first \(b\). The prefix omits \(b\), and the suffix starting at \(b\) omits \(a\). Both parts use three-color transfers. Words omitting \(b\) altogether or having an empty prefix contribute only \(O(\beta^m)\). At the join and at the terminal penalty use
\[
 \sum_{j<k}t^{j-1}+\rho\sum_{j\ge k}^{3}t^{j-1}=t^{k-1}\qquad(1\le k\le4).
\]
The first unrestricted right-vector sum is \(1+t^{-1}+t^{-2}=t\). The first \(b\) in the suffix has rank \(r(b)-[r(a)<r(b)]\) in its alphabet, and the suffix has \(d-[r(a)\le d]\) colors in the final partial period. Multiplying the two transfer residues gives
\[
 \frac{|B_i|}{C\,m\beta^m}\longrightarrow
 t^{\,d+1+[r(a)<r(b)]-[r(a)\le d]}.
\]
Pairwise intersections of missing conditions are \(O(\beta^m)\): keep the flag for having seen the higher color of each forbidden pair. In each stage both conditions exclude one color apiece. They can exclude the same color in just one stage, when the pairs share a color and one flag has switched but not the other. Therefore every transfer product has at most one three-color stage, giving only a simple pole. Write \(b_{\pi,d}\) for the sum of the three displayed powers.

## Three-run patterns and a change point

To lift a canonical three-run word to four host colors, merge some adjacent host colors \(i,i+1\) into its run \(i\). Within that run it uses the smaller host color first and the larger later in numeric value order; the other two run colors are fixed. Thus there is at most one switch, with the constant lifts and missing colors included as endpoint cases. The description is exhaustive because a used increasing host block cannot straddle a true descent of the target, and the host blocks assigned to each run can be grouped consecutively, assigning unused blocks arbitrarily.

Normalize the two 3-color cyclic orientations to \(+=123\) and \(-=132\), both anchored at color 1. The host order on either side of a switch is a rotation of one of these. For a rotation, let \(\theta(i)=1\) if \(i\)'s normalized rank is before the rotation's first color, and 0 otherwise. Rotating ranks changes the weak-descent count of a word by \(\theta(\text{first})-\theta(\text{last})\).

Fix target endpoints \(X,Y\), and a direction \(a\to b\) between **different** normalized orientations. For a merge giving this direction, let \(p_a,p_b\) assign the host phase ranks before and after the switch; let \(\theta_a,\theta_b\) be their rotation flags. At a cut crossing target colors \(x,y\), the extra budget beyond the normalized transfers along the prefix and suffix is
\[
 \kappa(x,y)=
 \theta_a(X)-\theta_a(x)+\theta_b(y)-\theta_b(Y)
 +[p_b(y)\le p_a(x)]+[p_b(Y)>d].
\]
For each \(X,Y,x,y,a,b\), minimize this over all merges with the direction. A cut is a valid lift for every eligible merge; in particular different cuts may use different merges. Set \(\delta(i,j)=D_a(i,j)-D_b(i,j)\) and \(k(i,j)=\kappa(i,j)-D_b(i,j)\). If \(S_j\) sums \(\delta\) on edges strictly before edge \(e_j\), that cut's budget is \(D_b(\text{whole word})+S_j+k(e_j)\), with \(D_b\) summed over edges.

Choose the **earliest** minimum cut of this direction so each target word counts once. Relative to the chosen edge \(x\mid y\), earlier cuts must have strictly larger budget and later cuts at least that budget. Read the prefix outward backward from \(x\), starting reward 0 and adding \(-\delta(j,i)\) on a move \(i\to j\). After the move require \(S>k(x,y)-k(j,i)\). Read the suffix forward from \(y\), starting reward \(\delta(x,y)\) and adding \(+\delta(i,j)\). Before such a move require \(S\ge k(x,y)-k(i,j)\). These are exactly the earliest-minimizer tests.

## Coefficient of the change-point count

At \(z=\rho\), the left outward chain uses the transpose of \(P_a\), the stationary time reversal, and the right uses \(P_b\). Let \(p_L,p_R\) be the probabilities of surviving the respective tests forever, with the initial states and rewards just given. For fixed \(X,Y,x,y,a,b\), its normalized leading coefficient is
\[
 \rho^{\kappa(x,y)}\frac{u^a_X}{u^a_x}\frac{u^b_y}{u^b_Y}p_Lp_R.
\]
To justify this coefficient, first truncate the tests to the first \(\ell\) edges outward on each side. A tested finite segment followed by an unrestricted continuation has a rational transfer. Terms with either side shorter than \(\ell\) have at most a simple pole. For the other terms, multiply the finite path weight by the terminal transfer residue. The intermediate \(u,v\) factors cancel and leave \(u^a_X/u^a_x\) times the left Markov probability through \(\ell\), and \(u^b_y/u^b_Y\) times the right probability. Multiplying gives the displayed double-pole coefficient with finite survival probabilities.

The error from ignoring later tests is uniformly \(O(\eta^\ell m\beta^m)\) for some \(\eta<1\). Indeed, at a violating edge the accumulated reward on that side is bounded above by a constant depending only on the finite \(k\) table. For an outward segment through such an edge, the sum of weights at \(\rho\) is bounded by a fixed constant times the sum of weights tilted by \(\rho^{S/2}\). The tilted transfer is the entrywise geometric mean of \(M_a(\rho),M_b(\rho)\), or its transpose. It has spectral radius strictly below 1: Cauchy–Schwarz applied to the positive vector \(\sqrt{u^a_i u^b_i}\) bounds its image by that vector, strictly in some row because the two orders differ; positivity propagates strictness to every row after one more step. Therefore the weighted mass of such violating segments of length exceeding \(\ell\) is \(O(\eta^\ell)\). Concatenating the remaining unrestricted extension, whose coefficients are \(O(\beta^m)\), bounds the one-side coefficient error by \(O(\eta^\ell\beta^m)\). Convolution with the other side and the fixed boundary shift gives the claimed error. Passing \(\ell\) to infinity proves the leading coefficient for the actual infinite tests.

Sum the displayed coefficient over boundary colors, target endpoints and directions; denote the sum by \(g_{\pi,d}\). It is the leading term for \(R_3\), for the following reasons.

* A same-orientation merge or a no-switch lift can change a normalized whole-word cost only by bounded endpoint and cut data. Those words contribute \(O(\beta^m)\).
* For a word feasible in both opposite switch directions, choose a witnessing cut for each. Between the cuts both costs use the same normalized order, and outside they differ. Use a variable for the **sum** of the budgets, which is at most \(2m\). The middle transfer is \(M_\pm(z^2)\); the outer ones are subcritical geometric-mean transfers at \(z=\sqrt\rho\). Summing over all witnessing cuts and finite choices of boundary letters yields only simple poles on the circle \(|z|=\sqrt\rho\), so the cumulative overlap is \(O(\beta^m)\).
* Noncanonical target words miss an adjacent inversion. Split at a boundary separating the lower-colored and higher-colored occurrences for that missing inversion. Together with the switch this partitions the word into finitely many stages, each over at most two colors. Their transfer products are subcritical at \(\rho\). Thus counting only canonical target words does not change the leading term. Also, patterns with at most two runs can lift with at most three host-color switches within their runs. Between switches they use at most two host colors, so the same subcritical transfer bound gives \(R_2+R_1=o(m\beta^m)\).

Combining the pieces gives
\[
 D-S_\pi(4m+d)=C\,(b_{\pi,d}-g_{\pi,d})\,m\beta^m+o(m\beta^m).
\]

## Exact survival probabilities and signs

In either outward chain the reward steps are in \(\{-1,0,1\}\) with exactly one edge causing \(-1\), because the normalized orders differ only on the two edges between colors 2 and 3. The drift is positive: in the right chain the stationary flows at the \(+1,-1\) edges are respectively \(1/(3t),1/(3t^2)\); in the reversed left chain the same holds. The positive function \(h_i=u^a_i/u^b_i\) makes \(\rho^S h_i\) harmonic in either chain, directly from tilting its transition matrix from one order to the other.

Write each test as a lower threshold on the **prior** reward and let \(L,H\) be the minimum and maximum thresholds. Below \(L\) survival is zero. Above \(H\), all transitions are allowed until the chain hits \(H\). The arrival state \(i_-\) at this downcrossing is fixed. Stopping the harmonic process at the first hit gives
\[
 \Pr_{i,S}(\text{hit }H)=\rho^{S-H} h_i/h_{i_-}.
\]
Indeed the stopped process is bounded, and on paths without a hit its value tends to zero by positive drift; at a hit its value is \(\rho^H h_{i_-}\). The survival probability above \(H\) is therefore \(1-\Pr(\text{hit }H)(1-s_{i_-}(H))\). In the finitely many states with \(L\le S\le H\), the survival probability is the sum over allowed moves of their transition probabilities times their destination survival probabilities. The two boundary formulas reduce this to a finite linear system.

The [checker](verify_four_run_phases.js) solves these systems exactly in \(\mathbb Q(t)\) and verifies comparisons using a rational isolating interval for \(t\). It gives these exact normalized leading losses and gaps to the next distinct coefficient:

| \(d\) | Minimum \(b_{\pi,d}-g_{\pi,d}\) | Smallest gap to another phase |
|---:|:---|:---|
| 0 | \(3t\) | \(2t^2-3t-1>0\) |
| 1 | \(2-2t+3t^2\) | \(t-1>0\) |
| 2 | \(2+4t+t^2\) | \(t+1>0\) |
| 3 | \(1+3t+5t^2\) | \(2+t-t^2>0\) |

Run the checker with Node; it reports all 24 exact coefficients per remainder as rational polynomials of degree at most two in \(t\). The paired minimum phases at remainders 1 and 3 are related by reversing the ordinary permutation and complementing its values, which preserves every pattern count and induces color-word reverse-complement. Thus the tied phases have exactly the same score, not just the same leading loss. The positive gaps establish the eventual optimizer table.
