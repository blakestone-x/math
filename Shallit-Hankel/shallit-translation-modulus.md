# Threshold modulus for any translate of the Shallit eight-letter word

Let \(\lambda_{2j}=(-1)^j\) and \(\lambda_{2j+1}=\lambda_j\) for \(j\ge0\), and write
\[
c_{2j}=(-1)^j,\qquad c_{2j+1}=(-1)^j(\lambda_{j+1}+\lambda_{j+2})/2,
\quad d_j=7c_j+3c_{j+1},\quad a^{(A)}_j=A+d_j.
\]
At every order \(r\ge1\) and zero-based shift \(s\ge0\), let \(H_r(x;s)=\det(x_{s+i+j})_{0\le i,j<r}\), with \(H_0=1\).

**Theorem (finite certificates for necessity).** The least modulus \(m\ge2\) admitting a Hankel-zero-avoiding translate \(a^{(A)}\) is 441. At modulus 441, exactly the offsets \(A\equiv0\pmod{441}\) work. The scope is this fixed signed word and all of its integer translations, not other eight-letter words or other coefficient choices.

**Sufficiency.** For \(A=441\), this is Theorem 2 of Cora Shallit and Jeffrey Shallit, [*A sequence over an integer alphabet of size 8 with all nonzero shifted Hankel determinants*](https://arxiv.org/abs/2612.10148). Their even-shift congruence modulo 9 and odd-shift congruence modulo 49 imply nonzero residue modulo \(441=9\cdot49\) at every order and shift. Every offset congruent to 441 modulo 441 has precisely the same entries modulo 441.

**Necessity.** Put \(\Delta^2d_j=d_{j+2}-2d_{j+1}+d_j\). For any order, including \(r=1\), the exact identity is
\[
H_r(a^{(A)};s)=H_r(d;s)+A\,H_{r-1}(\Delta^2d;s).
\]
To see this, starting from the last row and working upward, subtract each row's immediate predecessor; then do the same for columns in descending order. The constant offset remains only in the upper-left entry. Its cofactor is the Hankel matrix of \(\Delta^2d\), giving the formula.

The companion \(\texttt{verify_shallit_translation_modulus.js}\) generates the entries from this recurrence, evaluates the two integer determinants by exact fraction-free Bareiss elimination, and marks every offset residue solving the affine congruence modulo its modulus. The listed finite minors cover all 97,019 offset residues across moduli 2 through 440, and precisely the 440 nonzero residue classes at modulus 441. None of these coverage calculations assumes a pattern persists indefinitely.

Reproduce with \(\texttt{node verify_shallit_translation_modulus.js}\).
