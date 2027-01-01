import PathForest
namespace H94
open Classical
noncomputable section
def WalkLen {X:Type*} (A:RelGraph X) : ℕ→X→X→Prop
  | 0,x,y=>x=y
  | n+1,x,y=>∃ z,A.E x z∧WalkLen A n z y
def startsWalk {X:Type*} (A:RelGraph X) (n:ℕ) (x:X) : Prop := ∃ y,WalkLen A n x y
theorem walk_hom {X Y:Type*} {A:RelGraph X} {B:RelGraph Y} {f:X→Y}
    (hf:IsHom A B f) {n:ℕ} {x y:X} (h:WalkLen A n x y) : WalkLen B n (f x) (f y) := by
  induction n generalizing x with
  | zero=>exact congrArg f h
  | succ n ih =>
    obtain ⟨z,hxz,hzy⟩:=h
    exact ⟨f z,hf.1 _ _ hxz,ih hzy⟩
theorem walk_poly {X:Type*} {A:RelGraph X} {k n:ℕ} {f:(Fin k→X)→X}
    (hf:Poly A k f) {x y:Fin k→X} (h:∀ i,WalkLen A n (x i) (y i)) :
    WalkLen A n (f x) (f y) := by
  induction n generalizing x with
  | zero =>
    exact congrArg f (funext h)
  | succ n ih =>
    have H:∀ i,∃ z,A.E (x i) z∧WalkLen A n z (y i):=h
    choose z hz hz' using H
    exact ⟨f z,hf.1 _ _ hz,ih hz'⟩
theorem startsWalk_poly {X:Type*} {A:RelGraph X} {k n:ℕ} {f:(Fin k→X)→X}
    (hf:Poly A k f) (x:Fin k→X) (h:∀ i,startsWalk A n (x i)) : startsWalk A n (f x) := by
  choose y hy using h
  exact ⟨f y,walk_poly hf hy⟩
theorem startsWalk_hom {X Y:Type*} {A:RelGraph X} {B:RelGraph Y} {f:X→Y} {n:ℕ}
    (hf:IsHom A B f) {x:X} (h:startsWalk A n x) : startsWalk B n (f x) := by
  obtain ⟨y,hy⟩:=h
  exact ⟨f y,walk_hom hf hy⟩
theorem walk_edge_component {t mark:Bool} {n:ℕ} {x y:Domain t}
    (h:WalkLen (forest t mark) n x y) : component x=component y ∧ coord y=coord x+n := by
  induction n generalizing x with
  | zero => have H:x=y:=h; subst y; simp
  | succ n ih =>
    obtain ⟨z,hxz,hzy⟩:=h
    have hx:edge x z:=hxz
    obtain ⟨hc,hi⟩:=ih hzy
    exact ⟨hx.1.trans hc,by rw [hi,hx.2]; push_cast; ring⟩
theorem finite_start_bound {t mark:Bool} {n c m:ℕ} {i:Fin (n+1)}
    (h:startsWalk (forest t mark) m (finiteVertex n c i)) : i.val+m≤n := by
  obtain ⟨y,hy⟩:=h
  obtain ⟨hc,hd⟩:=walk_edge_component hy
  cases y with
  | inr z=>simp [component,finiteVertex] at hc
  | inl y=>
    rcases y with ⟨n',c',j⟩
    change some (n,c)=some (n',c') at hc
    have hn:n=n':=congrArg Prod.fst (Option.some.inj hc)
    subst n'
    change (j.val:ℤ)=(i.val:ℤ)+m at hd
    have :=j.isLt
    omega
theorem finite_start_exists {t mark:Bool} (n c m:ℕ) (i:Fin (n+1)) (h:i.val+m≤n) :
    startsWalk (forest t mark) m (finiteVertex n c i) := by
  induction m generalizing i with
  | zero=>exact ⟨_,rfl⟩
  | succ m ih =>
    let j:Fin (n+1):=⟨i.val+1,by omega⟩
    have hj:j.val+m≤n:=by dsimp [j]; omega
    obtain ⟨y,hy⟩:=ih j hj
    refine ⟨y,finiteVertex n c j,?_,hy⟩
    exact ⟨rfl,by change ((i.val+1:ℕ):ℤ)=(i.val:ℤ)+1; push_cast; rfl⟩
theorem startsWalk_strict_forests (t mark:Bool) (n:ℕ) :
    ∃ x:Domain t,startsWalk (forest t mark) n x ∧ ¬startsWalk (forest t mark) (n+1) x := by
  refine ⟨finiteVertex n 0 0,finite_start_exists n 0 n 0 (by simp),?_⟩
  intro h
  have H:=finite_start_bound h
  change 0+(n+1)≤n at H
  omega
theorem startsWalk_pairwise_distinct (t mark:Bool) :
    Function.Injective (startsWalk (forest t mark)) := by
  intro m n h
  by_contra hn
  rcases lt_or_gt_of_ne hn with hmn|hnm
  · let x:Domain t:=finiteVertex m 0 0
    have H:startsWalk (forest t mark) m x := finite_start_exists m 0 m 0 (by simp)
    rw [h] at H
    have Hn:=finite_start_bound H
    change 0+n≤m at Hn
    omega
  · let x:Domain t:=finiteVertex n 0 0
    have H:startsWalk (forest t mark) n x := finite_start_exists n 0 n 0 (by simp)
    rw [← h] at H
    have Hm:=finite_start_bound H
    change 0+m≤n at Hm
    omega
def ZPlus : RelGraph ℤ where
  E x y:=y=x+1
  U _:=True
theorem walk_ZPlus_iff {n:ℕ} {x y:ℤ} : WalkLen ZPlus n x y ↔ y=x+n := by
  induction n generalizing x y with
  | zero => change x=y↔y=x+0; omega
  | succ n ih=>
    constructor
    · rintro ⟨z,h,h'⟩
      change z=x+1 at h
      have H:=ih.mp h'
      rw [h] at H
      omega
    · intro h
      exact ⟨x+1,rfl,ih.mpr (by omega)⟩
theorem C_hom_ZPlus : HomEquiv C ZPlus := by
  exact ⟨⟨coord,fun x y h=>h.2,fun _ _=>trivial⟩,⟨zvertex,fun x y h=>⟨rfl,h⟩,fun _ _=>⟨rfl,rfl⟩⟩⟩
theorem infinite_binary_walk_invariants {X:Type*} {A:RelGraph X} (h:HomEquiv A ZPlus) :
    Function.Injective (WalkLen A) := by
  obtain ⟨⟨r,hr⟩,⟨i,hi⟩⟩:=h
  intro m n hmn
  have H:WalkLen A m (i 0) (i m) := walk_hom hi (walk_ZPlus_iff.mpr (by omega))
  have Hm := walk_ZPlus_iff.mp (walk_hom hr H)
  rw [hmn] at H
  have Hn := walk_ZPlus_iff.mp (walk_hom hr H)
  omega
theorem hom_equiv_not_finite {X:Type*} {A:RelGraph X} (h:HomEquiv A ZPlus) : ¬Finite X := by
  intro hfin
  have H := infinite_binary_walk_invariants h
  letI : Finite ℕ := Finite.of_injective _ H
  exact not_finite ℕ
end
end H94

#print axioms H94.WalkLen
#print axioms H94.startsWalk
#print axioms H94.walk_hom
#print axioms H94.walk_poly
#print axioms H94.startsWalk_poly
#print axioms H94.startsWalk_hom
#print axioms H94.walk_edge_component
#print axioms H94.finite_start_bound
#print axioms H94.finite_start_exists
#print axioms H94.startsWalk_strict_forests
#print axioms H94.startsWalk_pairwise_distinct
#print axioms H94.ZPlus
#print axioms H94.walk_ZPlus_iff
#print axioms H94.C_hom_ZPlus
#print axioms H94.infinite_binary_walk_invariants
#print axioms H94.hom_equiv_not_finite
