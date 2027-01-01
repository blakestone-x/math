import Census
open CD Subgroup
namespace Spectrum.Census
variable {G : Type} [Group G] {n : ℕ}

def translates (c : G → ℕ) (l : List G) (x : G) (s : ℕ) :=
  (l.filter (bits c s)).foldl (fun a z => a ||| 2^c (z*x) ||| 2^c (z*x*x))
    (s ||| 2^c (x*x*x))

theorem translates_ok {c : G → ℕ} {H : Subgroup G} {s : ℕ} {x : G}
    (hc : Function.Injective c) (a : List G) (h : inside c H s) (hx : x ∈ H) :
    inside c H (translates c a x s) := by
  unfold translates
  apply fold _ _ (push hc h (H.mul_mem (H.mul_mem hx hx) hx))
  intro _ z hz hr
  have hm := H.mul_mem (h z (List.mem_filter.mp hz).2) hx
  exact push hc (push hc hr hm) (H.mul_mem hm hx)

variable [Fintype G]
structure Fast (c : G → ℕ) (a : List G) (r : Fin n → ℕ) : Prop where
  code : ∀ x y, c x = c y → x = y
  bot : ∃ i, ∀ x, bits c (r i) x = true ↔ x = 1
  closed : ∀ i, bits c (r i) 1 = true ∧
    ∀ x, bits c (r i) x = true → bits c (r i) x⁻¹ = true ∧
      ∀ y, bits c (r i) y = true → bits c (r i) (x*y) = true
  unique : ∀ i j, (∀ x, bits c (r i) x = bits c (r j) x) → i = j
  complete : ∀ i x, bits c (r i) x = false →
    hit c r i x (translates c a x (r i))

variable {c : G → ℕ} {a : List G} {r : Fin n → ℕ}
namespace Fast
variable (h : Fast c a r)
include h

def row (h : Fast c a r) (i : Fin n) : Subgroup G where
  carrier := {x | bits c (r i) x = true}
  one_mem' := (h.closed i).1
  mul_mem' hx hy := ((h.closed i).2 _ hx).2 _ hy
  inv_mem' hx := ((h.closed i).2 _ hx).1

theorem inj : Function.Injective h.row := by
  intro i j eq
  apply h.unique
  intro x
  exact Bool.eq_iff_iff.mpr (show x ∈ h.row i ↔ x ∈ h.row j by rw [eq])

theorem surj : Function.Surjective h.row := by
  classical
  intro L
  let f := fun i => Nat.card (h.row i)
  let t := Finset.univ.filter fun i => h.row i ≤ L
  have ne : t.Nonempty := by
    obtain ⟨i,hi⟩ := h.bot
    exact ⟨i,Finset.mem_filter.mpr ⟨Finset.mem_univ _,fun x hx => (hi x).mp hx ▸ L.one_mem⟩⟩
  obtain ⟨i,hi,ma⟩ := t.exists_max_image f ne
  have subl := (Finset.mem_filter.mp hi).2
  refine ⟨i,le_antisymm subl ?_⟩
  by_contra bad
  have ne' : (Finset.univ.filter fun x : G => x ∈ L ∧ x ∉ h.row i).Nonempty := by
    change ¬∀ x ∈ L, x ∈ h.row i at bad
    push_neg at bad
    obtain ⟨x,hx⟩ := bad
    exact ⟨x,Finset.mem_filter.mpr ⟨Finset.mem_univ _,hx⟩⟩
  obtain ⟨x,hx,mi⟩ := Finset.exists_min_image _ c ne'
  obtain ⟨xl,xs⟩ := (Finset.mem_filter.mp hx).2
  have init : inside c L (r i) := fun _ he => subl he
  have hc : Function.Injective c := fun x y => h.code x y
  have hu := translates_ok hc a init xl
  rcases h.complete i x (Bool.eq_false_iff.mpr xs) with hy|hj
  · obtain ⟨y,lt,yn,yu⟩ := hy
    exact (not_lt.mpr (mi y (Finset.mem_filter.mpr ⟨Finset.mem_univ _,
      hu y yu,Bool.eq_false_iff.mp yn⟩))) lt
  obtain ⟨j,neij,s₁,s₂⟩ := hj
  have jl : h.row j ≤ L := fun _ e => hu _ (sub_use s₂ e)
  have ij : h.row i ≤ h.row j := fun _ e => sub_use s₁ e
  exact neij (h.inj (eq_of_le_of_card_ge ij (ma j (Finset.mem_filter.mpr
    ⟨Finset.mem_univ _,jl⟩))).symm)

theorem count : total G = n :=
  (Nat.card_congr (Equiv.ofBijective _ ⟨h.inj,h.surj⟩).symm).trans (by rw [Nat.card_eq_fintype_card,Fintype.card_fin])

variable [DecidableEq G]
omit h in
def score (c : G → ℕ) (r : Fin n → ℕ) (i : Fin n) : ℕ :=
  (Finset.univ.filter fun x => bits c (r i) x = true).card *
  (Finset.univ.filter fun y => ∀ x, bits c (r i) x = true → x*y = y*x).card

theorem measure (i : Fin n) : m (h.row i) = score c r i := by
  unfold m score
  have e : Nat.card (h.row i) = (Finset.univ.filter fun x => bits c (r i) x = true).card := by
    change Nat.card {x // bits c (r i) x = true} = _
    rw [Nat.card_eq_fintype_card,Fintype.card_subtype]
  rw [e]
  congr 1
  let T := {y : G // ∀ x, bits c (r i) x = true → x*y = y*x}
  let f : centralizer (h.row i : Set G) ≃ T :=
    Equiv.subtypeEquiv (Equiv.refl G) fun _ => mem_centralizer_iff
  rw [Nat.card_congr f]
  unfold T
  rw [Nat.card_eq_fintype_card,Fintype.card_subtype]

theorem exact_good (v l : ℕ)
    (bound : ∀ i, score c r i ≤ v)
    (pos : 0 < l)
    (num : (Finset.univ.filter fun i => score c r i = v).card = l) :
    good G = l := by
  obtain ⟨j,hj⟩ := Finset.card_pos.mp (pos.trans_eq num.symm)
  have mj := (Finset.mem_filter.mp hj).2
  let e := Equiv.ofBijective _ (show Function.Bijective h.row from ⟨h.inj,h.surj⟩)
  have iff (i : Fin n) : score c r i = v ↔ Maximal (e i) := by
    change _ ↔ Maximal (h.row i)
    constructor
    · intro eq U
      obtain ⟨k,rfl⟩ := h.surj U
      rw [h.measure,h.measure,eq]
      exact bound _
    intro mx
    have a := mx (h.row j)
    rw [h.measure,h.measure,mj] at a
    exact le_antisymm (bound _) a
  unfold good
  rw [← Nat.card_congr (Equiv.subtypeEquiv e iff),Nat.card_eq_fintype_card,
    Fintype.card_subtype,num]
end Fast
end Spectrum.Census
