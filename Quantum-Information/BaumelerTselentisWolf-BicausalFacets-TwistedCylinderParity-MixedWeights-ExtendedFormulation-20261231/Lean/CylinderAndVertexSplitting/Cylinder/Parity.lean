import Cylinder.Base
import Mathlib.Logic.Equiv.Fin.Rotate

namespace Cylinder
set_option linter.unnecessarySimpa false
open scoped BigOperators

abbrev Vertex (n : ℕ) := Fin (n+2) × Bool
abbrev Arc (n : ℕ) := Vertex n × Bool

def flip {n : ℕ} (v : Vertex n) : Vertex n := (v.1,!v.2)

def twistBit (n : ℕ) (tw : Bool) : Equiv.Perm (Vertex n) where
  toFun v := (v.1, if tw && decide (v.1 = Fin.last (n+1)) then !v.2 else v.2)
  invFun v := (v.1, if tw && decide (v.1 = Fin.last (n+1)) then !v.2 else v.2)
  left_inv := by rintro ⟨j,b⟩; simp; split <;> simp
  right_inv := by rintro ⟨j,b⟩; simp; split <;> simp

def next (n : ℕ) (tw : Bool) : Equiv.Perm (Vertex n) :=
  (twistBit n tw).trans ((finRotate (n+2)).prodCongr (Equiv.refl Bool))

@[simp] theorem next_fst {n : ℕ} (tw : Bool) (v : Vertex n) :
    (next n tw v).1 = finRotate (n+2) v.1 := rfl

theorem next_ne {n : ℕ} (tw : Bool) (v : Vertex n) : next n tw v ≠ v := by
  intro h
  have he := congrArg Prod.fst h
  simp only [next_fst,finRotate_apply] at he
  have h' : (1 : Fin (n+2)) = 0 := by
    exact add_left_cancel (show v.1 + 1 = v.1 + 0 by simpa using he)
  have hh := congrArg Fin.val h'
  simp at hh

@[simp] theorem flip_ne {n : ℕ} (v : Vertex n) : flip v ≠ v := by
  rintro h
  have he := congrArg Prod.snd h
  cases v.2 <;> simp [flip, *] at he

@[simp] theorem flip_flip {n : ℕ} (v : Vertex n) : flip (flip v) = v := by
  rcases v with ⟨j,b⟩; simp [flip]

theorem next_flip {n : ℕ} (tw : Bool) (v : Vertex n) :
    next n tw (flip v) = flip (next n tw v) := by
  rcases v with ⟨j,b⟩
  simp [next,twistBit,flip]; split <;> simp

def cyl (n : ℕ) (tw : Bool) : Digraph (Vertex n) (Arc n) where
  tail := Prod.fst
  head e := if e.2 then next n tw e.1 else flip e.1
  loopless := by
    rintro ⟨v,b⟩
    cases b
    · exact (flip_ne v).symm
    · exact (next_ne tw v).symm

theorem cyl_simple (n : ℕ) (tw : Bool) : ArcSimple (cyl n tw) := by
  rintro ⟨v,b⟩ ⟨w,c⟩ h
  have hh : v = w := congrArg Prod.fst h
  subst w
  have hd := congrArg Prod.snd h
  cases b <;> cases c <;> try rfl
  · have he : flip v = next n tw v := hd
    have hc := congrArg Prod.fst he
    simp [flip] at hc
  · have he : next n tw v = flip v := hd
    have hc := congrArg Prod.fst he
    simp [flip] at hc


def col {n : ℕ} (v : Vertex n) : Finset (Vertex n) := {v,flip v}

theorem col_mem {n : ℕ} (v x : Vertex n) : x ∈ col v ↔ x.1 = v.1 := by
  rcases v with ⟨j,b⟩
  rcases x with ⟨i,c⟩
  cases b <;> cases c <;> simp [col,flip]

theorem crossing_singleton {n : ℕ} (tw : Bool) (v : Vertex n) :
    crossing (cyl n tw) {v} = {(v,false),(v,true)} := by
  ext ⟨u,b⟩
  cases b
  · simp [crossing,Cross,cyl]; rintro rfl; exact flip_ne _
  · simp [crossing,Cross,cyl]; rintro rfl; exact next_ne _ _

theorem crossing_complement {n : ℕ} (tw : Bool) (v : Vertex n) :
    crossing (cyl n tw) ({v}ᶜ) = {(flip v,false),((next n tw).symm v,true)} := by
  ext ⟨u,b⟩
  cases b
  · simp [crossing,Cross,cyl]
    constructor
    · rintro ⟨_,h⟩
      rw [← h,flip_flip]
    · rintro rfl
      exact ⟨flip_ne _,flip_flip _⟩
  · simp [crossing,Cross,cyl]
    constructor
    · rintro ⟨_,h⟩
      exact (next n tw).eq_symm_apply.mpr h
    · rintro rfl
      refine ⟨?_, (next n tw).apply_symm_apply _⟩
      intro he
      have hh := (next n tw).apply_symm_apply v
      rw [he] at hh
      exact next_ne tw v hh

theorem crossing_column {n : ℕ} (tw : Bool) (v : Vertex n) :
    crossing (cyl n tw) (col v) = {(v,true),(flip v,true)} := by
  ext ⟨u,b⟩
  cases b
  · simp [crossing,Cross,cyl,col_mem,flip]
  · simp [crossing,Cross,cyl,col_mem]
    constructor
    · rintro ⟨h,_⟩
      simpa [col] using (col_mem v u).mpr h
    · intro h
      have h' : u.1 = v.1 := (col_mem v u).mp (by simpa [col] using h)
      exact ⟨h',by simp [h']⟩

theorem cyl_card (n : ℕ) : Fintype.card (Vertex n) = 2*(n+2) ∧ Fintype.card (Arc n) = 4*(n+2) := by
  simp [Vertex,Arc]; omega

theorem proper_singleton {n : ℕ} (v : Vertex n) : Proper ({v} : Finset (Vertex n)) := by
  constructor
  · exact ⟨v,by simp⟩
  · intro h
    have hh : flip v ∈ ({v} : Finset (Vertex n)) := h ▸ Finset.mem_univ _
    exact flip_ne v (by simpa using hh)

theorem proper_complement {n : ℕ} (v : Vertex n) : Proper (({v} : Finset (Vertex n))ᶜ) := by
  constructor
  · exact ⟨flip v,by simp⟩
  · intro h
    have hh : v ∈ (({v} : Finset (Vertex n))ᶜ) := h ▸ Finset.mem_univ _
    simp at hh

theorem proper_column {n : ℕ} (tw : Bool) (v : Vertex n) : Proper (col v) := by
  constructor
  · exact ⟨v,by simp [col]⟩
  · intro h
    have hh : next n tw v ∈ col v := h ▸ Finset.mem_univ _
    have h' := (col_mem v _).mp hh
    simp at h'

noncomputable def unitWeight {n : ℕ} : Arc n → ℝ := fun _ => 1

theorem selected_rows {n : ℕ} (tw : Bool) (v : Vertex n) :
    cut (cyl n tw) unitWeight {v} = 2 ∧
    cut (cyl n tw) unitWeight ({v}ᶜ) = 2 ∧
    cut (cyl n tw) unitWeight (col v) = 2 := by
  classical
  simp [cut_filter,crossing_singleton,crossing_complement,crossing_column,unitWeight,
    Ne.symm (flip_ne v)]

theorem kernel_relations {n : ℕ} (tw : Bool) (z : Arc n → ℝ)
    (hz : ∀ U, Proper U → cut (cyl n tw) unitWeight U = 2 → cut (cyl n tw) z U = 0) :
    (∀ v, z (v,false) = -z (v,true)) ∧
    (∀ v, z (flip v,true) = -z (v,true)) ∧
    (∀ v, z (next n tw v,true) = -z (v,true)) := by
  classical
  have h₁ (v : Vertex n) := hz {v} (proper_singleton v) (selected_rows tw v).1
  have h₂ (v : Vertex n) := hz ({v}ᶜ) (proper_complement v) (selected_rows tw v).2.1
  have h₃ (v : Vertex n) := hz (col v) (proper_column tw v) (selected_rows tw v).2.2
  have h₁' (v : Vertex n) : z (v,false) + z (v,true) = 0 := by
    simpa [cut_filter,crossing_singleton] using h₁ v
  have h₂' (v : Vertex n) : z (flip v,false) + z ((next n tw).symm v,true) = 0 := by
    simpa [cut_filter,crossing_complement] using h₂ v
  have h₃' (v : Vertex n) : z (v,true) + z (flip v,true) = 0 := by
    have h := h₃ v
    rw [cut_filter,crossing_column,Finset.sum_insert,Finset.sum_singleton] at h
    · exact h
    · simp [Ne.symm (flip_ne v)]
  have hD (v : Vertex n) : z (v,false) = -z (v,true) := by linarith [h₁' v]
  have hF (v : Vertex n) : z (flip v,true) = -z (v,true) := by linarith [h₃' v]
  refine ⟨hD,hF,?_⟩
  intro v
  have hh := h₂' (next n tw v)
  simp only [Equiv.symm_apply_apply] at hh
  rw [hD,hF] at hh
  linarith


theorem next_regular {n j : ℕ} (hj : j+1 < n+2) (tw b : Bool) :
    next n tw (⟨j,by omega⟩,b) = (⟨j+1,hj⟩,b) := by
  have hnot : (⟨j,by omega⟩ : Fin (n+2)) ≠ Fin.last (n+1) := by
    intro h
    have hh := congrArg Fin.val h
    simp at hh; omega
  apply Prod.ext
  · simp only [next_fst,finRotate_apply]
    apply Fin.ext
    exact Fin.val_add_one_of_lt (show (⟨j,by omega⟩ : Fin (n+2)) < Fin.last (n+1) by simpa [Fin.lt_def] using (show j < n+1 by omega))
  · simp [next,twistBit,hnot]

theorem next_last (n : ℕ) (tw b : Bool) :
    next n tw (Fin.last (n+1),b) = (0, if tw then !b else b) := by
  apply Prod.ext
  · simp only [next_fst,finRotate_last]
  · simp [next,twistBit]

theorem alternating_column {n : ℕ} (tw : Bool) (H : Vertex n → ℝ)
    (hN : ∀ v, H (next n tw v) = -H v) :
    ∀ (j : ℕ) (hj : j < n+2) (b : Bool), H (⟨j,hj⟩,b) = (-1)^j * H (0,b) := by
  intro j
  induction j with
  | zero => intro h b; simp
  | succ j ih =>
    intro hj b
    have hh := hN (⟨j,by omega⟩,b)
    rw [next_regular hj] at hh
    rw [hh,ih (by omega) b, pow_succ]
    ring

theorem source_cylinder_rank_positive (n : ℕ) (tw : Bool)
    (hp : (-1 : ℝ)^(n+2) ≠ (if tw then -1 else 1)) :
    FullKernel (cyl n tw) unitWeight 2 := by
  intro z hz
  obtain ⟨hD,hF,hN⟩ := kernel_relations tw z hz
  let H : Vertex n → ℝ := fun v => z (v,true)
  have hA := alternating_column tw H hN
  have hlast (b : Bool) : H (0,if tw then !b else b) = (-1)^(n+2) * H (0,b) := by
    have hh := hN (Fin.last (n+1),b)
    rw [next_last] at hh
    change H (0,if tw then !b else b) = -H (Fin.last (n+1),b) at hh
    rw [hh]
    change -H (⟨n+1,by omega⟩,b) = (-1)^(n+2) * H (0,b)
    rw [hA (n+1) (by omega) b, pow_succ (-1 : ℝ) (n+1)]
    ring
  have h0 (b : Bool) : H (0,b) = 0 := by
    have hh : H (0,if tw then !b else b) = (if tw then -1 else 1) * H (0,b) := by
      cases tw
      · simp
      · simpa [H,flip] using hF (0,b)
    have he := (hlast b).symm.trans hh
    by_contra hn
    apply hp
    exact mul_right_cancel₀ hn he
  funext ⟨⟨j,b⟩,flag⟩
  have hzero : H (j,b) = 0 := by
    rw [hA j.val j.isLt b, h0, mul_zero]
  cases flag
  · change z ((j,b),false) = 0
    rw [hD]; exact neg_eq_zero.mpr hzero
  · exact hzero


def exits {n : ℕ} (U : Finset (Vertex n)) (f : Vertex n → Vertex n) :=
  Finset.univ.filter (fun v => v ∈ U ∧ f v ∉ U)

theorem exits_mem {n : ℕ} (U : Finset (Vertex n)) (f : Vertex n → Vertex n) (v : Vertex n) :
    v ∈ exits U f ↔ v ∈ U ∧ f v ∉ U := by simp [exits]

theorem no_exit_invariant {n : ℕ} (U : Finset (Vertex n)) (f : Equiv.Perm (Vertex n))
    (h : exits U f = ∅) : ∀ v, f v ∈ U ↔ v ∈ U := by
  have hc (v : Vertex n) (hv : v ∈ U) : f v ∈ U := by
    by_contra hn
    have hh := (exits_mem U f v).mpr ⟨hv,hn⟩
    simp [h] at hh
  have hsub : U.map f.toEmbedding ⊆ U := by
    intro x hx
    obtain ⟨y,hy,rfl⟩ := Finset.mem_map.mp hx
    exact hc y hy
  have heq := Finset.eq_of_subset_of_card_le hsub (by simp)
  intro v
  constructor
  · intro hv
    have hh : f v ∈ U.map f.toEmbedding := by rw [heq]; exact hv
    obtain ⟨y,hy,hxy⟩ := Finset.mem_map.mp hh
    exact (f.injective hxy) ▸ hy
  · exact hc v

theorem no_vertical_invariant {n : ℕ} (U : Finset (Vertex n))
    (h : exits U flip = ∅) : ∀ v, flip v ∈ U ↔ v ∈ U := by
  have hc (v : Vertex n) (hv : v ∈ U) : flip v ∈ U := by
    by_contra hn
    have hh := (exits_mem U flip v).mpr ⟨hv,hn⟩
    simp [h] at hh
  intro v
  exact ⟨fun h => by simpa using hc (flip v) h,hc v⟩

theorem both_invariant_improper {n : ℕ} (tw : Bool) (U : Finset (Vertex n))
    (hv : ∀ v, flip v ∈ U ↔ v ∈ U)
    (hh : ∀ v, next n tw v ∈ U ↔ v ∈ U) : ¬ Proper U := by
  have hA : ∀ (j : ℕ) (hj : j < n+2) (b : Bool), (⟨j,hj⟩,b) ∈ U ↔ (0,b) ∈ U := by
    intro j
    induction j with
    | zero => intro h b; rfl
    | succ j ih =>
      intro hj b
      have h := hh (⟨j,by omega⟩,b)
      rw [next_regular hj] at h
      exact h.trans (ih (by omega) b)
  have hB (v : Vertex n) : v ∈ U ↔ (0,false) ∈ U := by
    rcases v with ⟨j,b⟩
    rw [hA j.val j.isLt b]
    cases b
    · rfl
    · exact hv (0,false)
  intro hp
  obtain ⟨v,hvm⟩ := hp.1
  have h0 := (hB v).mp hvm
  apply hp.2
  ext x
  simp [(hB x).mpr h0]

theorem cut_exit_card {n : ℕ} (tw : Bool) (U : Finset (Vertex n)) :
    cut (cyl n tw) unitWeight U =
    (exits U flip).card + (exits U (next n tw)).card := by
  classical
  rw [cut,Fintype.sum_prod_type]
  simp only [Fintype.sum_bool,Cross,cyl,Bool.false_eq_true, ↓reduceIte, Finset.sum_add_distrib]
  simp [unitWeight,exits,add_comm]

theorem two_exits {n : ℕ} (U : Finset (Vertex n)) (f : Vertex n → Vertex n)
    (a b : Vertex n) (ha : a ∈ exits U f) (hb : b ∈ exits U f) (hne : a ≠ b) :
    2 ≤ (exits U f).card := by
  have hs : {a,b} ⊆ exits U f := by intro x hx; simp at hx; rcases hx with rfl | rfl <;> assumption
  have hc := Finset.card_le_card hs
  simpa [hne] using hc

theorem source_cylinder_minimum (n : ℕ) (tw : Bool) (U : Finset (Vertex n)) (hp : Proper U) :
    2 ≤ cut (cyl n tw) unitWeight U := by
  rw [cut_exit_card]
  by_contra hn
  have hn' : (exits U flip).card + (exits U (next n tw)).card < 2 := by
    exact_mod_cast lt_of_not_ge hn
  have hV : exits U flip = ∅ ∨ exits U (next n tw) = ∅ := by
    by_contra h
    push Not at h
    have h1 := Finset.card_pos.mpr h.1
    have h2 := Finset.card_pos.mpr h.2
    omega
  rcases hV with he | he
  · have hI := no_vertical_invariant U he
    by_cases hh : exits U (next n tw) = ∅
    · exact both_invariant_improper tw U hI (no_exit_invariant U (next n tw) hh) hp
    · obtain ⟨v,hv⟩ := Finset.nonempty_iff_ne_empty.mpr hh
      have hmem := (exits_mem U (next n tw) v).mp hv
      have hmem' : flip v ∈ exits U (next n tw) := (exits_mem U (next n tw) _).mpr
        ⟨(hI v).mpr hmem.1, by rw [next_flip,hI]; exact hmem.2⟩
      have h2 := two_exits U (next n tw) (flip v) v hmem' hv (flip_ne v)
      omega
  · have hI := no_exit_invariant U (next n tw) he
    by_cases hh : exits U flip = ∅
    · exact both_invariant_improper tw U (no_vertical_invariant U hh) hI hp
    · obtain ⟨v,hv⟩ := Finset.nonempty_iff_ne_empty.mpr hh
      have hmem := (exits_mem U flip v).mp hv
      have hmem' : next n tw v ∈ exits U flip := (exits_mem U flip _).mpr
        ⟨(hI v).mpr hmem.1, by rw [← next_flip,hI]; exact hmem.2⟩
      have h2 := two_exits U flip (next n tw v) v hmem' hv (next_ne tw v)
      omega


theorem exit_subset {n : ℕ} (U : Finset (Vertex n)) (f : Vertex n → Vertex n) :
    exits U f ⊆ U := fun _ h => ((exits_mem U f _).mp h).1

theorem internal_complement {n : ℕ} (U : Finset (Vertex n)) (f : Vertex n → Vertex n) :
    U \ exits U f = U.filter (fun v => f v ∈ U) := by
  ext v
  simp [exits_mem]; tauto

theorem split_sum {n : ℕ} (U : Finset (Vertex n)) (f : Vertex n → Vertex n)
    (H : Vertex n → ℝ) :
    (∑ v ∈ U, H v) = (∑ v ∈ exits U f,H v) + ∑ v ∈ U \ exits U f,H v := by
  have hh := Finset.sum_sdiff (f := H) (exit_subset U f)
  linarith

theorem vertical_sum {n : ℕ} (U : Finset (Vertex n)) (H : Vertex n → ℝ)
    (hF : ∀ v, H (flip v) = -H v) :
    (∑ v ∈ U,H v) = ∑ v ∈ exits U flip,H v := by
  classical
  rw [split_sum U flip H,internal_complement]
  let I := U.filter (fun v => flip v ∈ U)
  have he : (∑ v ∈ I,H v) = ∑ v ∈ I,H (flip v) := by
    apply Finset.sum_bij (fun v _ => flip v)
    · intro v hv
      simp only [I,Finset.mem_filter] at *
      exact ⟨hv.2,by simpa using hv.1⟩
    · intro a ha b hb hab
      exact (congrArg flip hab) |> fun h => by simpa using h
    · intro b hb
      refine ⟨flip b,?_,flip_flip b⟩
      simp only [I,Finset.mem_filter] at *
      exact ⟨hb.2,by simpa using hb.1⟩
    · intro a ha; simp
  simp_rw [hF,Finset.sum_neg_distrib] at he
  change (∑ v ∈ exits U flip,H v) + (∑ v ∈ I,H v) = _
  linarith

theorem horizontal_sum_identity {n : ℕ} (U : Finset (Vertex n)) (s : Equiv.Perm (Vertex n))
    (H : Vertex n → ℝ) (hN : ∀ v, H (s v) = -H v) :
    ∃ B : Finset (Vertex n), B.card = (exits U s).card ∧
      2*(∑ v ∈ U,H v) = (∑ v ∈ exits U s,H v) + ∑ v ∈ B,H v := by
  classical
  let I := U \ exits U s
  let J := I.map s.toEmbedding
  have hJ : J ⊆ U := by
    intro v hv
    obtain ⟨x,hx,rfl⟩ := Finset.mem_map.mp hv
    change x ∈ U \ exits U s at hx
    rw [internal_complement] at hx
    exact (Finset.mem_filter.mp hx).2
  let B := U \ J
  refine ⟨B,?_,?_⟩
  · simp only [B,I,J,Finset.card_sdiff_of_subset hJ,Finset.card_map,
      Finset.card_sdiff_of_subset (exit_subset U s)]
    have h := Finset.card_le_card (exit_subset U s)
    omega
  · have he : (∑ v ∈ J,H v) = -(∑ v ∈ I,H v) := by
      simp only [J,Finset.sum_map,Equiv.toEmbedding_apply,hN,Finset.sum_neg_distrib]
    have h₁ := split_sum U s H
    have h₂ : (∑ v ∈ U,H v) = (∑ v ∈ J,H v) + ∑ v ∈ B,H v := by
      rw [show (∑ v ∈ B,H v) = (∑ v ∈ U,H v) - ∑ v ∈ J,H v from by have hh := Finset.sum_sdiff (f := H) hJ; change (∑ v ∈ U \ J,H v) = _; linarith]
      ring
    change (∑ v ∈ U,H v) = (∑ v ∈ exits U s,H v) + ∑ v ∈ I,H v at h₁
    linarith

theorem cut_signed {n : ℕ} (tw : Bool) (U : Finset (Vertex n)) (H : Vertex n → ℝ) :
    cut (cyl n tw) (fun e => if e.2 then H e.1 else -H e.1) U =
      (∑ v ∈ exits U (next n tw),H v) - ∑ v ∈ exits U flip,H v := by
  classical
  rw [cut,Fintype.sum_prod_type]
  simp only [Fintype.sum_bool,Cross,cyl,Bool.false_eq_true, ↓reduceIte, Finset.sum_add_distrib]
  simp [exits,Finset.sum_filter,sub_eq_add_neg,← Finset.sum_neg_distrib,apply_ite]


theorem all_tight_cancel {n : ℕ} (tw : Bool) (H : Vertex n → ℝ)
    (hF : ∀ v, H (flip v) = -H v)
    (hN : ∀ v, H (next n tw v) = -H v)
    (hSign : ∀ v, H v = 1 ∨ H v = -1)
    (U : Finset (Vertex n)) (hc : cut (cyl n tw) unitWeight U = 2) :
    cut (cyl n tw) (fun e => if e.2 then H e.1 else -H e.1) U = 0 := by
  rw [cut_signed]
  have hcount : (exits U flip).card + (exits U (next n tw)).card = 2 := by
    rw [cut_exit_card] at hc
    exact_mod_cast hc
  obtain ⟨B,hB,hs⟩ := horizontal_sum_identity U (next n tw) H hN
  rw [vertical_sum U H hF] at hs
  by_cases hh : exits U (next n tw) = ∅
  · have hb : B = ∅ := Finset.card_eq_zero.mp (by simp [hB,hh])
    simp [hh,hb] at hs ⊢
    linarith
  by_cases hv : exits U flip = ∅
  · have hI := no_vertical_invariant U hv
    have hclosed : exits (exits U (next n tw)) flip = ∅ := by
      apply Finset.eq_empty_iff_forall_notMem.mpr
      intro v h
      have hm := (exits_mem _ _ _).mp h
      obtain ⟨h1,h2⟩ := (exits_mem U _ _).mp hm.1
      exact hm.2 ((exits_mem U _ _).mpr
        ⟨(hI v).mpr h1,by rw [next_flip,hI]; exact h2⟩)
    have hsum := vertical_sum (exits U (next n tw)) H hF
    simp [hclosed] at hsum
    simp [hsum,hv]
  have hposv := Finset.card_pos.mpr (Finset.nonempty_iff_ne_empty.mpr hv)
  have hposh := Finset.card_pos.mpr (Finset.nonempty_iff_ne_empty.mpr hh)
  obtain ⟨a,ha⟩ := Finset.card_eq_one.mp (show (exits U flip).card = 1 by omega)
  obtain ⟨b,hb⟩ := Finset.card_eq_one.mp (show (exits U (next n tw)).card = 1 by omega)
  obtain ⟨c,hc'⟩ := Finset.card_eq_one.mp (show B.card = 1 by omega)
  rw [ha,hb,hc'] at hs
  simp only [Finset.sum_singleton] at hs
  rw [ha,hb]
  simp only [Finset.sum_singleton]
  rcases hSign a with h | h <;> rcases hSign b with h' | h' <;>
    rcases hSign c with h'' | h'' <;> linarith

noncomputable def parityH {n : ℕ} (v : Vertex n) : ℝ :=
  (-1)^(v.1.val) * (if v.2 then -1 else 1)

theorem parityH_flip {n : ℕ} (v : Vertex n) : parityH (flip v) = -parityH v := by
  rcases v with ⟨j,b⟩
  cases b <;> simp [parityH,flip]

theorem parityH_sign {n : ℕ} (v : Vertex n) : parityH v = 1 ∨ parityH v = -1 := by
  have hpow : ∀ j : ℕ, (-1 : ℝ)^j = 1 ∨ (-1 : ℝ)^j = -1 := by
    intro j
    induction j with
    | zero => simp
    | succ j ih => rcases ih with h | h <;> simp [pow_succ,h]
  rcases v with ⟨j,b⟩
  rcases hpow j.val with h | h <;> cases b <;> simp [parityH,h]

theorem parityH_next {n : ℕ} (tw : Bool)
    (hp : (-1 : ℝ)^(n+2) = (if tw then -1 else 1)) (v : Vertex n) :
    parityH (next n tw v) = -parityH v := by
  rcases v with ⟨⟨j,hj⟩,b⟩
  by_cases h : j+1<n+2
  · rw [next_regular h]
    simp only [parityH,pow_succ]
    ring
  · have he : j = n+1 := by omega
    subst j
    have hp' : (-1 : ℝ)^(n+1)*(-1) = (if tw then -1 else 1) := by
      simpa only [pow_succ (-1 : ℝ) (n+1)] using hp
    change parityH (next n tw (Fin.last (n+1),b)) = -parityH (Fin.last (n+1),b)
    rw [next_last]
    cases tw <;> cases b <;> simp [parityH,Fin.val_last] at hp' ⊢ <;> linarith

theorem source_cylinder_rank_negative (n : ℕ) (tw : Bool)
    (hp : (-1 : ℝ)^(n+2) = (if tw then -1 else 1)) :
    ¬ FullKernel (cyl n tw) unitWeight 2 := by
  intro h
  let z : Arc n → ℝ := fun e => if e.2 then parityH e.1 else -parityH e.1
  have hz : z = 0 := h z (fun U _ hc =>
    all_tight_cancel tw parityH parityH_flip (parityH_next tw hp) parityH_sign U hc)
  have hh := congrFun hz ((0,false),true)
  norm_num [z,parityH] at hh

theorem source_cylinder_parity_iff (n : ℕ) (tw : Bool) :
    FullKernel (cyl n tw) unitWeight 2 ↔ (-1 : ℝ)^(n+2) ≠ (if tw then -1 else 1) := by
  constructor
  · intro h hp; exact source_cylinder_rank_negative n tw hp h
  · exact source_cylinder_rank_positive n tw


theorem source_cylinder_sharp_and_rank (n : ℕ) (tw : Bool) :
    (∀ U, Proper U → 2 ≤ cut (cyl n tw) unitWeight U) ∧
    (∃ U, Proper U ∧ cut (cyl n tw) unitWeight U = 2) ∧
    (FullKernel (cyl n tw) unitWeight 2 ↔ (-1 : ℝ)^(n+2) ≠ (if tw then -1 else 1)) ∧
    (∀ tail head : Vertex n, ∃ U : Finset (Vertex n), Proper U ∧
      cut (cyl n tw) unitWeight U = 2 ∧ ¬(tail ∈ U ∧ head ∉ U)) := by
  refine ⟨source_cylinder_minimum n tw,⟨{(0,false)},proper_singleton _,(selected_rows tw _).1⟩,
    source_cylinder_parity_iff n tw,?_⟩
  intro tail head
  refine ⟨{flip tail},proper_singleton _,(selected_rows tw _).1,?_⟩
  simp [Ne.symm (flip_ne tail)]

end Cylinder
#print axioms Cylinder.next_fst
#print axioms Cylinder.next_ne
#print axioms Cylinder.flip_ne
#print axioms Cylinder.flip_flip
#print axioms Cylinder.next_flip
#print axioms Cylinder.cyl_simple
#print axioms Cylinder.col_mem
#print axioms Cylinder.crossing_singleton
#print axioms Cylinder.crossing_complement
#print axioms Cylinder.crossing_column
#print axioms Cylinder.cyl_card
#print axioms Cylinder.proper_singleton
#print axioms Cylinder.proper_complement
#print axioms Cylinder.proper_column
#print axioms Cylinder.selected_rows
#print axioms Cylinder.kernel_relations
#print axioms Cylinder.next_regular
#print axioms Cylinder.next_last
#print axioms Cylinder.alternating_column
#print axioms Cylinder.source_cylinder_rank_positive
#print axioms Cylinder.exits_mem
#print axioms Cylinder.no_exit_invariant
#print axioms Cylinder.no_vertical_invariant
#print axioms Cylinder.both_invariant_improper
#print axioms Cylinder.cut_exit_card
#print axioms Cylinder.two_exits
#print axioms Cylinder.source_cylinder_minimum
#print axioms Cylinder.exit_subset
#print axioms Cylinder.internal_complement
#print axioms Cylinder.split_sum
#print axioms Cylinder.vertical_sum
#print axioms Cylinder.horizontal_sum_identity
#print axioms Cylinder.cut_signed
#print axioms Cylinder.all_tight_cancel
#print axioms Cylinder.parityH_flip
#print axioms Cylinder.parityH_sign
#print axioms Cylinder.parityH_next
#print axioms Cylinder.source_cylinder_rank_negative
#print axioms Cylinder.source_cylinder_parity_iff
#print axioms Cylinder.source_cylinder_sharp_and_rank
