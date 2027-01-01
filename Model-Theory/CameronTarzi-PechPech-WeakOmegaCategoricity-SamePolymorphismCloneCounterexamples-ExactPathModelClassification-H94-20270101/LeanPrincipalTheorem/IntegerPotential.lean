import FirstOrder
namespace H94
open Classical
noncomputable section
def UniqueOut {X:Type*} (A:RelGraph X) : Prop := ∀ x y z,A.E x y→A.E x z→y=z
def UniqueIn {X:Type*} (A:RelGraph X) : Prop := ∀ x y z,A.E y x→A.E z x→y=z
def Acyclic {X:Type*} (A:RelGraph X) : Prop := ∀ n:ℕ,0<n→∀ x,¬WalkLen A n x x
theorem walk_concat {X:Type*} {A:RelGraph X} {n m:ℕ} {x y z:X}
    (h:WalkLen A n x y) (h':WalkLen A m y z) : WalkLen A (n+m) x z := by
  induction n generalizing x with
  | zero => have H:x=y:=h; subst x; simpa using h'
  | succ n ih=>
    obtain ⟨w,hxw,hwy⟩:=h
    rw [Nat.succ_add]
    exact ⟨w,hxw,ih hwy⟩
theorem walk_snoc {X:Type*} {A:RelGraph X} {n:ℕ} {x y z:X}
    (h:WalkLen A n x y) (h':A.E y z) : WalkLen A (n+1) x z :=
  walk_concat h ⟨z,h',rfl⟩
def reverseGraph {X:Type*} (A:RelGraph X) : RelGraph X where
  E x y:=A.E y x
  U:=A.U
theorem walk_reverse {X:Type*} {A:RelGraph X} {n:ℕ} {x y:X}
    (h:WalkLen A n x y) : WalkLen (reverseGraph A) n y x := by
  induction n generalizing x with
  | zero=>exact Eq.symm h
  | succ n ih=>
    obtain ⟨w,hxw,hwy⟩:=h
    exact walk_snoc (ih hwy) hxw
theorem walk_compare_prefix {X:Type*} {A:RelGraph X} (hout:UniqueOut A) {n m:ℕ} {x y z:X}
    (h:WalkLen A n x y) (h':WalkLen A m x z) (hn:n≤m) :
    WalkLen A (m-n) y z := by
  induction n generalizing m x with
  | zero => have H:x=y:=h; subst x; simpa using h'
  | succ n ih=>
    cases m with
    | zero=>omega
    | succ m =>
      obtain ⟨v,hxv,hvy⟩:=h
      obtain ⟨w,hxw,hwz⟩:=h'
      have H:v=w:=hout x v w hxv hxw
      subst w
      have H:=ih hvy hwz (by omega)
      simpa using H
theorem walk_compare_suffix {X:Type*} {A:RelGraph X} (hin:UniqueIn A) {n m:ℕ} {x y z:X}
    (h:WalkLen A n y x) (h':WalkLen A m z x) (hn:n≤m) :
    WalkLen A (m-n) z y := by
  have ho:UniqueOut (reverseGraph A):=hin
  have H := walk_reverse (walk_compare_prefix ho (walk_reverse h) (walk_reverse h') hn)
  exact H
def WeakConnected {X:Type*} (A:RelGraph X) (x y:X) : Prop :=
  (∃ n,WalkLen A n x y)∨(∃ n,WalkLen A n y x)
theorem weak_refl {X:Type*} (A:RelGraph X) (x:X) : WeakConnected A x x := Or.inl ⟨0,rfl⟩
theorem weak_symm {X:Type*} {A:RelGraph X} {x y:X} (h:WeakConnected A x y) : WeakConnected A y x := h.symm
theorem weak_trans {X:Type*} {A:RelGraph X} (hout:UniqueOut A) (hin:UniqueIn A) {x y z:X}
    (h:WeakConnected A x y) (h':WeakConnected A y z) : WeakConnected A x z := by
  rcases h with ⟨n,hxy⟩|⟨n,hyx⟩ <;> rcases h' with ⟨m,hyz⟩|⟨m,hzy⟩
  · exact Or.inl ⟨_,walk_concat hxy hyz⟩
  · rcases le_total n m with hnm|hmn
    · exact Or.inr ⟨_,walk_compare_suffix hin hxy hzy hnm⟩
    · exact Or.inl ⟨_,walk_compare_suffix hin hzy hxy hmn⟩
  · rcases le_total n m with hnm|hmn
    · exact Or.inl ⟨_,walk_compare_prefix hout hyx hyz hnm⟩
    · exact Or.inr ⟨_,walk_compare_prefix hout hyz hyx hmn⟩
  · exact Or.inr ⟨_,walk_concat hzy hyx⟩
def weakSetoid {X:Type*} (A:RelGraph X) (hout:UniqueOut A) (hin:UniqueIn A) : Setoid X where
  r:=WeakConnected A
  iseqv:=⟨weak_refl A,fun h=>weak_symm h,fun h h'=>weak_trans hout hin h h'⟩
def SignedLength {X:Type*} (A:RelGraph X) (x y:X) (d:ℤ) : Prop :=
  (∃ n:ℕ,d=n∧WalkLen A n x y)∨(∃ n:ℕ,d=-(n:ℤ)∧WalkLen A n y x)
theorem signed_exists {X:Type*} {A:RelGraph X} {x y:X} (h:WeakConnected A x y) : ∃ d:ℤ,SignedLength A x y d := by
  rcases h with ⟨n,hn⟩|⟨n,hn⟩
  · exact ⟨n,Or.inl ⟨n,rfl,hn⟩⟩
  · exact ⟨-n,Or.inr ⟨n,rfl,hn⟩⟩
theorem walk_len_unique {X:Type*} {A:RelGraph X} (hout:UniqueOut A) (hac:Acyclic A)
    {n m:ℕ} {x y:X} (h:WalkLen A n x y) (h':WalkLen A m x y) : n=m := by
  rcases le_total n m with hnm|hmn
  · by_contra hn
    exact hac (m-n) (by omega) y (walk_compare_prefix hout h h' hnm)
  · by_contra hn
    exact hac (n-m) (by omega) y (walk_compare_prefix hout h' h hmn)
theorem signed_unique {X:Type*} {A:RelGraph X} (hout:UniqueOut A) (hac:Acyclic A)
    {x y:X} {d e:ℤ} (h:SignedLength A x y d) (h':SignedLength A x y e) : d=e := by
  rcases h with ⟨n,rfl,hn⟩|⟨n,rfl,hn⟩ <;> rcases h' with ⟨m,hm,hmw⟩|⟨m,hm,hmw⟩
  · rw [hm,walk_len_unique hout hac hn hmw]
  · have H: n+m=0 := by
      by_contra H
      exact hac (n+m) (by omega) x (walk_concat hn hmw)
    omega
  · have H: m+n=0 := by
      by_contra H
      exact hac (m+n) (by omega) x (walk_concat hmw hn)
    omega
  · rw [hm,walk_len_unique hout hac hn hmw]
theorem signed_succ {X:Type*} {A:RelGraph X} (hout:UniqueOut A)
    {a x y:X} {d:ℤ} (h:SignedLength A a x d) (he:A.E x y) : SignedLength A a y (d+1) := by
  rcases h with ⟨n,rfl,hn⟩|⟨n,rfl,hn⟩
  · exact Or.inl ⟨n+1,by push_cast; ring,walk_snoc hn he⟩
  · cases n with
    | zero =>
      have H:x=a:=hn
      subst x
      exact Or.inl ⟨1,by norm_num,⟨y,he,rfl⟩⟩
    | succ n =>
      obtain ⟨w,hxw,hwa⟩:=hn
      have H:w=y:=hout x w y hxw he
      subst w
      exact Or.inr ⟨n,by push_cast; ring,hwa⟩
def root {X:Type*} (A:RelGraph X) (hout:UniqueOut A) (hin:UniqueIn A) (x:X) : X :=
  Quotient.out (Quotient.mk (weakSetoid A hout hin) x)
theorem root_connected {X:Type*} (A:RelGraph X) (hout:UniqueOut A) (hin:UniqueIn A) (x:X) :
    WeakConnected A (root A hout hin x) x :=
  @Quotient.exact X (weakSetoid A hout hin) _ _ (Quotient.out_eq (Quotient.mk (weakSetoid A hout hin) x))
theorem root_eq {X:Type*} (A:RelGraph X) (hout:UniqueOut A) (hin:UniqueIn A) {x y:X}
    (h:WeakConnected A x y) : root A hout hin x=root A hout hin y :=
  congrArg Quotient.out (Quotient.sound h)
def integerMap {X:Type*} (A:RelGraph X) (hout:UniqueOut A) (hin:UniqueIn A) (x:X) : ℤ :=
  Classical.choose (signed_exists (root_connected A hout hin x))
theorem integerMap_signed {X:Type*} (A:RelGraph X) (hout:UniqueOut A) (hin:UniqueIn A) (x:X) :
    SignedLength A (root A hout hin x) x (integerMap A hout hin x) :=
  Classical.choose_spec (signed_exists (root_connected A hout hin x))
theorem integerMap_hom {X:Type*} (A:RelGraph X) (hout:UniqueOut A) (hin:UniqueIn A) (hac:Acyclic A) :
    IsHom A ZPlus (integerMap A hout hin) := by
  refine ⟨?_,fun _ _=>trivial⟩
  intro x y he
  have hroot:=root_eq A hout hin (Or.inl ⟨1,⟨y,he,rfl⟩⟩)
  have H:=signed_succ hout (integerMap_signed A hout hin x) he
  rw [hroot] at H
  exact signed_unique hout hac (integerMap_signed A hout hin y) H
end
end H94

#print axioms H94.UniqueOut
#print axioms H94.UniqueIn
#print axioms H94.Acyclic
#print axioms H94.walk_concat
#print axioms H94.walk_snoc
#print axioms H94.reverseGraph
#print axioms H94.walk_reverse
#print axioms H94.walk_compare_prefix
#print axioms H94.walk_compare_suffix
#print axioms H94.WeakConnected
#print axioms H94.weak_refl
#print axioms H94.weak_symm
#print axioms H94.weak_trans
#print axioms H94.weakSetoid
#print axioms H94.SignedLength
#print axioms H94.signed_exists
#print axioms H94.walk_len_unique
#print axioms H94.signed_unique
#print axioms H94.signed_succ
#print axioms H94.root
#print axioms H94.root_connected
#print axioms H94.root_eq
#print axioms H94.integerMap
#print axioms H94.integerMap_signed
#print axioms H94.integerMap_hom
