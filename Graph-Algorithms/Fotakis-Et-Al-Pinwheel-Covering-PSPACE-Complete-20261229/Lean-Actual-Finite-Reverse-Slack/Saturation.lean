import Cut
open scoped BigOperators
namespace Pinwheel

def due (p b t : ℤ) : Prop := (t-p)%b=0

theorem due_between (p b t : ℤ) (m : ℕ) (hb : 0<b) (hlo : p≤t) (hhi : t≤p+(m:ℤ)*b) :
    due p b t ↔ ∃ j≤m,t=p+(j:ℤ)*b := by
  constructor
  · intro h
    have he := Int.emod_add_mul_ediv (t-p) b
    rw [due] at h
    rw [h,zero_add] at he
    let j := (t-p)/b
    have hj : 0≤j := Int.ediv_nonneg (by omega) (le_of_lt hb)
    have hjm : j≤m := by
      by_contra! hn
      have hh := mul_lt_mul_of_pos_right hn hb
      dsimp [j] at he hn hh
      nlinarith
    exact ⟨j.toNat,by omega,by rw [Int.toNat_of_nonneg hj]; dsimp [j]; nlinarith⟩
  · rintro ⟨j,_,rfl⟩
    unfold due
    rw [show p+(j:ℤ)*b-p=(j:ℤ)*b from by ring, Int.mul_emod_left]

theorem due_unique (p b : ℤ) (hb : 0<b) {j k : ℕ} (h : p+(j:ℤ)*b=p+(k:ℤ)*b) : j=k := by
  have hh : (j:ℤ)*b=(k:ℤ)*b := by linarith
  exact_mod_cast (mul_right_cancel₀ (ne_of_gt hb) hh)

theorem retained_profile (v : ℕ→ℤ) (T γ b : ℤ) (m : ℕ) (hb : 0<b)
    (hday : ∀ j≤m,day T γ (v j)=day T γ (v 0)+(j:ℤ)*b) (t : ℤ)
    (hlo : day T γ (v 0)≤t) (hhi : t≤day T γ (v m)) :
    due (day T γ (v 0)) b t ↔ ∃! j : ℕ,j≤m ∧ day T γ (v j)=t := by
  rw [hday m le_rfl] at hhi
  rw [due_between _ _ _ m hb hlo hhi]
  constructor
  · rintro ⟨j,hj,ht⟩
    refine ⟨j,⟨hj,(hday j hj).trans ht.symm⟩,?_⟩
    intro k hk
    have he := (hday k hk.1).symm.trans hk.2
    exact due_unique _ _ hb (he.trans ht)
  · rintro ⟨j,⟨hj,he⟩,_⟩
    exact ⟨j,hj,he.symm.trans (hday j hj)⟩

noncomputable def dueDays (p b s L : ℤ) : Finset ℤ := by classical exact (Finset.Ico s (s+L)).filter (due p b)

theorem due_days_card (p b s L : ℤ) (hb : 0<b) (hL : 0≤L) (hdiv : b∣L) :
    (dueDays p b s L).card=(L/b).toNat := by
  classical
  let q := L/b
  let r := (p-s)%b
  have hr0 : 0≤r := Int.emod_nonneg _ (ne_of_gt hb)
  have hrb : r<b := Int.emod_lt_of_pos _ hb
  have hq0 : 0≤q := Int.ediv_nonneg hL (le_of_lt hb)
  have hqL : q*b=L := by dsimp [q]; exact Int.ediv_mul_cancel hdiv
  let f : ℤ→ℤ := fun j=>s+r+j*b
  have hf : f.Injective := by
    intro j k h
    apply mul_right_cancel₀ (ne_of_gt hb)
    dsimp [f] at h; linarith
  have he : dueDays p b s L=(Finset.Ico 0 q).image f := by
    ext t
    constructor
    · intro ht
      unfold dueDays at ht
      obtain ⟨hw,hd⟩ := Finset.mem_filter.mp ht
      obtain ⟨ht0,htL⟩ := Finset.mem_Ico.mp hw
      have hp := Int.emod_add_mul_ediv (p-s) b
      have hi := Int.emod_add_mul_ediv (t-p) b
      rw [due] at hd; rw [hd,zero_add] at hi
      let j := (t-p)/b+(p-s)/b
      have htj : t=s+r+j*b := by dsimp [j,r]; nlinarith
      have hj0 : 0≤j := by
        by_contra! hh
        have hh' : j≤-1 := by omega
        have hm := mul_le_mul_of_nonneg_right hh' (le_of_lt hb)
        nlinarith
      have hjq : j<q := by
        by_contra! hh
        have hm := mul_le_mul_of_nonneg_right hh (le_of_lt hb)
        nlinarith
      exact Finset.mem_image.mpr ⟨j,Finset.mem_Ico.mpr ⟨hj0,hjq⟩,htj.symm⟩
    · intro ht
      obtain ⟨j,hj,rfl⟩ := Finset.mem_image.mp ht
      obtain ⟨hj0,hjq⟩ := Finset.mem_Ico.mp hj
      have hp := Int.emod_add_mul_ediv (p-s) b
      unfold dueDays
      apply Finset.mem_filter.mpr
      constructor
      · apply Finset.mem_Ico.mpr
        constructor
        · dsimp [f]; nlinarith [mul_nonneg hj0 (le_of_lt hb)]
        · have hh : j+1≤q := by omega
          have hm := mul_le_mul_of_nonneg_right hh (le_of_lt hb)
          dsimp [f]; nlinarith
      · unfold due
        have hh : f j-p=(j-(p-s)/b)*b := by dsimp [f,r]; nlinarith
        rw [hh,Int.mul_emod_left]
  rw [he,Finset.card_image_of_injective _ hf,Int.card_Ico,sub_zero]

variable {I : Type*} [Fintype I]
noncomputable def dueCount (p b : I→ℤ) (t : ℤ) : ℕ := by classical exact ∑ i, if due (p i) (b i) t then 1 else 0

theorem due_count_total (p b : I→ℤ) (s L : ℤ) (hb : ∀ i,0<b i) (hL : 0≤L) (hdiv : ∀ i,b i∣L) :
    ∑ t∈Finset.Ico s (s+L),dueCount p b t = ∑ i,(L/b i).toNat := by
  classical
  unfold dueCount
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  rw [←Finset.sum_filter]
  simp only [Finset.sum_const,nsmul_eq_mul,mul_one]
  exact_mod_cast due_days_card (p i) (b i) s L (hb i) hL (hdiv i)

theorem saturated_period (p b : I→ℤ) (s L : ℤ) (w : ℕ) (hb : ∀ i,0<b i) (hL : 0<L) (hdiv : ∀ i,b i∣L)
    (hsat : ∑ i,(L/b i).toNat=w*L.toNat)
    (hlower : ∀ t∈Finset.Ico s (s+L),w≤dueCount p b t) : ∀ t∈Finset.Ico s (s+L),dueCount p b t=w := by
  have htotal := due_count_total p b s L hb (le_of_lt hL) hdiv
  rw [hsat] at htotal
  have hc : (Finset.Ico s (s+L)).card=L.toNat := by rw [Int.card_Ico]; congr 1; omega
  have hsum : ∑ t∈Finset.Ico s (s+L),w = w*L.toNat := by simp [hc,Nat.mul_comm]
  intro t ht
  by_contra hn
  have hh : w<dueCount p b t := lt_of_le_of_ne (hlower t ht) (Ne.symm hn)
  have he : ∑ t∈Finset.Ico s (s+L),w < ∑ t∈Finset.Ico s (s+L),dueCount p b t := Finset.sum_lt_sum hlower ⟨t,ht,hh⟩
  omega
end Pinwheel

#print axioms Pinwheel.due
#print axioms Pinwheel.due_between
#print axioms Pinwheel.due_unique
#print axioms Pinwheel.retained_profile
#print axioms Pinwheel.dueDays
#print axioms Pinwheel.due_days_card
#print axioms Pinwheel.dueCount
#print axioms Pinwheel.due_count_total
#print axioms Pinwheel.saturated_period
