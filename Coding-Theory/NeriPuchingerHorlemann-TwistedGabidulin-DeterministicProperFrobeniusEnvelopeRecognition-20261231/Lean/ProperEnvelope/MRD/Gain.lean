import MRD.Trace

namespace MRD
open scoped BigOperators
set_option linter.unusedSectionVars false

variable {F V E : Type*} [Field F]
structure GainGraph (V E F : Type*) [Field F] where
  tail : E → V
  head : E → V
  gain : E → Fˣ
  pinned : V → Prop

inductive Walk (G : GainGraph V E F) : V → V → Fˣ → Prop
  | nil (v) : Walk G v v 1
  | edge (e) : Walk G (G.tail e) (G.head e) (G.gain e)
  | reverse {a b g} : Walk G a b g → Walk G b a g⁻¹
  | append {a b c g h} : Walk G a b g → Walk G b c h → Walk G a c (h*g)

def Connected (G : GainGraph V E F) (a b : V) : Prop := ∃ g, Walk G a b g

def componentSetoid (G : GainGraph V E F) : Setoid V where
  r := Connected G
  iseqv := ⟨fun v => ⟨1,.nil v⟩,
    fun ⟨g,h⟩ => ⟨g⁻¹,.reverse h⟩,
    fun ⟨g,hg⟩ ⟨h,hh⟩ => ⟨h*g,.append hg hh⟩⟩

def Components (G : GainGraph V E F) := Quotient (componentSetoid G)

def classOf (G : GainGraph V E F) (v : V) : Components G := Quotient.mk _ v

noncomputable def root (G : GainGraph V E F) (C : Components G) : V := Quotient.out C

theorem root_class (G : GainGraph V E F) (C : Components G) : classOf G (root G C) = C :=
  Quotient.out_eq C

theorem class_eq_iff (G : GainGraph V E F) (a b : V) :
    classOf G a = classOf G b ↔ Connected G a b := Quotient.eq

theorem root_connected (G : GainGraph V E F) (v : V) :
    Connected G (root G (classOf G v)) v :=
  (class_eq_iff G _ _).mp (root_class G _)

def Balanced (G : GainGraph V E F) (C : Components G) : Prop :=
  ∀ v, classOf G v = C → ∀ g, Walk G v v g → g = 1

def Unpinned (G : GainGraph V E F) (C : Components G) : Prop :=
  ∀ v, classOf G v = C → ¬ G.pinned v

def Good (G : GainGraph V E F) := {C : Components G // Balanced G C ∧ Unpinned G C}

noncomputable def potential (G : GainGraph V E F) (v : V) : Fˣ :=
  Classical.choose (root_connected G v)

theorem potential_walk (G : GainGraph V E F) (v : V) :
    Walk G (root G (classOf G v)) v (potential G v) :=
  Classical.choose_spec (root_connected G v)

theorem balanced_unique (G : GainGraph V E F) {a b : V} {g h : Fˣ}
    (hb : Balanced G (classOf G a)) (hg : Walk G a b g) (hh : Walk G a b h) :
    g = h := by
  have hc := hb a rfl _ (.append hg (.reverse hh))
  exact (inv_mul_eq_one.mp hc).symm

theorem potential_root (G : GainGraph V E F) (C : Components G) (hb : Balanced G C) :
    potential G (root G C) = 1 := by
  have hh := potential_walk G (root G C)
  rw [root_class] at hh
  exact hb _ (root_class G C) _ hh

theorem potential_edge (G : GainGraph V E F) (e : E)
    (hb : Balanced G (classOf G (G.tail e))) :
    potential G (G.head e) = G.gain e * potential G (G.tail e) := by
  have hc := (class_eq_iff G _ _).mpr ⟨_,Walk.edge e⟩
  have hh := potential_walk G (G.head e)
  rw [← hc] at hh
  apply balanced_unique G (a := root G (classOf G (G.tail e))) (b := G.head e)
  · rw [root_class]; exact hb
  · exact hh
  · exact .append (potential_walk G _) (.edge e)

def Sol (G : GainGraph V E F) : Submodule F (V → F) where
  carrier := {x | (∀ v, G.pinned v → x v = 0) ∧
    (∀ e, x (G.head e) = (G.gain e : F) * x (G.tail e))}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    exact ⟨fun v hv => by simp [hx.1 v hv,hy.1 v hv],
      fun e => by simp [hx.2 e,hy.2 e,mul_add]⟩
  smul_mem' := by
    intro r x hx
    exact ⟨fun v hv => by simp [hx.1 v hv],
      fun e => by simp [hx.2 e,mul_left_comm]⟩

theorem walk_transport (G : GainGraph V E F) (x : Sol G) {a b : V} {g : Fˣ}
    (h : Walk G a b g) : x.val b = (g : F)*x.val a := by
  induction h with
  | nil v => simp
  | edge e => exact x.property.2 e
  | reverse h ih =>
    rw [ih]
    simp
  | append h₁ h₂ ih₁ ih₂ => rw [ih₂,ih₁,Units.val_mul,mul_assoc]

theorem solution_root (G : GainGraph V E F) (x : Sol G) (v : V) :
    x.val v = (potential G v : F) * x.val (root G (classOf G v)) :=
  walk_transport G x (potential_walk G v)

theorem nonzero_good (G : GainGraph V E F) (x : Sol G) (C : Components G)
    (hn : x.val (root G C) ≠ 0) : Balanced G C ∧ Unpinned G C := by
  have hne (v : V) (hv : classOf G v = C) : x.val v ≠ 0 := by
    rw [solution_root G x v,hv]
    exact mul_ne_zero (Units.ne_zero _) hn
  constructor
  · intro v hv g hg
    have hh := walk_transport G x hg
    have h1 : (g : F) = 1 := mul_right_cancel₀ (hne v hv) (by simpa using hh.symm)
    exact Units.ext h1
  · intro v hv hp
    exact hne v hv (x.property.1 v hp)

noncomputable def recover (G : GainGraph V E F) (z : Good G → F) (v : V) : F := by
  classical
  exact
  if h : Balanced G (classOf G v) ∧ Unpinned G (classOf G v) then
    (potential G v : F) * z ⟨classOf G v,h⟩ else 0

theorem recover_mem (G : GainGraph V E F) (z : Good G → F) : recover G z ∈ Sol G := by
  classical
  constructor
  · intro v hv
    have hn : ¬ (Balanced G (classOf G v) ∧ Unpinned G (classOf G v)) :=
      fun h => h.2 v rfl hv
    simp [recover,hn]
  · intro e
    have hc := (class_eq_iff G _ _).mpr ⟨_,Walk.edge e⟩
    by_cases h : Balanced G (classOf G (G.tail e)) ∧ Unpinned G (classOf G (G.tail e))
    · have h' : Balanced G (classOf G (G.head e)) ∧ Unpinned G (classOf G (G.head e)) := hc ▸ h
      rw [recover,dif_pos h',recover,dif_pos h,potential_edge G e h.1,Units.val_mul,mul_assoc]
      have heq : (⟨classOf G (G.head e),h'⟩ : Good G) = ⟨classOf G (G.tail e),h⟩ := Subtype.ext hc.symm
      rw [heq]
    · have h' : ¬ (Balanced G (classOf G (G.head e)) ∧ Unpinned G (classOf G (G.head e))) := hc ▸ h
      simp [recover,h,h']

noncomputable def componentEquiv (G : GainGraph V E F) : Sol G ≃ₗ[F] (Good G → F) where
  toFun x C := x.val (root G C.val)
  invFun z := ⟨recover G z,recover_mem G z⟩
  left_inv x := by
    apply Subtype.ext
    funext v
    change recover G (fun C => x.val (root G C.val)) v = x.val v
    by_cases h : Balanced G (classOf G v) ∧ Unpinned G (classOf G v)
    · rw [recover,dif_pos h,solution_root G x v]
    · rw [recover,dif_neg h,solution_root G x v]
      have hn : x.val (root G (classOf G v)) = 0 := by
        by_contra hn
        exact h (nonzero_good G x _ hn)
      simp [hn]
  right_inv z := by
    funext C
    change recover G z (root G C.val) = z C
    have h : Balanced G (classOf G (root G C.val)) ∧ Unpinned G (classOf G (root G C.val)) := by
      rw [root_class]
      exact C.property
    rw [recover,dif_pos h,potential_root G C.val C.property.1]
    simp only [Units.val_one,one_mul]
    congr 1
    exact Subtype.ext (root_class G C.val)
  map_add' x y := by rfl
  map_smul' r x := by rfl

end MRD
#print axioms MRD.root_class
#print axioms MRD.class_eq_iff
#print axioms MRD.root_connected
#print axioms MRD.potential_walk
#print axioms MRD.balanced_unique
#print axioms MRD.potential_root
#print axioms MRD.potential_edge
#print axioms MRD.walk_transport
#print axioms MRD.solution_root
#print axioms MRD.nonzero_good
#print axioms MRD.recover_mem
#print axioms MRD.componentEquiv
