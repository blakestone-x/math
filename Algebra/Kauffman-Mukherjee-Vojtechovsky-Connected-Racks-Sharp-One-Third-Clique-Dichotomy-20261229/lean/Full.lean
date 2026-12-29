import Mathlib.Tactic
open scoped BigOperators
namespace RackCliqueFormal
theorem disjoint_move_commute {X : Type*} (f g : Equiv.Perm X)
    (h : ∀ x, f x=x ∨ g x=x) : Commute f g := by
  classical
  apply Equiv.ext
  intro x
  simp only [Equiv.Perm.mul_apply]
  by_cases hf:f x=x
  · by_cases hg:g x=x
    · simp [hf,hg]
    · have hh : g (g x) ≠ g x := fun h => hg (g.injective h)
      have hfix := (h (g x)).resolve_right hh
      rw [hf,hfix]
  · have hg := (h x).resolve_left hf
    have hh : f (f x)≠f x := fun h => hf (f.injective h)
    have hfix := (h (f x)).resolve_left hh
    rw [hg,hfix]
variable {G : Type*} [Group G]
variable (C : Set G)
variable (hC : ∀ g x, x∈C → g*x*g⁻¹∈C)
def conjugation (g : G) : Equiv.Perm C where
  toFun x := ⟨g*x.val*g⁻¹,hC g x.val x.property⟩
  invFun x := ⟨g⁻¹*x.val*g,by simpa using hC g⁻¹ x.val x.property⟩
  left_inv x := by apply Subtype.ext; simp [mul_assoc]
  right_inv x := by apply Subtype.ext; simp [mul_assoc]
def conjAction : G →* Equiv.Perm C where
  toFun := conjugation C hC
  map_one' := by
    apply Equiv.ext
    intro x
    apply Subtype.ext
    simp [conjugation]
  map_mul' g h := by
    apply Equiv.ext
    intro x
    apply Subtype.ext
    simp [conjugation,Equiv.Perm.mul_apply,mul_assoc]
theorem conj_fix_iff (g : G) (x : C) :
    conjAction C hC g x=x ↔ Commute g x.val := by
  constructor
  · intro h
    have hh := congrArg Subtype.val h
    change g*x.val*g⁻¹=x.val at hh
    show g*x.val=x.val*g
    calc
      g*x.val = (g*x.val*g⁻¹)*g := by simp [mul_assoc]
      _ = x.val*g := by rw [hh]
  · intro h
    apply Subtype.ext
    change g*x.val*g⁻¹=x.val
    rw [h.eq]
    simp [mul_assoc]
theorem no_triangle_conjugations_commute
    (hnt : ¬ ∃ x y z : C, ¬Commute x.val y.val ∧ ¬Commute x.val z.val ∧ ¬Commute y.val z.val)
    (x y : C) : Commute (conjAction C hC x.val) (conjAction C hC y.val) := by
  classical
  by_cases hxy:Commute x.val y.val
  · exact hxy.map (conjAction C hC)
  · apply disjoint_move_commute
    intro z
    by_contra hn
    push Not at hn
    exact hnt ⟨x,y,z, hxy, fun h => hn.1 ((conj_fix_iff C hC x.val z).mpr h),
      fun h => hn.2 ((conj_fix_iff C hC y.val z).mpr h)⟩
theorem generated_conj_commute (hgen : Subgroup.closure C=⊤)
    (hnt : ¬ ∃ x y z : C, ¬Commute x.val y.val ∧ ¬Commute x.val z.val ∧ ¬Commute y.val z.val)
    (x : C) (g : G) : Commute (conjAction C hC x.val) (conjAction C hC g) := by
  have hg : g ∈ Subgroup.closure C := by rw [hgen]; trivial
  induction hg using Subgroup.closure_induction with
  | mem y hy => exact no_triangle_conjugations_commute C hC hnt x ⟨y,hy⟩
  | one => simp
  | mul g h hg hh ihg ihh => simpa only [map_mul] using ihg.mul_right ihh
  | inv g hg ih => simpa only [map_inv] using ih.inv_right
theorem triangle_exists (hgen : Subgroup.closure C=⊤)
    (htrans : ∀ x y : C, ∃ g : G, conjAction C hC g x=y)
    (hsize : ∃ x y : C,x≠y) :
    ∃ x y z : C, ¬Commute x.val y.val ∧ ¬Commute x.val z.val ∧ ¬Commute y.val z.val := by
  classical
  by_contra hnt
  have h1 : ∀ x y : C, conjAction C hC x.val y=y := by
    intro x y
    obtain ⟨g,hg⟩ := htrans x y
    have hc := generated_conj_commute C hC hgen hnt x g
    have hx : conjAction C hC x.val x=x := (conj_fix_iff C hC x.val x).mpr (Commute.refl _)
    have h := congrArg (fun f : Equiv.Perm C => f x) hc.eq
    simp only [Equiv.Perm.mul_apply,hg,hx] at h
    exact h
  have h2 : ∀ g : G, conjAction C hC g=1 := by
    intro g
    have hg : g∈Subgroup.closure C := by rw [hgen]; trivial
    induction hg using Subgroup.closure_induction with
    | mem x hx => apply Equiv.ext; exact h1 ⟨x,hx⟩
    | one => simp
    | mul g h hg hh ihg ihh => simp [ihg,ihh]
    | inv g hg ih => simp [ih]
  obtain ⟨x,y,hxy⟩ := hsize
  obtain ⟨g,hg⟩ := htrans x y
  rw [h2 g] at hg
  exact hxy hg
theorem orbit_triangle_bound {X : Type*} [Fintype X] [DecidableEq X] [Fintype G] (ρ : G→*Equiv.Perm X)
    (htrans : ∀ x y : X, ∃ g : G, ρ g x=y) (S : Finset X) (a b c : X)
    (htri : ∀ g : G, (if ρ g a∈S then 1 else 0 : ℕ)+(if ρ g b∈S then 1 else 0)+
      (if ρ g c∈S then 1 else 0)≤1) : 3*S.card≤Fintype.card X := by
  classical
  let I : X→ℕ := fun x => if x∈S then 1 else 0
  let k : ℕ := ∑ g : G,I (ρ g a)
  have hk : ∀ x : X, (∑ g : G,I (ρ g x))=k := by
    intro x
    obtain ⟨h,hh⟩ := htrans a x
    unfold k
    rw [←hh]
    simp only [←Equiv.Perm.mul_apply,←map_mul]
    exact Equiv.sum_comp (Equiv.mulRight h) (fun g : G => I (ρ g a))
  have hS : (∑ x : X,I x)=S.card := by
    dsimp [I]
    rw [Finset.sum_boole]
    have he : Finset.univ.filter (fun x : X => x∈S) = S := by ext x; simp
    rw [he]
    rfl
  have hh : Fintype.card X*k=Fintype.card G*S.card := by
    calc
      _ = ∑ x : X, ∑ g : G,I (ρ g x) := by simp [hk]
      _ = ∑ g : G, ∑ x : X,I (ρ g x) := Finset.sum_comm
      _ = _ := by simp [Equiv.sum_comp,hS]
  have hsum : 3*k≤Fintype.card G := by
    have h := Finset.sum_le_sum (s:=Finset.univ) (f:=fun g:G => I (ρ g a)+I (ρ g b)+I (ρ g c))
      (g:=fun _ => 1) (fun g _ => htri g)
    simp only [Finset.sum_add_distrib,hk,Finset.sum_const,nsmul_eq_mul,Finset.card_univ,mul_one] at h
    change k+k+k≤Fintype.card G at h
    omega
  have hprod := Nat.mul_le_mul_left (Fintype.card X) hsum
  have hrewrite : Fintype.card X*(3*k)=3*(Fintype.card G*S.card) := by
    rw [←hh]
    ring
  rw [hrewrite] at hprod
  have hfinal : Fintype.card G*(3*S.card)≤Fintype.card G*Fintype.card X := by nlinarith
  exact Nat.le_of_mul_le_mul_left hfinal Fintype.card_pos
theorem conj_commute_reflect (g a b : G)
    (h : Commute (g*a*g⁻¹) (g*b*g⁻¹)) : Commute a b := by
  show a*b=b*a
  calc
    a*b = g⁻¹*((g*a*g⁻¹)*(g*b*g⁻¹))*g := by group
    _ = g⁻¹*((g*b*g⁻¹)*(g*a*g⁻¹))*g := by rw [h.eq]
    _ = b*a := by group
theorem conjugacy_class_clique_bound [Fintype G] [Fintype C] (hgen : Subgroup.closure C=⊤)
    (htrans : ∀ x y : C, ∃ g : G, conjAction C hC g x=y)
    (hsize : ∃ x y : C,x≠y) (S : Finset C)
    (hS : ∀ x∈S,∀ y∈S, Commute x.val y.val) : 3*S.card≤Fintype.card C := by
  classical
  obtain ⟨a,b,c, hab,hac,hbc⟩ := triangle_exists C hC hgen htrans hsize
  apply orbit_triangle_bound (conjAction C hC) htrans S a b c
  intro g
  have hab' : ¬ ((conjAction C hC g a)∈S ∧ (conjAction C hC g b)∈S) := by
    rintro ⟨ha,hb⟩
    exact hab (conj_commute_reflect g a.val b.val (hS _ ha _ hb))
  have hac' : ¬ ((conjAction C hC g a)∈S ∧ (conjAction C hC g c)∈S) := by
    rintro ⟨ha,hc⟩
    exact hac (conj_commute_reflect g a.val c.val (hS _ ha _ hc))
  have hbc' : ¬ ((conjAction C hC g b)∈S ∧ (conjAction C hC g c)∈S) := by
    rintro ⟨hb,hc⟩
    exact hbc (conj_commute_reflect g b.val c.val (hS _ hb _ hc))
  by_cases ha:conjAction C hC g a∈S <;>
    by_cases hb:conjAction C hC g b∈S <;>
    by_cases hc:conjAction C hC g c∈S <;> simp_all
section Rack
variable {X : Type*}
variable (R : X→Equiv.Perm X)
def RightDistributive : Prop := ∀ x y z : X, R z (R y x)=R (R z y) (R z x)
def innerGroup : Subgroup (Equiv.Perm X) := Subgroup.closure (Set.range R)
def innerAction : innerGroup R →* Equiv.Perm X := (innerGroup R).subtype
def liftR (x : X) : innerGroup R := ⟨R x,Subgroup.subset_closure ⟨x,rfl⟩⟩
theorem generator_equivariant (hd : RightDistributive R) (y x : X) :
    R (R y x)=R y*R x*(R y)⁻¹ := by
  apply Equiv.ext
  intro z
  simp only [Equiv.Perm.mul_apply]
  have h := hd ((R y)⁻¹ z) x y
  have hh : R y ((R y)⁻¹ z)=z := (R y).apply_symm_apply z
  rw [hh] at h
  exact h.symm
theorem inner_equivariant (hd : RightDistributive R) (g : Equiv.Perm X)
    (hg : g∈innerGroup R) : ∀ x, R (g x)=g*R x*g⁻¹ := by
  unfold innerGroup at hg
  induction hg using Subgroup.closure_induction with
  | mem g hg =>
    obtain ⟨y,rfl⟩ := hg
    exact generator_equivariant R hd y
  | one => intro x; simp
  | mul g h hg hh ihg ihh =>
    intro x
    simp only [Equiv.Perm.mul_apply,ihg,ihh,mul_inv_rev]
    group
  | inv g hg ih =>
    intro x
    have he := ih (g⁻¹ x)
    have hh : g (g⁻¹ x)=x := g.apply_symm_apply x
    rw [hh] at he
    calc
      R (g⁻¹ x) = g⁻¹*(g*R (g⁻¹ x)*g⁻¹)*g := by group
      _ = g⁻¹*R x*g := by rw [←he]
      _ = _ := by simp
theorem lift_equivariant (hd : RightDistributive R) (g : innerGroup R) (x : X) :
    liftR R (innerAction R g x)=g*liftR R x*g⁻¹ := by
  apply Subtype.ext
  exact inner_equivariant R hd g.val g.property x
theorem lift_generates : Subgroup.closure (Set.range (liftR R))=⊤ := by
  apply top_unique
  intro g _
  have hg : g.val∈innerGroup R := g.property
  have h : ∀ (p : Equiv.Perm X) (hp : p∈innerGroup R),
      (⟨p,hp⟩ : innerGroup R)∈Subgroup.closure (Set.range (liftR R)) := by
    intro p hp
    unfold innerGroup at hp
    induction hp using Subgroup.closure_induction with
    | mem p hp =>
      obtain ⟨x,rfl⟩ := hp
      exact Subgroup.subset_closure ⟨x,rfl⟩
    | one => exact Subgroup.one_mem _
    | mul p q hp hq ip iq => exact Subgroup.mul_mem _ ip iq
    | inv p hp ip => exact Subgroup.inv_mem _ ip
  exact h g.val hg
theorem range_invariant (hd : RightDistributive R) (g x : innerGroup R)
    (hx : x∈Set.range (liftR R)) : g*x*g⁻¹∈Set.range (liftR R) := by
  obtain ⟨a,rfl⟩ := hx
  exact ⟨innerAction R g a,lift_equivariant R hd g a⟩
theorem connected_rack_triangle (hd : RightDistributive R)
    (ht : ∀ x y : X, ∃ g : innerGroup R, innerAction R g x=y)
    (hn : ∃ x y : X,R x≠R y) :
    ∃ a b c : X, ¬Commute (R a) (R b) ∧ ¬Commute (R a) (R c) ∧ ¬Commute (R b) (R c) := by
  let C := Set.range (liftR R)
  have hi := range_invariant R hd
  have htrans : ∀ x y : C, ∃ g : innerGroup R, conjAction C hi g x=y := by
    intro x y
    obtain ⟨a,ha⟩ := x.property
    obtain ⟨b,hb⟩ := y.property
    obtain ⟨g,hg⟩ := ht a b
    refine ⟨g,?_⟩
    apply Subtype.ext
    change g*x.val*g⁻¹=y.val
    rw [←ha,←hb,← lift_equivariant R hd g a,hg]
  have hsize : ∃ x y : C,x≠y := by
    obtain ⟨a,b,h⟩ := hn
    refine ⟨⟨liftR R a,⟨a,rfl⟩⟩,⟨liftR R b,⟨b,rfl⟩⟩,?_⟩
    intro he
    exact h (congrArg (fun x:C => x.val.val) he)
  obtain ⟨x,y,z,hxy,hxz,hyz⟩ := triangle_exists C hi (lift_generates R) htrans hsize
  obtain ⟨a,ha⟩ := x.property
  obtain ⟨b,hb⟩ := y.property
  obtain ⟨c,hc⟩ := z.property
  refine ⟨a,b,c,?_,?_,?_⟩
  · intro h
    apply hxy
    rw [←ha,←hb]
    apply Subtype.ext
    exact h.eq
  · intro h
    apply hxz
    rw [←ha,←hc]
    apply Subtype.ext
    exact h.eq
  · intro h
    apply hyz
    rw [←hb,←hc]
    apply Subtype.ext
    exact h.eq
theorem connected_rack_clique_bound [Fintype X] (hd : RightDistributive R)
    (ht : ∀ x y : X, ∃ g : innerGroup R, innerAction R g x=y)
    (hn : ∃ x y : X,R x≠R y) (S : Finset X)
    (hS : ∀ x∈S,∀ y∈S, Commute (R x) (R y)) : 3*S.card≤Fintype.card X := by
  classical
  letI : Fintype (innerGroup R) := Fintype.ofFinite _
  obtain ⟨a,b,c,hab,hac,hbc⟩ := connected_rack_triangle R hd ht hn
  apply orbit_triangle_bound (innerAction R) ht S a b c
  intro g
  have h : ∀ x y : X, innerAction R g x∈S → innerAction R g y∈S → Commute (R x) (R y) := by
    intro x y hx hy
    have hh := hS _ hx _ hy
    change Commute (R (g.val x)) (R (g.val y)) at hh
    rw [inner_equivariant R hd g.val g.property x,inner_equivariant R hd g.val g.property y] at hh
    exact conj_commute_reflect g.val (R x) (R y) hh
  by_cases ha:innerAction R g a∈S <;> by_cases hb:innerAction R g b∈S <;>
    by_cases hc:innerAction R g c∈S <;> simp only [ha,hb,hc,if_true,if_false] <;>
    first | omega | exact False.elim (hab (h a b ha hb)) | exact False.elim (hac (h a c ha hc)) |
      exact False.elim (hbc (h b c hb hc))
theorem rack_dichotomy [Fintype X] (hd : RightDistributive R)
    (ht : ∀ x y : X, ∃ g : innerGroup R, innerAction R g x=y) :
    (∀ x y : X,R x=R y) ∨
    (∀ S : Finset X, (∀ x∈S,∀ y∈S,Commute (R x) (R y)) → 3*S.card≤Fintype.card X) := by
  classical
  by_cases h:∀ x y : X,R x=R y
  · exact Or.inl h
  · right
    intro S hs
    push Not at h
    exact connected_rack_clique_bound R hd ht h S hs
theorem nontrivial_quandle_not_constant
    (ht : ∀ x y : X, ∃ g : innerGroup R, innerAction R g x=y)
    (hq : ∀ x : X,R x x=x) (hn : ∃ x y : X,x≠y) :
    ∃ x y : X,R x≠R y := by
  classical
  by_contra hh
  push Not at hh
  have h1 : ∀ x : X,R x=1 := by
    intro x
    apply Equiv.ext
    intro y
    rw [hh x y,hq y,Equiv.Perm.one_apply]
  have h2 : ∀ (g : Equiv.Perm X),g∈innerGroup R → g=1 := by
    intro g hg
    unfold innerGroup at hg
    induction hg using Subgroup.closure_induction with
    | mem g hg => obtain ⟨x,rfl⟩ := hg; exact h1 x
    | one => rfl
    | mul g h hg hh ihg ihh => rw [ihg,ihh,mul_one]
    | inv g hg ih => rw [ih,inv_one]
  obtain ⟨x,y,hxy⟩ := hn
  obtain ⟨g,hg⟩ := ht x y
  change g.val x=y at hg
  rw [h2 g.val g.property,Equiv.Perm.one_apply] at hg
  exact hxy hg
theorem connected_quandle_clique_bound [Fintype X] (hd : RightDistributive R)
    (ht : ∀ x y : X, ∃ g : innerGroup R, innerAction R g x=y)
    (hq : ∀ x : X,R x x=x) (hn : ∃ x y : X,x≠y) (S : Finset X)
    (hS : ∀ x∈S,∀ y∈S,Commute (R x) (R y)) : 3*S.card≤Fintype.card X :=
  connected_rack_clique_bound R hd ht (nontrivial_quandle_not_constant R ht hq hn) S hS
theorem constant_cliques (h : ∀ x y : X,R x=R y) (S : Finset X) :
    ∀ x∈S,∀ y∈S,Commute (R x) (R y) := by
  intro x _ y _
  rw [h x y]
theorem constant_unique_maximal [Fintype X] (h : ∀ x y : X,R x=R y)
    (S : Finset X)
    (hmax : ∀ T : Finset X, S⊆T → (∀ x∈T,∀ y∈T,Commute (R x) (R y)) → T=S) :
    S=Finset.univ := (hmax Finset.univ (Finset.subset_univ S) (constant_cliques R h _)).symm
end Rack
def transpositionRack (y : Fin 3) : Equiv.Perm (Fin 3) := Equiv.swap (y+1) (y+2)
theorem transposition_distributive : RightDistributive transpositionRack := by
  unfold RightDistributive
  decide
theorem transposition_idem : ∀ x : Fin 3,transpositionRack x x=x := by decide
theorem transposition_connected :
    ∀ x y : Fin 3, ∃ g : innerGroup transpositionRack, innerAction transpositionRack g x=y := by
  intro x y
  have h : ∀ x y : Fin 3,∃ z : Fin 3,transpositionRack z x=y := by decide
  obtain ⟨z,hz⟩ := h x y
  exact ⟨liftR transpositionRack z,hz⟩
theorem transposition_sharp :
    ∃ S : Finset (Fin 3), (∀ x∈S,∀ y∈S, Commute (transpositionRack x) (transpositionRack y)) ∧
      3*S.card=Fintype.card (Fin 3) := by
  refine ⟨{0},?_,by decide⟩
  intro x hx y hy
  simp at hx hy
  subst x
  subst y
  exact Commute.refl _
#print axioms disjoint_move_commute
#print axioms conj_fix_iff
#print axioms no_triangle_conjugations_commute
#print axioms generated_conj_commute
#print axioms triangle_exists
#print axioms orbit_triangle_bound
#print axioms conj_commute_reflect
#print axioms conjugacy_class_clique_bound
#print axioms generator_equivariant
#print axioms inner_equivariant
#print axioms lift_equivariant
#print axioms lift_generates
#print axioms range_invariant
#print axioms connected_rack_triangle
#print axioms connected_rack_clique_bound
#print axioms rack_dichotomy
#print axioms nontrivial_quandle_not_constant
#print axioms connected_quandle_clique_bound
#print axioms constant_cliques
#print axioms constant_unique_maximal
#print axioms transposition_distributive
#print axioms transposition_idem
#print axioms transposition_connected
#print axioms transposition_sharp
end RackCliqueFormal
