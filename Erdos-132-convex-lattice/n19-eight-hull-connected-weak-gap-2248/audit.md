# Independent internal audit: connected weak-gap octagon (2248)

**PASS**, scoped to the stated theorem. I had no input to the proof of 2248. I checked the exact files and reproduced the author's replay byte for byte. This is an internal mathematical and computational audit, not formal verification, external review or a priority claim.

SHA-256:

* theorem.md: `b329f6fcd038825e5885ae8b43de294d66afe8b86990268af15b444c9ddfcb3b`
* verify.py: `3eafea835a8013430a0287539d43847bc8ab15c825f5edcb69eaf5707f712d56`
* replay.txt: `54e3a49738ec18774e4a3a16466cf763823c5bb9196f4772f51db6bfbefa41be`
* raw concatenation in sorted filename order: `87ce218032169729a9fd15547d58259993319ec28c1ba0a6dd1d0f7fe9450132`.

## Scope checks

I checked the cited local theorem statements at `b325f0404e6f720f4af1b2ff3be8e2cc78792812`. The 1016 reduction supplies exactly nine distances under failure; 2199 gives a forest. The 1323/1353/1324 implications leave all eight strict vertices active: both ends of any inactive unit pair are exposed by unit disks centered at each other, impossible with at most one inactive vertex. Thus the other **eleven** sites are diameter isolates with no mutual unit pairs, even if some are on open hull edges. The connected active graph is an eight-site tree with seven diameter edges. Result 1411 really gives at least four marks; the extremal leaf chord excludes the star. Results 2191 and the corollary of 2237 apply to graph diameters three and four, including extra pendants. A five-edge path has a matching of three diameters. The direction pigeonhole and forest exchange give \(D\le1/(\sqrt3-1)\), hence \(D(D-1)<1\).

## Enumeration and support budget

[Independent checker](independent.py) decodes all \(8^6\) labeled Prüfer words. It uses opposite side tests on the four-element subsets, actual tree distances and direct mark enumeration before quotienting. Run `python3 -IB independent.py` and compare with [independent.txt](independent.txt). There are 80, 40 and 8 labeled crossing trees of graph diameter at least five in retained orders 6, 7 and 8. The respective dihedral counts are 6, 3 and 1. The numbers of admissible mark sets per representative are 32, 64 and 128 at these orders. No seam is eligible. Only the stated path orbit attains seven, with its unique simultaneous seven-mark orbit. I checked the closing gap and the path-step identities directly.

Short-arc clipping makes the omitted centers redundant strictly. In the two-mate test the interpolation formula gives \(FZ^2=(1-l)^2D^2+lRZ^2>1\) and \(FV^2\le1-l+l^2D^2<1\); the equality at R disappears upon moving toward a strict feasible point. This ensures positive arcs. Connected clipping and strict interior feasibility exclude a third tight normal, and reverse normals give the retained cyclic order. Hence the two ordinary gaps can support at most two doubles altogether. A seam span is strictly less than one, so the nearer common contact is strictly closer than w to its pivot, excluding it even at \(m=w\). With no cuts, \(e+11-i+j\ge20\) forces \((e,i,j)=(7,0,2)\).

## Rotation

On the alternating orientation the tail list changes from 6 down to 2, the head list from 2 down through 0 to 6 modulo eight. Along the appended half-turn these occupy opposite arcs of the original chord, so the signed heights keep every intermediate direction strictly on the same side. Every turn is in the backward sense by strict convex order. Each of the first six has chord below one on radius D; even the two appended transitions have radial lengths D and one and an opposite side below one, hence turn below \(\pi/3\). There is no wrap in the six-turn sum.

Expanding \(|1-e^{i\alpha}+e^{i(\alpha+\beta)}|^2\) gives the three-step formula. Differentiating its subtracted factor gives the positive sign of \(\cos(\alpha+\beta/2)\) and its reflection. Equal successive window lengths imply equality of turns at spacing two. Grouping the six-step chords into consecutive pairs gives the stated common positive factor, so equality implies equal turns. The circular chord equality then reduces to \(2\sin(3\tau/2)=1\), since \(0<6\tau<\pi\). The unique solution is \(\tau=\pi/9\), giving step four modulo nine, relatively prime to nine. The eight active sites therefore form a regular nonagon minus one vertex. Result 2224 applies to exactly that endpoint set with arbitrary diameter isolates; no assumption on additional rings or a prescribed fourth distance is needed.

The complementary strict gap and other hull sizes are outside this verdict.
