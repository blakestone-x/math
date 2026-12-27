# Independent mathematical cold audit: displayed quotient all Betti numbers

2026-12-27. Exact reviewed 12357 B the frozen manuscript. Strong mathematical/source PASS, all characteristics. Exact displayed quotient only; no full arbitrary-ideal Kunz-face assertion or grading-shift identity.

## Algebra and extension

Let m>=2, I=(x_i:i≠0), H=min(a_i+a_{−i}), positive multiple m. Its least ideal residue exponents are a_i for i≠0 and H for zero: each element in some x_iR, cofactor at opposite residue at least a_{−i}, achieved by a minimizing pair. Thus M=R/I spans 1,y,...,y^{H/m−1}. A=R/yR has vector basis 1,u_i (Apéry nonzero), u_i u_j=u_{i+j} only when i+j≠0 and equality a_i+a_j=a_{i+j}; else0. J=I/yI basis e0=t^H, e_i=x_i. Products u_i e_j identical off opposite residues; opposite product=e0 exactly for minimizing pair, otherwise0; u_i e0=0 because H>0 multiple m. Hence 0→k→J→B→0 (B=A radical) exact and nontrivial spliced 2-class. This depends on actual ideal rather than source a0=m convention, correctly distinguished.

## Primitive and PBW

Bar resolution A⊗B^p standard for augmented k-algebra; applying Hom_A(−,k) kills leading action and leaves merge cochain differential. Section lift s(u_i)=e_i gives cocycle f(b,c)e0=b s(c)−s(bc). Explicit f=1 exactly on opposite minimizing pairs, symmetric, and associativity with B e0=0 yields f(bc,d)=f(b,cd), correct bar2 differential. The lift of d1 onto J followed by d2 is exactly this map, so its class θ equals Yoneda spliced extension (up to inconsequential sign). Choose minimizing (i,−i): u_i u_{−i}=0 in A, [u_i|u_{−i}] reduced bar cycle, f evaluates1. Coboundaries vanish on all such cycles, so θ≠0 including characteristic2 and self-opposite i=m/2.

For commutative augmented A, Tor product in normalized bar is shuffle; degree1×degree1 gives [b|c]−[c|b]. Dual Ext coproduct pairs θ against this as f(b,c)−f(c,b)=0. No division and correct char2 cancellation. Positive grading only degree(1,1) reduced coproduct for degree2, so primitive. Important direct Hopf-compatible source checked: Avramov Infinite Free Resolutions primary https://people.math.sc.edu/kustin/teaching/746/Avramov-Infinite-Free-Resolutions.pdf printed pp100–101 lines7953–7965 explicitly identifies Ext Hopf structure dual Tor Γ-Hopf with composition product, and Milnor–Moore char0, André charp, Sjödin p2 give universal enveloping algebra. Thm10.2.1(5) p98 actual homotopy Lie embedding and PBW basis; not only associative arbitrary isomorphism. Avramov–Veliche arXiv:math/0508021 p15 §5.1.1–4, exact axiomatic odd/even PBW and §5.1.3 lines1013–1017 explicitly any nonzero even Lie element is left and right nonzerodivisor.

Primitive degree2 must lie in π² in every characteristic despite higher-degree p-power issue: PBW normal basis degree2 consists π² and ordered products of two distinct degree1 basis elements, odd squares represented by π² including char2 squaring structure. Reduced coproduct of such ordered pair is e_i⊗e_j−e_j⊗e_i, linearly independent for sorted distinct pairs, nonzero in char2 too. Hence primitive coefficients all vanish outside π². Thus θ is nonzero degree2 homotopy Lie element and multiplication injective both sides by AV/PBW, no invalid general all-characteristic primitive equality.

## LES and change of rings

0→B→A→k→0 gives Ext^j(B,k)≅E^{j+1}, j≥0 (j=0 because Hom(A,k)→Hom(B,k) zero and Hom(k,k)→Hom(A,k) iso). Contravariant Ext exact sequence for 0→k→J→B→0, connecting E^j→Ext^{j+1}(B,k)≅E^{j+2} is Yoneda composition with short extension then dimension shift splicing with augmentation, hence multiplication by θ. Its injectivity implies Ext^j(J,k) is coker previous E^{j−1}→E^{j+1} (domain zero at j=0), so β_j^A(J)=b_{j+1}−b_{j−1}. Correct generating sum (P_A−1)/z−z P_A.

Localize at monomial maximal ideal, residue-field Betti unchanged. y regular on R and I, so two-term resolution R/y gives Tor_{>0}^R(A,I)=0; tensor minimal free resolution of I to A stays exact and minimal, resolving J. Crucially not directly on M where y nilpotent. Then 0→I→R→M gives P_M^R=1+z P_I^R=(1−z²)P_k^A. y=t^m minimal generator, y∉m_R², Nagata identity P_k^A=P_k^R/(1+z), direct Avramov Prop3.3.5(1) p32 lines2333–2339 confirmed. Thus P_M^R=(1−z)P_k^R. m=1 separate quotient R correctly 1. Source Proposition3.5 existing residue-field face constancy (fixed field) implies this new displayed quotient constancy all actual Kunz faces; H may vary, no graded shifts claim.

## Independent diagnostic

Implemented normalized reduced bar differential directly for A-positive ideal indices and coefficient module J, Gaussian elimination over GF(2),GF(3),GF(5), in V8. Semigroup generators [2,3],[3,4],[3,4,5],[4,5,7],[4,6,9],[5,6,7],[5,7,9], differential through degree4; checked β_j(J)=b_{j+1}−b_{j−1} in j=0,1,2 for each of seven semigroups and each prime, 63 exact checks passed. Includes principal I cases and MED. This is independent numerical-algebra diagnostic only, not general proof or Lean.

## Source and prior

Direct primary arXiv:2405.01700v1 p18 lines1403–1410 explicitly states displayed M whose Betti numbers appear consistent despite varying dimension, then Problem6.6 locate families of ideals. This theorem exactly confirms that key displayed family, not arbitrary all ideals. Earlier core/all-ideal extensions separately reviewed. Classical bar Hopf, Yoneda, PBW and Nagata prior credited, source already residue-field face invariance. Current author exact prior conventional no matching Poincaré factor identified; specialist archive completeness and first priority remain provisional. Mathematical/source PASS.
