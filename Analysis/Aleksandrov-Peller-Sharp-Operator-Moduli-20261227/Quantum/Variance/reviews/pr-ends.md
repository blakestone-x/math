# Endpoint transport from the topology at infinity

**Verdict.** The stated hypotheses imply that the ambient restriction on the *entire tube* is an isomorphism in degree six and injective in degree seven. In particular the two endpoint representatives agree, with no restriction on the critical points of the path coordinate on the exceptional curves.

## Ordered relative sheaves

Let \(T\) be the compact tube, \(R=\mathbb{RP}^8\) and \(X=C\times R\). Work over \(T\times R\), retaining the antipodal orbit as a base coordinate. Thus the fibers of the ambient pair \((Y',M')\) are ordered pairs of projective lines with their closed mixed-zero incidence. This avoids requiring that any local trivialization respect the swap. Use mod-two coefficients.

For the projection \(p:Y'\to T\times R\) and the open inclusion \(e:Y'\setminus M'\hookrightarrow Y'\), set
\[
 \mathcal F^q=R^q p_*e_!\mathbb F_2 .
\]
Proper base change identifies the stalks with the ordered relative groups. The Leray sequence converges to \(H^{p+q}(Y',M')\). All stalks vanish below six, and those off \(X\) vanish through seven because of the rank gain at the eigenlines and tube ends. Thus for \(q=6,7\) the sheaves are extensions by zero from \(X\), and the relevant Leray terms are \(H_c^p(X;\mathcal F^q|_X)\).

Abbreviate \(U'=U\times R\), \(D=\Delta\times R\), and \(j:U'\hookrightarrow X\). Write \(F^q=\mathcal F^q|_X\). Their restrictions to each of \(U',D\) are local systems. For this it is enough that the ordered mixed-zero family be locally trivial over each stratum. In a contractible trivializing chart, both the ambient pair of projective spaces and the incidence restrict by homotopy equivalences to a fiber. The relative isomorphism follows by the exact sequence of the pair, whether or not the two trivializations are compatible. Base change permits this argument on a stratum. The open stratum is connected by codimension two, and each stratum component is noncompact. Consequently \(H_c^0(X;F^q)=0\) for both degrees. A nonzero value would propagate along a whole component, which cannot lie in a compact subset of \(X\). Here one uses that \(\Delta\) is closed in \(C\).

## Degree-one compact supports

Let \(L=j^*F^6\). The adjunction map
\[
                         F^6\longrightarrow j_*L
\]
is injective. At a point of \(D\), a nonzero stalk is represented locally by a relative class on the inverse image of a neighborhood. Such a class exists by the stalk definition of higher direct image. Its nonzero restriction forces rank six of the complementary space. This is the minimum rank, hence locally constant near the point. On a small closed chart the degree-six persistence argument of the Cayley lemma applies after trivializing this bundle and the sign cover. The relative class stays nonzero on all nearby fibers, in particular on the open stratum. This proves the stalk injection.

The cokernel \(Q\) is supported on \(D\) and locally constant there. Indeed in a transverse disk times an interval, with an additional contractible chart on \(R\), the stalks of \(j_*L\) along the central stratum are the invariants of one meridian acting on the local system. They vary locally constantly, as do the source stalks. Therefore \(H_c^0(X;Q)=0\) and
\[
                    H_c^1(X;F^6)\hookrightarrow H_c^1(X;j_*L).
\]

For an exhausting core \(K\subset C\) as in the question set \(A=X\setminus(K\times R)\). Then \(A\cap U'=V\times R\). The map on fundamental groups from \(A\cap U'\) to \(U'\) is onto. Consequently
\[
 H^0(U';L)\longrightarrow H^0(A\cap U';L)
 \quad\text{is an isomorphism},\qquad
 H^1(U';L)\longrightarrow H^1(A\cap U';L)
 \quad\text{is injective}.
\]
Degree zero is the invariants calculation. In degree one, a crossed homomorphism that pulls back to a principal one is already principal by surjectivity. Equivalently use the universal-cover sequence in degrees zero and one, where simple connectivity kills the upstairs degree-one term. No asphericity assumption is required.

The first comparison is exactly the degree-zero restriction from \(X\) to \(A\) with coefficients \(j_*L\). In degree one the restriction from \(X\) to \(A\) is injective, since its composite with restriction to \(A\cap U'\) factors through the Leray injection \(H^1(X;j_*L)\hookrightarrow H^1(U';L)\) and the displayed injection. The exact sequence for supports now gives
\[
                H^1_{K\times R}(X;j_*L)=0.
\]
The products of the specified cores with the compact \(R\) are cofinal among compact supports. Passing to the direct limit proves \(H_c^1(X;j_*L)=0\) and hence the desired vanishing for \(F^6\).

## Conclusion and weaker hypotheses

All Leray terms of total degree at most seven vanish. The relative exact sequence gives the asserted isomorphism and injection. The ambient product structure along the interval now transports every degree-six class between the two ends.

Only local triviality on the two strata and the ordinary local transverse model of the embedded curve in the base were used. The stronger triviality of the full family on transverse neighborhoods can be omitted. The fundamental group hypothesis can also be weakened to the two displayed comparisons for this particular local system. Surjectivity on profinite completions suffices, since the monodromy group and the affine groups encoding the crossed homomorphisms are finite. Normal generation alone would not justify the crossed-homomorphism step.
