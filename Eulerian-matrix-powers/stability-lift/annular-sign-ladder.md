# Effective annular sign ladder for the ordinary Eulerian square

**Result.** The ordinary Eulerian square \(P_n(X)=\sum_{k=1}^n A(n,k)E_k(X)\) has \(n\) simple real zeros, including its simple zero at the origin, for every \(n\ge1121\). This note supplies the annular part of the proof. The other two input certificates are explicitly identified in §1. This does not claim a corresponding uniform finite cutoff for any weighted family.

## 1. Inputs and why losing one sign change is harmless

Use the shifted Eulerian notation, reversal \(U_n\), reciprocally defined saddle coordinates \(I,H\), normalized signed reference and frozen one-variable factors \(f,g\) in the [exact middle-sign companion](annular-close-interaction.md). That companion proves, uniformly at every \(v\in[\sqrt{3n}-1,n/11]\) for \(n\ge1121\), an Eulerian replacement error at most \(1/(700l)\), and an interaction error at most \(10^{-8}/l\) on truncating its cancelled signed double sum to \(|j|,|s|\le24\). The reference coordinates must be integers \(k,l\) within 1 of \(I,H\); as usual, errors and signs are for the reversal divided by \((-1)^{k+l-2}W(k,l)\).

The published [effective lower root count](https://github.com/blakestone-x/math/blob/710b0737ce224f76c6bf49a20960ca435f858075/Eulerian-matrix-powers/stability-lift/effective-positive-ladder.md), with its linked effective lower cut, supplies a \(v_-\) with \(H\in[\sqrt{n/3}-2,\sqrt{n/3}]\), fractional part of \(H\) in \([.525,.875]\), and \(|I-1-j_0|\le .35\) for an integer \(j_0\). It gives at least \(n-N_I-N_H-1\) distinct sign-changing negative roots of modulus \(<e^{v_-}\), where \(N_I=\lfloor I(v_-)-1/2\rfloor,\ N_H=\lfloor H(v_-)-1/2\rfloor\). In particular \(v_-\ge\sqrt{3n}-1\) since \(I<H\), and \(v_-<n/11\) since \(H>17\). It is not necessary to know the sign at \(v_-\).

The published [effective upper module](https://github.com/blakestone-x/math/blob/82eca3d4ec3915d7552a2793c4d46ca1ded26c65/Eulerian-matrix-powers/stability-lift/effective-modules.md) supplies 20 simple negative roots of modulus \(>e^{v_+}\), where \(v_+=n/11\). The goal below is at least \(N_I+N_H-21\) distinct sign-changing negative roots strictly between the two cuts; allowing one fewer than the nominal annular count avoids any cut-sign claim. These three disjoint root sets then provide \(n-2\) distinct nonzero sign-changing real roots. The origin is simple by the positive coefficient of \(X\). Since \(P_n\) is real of degree \(n\), the remaining one degree cannot be a nonreal conjugate pair, nor can it increase the multiplicity of a sign-changing root (such multiplicities are odd). The remaining root is therefore distinct and real; all coefficients being nonnegative and the \(X\) coefficient positive, it is strictly negative. If one happens to count \(n-1\) nonzero roots directly, the conclusion also follows.

## 2. Two further exact local sign tests

Keep the notation of the companion: \(a_j,b_s\) are the unsigned one-dimensional weights, \(\eta=\log a_1,\ \theta=\log b_1\), and \(C(j,s)=(1+s/l)^{-j}\). In particular, \(U_n\) after division by its signed reference is \(fg\) plus the finite signed interaction and the two error terms specified in §1. Define \(L(t)\) as in the companion. Let \(\widetilde L(t)=L(t)\) for \(t\ge0\) and \(\widetilde L(t)=-t(t+1)/2\) for \(t<0\).

### 2a. Sign away from either neighboring equality in both coordinates

If \(a_1,a_{-1},b_1,b_{-1}\le e^{-9/20}\), the normalized reversal is strictly positive. To see this, let \(c=\min(n/k^2,(n+1-k)/l^2)\). The elementary bounds in the companion give \(c\ge19/8\) for all allowed references. In detail \(k\le n/v+1,\ l\le(n+1)/v+1,\ p=n+1-k\ge.982n\), and the two lower bounds \(2.89/(1+1/11)^2,\ 2.89(.982)/(1+1/1121+1/11)^2\) exceed \(19/8\). When \(l\le16\) one may use \(c\ge17/5\), because \(I<H\), \(k\le l+2\le18\), and \(p\ge.982n\).

Put \(d=9/20,\ t=e^{-d},\ q=e^{-c}\). Each pair of neighboring weights has product at most \(q\), e.g. \(a_1a_{-1}=(1-1/k^2)^n\). Since \(q<t^2\), each pair has sum at most \(t+q/t\) and sum of squares at most \(t^2+(q/t)^2\). For example, if the first entry lies in \([q/t,t]\), bound the second by \(q\) divided by the first, and maximize either bound at an endpoint by convexity in the log of the first; if it lies below \(q/t\), the bound is immediate.

For the tails of either factor, \(a_j\le\exp(-d|j|+c\,\widetilde L(j))\) for \(j\ne0\), and the same holds for \(b_j\). For \(j\ge1\) this uses the companion with base \(a_1\); for \(j=-r<0\), use base \(a_{-1}\), with \(r-1\) successive adjacent-curvature penalties summing to at least \(r(r-1)/2\) after normalization. The lower estimate for \(f\) or \(g\) is one minus the neighboring sum and minus the remaining odd-index terms. Outside the 24-window their absolute sum (even with a weight \(1+|j|\)) is \(<10^{-8}\): use the one-dimensional version of §3 in the companion, \(\exp(1.5A-A(|j|-2)_+^2/19)\) in the Gaussian region and \(2(3n)^2e^{-.279n}\) outside. The checker gives the total modeled loss \(<.7848\) when \(c\ge19/8\) and \(<.691\) when \(c\ge17/5\).

For the signed interaction keep only negative contributions. The two same-sign corner terms \((1,1),(-1,-1)\), after scaling by \(l\), have total magnitude at most \(a_1b_1+a_{-1}b_{-1}\le t^2+(q/t)^2\), by Cauchy–Schwarz and the square-sum bound. Of the remaining \(|j|,|s|\le24\) cells, a nonzero term can contribute negatively precisely when \(j+s\) is even for same signs or odd for mixed signs. Upper-bound its scaled magnitude by
\[
 |js|\exp[-d(|j|+|s|)+c\,\widetilde L(j)+e\,\widetilde L(s)+m|js|],
\]
where \(e=(39/40)c,\ m=1/9\) when \(j>0,s<0\); \(e=c,\ m=1/10\) when \(j<0,s>0\); and \(e=c,\ m=0\) otherwise. Indeed \(l|C-1|\le |js|\) for same signs. The mixed-sign estimate uses \(l|C-1|\le |js|C\); when \(j>0,s=-r\), absorb \(C\) by replacing \(p\) by \(p-j\) in the negative-side log shape relative to \(b_{-1}\), paying \(-jr\log(1-1/l)\le jr/9\). When \(j<0,s>0\) simply bound \(C\le e^{|js|/10}\). This is the same cancellation as in the companion, now relative to the immediate negative neighbor. The checker gives the total scaled adverse interaction, including the two corner terms, \(<.755\) for \(c\ge19/8\), and \(<.535\) for \(c\ge17/5\). Including the two errors, the actual normalized reversal is therefore bounded below by \((.215)^2-(.755+10^{-8}+1/700)/17>0\) for \(l\ge17\); and by \((.308)^2-(.535+10^{-8}+1/700)/10>0\) for \(l\le16\).

### 2b. The middle sign with opposite frozen log phases

If the reference hypotheses hold and \(\theta=-\eta,\ .15\le|\eta|\le.70\), the normalized reversal is strictly negative.

First, these phase bounds imply \(k<I,\ l<H\). To check \(k<I\), convexity of \(1/x\) gives the trapezoidal upper bound \(\log(1+1/k)\le 1/k-1/[2k(k+1)]\). If \(k\ge I\), then \(n/k-n/I\ge\eta+\log(l/H)+n/[2k(k+1)]\), which is strictly positive since the negative terms are bounded below by \(-.70-1/9\), whereas the last term is at least \(2.89/(2\cdot1.1\cdot1.2)\). The same trapezoidal bound for \(l\ge H\) gives \(p/l-v\ge\theta+p/[2l(l+1)]>.1\), while the saddle equation gives \(p/l-v\le1/l\le.1\). Here \(p/H^2\ge .982\cdot 2.89/(1+1/1121)^2\). Thus \(\alpha=n/k^2\ge2.89,\ \beta=p/l^2\ge2.82\).

The factor with a negative log phase is strictly positive, and the one with a positive log phase strictly negative. For phase \(-h\), bound the sum of odd terms from above by \(\sum_{j\ {\rm odd}}\exp(-hj+\tfrac{141}{50}L(j))\) after retaining only the constant positive term. For phase \(+h\), divide by \(a_1\) (or \(b_1\)), retaining only its negative term and bounding the even terms by \(\sum_{j\ {\rm even}}\exp(h(j-1)+\tfrac{141}{50}L(j))\). Restrict first to \(|j|\le24\), and then use the one-dimensional tails from §2a; division by \(e^h\ge1\) does not enlarge the tail. For \(h\in[.15,.70]\) the checker partitions the interval into eleven pieces of length \(1/20\) and in each exponent uses its larger endpoint. The exact upper bounds are both \(<.995\) including room for the tails, so \(fg<0\).

As in the companion the retained \((1,1)\) interaction is \(-1/[(1+1/l)l]\), since \(\eta+\theta=0\). Bound the positive interaction cells by the same formula of the companion, replacing its phase term by \(\eta(j-s)\), the two curvatures by \(289/100\) and \(141/50\), and applying the \(39/40\) factor to the second curvature for \(j>0,s<0\). For either \(\eta\in[.15,.70]\) or \(\eta\in[-.70,-.15]\), choose the endpoint maximizing \(\eta(j-s)\) for each cell. The exact checker gives a total ratio \(<.965\) relative to the retained negative cell. The negative margin exceeds \((.035)/(1.1l)\), more than the same two interaction/Eulerian errors, proving the claim.


For this auxiliary model test the individual frozen threshold brackets need not lie inside the counting annulus. The required tails follow directly from the log shape, without evaluating new saddles. For \(j=25+r\), \(r\ge0\), the explicit sum gives \(L(25)<-82\): its 24 increments sum in magnitude to at least \(400\cdot300/(21\cdot69)>82\). All subsequent increments have magnitude \(>6\), hence \(L(25+r)<-82-6r\). Under \(|\text{phase}|\le.7\) and curvature at least \(11/4\), the positive-index term is bounded by \(\exp(-208-15r)\). The negative-index expression \(L(j)=-j(j-1)/2\) gives a stronger bound. The two tails, even with weight \(1+|j|\) and the extra multiplier \(e^{.7}\) for derivative normalization, are below \(10^{-8}\). These estimates depend only on the frozen models.

For the neighboring case of *nearly equal* frozen thresholds, the checker also gives the following elementary factor facts for \(\alpha,\beta\ge11/4\). Each factor is positive at phase \(-.15\) and negative at phase \(+.15\), by the preceding sign argument with curvature \(11/4\) and the interval \([.15,.20]\). As \(v\) increases (and phase decreases at unit speed with \(k,l\) fixed), each factor is strictly increasing for \(|\text{phase}|\le .30\). After dividing the derivative by \(e^{\text{phase}}\), its leading \(j=1\) term is one and the absolute error in the 24-core is at most
\[
 \sum_{j\ne0,1}|j|\exp[.30|j-1|+(11/4)L(j)]<.9.
\]
The direct auxiliary tail bound above applies, including division by \(e^{\text{phase}}\). In particular each factor has a unique simple zero in its \(\pm.15\) threshold bracket. If the two frozen thresholds differ by at most .30, their two model zeros have a midpoint in the \(\pm.15\) bracket about the threshold midpoint; the two log phases at that point and on each relevant comparison segment have absolute value at most .30. Both factors increase there, so their product at that midpoint is nonpositive. The close-interaction companion applies and gives a strict negative normalized sign there. The checker's integer arithmetic and outward exponential convention are the same as in that companion; run the new companion source with Node.

## 3. Order and spacing of the exact ratio-saddle labels

Use a distinct pair \(\widehat I,\widehat H\) of continuous coordinates solving
\[
 nD(\widehat I)=v+\log\widehat H,\qquad
 (n+1-\widehat I)D(\widehat H)=v,\qquad
 D(y)=\log((y+1/2)/(y-1/2)).
\]
These hats are ratio saddles; the hats used temporarily for separable one-variable peaks in the interaction companion are not used in this note. Here \(D'(y)=-1/(y^2-1/4)\), and \(0\le D(y)-1/y\le1/(11y^3)\) for \(y\ge10\), by the positive odd-power expansion.

For completeness, let \(Y(X)=D^{-1}(v/(n+1-X))\) for \(10\le X\le1.001 n/v\). Write \(h=(n+1-X)/v>10.6\); then \(h\le Y<h+1/(11Y)\le1.001h\) by the preceding expansion. The reduced saddle equation is \(F_1(X)=nD(X)-v-\log Y(X)=0\), with \(F_1(10)>0\) as in the companion, and \(F_1(1.001 n/v)<0\) since \(D(X)\le1/X+1/(11X^3)\), \(n/v\ge11\), and \(Y>1\). Its derivative satisfies
\[
 -F_1'(X)\ge .99\,n/(1.001 n/v)^2 ,
\]
since \(|Y'|=v(Y^2-1/4)/(n+1-X)^2\le1.002001/v\). This proves throughout the interval \(10<\widehat I\le1.001 n/v,\ 10.6<\widehat H\le1.001 n/v\) and uniqueness of the stated branch. At the old \(I\), the difference between its reduced reciprocal equation and \(F_1(I)\) has absolute value at most \(n/(11I^3)+1/1000\). Use \(I\ge(16/17)n/v\) and \(I>10\) to divide by the derivative bound and obtain \(|\widehat I-I|<.012\); therefore \(|\widehat H-H|\le|\widehat I-I|/v+1/110<.012\) as well.

Writing \(u=-\widehat I',w=-\widehat H'\) and \(a=n/(\widehat I^2-1/4), b=(n+1-\widehat I)/(\widehat H^2-1/4)\), implicit differentiation gives
\[
 a u+w/\widehat H=1,\qquad D(\widehat H)u+b w=1.
\]
Both \(u,w\) are positive (the diagonal and cross bounds give positive numerators and determinant), and \(u<1/a<.36,\ w<1/b<.36\) since \(v^2/n\ge2.89,\ n+1-\widehat I\ge.982n\). An event of either family is a half-integer crossing of its ratio saddle; an event of the \(\widehat I\) family at label \(k+1/2\) will use lower integer \(k\), and similarly use lower integer \(l\) for the \(\widehat H\) family. Same-family events are at least \(1/.36\) apart. For adjacent labels \(h+1/2\) with \(h\ge9\), the event residuals
\[
 nD(h+.5)-v-\log\widehat H(v),\quad
 (n+1-\widehat I(v))D(h+.5)-v
\]
have derivatives negative with magnitude \(>.96\), by \(u,w<.36,\ D(h+.5)\le1/h\), and \(\widehat H>10.6\). These are all labels needed by integer rounding below.

The lower floors for the ratio saddles are exactly \(N_I,N_H\), because at the selected old cut the minimum distances from the respective half-integer lattices are .15 and .025, both exceeding .012. At \(v_+=n/11\), both ratio coordinates lie in \((10.5,11.011]\). For \(\widehat H\) use the bound \(Y\ge(n+1-\widehat I)/v\), and for \(\widehat I\) use
\[
 F_1(10.5)\ge n(\log(11/10)-1/11)-\log(11.011)>0 .
\]
The endpoint floors are therefore both 10, and every event to the left of this endpoint is at least \((11.5-11.011)/.36>1.35\) from it. There are exactly \(E=N_I+N_H-20\) events, counted by family, in the open annulus. Neither cut itself is an event.

## 4. Construct strictly ordered alternating samples

List the events in the open annulus, retaining both labels if two opposite events coincide. Group successive events when the distance is at most \(1.15\). Every group is a singleton or an opposite-family pair, since two same-family events cannot be within \(2(1.15)<1/.36\); a chain of three would contain such a pair. Gaps between groups are strictly bigger than \(1.15\).

Take a sample at the midpoint of every gap between successive groups. It is at least \(0.575\) from the nearest event in each direction, from either family. This means every relevant residual at that point has absolute value at least \(0.96\cdot0.575\): the residual never crosses zero in the open interval of radius .575, the interval stays within the two cuts, and one may integrate in the direction towards the threshold. Choose \(k,l\) to be the nearest integers to \(\widehat I,\widehat H\). Their distances from \(I,H\) are less than .512. The ratio-saddle residuals are exactly the logarithms of the immediate-neighbor weights, with the expected sign for right versus left, apart from the changes \(|\log(l/\widehat H)|\le .5/(10.6-.5)<.05\) and \(|k-\widehat I|D(h+.5)\le .5/9\) when freezing. Thus all four neighbor weights are at most \(\exp(-.96\cdot .575 + .5/9)<e^{-.45}\). Test §2a gives reversal sign \((-1)^{k+l-2}\), the parity of the sum of the two event floors at that point. Use \(v_+\) itself as the last such outer sample: at \(k=l=11\) it satisfies the same four strict inequalities directly. For this calculation use \(\log(1+1/11)<1/11\), \(\log(1+1/11)>1/12\), \(\log(1-1/11)\le-1/11-1/(2\cdot121)\), and \(\log11<2.4\). Its sign is positive, agreeing with the endpoint floors.

For a paired group at ideal coordinates \(v_I,v_H\) with labels \(k+.5,l+.5\), consider the frozen thresholds
\[
 T_I=n\log(1+1/k)-\log l,\qquad T_H=(n+1-k)\log(1+1/l).
\]
The shifts \(T_I-v_I=\log(\widehat H(v_I)/l)\) and \(T_H-v_H=(\widehat I(v_H)-k)D(l+.5)\) are both strictly between 0 and .10. Indeed \(\widehat H(v_I)-l,\ \widehat I(v_H)-k\in[.5-.36\cdot1.15,\ .5+.36\cdot1.15]\subset(0,.9141)\) and \(l\ge10\). In particular the frozen thresholds differ by at most \(1.25\). If they differ by at least .30, at their midpoint the log phases are exact opposites of magnitude between .15 and .625, so use §2b. If they differ by less than .30, use the midpoint of their two model zeros from §2b, with the strict negative sign instead coming from the close-interaction companion. For either choice the sample lies within .25 of the ideal midpoint, with a possible *downward* displacement of only .15 (the frozen shifts are positive). It lies within \(.575+.25\) of each event; hence its references differ from the old \(I,H\) by at most \(.5+.36(.575+.25)+.012<1\). The same holds at the frozen midpoint and throughout its \(\pm.15\) model bracket. This verifies the reference hypotheses for the middle sign, and the \(11/4\) curvature at the frozen midpoint for the close case is just §4 of the companion. Since n,k,l are fixed across that test, the latter curvature bound is constant throughout the model bracket.

Every paired-group middle sample is strictly between its neighboring gap samples when those exist, because the neighboring gap sample is at least .575 beyond the nearer event, whereas the middle displacement from the ideal midpoint is at most .25. For the last group, the middle lies below \(v_+\) by the \(1.35\) separation just proved. For the first group, even if there is no initial gap sample, if it is a pair then both ideal events are above \(v_-\), and its \(I\)-event is at least \((.15-.012)/.36\) above \(v_-\). Its ideal midpoint is therefore at least half that distance, \(>.19\), above \(v_-\); the .15 possible downward shift cannot reach the cut. A pair that would straddle the lower cut if the earlier event were included is not a pair in the **open-annulus list**. Its one surviving event is treated like all first singletons, with no demand placed on the cut sign or on the omitted earlier event.

For a singleton, the two consecutive outer signs flanking it are opposite, because one floor changes parity. For a pair, the consecutive outer signs are equal (two floor changes) and the middle is opposite: its negative normalization gives reversal sign \((-1)^{k+l-1}\), while the floor parity immediately above the group is \((k-1)+(l-1)\) and immediately below is \(k+l\). These parities extend across their adjacent event-free gaps. Thus each fully flanked singleton gives one sign change and each fully flanked pair gives two, in disjoint intervals of \(v\). There is no initial outer sample before the first group. If it is a singleton discard its one sign change; if it is a pair, retain its middle-to-right sign change and discard only the first. If \(E=0\), there is nothing to count. This proves at least \(E-1=N_I+N_H-21\) strictly annular roots, all sign-changing, and §1 completes the proof.

**Reproduction.** The rational proof replay in [the companion JavaScript](verify_annular_sign_ladder.js) checks both outer-sign parameter bins, the one-variable bracket and derivative estimates, and both moderate midpoint orientations. Run it using Node; it requires no finite Eulerian triangle or row input. Also replay the [close-interaction certificate](verify_annular_interaction.js), which provides the main uniform tail and coalescence estimates on which this proof depends.
