# Clarification to the cap-area step in 3046, §4 (3057)

Source: [3046, §§3–4](https://github.com/blakestone-x/math/blob/daf6a0e45ce4b2111a7a370e748e08b4a39a7a62/equal-area-square-partitions/three-prescribed-area-strip-onset-3046/theorem.md), 31,465 UTF-8 bytes, SHA-256 `8148606941d349919d0fde29e109332661351248b0c4066d8066acc549d043fa`.

The sentence in §4 that the cap “has area at least \(m_0\)” should not be used before accounting for possible detached pieces of the same label. A cap meeting only one wall contains no corner disk, but its label might a priori occur elsewhere. The weaker estimate already displayed in §4 suffices.

Indeed, in that branch \(m_0=K^{-2}\), \(K=\sqrt{4\pi/3-\sqrt3}\), the opposite walls are distance \(H\ge1\) apart, and every prescribed label area is at least \(m_0\). By §3 the three exterior chambers carry distinct labels, the corner disks have union area \(0\le C<m_0\) and cost \(P\ge\sqrt{\pi C}\), and filling them into their hosts changes each label area by at most \(C\). The filled cap therefore has area \(a_{\rm cap}\ge m_0-C\). The §4 length formula gives
\[
 L=H+K\sqrt{a_{\rm cap}}+P
 \ge H+K\sqrt{m_0-C}+\sqrt{\pi C}
 \ge H+K\sqrt{m_0}\ge2 .
\]
The penultimate inequality is strict for \(C>0\), since \(\sqrt\pi>K\) and \(\sqrt{m_0-C}+\sqrt C\ge\sqrt{m_0}\). Strips give \(L\le2\) for a minimizer. Thus \(C=0\) and only now do we need \(a_{\rm cap}\ge m_0\); equality forces \(P=0,\ H=1,\ a_{\rm cap}=m_0\).

The theorem and full equality list of 3046 are unchanged.
