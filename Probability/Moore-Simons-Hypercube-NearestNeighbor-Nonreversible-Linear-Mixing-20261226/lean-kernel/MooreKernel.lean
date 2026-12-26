import MooreGrayClock

namespace MooreKernel
open MooreGrayClock
open Finset
open scoped BigOperators

abbrev State (M d : ℕ) := ZMod M × (Fin (d+1) → ZMod 2) × ZMod 2

def address {M d : ℕ} (x : ZMod M) : Fin (d+1) :=
  ⟨x.val % (d+1),Nat.mod_lt _ (by omega)⟩

def toggle {d : ℕ} (i : Fin (d+1)) (w : Fin (d+1) → ZMod 2) :
    Fin (d+1) → ZMod 2 := fun j => w j + if j=i then 1 else 0

theorem toggle_twice {d : ℕ} (i : Fin (d+1)) (w : Fin (d+1) → ZMod 2) :
    toggle i (toggle i w)=w := by
  funext j
  by_cases h : j=i
  · simp [toggle,h,add_assoc,show (1+1 : ZMod 2)=0 by decide]
  · simp [toggle,h]

def dataPerm {M d : ℕ} (coin : Bool) (x : ZMod M) (w : Fin (d+1) → ZMod 2) :
    Fin (d+1) → ZMod 2 := if coin then toggle (address x) w else w

theorem dataPerm_twice {M d : ℕ} (c : Bool) (x : ZMod M) (w : Fin (d+1) → ZMod 2) :
    dataPerm c x (dataPerm c x w)=w := by
  cases c <;> simp [dataPerm,toggle_twice]

def pointerPerm {M : ℕ} (b : Bool) (x : ZMod M) : ZMod M :=
  if b then reflect x else advance x

def pointerInv {M : ℕ} (b : Bool) (x : ZMod M) : ZMod M :=
  if b then reflect x else x-1

theorem pointerInv_left {M : ℕ} (b : Bool) (x : ZMod M) :
    pointerInv b (pointerPerm b x)=x := by cases b <;> simp [pointerPerm,pointerInv,reflect,advance] 

theorem pointerInv_right {M : ℕ} (b : Bool) (x : ZMod M) :
    pointerPerm b (pointerInv b x)=x := by cases b <;> simp [pointerPerm,pointerInv,reflect,advance] 

/-- On phase zero, data flip or hold, on phase one, pointer advance/reflection.
    The omitted coordinate is recovered exactly by parityEquiv. -/
def active {M d : ℕ} (c b : Bool) (z : State M d) : State M d :=
  if z.2.2=0 then (z.1,dataPerm c z.1 z.2.1,1) else
    (pointerPerm b z.1,z.2.1,0)

def activeInv {M d : ℕ} (c b : Bool) (z : State M d) : State M d :=
  if z.2.2=1 then (z.1,dataPerm c z.1 z.2.1,0) else
    (pointerInv b z.1,z.2.1,1)

theorem two_values (r : ZMod 2) : r=0 ∨ r=1 := by decide +revert

def activeEquiv (M d : ℕ) (c b : Bool) : State M d ≃ State M d where
  toFun := active c b
  invFun := activeInv c b
  left_inv := by
    rintro ⟨x,w,r⟩
    rcases two_values r with rfl|rfl <;>
      simp [active,activeInv,dataPerm_twice,pointerInv_left,show (0 : ZMod 2)≠1 by decide,
        show (1 : ZMod 2)≠0 by decide]
  right_inv := by
    rintro ⟨x,w,r⟩
    rcases two_values r with rfl|rfl <;>
      simp [active,activeInv,dataPerm_twice,pointerInv_right,show (0 : ZMod 2)≠1 by decide,
        show (1 : ZMod 2)≠0 by decide]

theorem active_phase {M d : ℕ} (c b : Bool) (z : State M d) :
    (active c b z).2.2=z.2.2+1 := by
  rcases z with ⟨x,w,r⟩
  rcases two_values r with rfl|rfl <;>
    simp [active,show (1 : ZMod 2)≠0 by decide,show (1+1 : ZMod 2)=0 by decide]

/-- Independent data fair coin and pointer reflection coin p. -/
noncomputable def weight (p : ℝ) (b : Bool) : ℝ := if b then p/2 else (1-p)/2

noncomputable def P {M d : ℕ} (p : ℝ) (x y : State M d) : ℝ :=
  ∑ c : Bool, ∑ b : Bool, if active c b x=y then weight p b else 0

theorem weight_sum (p : ℝ) : ∑ _c : Bool, ∑ b : Bool, weight p b=1 := by
  simp [weight]
  ring

theorem P_nonneg {M d : ℕ} (p : ℝ) (hp : 0≤p) (hp' : p≤1) (x y : State M d) :
    0≤P p x y := by
  apply sum_nonneg
  intro c hc
  apply sum_nonneg
  intro b hb
  cases b <;> simp [weight] <;> split <;> linarith

theorem P_row {M d : ℕ} [NeZero M] (p : ℝ) (x : State M d) :
    ∑ y, P p x y=1 := by
  unfold P
  rw [sum_comm]
  simp_rw [sum_comm (s := (univ : Finset (State M d))) (t := (univ : Finset Bool))]
  simp [weight]
  ring

theorem P_col {M d : ℕ} [NeZero M] (p : ℝ) (y : State M d) :
    ∑ x, P p x y=1 := by
  unfold P
  rw [sum_comm]
  simp_rw [sum_comm (s := (univ : Finset (State M d))) (t := (univ : Finset Bool))]
  have he (c b : Bool) (x : State M d) : active c b x=y ↔ x=(activeEquiv M d c b).symm y := by
    change (activeEquiv M d c b) x=y ↔ _
    exact Equiv.apply_eq_iff_eq_symm_apply _
  simp_rw [he]
  simp [weight]
  ring

def bit (b : Bool) : ZMod 2 := if b then 1 else 0

theorem bit_diff (a b : Bool) (h : a≠b) : bit b-bit a=1 := by
  cases a <;> cases b <;> simp_all [bit] 

theorem clock_sum_flip {k : ℕ} (x y : Fin k → Bool) (h : OneFlip x y) :
    (∑ j, bit (y j))-(∑ j, bit (x j))=1 := by
  rcases h with ⟨i,hi,he⟩
  rw [← sum_sub_distrib]
  have H (j : Fin k) : bit (y j)-bit (x j) = if j=i then 1 else 0 := by
    by_cases hji : j=i
    · subst j
      simpa using bit_diff _ _ hi
    · simp [hji,he j hji]
  simp_rw [H]
  simp

theorem data_sum_flip {d : ℕ} (i : Fin (d+1)) (w : Fin (d+1) → ZMod 2) :
    (∑ j, toggle i w j)-(∑ j, w j)=1 := by
  rw [← sum_sub_distrib]
  have H (j : Fin (d+1)) : toggle i w j-w j = if j=i then 1 else 0 := by
    unfold toggle
    ring
  simp_rw [H]
  simp

theorem advance_val {M : ℕ} [NeZero M] (x : ZMod M) :
    (advance x).val=(x.val+1)%M := by
  unfold advance
  have h : x+1=((x.val+1 : ℕ) : ZMod M) := by simp
  rw [h,ZMod.val_natCast]

theorem reflect_val {M : ℕ} [NeZero M] (x : ZMod M) :
    (reflect x).val=M-1-x.val := by
  have hx := ZMod.val_lt x
  have h : reflect x=((M-1-x.val : ℕ) : ZMod M) := by
    unfold reflect
    rw [Nat.cast_sub (by omega : x.val≤M-1),Nat.cast_sub (by omega : 1≤M)]
    simp
  rw [h,ZMod.val_natCast_of_lt (by omega)]

theorem pointer_gray_local (k : ℕ) (b : Bool) (x : ZMod (2^(k+1))) :
    OneFlip (gray (k+1) x.val) (gray (k+1) (pointerPerm b x).val) := by
  cases b
  · simp only [pointerPerm,Bool.false_eq_true,if_false,advance_val]
    exact gray_cyclic_advance k ⟨x.val,ZMod.val_lt x⟩
  · simp only [pointerPerm,if_true,reflect_val]
    exact gray_reflection k _ (ZMod.val_lt x)

/-- Physical bits: actual Gray clock, data, and one auxiliary bit. -/
abbrev Physical (k d : ℕ) := (Fin (k+1) → Bool) × (Fin (d+1) → ZMod 2) × ZMod 2

def physical {k d : ℕ} (z : State (2^(k+1)) d) : Physical k d :=
  let g := gray (k+1) z.1.val
  (g,z.2.1,auxiliary (k+1) (d+1) (bit ∘ g) z.2.1 z.2.2)

def PhysicalEdge {k d : ℕ} (x y : Physical k d) : Prop :=
  (OneFlip x.1 y.1 ∧ x.2=y.2) ∨
  (x.1=y.1 ∧ (∃ j : Fin (d+1), x.2.1 j≠y.2.1 j ∧
    ∀ i, i≠j → x.2.1 i=y.2.1 i) ∧ x.2.2=y.2.2) ∨
  (x.1=y.1 ∧ x.2.1=y.2.1 ∧ x.2.2≠y.2.2)

theorem toggle_local {d : ℕ} (i : Fin (d+1)) (w : Fin (d+1) → ZMod 2) :
    w i≠toggle i w i ∧ ∀ j, j≠i → w j=toggle i w j := by
  constructor
  · simp [toggle,show (1 : ZMod 2)≠0 by decide]
  · intro j hj
    simp [toggle,hj]

theorem active_physical_edge (k d : ℕ) (c b : Bool) (z : State (2^(k+1)) d) :
    PhysicalEdge (physical z) (physical (active c b z)) := by
  rcases z with ⟨x,w,r⟩
  rcases two_values r with rfl|rfl
  · cases c
    · change PhysicalEdge
        (gray (k+1) x.val,w,auxiliary (k+1) (d+1) (bit ∘ gray (k+1) x.val) w 0)
        (gray (k+1) x.val,w,auxiliary (k+1) (d+1) (bit ∘ gray (k+1) x.val) w 1)
      right; right
      refine ⟨rfl,rfl,?_⟩
      unfold auxiliary
      intro h
      have h' : (0 : ZMod 2)=1 := by linear_combination h
      exact (show (0 : ZMod 2)≠1 by decide) h'
    · change PhysicalEdge
        (gray (k+1) x.val,w,auxiliary (k+1) (d+1) (bit ∘ gray (k+1) x.val) w 0)
        (gray (k+1) x.val,toggle (address x) w,
          auxiliary (k+1) (d+1) (bit ∘ gray (k+1) x.val) (toggle (address x) w) 1)
      right; left
      refine ⟨rfl,⟨address x,(toggle_local _ _).1,(toggle_local _ _).2⟩,?_⟩
      unfold auxiliary
      have h := data_sum_flip (address (d := d) x) w
      linear_combination h
  · change PhysicalEdge
      (gray (k+1) x.val,w,auxiliary (k+1) (d+1) (bit ∘ gray (k+1) x.val) w 1)
      (gray (k+1) (pointerPerm b x).val,w,
        auxiliary (k+1) (d+1) (bit ∘ gray (k+1) (pointerPerm b x).val) w 0)
    left
    refine ⟨pointer_gray_local k b x,Prod.ext rfl ?_⟩
    unfold auxiliary
    have h := clock_sum_flip _ _ (pointer_gray_local k b x)
    simp only [Function.comp_apply]
    have h2 : (1+1 : ZMod 2)=0 := by decide
    linear_combination h+h2

theorem physical_injective (k d : ℕ) : Function.Injective (physical (k := k) (d := d)) := by
  rintro ⟨x,w,r⟩ ⟨y,v,s⟩ h
  have hg := congrArg Prod.fst h
  have hv := gray_injective_bounded (k+1) x.val y.val (ZMod.val_lt x) (ZMod.val_lt y) hg
  have hx : x=y := ZMod.val_injective _ hv
  subst y
  have hw := congrArg (fun z : Physical k d => z.2.1) h
  change w=v at hw
  subst v
  have ha := congrArg (fun z : Physical k d => z.2.2) h
  change auxiliary _ _ _ _ r = auxiliary _ _ _ _ s at ha
  have hr : r=s := by
    have hh := congrArg (phase (k+1) (d+1) (bit ∘ gray (k+1) x.val) w) ha
    simpa only [phase_auxiliary] using hh
  subst s
  rfl

theorem physical_bijective (k d : ℕ) : Function.Bijective (physical (k := k) (d := d)) := by
  apply (Fintype.bijective_iff_injective_and_card _).2
  exact ⟨physical_injective k d,by simp⟩

theorem pointer_not_fixed (k : ℕ) (b : Bool) (x : ZMod (2^(k+1))) :
    pointerPerm b x≠x := by
  intro h
  have hg := pointer_gray_local k b x
  rw [h] at hg
  obtain ⟨i,hi,_⟩ := hg
  exact hi rfl

theorem P_support_edge (k d : ℕ) (p : ℝ) (x y : State (2^(k+1)) d) :
    P p x y≠0 → PhysicalEdge (physical x) (physical y) := by
  intro h
  by_contra hn
  have he (c b : Bool) : active c b x≠y := by
    intro hh
    exact hn (hh ▸ active_physical_edge k d c b x)
  apply h
  simp [P,he]

theorem phase0_no_reverse (k d : ℕ) (c b c' b' : Bool) (z : State (2^(k+1)) d)
    (h : z.2.2=0) : active c' b' (active c b z)≠z := by
  rcases z with ⟨x,w,r⟩
  change r=0 at h
  subst r
  intro hh
  have hx := congrArg Prod.fst hh
  change pointerPerm b' x=x at hx
  exact pointer_not_fixed k b' x hx

theorem P_nonreversible (k d : ℕ) (p : ℝ) (hp : 0<p) (hp' : p<1) :
    ∃ x y : State (2^(k+1)) d, 0<P p x y ∧ P p y x=0 := by
  let x : State (2^(k+1)) d := (0,fun _ => 0,0)
  let y := active false false x
  refine ⟨x,y,?_,?_⟩
  · unfold P
    have hb : 0 < ∑ b : Bool, if active false b x=y then weight p b else 0 := by
      have h0 : active false false x=y := rfl
      have h1 : active false true x=y := rfl
      simp [h0,h1,weight]
      linarith
    have ht : 0 ≤ ∑ b : Bool, if active true b x=y then weight p b else 0 := by
      apply sum_nonneg
      intro b hb
      cases b <;> simp [weight] <;> split <;> linarith
    simp only [Fintype.sum_bool] at hb ht ⊢
    linarith
  · have he (c b : Bool) : active c b y≠x :=
      phase0_no_reverse k d false false c b x rfl
    simp [P,he]


noncomputable def physicalEquiv (k d : ℕ) : State (2^(k+1)) d ≃ Physical k d :=
  Equiv.ofBijective _ (physical_bijective k d)

/-- Exact active transition matrix on the physical bits, without hidden coordinates. -/
noncomputable def physicalP {k d : ℕ} (p : ℝ) (x y : Physical k d) : ℝ :=
  P p ((physicalEquiv k d).symm x) ((physicalEquiv k d).symm y)

theorem physicalP_nonneg {k d : ℕ} (p : ℝ) (hp : 0≤p) (hp' : p≤1) (x y : Physical k d) :
    0≤physicalP p x y := P_nonneg p hp hp' _ _

theorem physicalP_row {k d : ℕ} (p : ℝ) (x : Physical k d) :
    ∑ y, physicalP p x y=1 := by
  unfold physicalP
  rw [Equiv.sum_comp]
  exact P_row _ _

theorem physicalP_col {k d : ℕ} (p : ℝ) (y : Physical k d) :
    ∑ x, physicalP p x y=1 := by
  unfold physicalP
  rw [Equiv.sum_comp (physicalEquiv k d).symm (fun z => P p z ((physicalEquiv k d).symm y))]
  exact P_col _ _

theorem physicalP_local {k d : ℕ} (p : ℝ) (x y : Physical k d) :
    physicalP p x y ≠ 0 → PhysicalEdge x y := by
  intro h
  have he := P_support_edge k d p ((physicalEquiv k d).symm x) ((physicalEquiv k d).symm y) h
  change PhysicalEdge ((physicalEquiv k d) ((physicalEquiv k d).symm x))
    ((physicalEquiv k d) ((physicalEquiv k d).symm y)) at he
  simpa using he

theorem physicalP_nonreversible {k d : ℕ} (p : ℝ) (hp : 0<p) (hp' : p<1) :
    ∃ x y : Physical k d, 0<physicalP p x y ∧ physicalP p y x=0 := by
  obtain ⟨x,y,h1,h2⟩ := P_nonreversible k d p hp hp'
  refine ⟨physicalEquiv k d x,physicalEquiv k d y,?_⟩
  simpa [physicalP] using And.intro h1 h2

theorem physicalP_card (k d : ℕ) : Fintype.card (Physical k d)=2^(k+d+3) := by
  simp [pow_add]
  ring


end MooreKernel
#print axioms MooreKernel.activeEquiv
#print axioms MooreKernel.active_phase
#print axioms MooreKernel.P_nonneg
#print axioms MooreKernel.P_row
#print axioms MooreKernel.P_col
#print axioms MooreKernel.active_physical_edge
#print axioms MooreKernel.physical_bijective
#print axioms MooreKernel.pointer_not_fixed
#print axioms MooreKernel.P_support_edge
#print axioms MooreKernel.phase0_no_reverse
#print axioms MooreKernel.P_nonreversible
#print axioms MooreKernel.physicalP_nonneg
#print axioms MooreKernel.physicalP_row
#print axioms MooreKernel.physicalP_col
#print axioms MooreKernel.physicalP_local
#print axioms MooreKernel.physicalP_nonreversible
#print axioms MooreKernel.physicalP_card
