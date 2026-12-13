# Internal reviewer report: innermost unit circle (2104)

**PASS** at the stated center tie, n≥19, three positive radii and selected center, first radius equal to minimum and next gap ≥√3 times minimum. The earlier ≥2-gap case uses 2060. I checked the following frozen files (SHA-256):

```
6cc61c330e2724e588a077745fdb0dd8580d49cf10e5ddbb570cd2e870cd07b1  theorem.md
092c4846758653c160e0eae05dc197c889c056bb640e100ccbf6134371731783  verify.py
e0a9acd24112d06d68f7319bb3c533995ee0872324bf40521527d0652b853553  replay.txt
66c369636c85c9b032de2d0957f33b5b6705b57e41b1de9b24fc443be4a14858  concatenation in this order
```

The pooled bound E(1)+E(y)≥2s+4 below √3 properly allows all c center contacts and only c own low pairs on C; it does not require E(1)>s. Since active own low contacts use consecutive gaps, a pooled triple consists of both mixed contacts with at most one own contact. Equation (5) is the cosine difference. The minus possibility in (6) would give (y²−1)/y ≥ (q/p)y, excluded even at √3. For z=1, any double supplies the other radius ratio √2; hence the remaining triple has z=y=φ. At p=v each double fixes a distinct mixed unit pair (its direction determines the original pin) while g_A≥Q and 2g_B≥Q leave Q≤2(e−2). At p=u the reverse sign of the mixed unit is missing every other pooled contact. In particular α=2γ would require y≤2(1−√3y/12)<y. These are two different valid charges.

For e≤1 the signed arguments reused from 2093 apply to the active pair with no intermediate low labels, independently of t>1 there; only the pairwise angular tests and (5) with t=1 and G<Y are used. For e≥2 the C angular gaps force a hexagon subset. The r losses in the active own count come from disjoint strings of directed gaps at aligned B sites, including a full turn for a singleton alignment. Without mixed units the necessary s−2 mixed √3 pairs are incompatible with both 2σ>α and 2σ≤α, without assuming δ≤1. In the no-alignment equality count four doubles are necessary, each paid by its own reverse sign. Every own √3 gap carries exactly one double; a pair of consecutive own unit gaps would give the forbidden subunit chord. Eight possible gaps below 37° cannot close.

For radial interference c=3 the pooled argument through (7) only needs strict combined excess and a √3 excess. For c≥4 the small-δ separation removes AC even at two. Own and mixed angular widths on the closed interval [√3,2] then permit only the two known lengths. The injection at angle β uses a sign toward the target, because 0<60°−β<β; it charges at most 2(c−e) contacts. Equality requires c=4,e=2,r=c and saturation at all B own signs. A chord at either length must use a consecutive gap (two unit steps would give an excluded intermediate length), so the aligned neighboring C rays at 60° are impossible: neither one B gap nor two fit.

The isolated Python replay matched exactly: 1,020 angular comparisons with minimum slack 56 hundredths of a degree, 3,520 radial/sign assignments and 2,185 population rows. These are diagnostics rather than an exhaustive planar search.

Signed: structural referee, audit-effective lane.
