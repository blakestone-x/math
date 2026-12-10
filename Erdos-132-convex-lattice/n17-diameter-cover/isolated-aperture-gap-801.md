# A uniform gap above the Erdős #132 isolated-chord packing boundary

Use the 17-point residual and hypotheses of [batches 791](isolated-seam-minimum-791.md) and [793](isolated-third-distance-793.md): at most eight distances, the stipulated subcubic diameter forest, and one nontrivial diameter tree with \(7\le m\le10\) edges. Normalize diameter to \(1\) and let \(d,t,s\) be the second-largest, third-largest, and smallest distances. Suppose the graph of isolated \(d\)-chords has \(c\ge2\) nonempty components. Then
\[
 \boxed{\displaystyle \frac td>\cos\!\left(\frac{\pi-33/20}{2(c-1)}\right).}
\]
In particular, the uniform thresholds are about \(0.73455\) for two components and \(0.93128\) for three. Both strictly improve the earlier projective thresholds \(1/\sqrt2\) and \(\sqrt3/2\). For ten diameter edges at most six vertices are isolated, so \(c=2,3\) are the only multicomponent cases. This does not rule out other values above the threshold or solve the full 17-point problem.

## Retaining the full tree span in the seam

The diameter tree contains a connected seven-edge subtree, obtained by pruning leaves. Its span in the lifted diameter semicircle is at most the tree's span \(T\). [Batch 776](../../notes/Fathom-proof-batch-2026-12-09-776utc.md) shows that this seven-edge subtree already spans more than \(33/20\), so \(T>33/20\). Independently the staircase bound gives \(T>AQ+BH\) in the notation of batch 791. Write \(\widehat\beta\) for the boundary charge of [batch 798](isolated-midpoint-defect-798.md). The proof of batch 791, with that stronger charge, fits all oriented chord directions into an interval of length at most \(\pi-T-2\widehat\beta\).

In lifted order the components are contiguous. There are \(c-1\) intercomponent gaps and \(p+q-2c\) incident gaps, where \(p,q\) count used endpoints on the banks by batch 793. An incident gap costs at least \(\sigma=2\arcsin(s/(2d))\). An intercomponent gap costs at least
\[
 \tau_t=2\arccos\min\!\left\{\frac td,\frac{d^2+t^2-s^2}{2dt}\right\}.
\]
Consequently the sharpened seam in this residual is
\[
 \max(33/20,AQ+BH)+2\widehat\beta+(c-1)\tau_t
                           +(p+q-2c)\sigma<\pi .
\]
Since all omitted charges are nonnegative and \(\tau_t\ge2\arccos(t/d)\), the boxed result follows. Its angle is strictly smaller than the earlier projective angle \(\pi/(2c)\) since \(33/20>\pi/2\ge\pi/c\).

One can keep all the charges. Put
\[
 V=\frac{\pi-\max(33/20,AQ+BH)-2\widehat\beta-(p+q-2c)\sigma}{2(c-1)}.
\]
If \(V\le0\) there is no configuration. Otherwise \(0<V<\pi/2\), and the seam and monotone cosine give both \(t/d>\cos V\) and \(s^2<d^2+t^2-2dt\cos V\). The displayed decimals are only illustrations; no numerical analysis is needed for the proof.
