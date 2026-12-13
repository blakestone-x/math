# Independent internal review: one split on a seven-letter spine

**PASS** for the exact theorem: 19 distinct sites with nine distances and nine strict vertices, m<w, and one eight-active diameter tree obtained by inserting a strictly intermediate leaf at an interior vertex of a seven-vertex path. I did not contribute this argument. I had reviewed 2226 and 2230, and the separate unpruned P8 argument 2233, which is not used here. This is neither external review nor an unrestricted nineteen-point theorem.

## Hashes and diagnostics

SHA-256 of the exact files including final line breaks:

    843a3586340e58669e90289cc4f25b4ab28b819ede7572c247b74f7977fd2186  theorem.md
    483f082c138b0f340cc7b22be8382972f47505e61e3ac4da16de604f5d22cf4a  verify.py
    b64c2bf70f50081aef493cc018b60db37c7678f2abf968338dcd4d9ed618b723  replay.txt
    9d53b27977c5ebdc6fe0c10654eb14d4777ca6859df8dfd25cef72796bcbb8c2  concatenation in that order

The exact author replay matched. I also made independent.py (Python 3.10+, no optimization; compare independent.txt), enumerating the nonvertex double locations **before** placing T. It gives the same nine disjoint counts totaling 4,550. It reconstructs the two allowed pairs of seam neighbors under the one-step cap, both signed vector sums by formal Laurent multiplication, and both distinct eliminants by polynomial arithmetic. These are auxiliary checks, not a search for geometries.

## Reconstruction

* The redundant disk suppresses no inactive support. A double T can appear only at an ordinary transition by the original fan steps. It adds two to e−e_A but only one to the total double count and none to j₀. The antecedents of 1773, 1838, 1867, 2218, 2226 and the local 2230 ledger apply with the original multiplicities. In particular ten of the eleven inactives can be chosen including T when needed by the 1838 readings; the six letters may have extra diameters. The five-turn spine retains both ordinary legs. At the split only the two touching hinges can change; shortening strictly increases their lengths, so neither can have already been a retained mark.
* Equality in the path-incidence bound of 2230 forces two seam neighbors at every unattached B site: the count uses both available half-edges there. In the next-to-terminal branch the first terminal slot needs the unselected pivot 3 and the other possible terminal slot would have λ=τ. The interior split slots would require z_c≥p and D+z≥p/m, forcing z>.82 and then W>1. With no slots the count is exact (s=3, α=0, k=1, b₀=10). The ordinary double is unattached because its two supports have no common mate, even in the full tree. The cap leaves pivots 2,5 or 3,6. The actual mark P₃P₆ is unaffected at split 3; the other retained chord P₂P₅ has squared length >1−p>.62>16(.1962)². Both contradict the four-step minimum path.
* For four selections missing 3 (or the reflection), the last triple loses both retained marks and cannot restore both. Thus both ordinary legs are marked, contradicting the direction of the chord comparison. Missing 4, retained equality on a touching hinge is impossible, so equality on the outer pair forces a central split, and equality on the inner pair a terminal split. The former needs slots at λ=τ. In the latter the allowance ε=0 would force both terminal slots and hence the impossible one at the unsplit end. Thus ε=1 and P₁Q=m.
* For three selections all four actual hinges are marked. At split 4 the two subturns repeat the outer turns and the selected triple either violates the central-split test or forces zτ too small for the leg. At split 3 selection of the combined turn forces the strictly shorter chord comparison; otherwise the two subturns agree. At split 2 the selected larger turn repeats at the first position, by z_a=p<.38<1/2<z_b.
* For either terminal word the four interior normalized vectors sum to 4i sin(b/2) cos((a+b)/2) exp(i(b−d)/2). The exterior sum is −2i sin C, not its opposite. Equal leg lengths thus give D sin C=cos((b−d)/2). In the symmetric word d=b, C=2β−A is acute, giving cos C=√p/D. I get D²(4−D²)p=1, increasing over the stated interval, and P₁Q>.20>m. In the asymmetric word d=a, C=β+δ and cos(3β−b/2)=−2 sin A sin(b/2). Eliminating cot(b/2) gives 4(2p⁴−4p³−6p²+1). Its decreasing root lies in (.372,.373); now P₁Q<.175<m, independent of any requirement that these two leaves attain the minimum. I checked the directions and margins of the rational Taylor guards in the verifier.

No material gap found in this scoped implication.
