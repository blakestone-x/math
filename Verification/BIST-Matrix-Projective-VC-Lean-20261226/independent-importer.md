# BISTMatrixVC fresh exact combined object independent importer PASS

Root cold fresh three-module pinned build the fresh build directory Separate exact frozen checker fed via stdin after byte comparison of all three frozen source and exact Check to actual fresh object source. Importer used actual root fresh objects and existing pinned dependency build libraries; EXIT0 twelve exact signatures and standard axioms, 26 source + 12 checker reports across root fresh build. No warnings, errors or sorryAx. Not clean dependency bootstrap. Author also separate importer verifier; director cold build and geometry independent mathematical scope audit separate. No public immutable replay yet. Scope actual matrix polynomial encoding, ordinary equality and projective nonzero-scalar equivalence, repeated labels, arbitrary-field shattering bound t<6nd² for invertible representative domains. No group quotient construction, probability or query complexity.

```
exact_BISTMatrixVC.lean
exact_Check.lean
exact_BISTBlockVC.lean
exact_BISTBlockVCNumeric.lean
a26d4faee5389dbc3bb2151fef30393c018c5faa2db550212e28f849b7e33c47  the fresh build directory
a909c20f40be5b11864653c8e5d1230d6f0d6d432f76bf3c2be12f1602fb5e37  the fresh build directory
50da78025c276d701370ad4e0cb1b90fe3b113000b9dc4bf13fe79aae217b3f3  the fresh build directory
8942fbcc0f9a1a07fe537148287c961992527bf9b3aa9d51179f567d94fa2b47  the fresh build directory
0e0b78476346eef439d3503d900e93b97d33bdc35d00ed0ca9acb89575df7015  the fresh build directory
b7215450286a0ed8b534367c6cfef55f36a9762cf7926a8783542bb5ac66e3e0  the fresh build directory
831cb84a2a088ee7de829029cb4cacf16890bfad652294f39c3432ede7f17ac9  the fresh build directory
5f606ab56ae3eab99c7ef798b340dad2e955d7935401719c0c9d62c61f52d50c  the fresh build directory
66b3e285a1f2b548f750b55a3d6c6273052e1ed3e440d28fae8075d3d7ccf6cc  the fresh build directory
a3235022efb09cfa903aa0615032e4c4457d99b50c0bd74a511a9a990cf97159  the fresh build directory
8d55dd414b86460bde9c161663c9ecbb351d58172706156ea00c98558ed6a6a1  the fresh build directory
BISTMatrixVC.eval_prodP.{u_1, u_2, u_3} {F : Type u_1} {G : Type u_2} {A : Type u_3} [Field F] [Fintype G] [Fintype A]
  [DecidableEq A] (z : BISTMatrixVC.Var G A → F) (g h : G) (a : A × A) :
  (MvPolynomial.eval z) (BISTMatrixVC.prodP g h a) = (BISTMatrixVC.mat z g * BISTMatrixVC.mat z h) a.1 a.2
BISTMatrixVC.eval_glP.{u_1, u_2, u_3} {F : Type u_1} {G : Type u_2} {A : Type u_3} [Field F] [Fintype G] [Fintype A]
  [DecidableEq A] (z : BISTMatrixVC.Var G A → F) (q : G × G × G) (a : A × A) :
  (MvPolynomial.eval z) (BISTMatrixVC.glP q a) =
    (BISTMatrixVC.mat z q.1 * BISTMatrixVC.mat z q.2.1) a.1 a.2 - BISTMatrixVC.mat z q.2.2 a.1 a.2
BISTMatrixVC.eval_pglP.{u_1, u_2, u_3} {F : Type u_1} {G : Type u_2} {A : Type u_3} [Field F] [Fintype G] [Fintype A]
  [DecidableEq A] (z : BISTMatrixVC.Var G A → F) (q : G × G × G) (ab : (A × A) × A × A) :
  (MvPolynomial.eval z) (BISTMatrixVC.pglP q ab) =
    (BISTMatrixVC.mat z q.1 * BISTMatrixVC.mat z q.2.1) ab.1.1 ab.1.2 * BISTMatrixVC.mat z q.2.2 ab.2.1 ab.2.2 -
      (BISTMatrixVC.mat z q.1 * BISTMatrixVC.mat z q.2.1) ab.2.1 ab.2.2 * BISTMatrixVC.mat z q.2.2 ab.1.1 ab.1.2
BISTMatrixVC.degree_prodP.{u_1, u_2, u_3} {F : Type u_1} {G : Type u_2} {A : Type u_3} [Field F] [Fintype G] [Fintype A]
  [DecidableEq A] (g h : G) (a : A × A) : MvPolynomial.totalDegree (BISTMatrixVC.prodP g h a) ≤ 2
BISTMatrixVC.degree_glP.{u_1, u_2, u_3} {F : Type u_1} {G : Type u_2} {A : Type u_3} [Field F] [Fintype G] [Fintype A]
  [DecidableEq A] (q : G × G × G) (a : A × A) : MvPolynomial.totalDegree (BISTMatrixVC.glP q a) ≤ 2
BISTMatrixVC.degree_pglP.{u_1, u_2, u_3} {F : Type u_1} {G : Type u_2} {A : Type u_3} [Field F] [Fintype G] [Fintype A]
  [DecidableEq A] (q : G × G × G) (ab : (A × A) × A × A) : MvPolynomial.totalDegree (BISTMatrixVC.pglP q ab) ≤ 3
BISTMatrixVC.gl_iff.{u_1, u_2, u_3} {F : Type u_1} {G : Type u_2} {A : Type u_3} [Field F] [Fintype G] [Fintype A]
  [DecidableEq A] (z : BISTMatrixVC.Var G A → F) (q : G × G × G) :
  BISTMatrixVC.mat z q.1 * BISTMatrixVC.mat z q.2.1 ≠ BISTMatrixVC.mat z q.2.2 ↔
    ∃ a, (MvPolynomial.eval z) (BISTMatrixVC.glP q a) ≠ 0
BISTMatrixVC.proportional_iff.{u_1, u_3} {F : Type u_1} {A : Type u_3} [Field F] [Fintype A] [DecidableEq A]
  (u v : Matrix A A F) (hu : u ≠ 0) (hv : v ≠ 0) :
  (∃ c, c ≠ 0 ∧ u = c • v) ↔ ∀ (a b : A × A), u a.1 a.2 * v b.1 b.2 - u b.1 b.2 * v a.1 a.2 = 0
BISTMatrixVC.pgl_iff.{u_1, u_2, u_3} {F : Type u_1} {G : Type u_2} {A : Type u_3} [Field F] [Fintype G] [Fintype A]
  [DecidableEq A] (z : BISTMatrixVC.Var G A → F) (q : G × G × G)
  (hu : BISTMatrixVC.mat z q.1 * BISTMatrixVC.mat z q.2.1 ≠ 0) (hv : BISTMatrixVC.mat z q.2.2 ≠ 0) :
  (¬∃ c, c ≠ 0 ∧ BISTMatrixVC.mat z q.1 * BISTMatrixVC.mat z q.2.1 = c • BISTMatrixVC.mat z q.2.2) ↔
    ∃ ab, (MvPolynomial.eval z) (BISTMatrixVC.pglP q ab) ≠ 0
BISTMatrixVC.gl_vc.{u_1, u_2, u_3, u_4} {F : Type u_1} {G : Type u_2} {A : Type u_3} {I : Type u_4} [Field F]
  [Fintype G] [Fintype A] [DecidableEq A] [Fintype I] [DecidableEq I] (q : I → G × G × G)
  (X : Set (BISTMatrixVC.Var G A → F)) (hG : 0 < Fintype.card G) (hA : 0 < Fintype.card A)
  (hs :
    ∀ (S : Finset I),
      ∃ z ∈ X,
        ∀ (i : I), i ∈ S ↔ BISTMatrixVC.mat z (q i).1 * BISTMatrixVC.mat z (q i).2.1 ≠ BISTMatrixVC.mat z (q i).2.2) :
  Fintype.card I < 6 * (Fintype.card G * Fintype.card A ^ 2)
BISTMatrixVC.pgl_vc.{u_1, u_2, u_3, u_4} {F : Type u_1} {G : Type u_2} {A : Type u_3} {I : Type u_4} [Field F]
  [Fintype G] [Fintype A] [DecidableEq A] [Fintype I] [DecidableEq I] (q : I → G × G × G)
  (X : Set (BISTMatrixVC.Var G A → F)) (hG : 0 < Fintype.card G) (hA : 0 < Fintype.card A)
  (hX :
    ∀ z ∈ X,
      ∀ (i : I), BISTMatrixVC.mat z (q i).1 * BISTMatrixVC.mat z (q i).2.1 ≠ 0 ∧ BISTMatrixVC.mat z (q i).2.2 ≠ 0)
  (hs :
    ∀ (S : Finset I),
      ∃ z ∈ X,
        ∀ (i : I),
          i ∈ S ↔
            ¬∃ c,
                c ≠ 0 ∧ BISTMatrixVC.mat z (q i).1 * BISTMatrixVC.mat z (q i).2.1 = c • BISTMatrixVC.mat z (q i).2.2) :
  Fintype.card I < 6 * (Fintype.card G * Fintype.card A ^ 2)
BISTMatrixVC.pgl_vc_units.{u_1, u_2, u_3, u_4} {F : Type u_1} {G : Type u_2} {A : Type u_3} {I : Type u_4} [Field F]
  [Fintype G] [Fintype A] [DecidableEq A] [Fintype I] [DecidableEq I] (q : I → G × G × G)
  (X : Set (BISTMatrixVC.Var G A → F)) (hG : 0 < Fintype.card G) (hA : 0 < Fintype.card A)
  (hX : ∀ z ∈ X, ∀ (g : G), IsUnit (BISTMatrixVC.mat z g))
  (hs :
    ∀ (S : Finset I),
      ∃ z ∈ X,
        ∀ (i : I),
          i ∈ S ↔
            ¬∃ c,
                c ≠ 0 ∧ BISTMatrixVC.mat z (q i).1 * BISTMatrixVC.mat z (q i).2.1 = c • BISTMatrixVC.mat z (q i).2.2) :
  Fintype.card I < 6 * (Fintype.card G * Fintype.card A ^ 2)
'BISTMatrixVC.eval_prodP' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMatrixVC.eval_glP' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMatrixVC.eval_pglP' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMatrixVC.degree_prodP' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMatrixVC.degree_glP' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMatrixVC.degree_pglP' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMatrixVC.gl_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMatrixVC.proportional_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMatrixVC.pgl_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMatrixVC.gl_vc' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMatrixVC.pgl_vc' depends on axioms: [propext, Classical.choice, Quot.sound]
'BISTMatrixVC.pgl_vc_units' depends on axioms: [propext, Classical.choice, Quot.sound]
INDEPENDENT_IMPORT_EXIT0
```
