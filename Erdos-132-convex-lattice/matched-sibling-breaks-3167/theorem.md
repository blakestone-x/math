# A supported boundary break for matched sibling runs on a six-path with a cut (3167)

**Abstract.** When two leaves in a run of minimum chords are matched to supported isolates, the partners must lie on the unit circle of the common pivot. The intervening supported boundary cannot take only minimum steps: the two angular grids do not agree. Charging these breaks, together with unmatched leaves, pays for every minimum chord among the active sites. In particular a cut and no pins give two rare distances at every order at least nineteen on the indicated diameter trees.

Let \(S\) consist of \(n\) distinct planar sites, with the two greatest distinct lengths scaled to \(D>1\) and one. Write \(m\) for its minimum distance, \(\sigma=D-1,\ p=D^2-1\), and \(\mu(r)\) for the number of unordered pairs of length \(r\). A distance is rare if \(\mu(r)\le n\). Active sites \(A\) have diameter mates. The other sites, called isolates, split into \(B\), those having a unit partner anywhere in \(S\), and \(I\), the pins without a unit partner. A cut is a unit pair of isolates.

Suppose the diameter graph apart from isolates is one tree with retained path \(P_0,\dots,P_5\): at every pivot only the diameter mates strictly between the extreme mates in their fan are suppressed, all being true leaves. Write \(u\) for their number, so \(a=|A|=6+u\). A selection at \(P_j\), \(1\le j\le4\), is an isolate unit from both \(P_{j-1},P_{j+1}\); its displacement is its distance to \(P_j\).

**Boundary theorem.** Assume \(n\ge25\), there is a cut, \(\mu(1)>n\), and **every selected displacement equals \(m\)**. There is then at least one selection, and \(m>\sigma\). Write \(k\) for the number of active–active minimum pairs, \(M\) for the number of active–\(B\) minimum pairs, and \(H\) for the number of sides longer than \(m\) in the convex polygon on \(B\). Then
\[
                        k\le (a-M)+H.                         \tag{1}
\]
In particular at most \(a+|B|\) **original** minimum pairs avoid the pins. No bound is asserted here on the additional pairs incident to pins.

**Rarity corollary.** For \(n\ge19\), a connected retained six-path with a cut and **no pins** gives two distinct rare distances. This has no bound on the number of lengths. In fact [3136][3136] gives the small orders \(19\)–\(24\), and [3145][3145] forces every selection in a putative failure to have displacement \(m>\sigma\). The diameter is rare by the tree hypothesis, so \(\mu(1)>n\) and \(\mu(m)>n\) would be necessary. The boundary theorem contradicts the latter when \(I=\varnothing\).

## 1. Original geometry and counting

Use the original incidence facts in [1960][1960] and [3136, §2, formula (2)][3136], before any palette assumption. With \(i=|I|\), \(b\le4\) selected pivots, \(g\ge1\) cut components on cut endpoints, and \(e\ge0\) the total missing switch and outer-arm units, we have
\[
                         u+i+g+e\le b.                          \tag{2}
\]
In detail, there is one occupied jump, one tree with more than one edge and \(u\) straight-step defects. Each isolate off the cuts with two active supports uses a selected seam, since each unit edge crosses a disjoint cut and an ordinary double would have its supports on opposite sides. This gives (2) from the original unit identity. Thus \(u+i\le3,\ |B|\ge16\). In particular \(b\ge1\).

For clarity we recall the angular facts from [2265, §§1–3][2265] and the cut comparison of [2268, §1][2268]. A cut crosses every diameter, so the two parity classes of the retained path lie on opposite open sides of the cut. The five alternating vectors \((-1)^j(P_{j+1}-P_j)\) turn in one sense, through four angles \(t_j\in(0,\pi/3)\), with spans \(z_j=P_{j-1}P_{j+1}=2D\sin(t_j/2)<1\). These span inequalities also follow from the same-side half-lens of the cut. With the cut direction suitably oriented, the four turns plus the two remaining gaps to that direction and the negative first vector add to \(\pi\). Indeed the cut separates the two ordered active chains, and the alternating vectors advance along them by the diameter word, including through any intervening mates. The half-turn order is unchanged when these intervening vectors are suppressed. At each end exchanging the diameter and cut heads gives lengths at most one and hence the sum of their oriented vectors has norm at most two. Each remaining gap is therefore at least
\[
       \gamma=\arccos((3-D^2)/(2D)),\qquad
       \gamma\ge\sqrt{(D+3)\sigma/D}.
\]
The second inequality uses \(1-\cos v\le v^2/2\). Adjacent spans have product at least \(D\sigma\) by Ptolemy on three consecutive diameter edges: the outer edges cross and the three-step chord is at most one. As \(z_j\le Dt_j\), two disjoint adjacent pairs give
\[
    (4+2\sqrt{D+3})\sqrt{\sigma/D}
       \le \sum_{j=1}^4 t_j+2\gamma\le\pi,\qquad D<1.18.          \tag{3}
\]
At \(1.18\) the increasing left side exceeds \(22/7\) even with \(\sqrt{4.18}\) replaced by \(2.04\).

The near unit intersection at a selected pivot, of span \(z\) and turn \(t\), gives
\[
 \sigma<m=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}
 <w=\sqrt{D^2-1/4}-\sqrt3/2<2\sigma/\sqrt3 .
                                                               \tag{4}
\]
The other intersection misses the pivot's unit disk. The expression is strictly increasing in \(z\), so all selections have the same \(z,t\). In particular \(m<.21\), and
\(p=m^2+2m\sqrt{1-z^2/4}>m^2+\sqrt3\,m\).

The active minimum pairs join consecutive true leaves of a common mate by [2787, Theorem A][2787]; indeed \(w<2m/\sqrt3\). Each active site \(X\) has at most one isolate minimum neighbor. For any fixed mate \(T\), the unit disk at the isolate gives cosine at least \((p+m^2)/(2Dm)=\cos(t/2)\) with \(XT\), so two neighbors would have angle below \(\pi/3\) at \(X\). In particular \(M\) counts matched actives, one per minimum partner in \(B\) at that active.

All sites of \(B\) are strictly exposed among the isolates by their unit witnesses. A minimum chord in \(B\) is a hull side by the local argument in [3136, §2][3136]: the two unit outward normals differ by at most \(D+m<\sqrt3\). A skipped vertex on either side of a shortest chord sees that chord under at most \(60^\circ\), so the normal arc through that side exceeds \(120^\circ\); both sides cannot have skips. Hence the count in \(B\) is exactly \(|B|-H\).

## 2. True leaf matches on the pivot circle

We show that if a true leaf \(X\) with sole diameter mate \(T\) has a partner \(Y\in B\) at \(m\), every unit partner of \(Y\) is \(T\). The initial comparison is from [2797, §1][2797], but the six-vertex path does **not** meet its six-edge path hypothesis. We give the required short-path argument here.

Put \(Y=0,\ X=(m,0),\ T=(-h,l)\). Then \(h\ge(p-m^2)/(2m)>\sqrt3/2\). Writing \(R=|T|\le1\) gives \(|l|\le R^2/2\), by \(R^2-3/4\le R^4/4\). Suppose \(V=(v,s)\ne T\) is a unit partner of \(Y\). Then \(XV\le1\), so \(v\ge m/2>0\). Thus \(V\cdot T<R^2/2\) and \(TV>1\), forcing \(TV=D\).

In fact \(XV\le1-\sqrt3\,m/2\).

* If \(X\) is strictly intermediate in its fan, extend from \(V\) through \(X\) to the farther extreme. An additional angular interval of at least \(m/D\) is available there by separation. The chord derivative on the fan is \(D\cos(\cdot/2)\ge\sqrt3D/2\) and the full span is at most one.
* Otherwise \(X\) is \(P_0\) or \(P_5\). Take \(P_0\) by reversal. Here \(T=P_1\), and \(P_4P_5\) is disjoint from \(T,X,V\), with neither endpoint a diameter mate of \(X\) or \(V\). Indeed \(V\) is \(P_2\) or an intervening mate at \(P_1\). The chosen diameter crosses \(TX,TV\), placing \(X,V\) strictly on the same side in the active polygon. Thus the two exchange diagonals, each at most one, give \(XV+D<2\) by strict triangle inequality, as required by (4).

Substituting in \(XV^2=1+m^2-2mv\) gives \(v\ge\sqrt3/2+m/8\). This makes \(TV\ge h+v>\sqrt3>D\), a contradiction. This also rules out an isolate-only support for a matched true leaf.

## 3. The two angular grids

In each fan take the maximal runs of true leaves joined by consecutive chords of length \(m\). Only runs of at least two vertices need to be counted. Such a run has at most three vertices. Indeed the true leaf counts in path order are
\[
           (1+o_1,\ o_2,\ o_3,\ 1+o_4),\qquad \sum o_j=u,
\]
where \(o_j\) counts the intermediate mates at \(P_j\). Four true leaves in one fan require \(u=3\), all at one terminal pivot. In that case (2) forces \(b=4\) and all three original switches marked. Each retained turn is \(t\). One switch between intact fans has raw turns \(t,t\), whereas the switch at the split terminal uses \(t'<t\) and \(t\). This is the original outside corner, not a chord through the omitted sites. The marked-switch identity
\[
       8D^2\sin(r/2)\sin(s/2)\cos((r+s)/2)=p
\]
cannot hold for both, as its left side increases strictly in either turn below \(\pi/3\) (differentiate, using \(\cos(r+s/2)>0\)). This identity is the alternating three-edge chord formula of [2265, §3][2265].

Write
\[
      \delta=2\arcsin(m/(2D)),\qquad \beta=2\arcsin(m/2).
\]
Within each run the fan angles of the leaves advance by \(\delta\). By §2 the partners of matched leaves lie on the unit circle about the pivot, at offsets \(\pm\theta\) from the corresponding leaf rays. The cosine law at the leaf and the sine law at the pivot give
\[
           \sin\theta=m\sin(t/2)=z\sin(\delta/2),
            \qquad 0<2\theta<\delta<\beta .                    \tag{5}
\]
The angle is acute by the cosine law at the pivot. Here \(z,t\) are the common selected span and turn, even if the particular fan is not selected. The offsets preserve the linear order of matched leaves, in an arc of width at most \(\pi/3+2\theta<\pi\). Distinct matched leaves at that pivot have distinct partner positions.

For two successive matched leaves **in the same run**, the angular difference between their partners is
\[
              k'\delta+\epsilon,\quad k'=1\text{ or }2,\quad
                         \epsilon\in\{-2\theta,0,2\theta\}.
\]
We show it is not a positive integral multiple of \(\beta\). With \(k'=1\) it is below \(2\beta\). Equality to \(\beta\) would require \(\delta+2\theta=\beta\); we now exclude this possibility, taking care also of just two selections.

Every selected turn has at least one adjacent turn with span below one. Thus \(z>D\sigma\) by the adjacent product. Moreover
\[
              \beta-\delta\le\frac{m\sigma}{D\sqrt{1-m^2/4}}
                            <m\sigma<\frac{mz}{D}\le2\theta .     \tag{6}
\]
The first step bounds the derivative of \(\arcsin\) at the upper endpoint. For the strict bound, \(D^2(1-m^2/4)>1\) since \(p>\sqrt3 m>D^2m^2/4\) by (3), (4). This proves the \(k'=1\) assertion, including the case of a single omitted leaf.

For \(k'=2\) the run has three leaves, hence \(u\ge2\) and \(b\ge3\) by (2). There are two adjacent selected turns. We have the stronger bounds
\[
              z\ge\sqrt{D\sigma},\qquad z<1-1.7\sigma.           \tag{7}
\]
The first follows from their product. For the second, \(3t+2\gamma\le\pi\) by (3), so concavity of sine at \(\pi/6\) gives
\[
        z\le D(1-\gamma/\sqrt3),\qquad
        D\gamma/\sqrt3\ge\sqrt{D(D+3)\sigma/3}>2.7\sigma
\]
since \(2.7^2\cdot.18<4/3\). In particular \(\theta>\beta-\delta\) by (5)–(7): \(z\ge\sqrt{D\sigma}>2\sigma/\sqrt{1-m^2/4}\), since \(4\sigma<.72<D(1-m^2/4)\). At the opposite end, convexity of \(\arcsin\) in (5) gives \(2\theta\le z\delta\), and
\[
          \frac{\beta}{\delta}
            \le\frac{D}{\sqrt{1-m^2/4}}
            <\frac{1+\sigma}{1-\sigma^2/3}
            <1+1.1\sigma<2-z.
\]
Here \(m<2\sigma/\sqrt3\), and \(.1-\sigma/3-1.1\sigma^2/3>0\). Therefore
\[
          \beta<2\delta-2\theta<2\delta<2\beta
                               <2\delta+2\theta<3\beta,           \tag{8}
\]
as desired. In particular, allowing the unmatched middle leaf does not remove the angular obstruction.

## 4. Charging actual supported sides

Let \(Y_1,Y_2\) be such successive matched partners on the unit circle of \(T\). The short arc between them lies in **every** unit disk centered at a site of \(S\) and containing all of \(B\). Indeed such a disk is the same disk or clips the unit circle at \(T\) in a short arc containing both ends, strictly containing the intervening arc in the latter case. Its convexity includes the whole closed cap between this short arc and the chord.

Every supported vertex on the outward boundary chain from \(Y_1\) to \(Y_2\), on the short-arc side of their chord, must therefore be on this very circle. To see this, all of \(B\) lies inside the disk at \(T\). Each intervening vertex on that side is in the cap and is tight in a unit disk centered at one of its own partners. This disk contains all of \(B\), even for a partner that is an isolate. No point in the interior of the cap or the open chord can be tight. If there is no intervening vertex, the charged chain is the one chord side. The chain really is on the short-arc side: the outward normals \(Y_1-T,Y_2-T\) strictly expose their vertices, so the hull traversal in the increasing short-arc direction follows this side. Equivalently orient the chord from the first to second point in counterclockwise circle order along the short arc; the forward counterclockwise polygon chain lies to its right, by strict convexity.

Thus the chain follows the angular order on that unit circle. If it consisted entirely of minimum sides, its total angular extent would be an integer multiple of \(\beta\), contrary to §3. Charge one nonminimum side there. These charges cannot overlap:

* At a common pivot the matched order in (5) makes the successive angular intervals disjoint in their interiors, also for intervals in different runs. The supported chains may share an endpoint, not a side.
* Two different pivots charging a common side would put its two distinct endpoints on both unit circles. Their separation would be \(\sqrt{4-|TT'|^2}\ge\sqrt{4-D^2}>1\) for pivots \(T,T'\), impossible for isolates.

A run of \(r\) leaves with \(s\) matched contributes \(r-1\) active minimum pairs. At least \((s-1)_+\) distinct nonminimum sides and exactly \(r-s\) unmatched leaves are available there. Their total is at least \(r-1\). Distinct runs use disjoint true leaves, each belonging to just one pivot, and the total number of unmatched actives with respect to \(B\) is \(a-M\). This proves (1). Adding \(k+M+|B|-H\) proves the original minimum bound. \(\square\)

**Verification.** The proof is analytic. The [source roster](sources.tsv) pins the local inputs. No count of a length on a deleted configuration is used, and no circle transition is charged merely because two neighboring support arcs exist.

[1960]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[2265]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/connected-diameter-trees-weak-minimum-gap-2265/theorem.md
[2268]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/n19-six-vertex-diameter-path-with-leaf-cuts-2268/theorem.md
[2787]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[2797]: https://github.com/blakestone-x/math/blob/fae49e1cd1cb2d3bf0538ad977f8d940b1e081e5/Erdos-132-convex-lattice/short-mixed-support-matching-2797/theorem.md
[3136]: https://github.com/blakestone-x/math/blob/3607729f1e6d57afb2cc3a8403487da30f3e1146/Erdos-132-convex-lattice/connected-six-full-rarity-3136/theorem.md
[3145]: https://github.com/blakestone-x/math/blob/fbaca48d6d2ee5d8c589f61be3e9009dd8c17238/Erdos-132-convex-lattice/three-pins-short-six-3145/theorem.md
