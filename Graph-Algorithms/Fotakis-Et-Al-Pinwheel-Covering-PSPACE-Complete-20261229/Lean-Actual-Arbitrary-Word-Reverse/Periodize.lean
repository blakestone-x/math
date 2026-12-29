import Reverse
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.Pi
namespace PinwheelGap
variable {A : Type*} [Fintype A]

-- Repeated finite histories generate a segment that is locally periodic across the entire overlap.
omit [Fintype A] in
theorem overlap_repeat (word : ℕ→A) (p h M : ℕ) (hh : 0<h)
    (he : ∀ r<M,word (p+r)=word (p+h+r)) : ∀ r<h+M,word (p+r)=word (p+r%h) := by
  intro r
  induction r using Nat.strong_induction_on with
  | h r ih =>
    intro hr
    by_cases hlt : r<h
    · rw [Nat.mod_eq_of_lt hlt]
    · have hsub : r-h<M := by omega
      have hlt' : r-h<r := by omega
      have hh' := he (r-h) hsub
      have hi := ih (r-h) hlt' (by omega)
      have hshift : p+h+(r-h)=p+r := by omega
      have hmod : (r-h)%h=r%h := by rw [← Nat.add_mod_left h,show h+(r-h)=r from by omega]
      rw [hshift] at hh'
      exact hh'.symm.trans (hmod ▸ hi)

-- Exact one-sided arbitrary covering word implies a bi-infinite periodic covering word.
theorem periodic_cover_exists (word : ℕ→A) (d : A→ℕ) (M : ℕ) (hM : ∀ i,d i≤M)
    (hcover : ∀ n m,n<m→word n=word m→d (word n)≤m-n) :
    ∃ (P : ℕ) (v : ℤ→A),0<P ∧ Function.Periodic v (P:ℤ) ∧
      ∀ n m : ℤ,n<m→v n=v m→(d (v n):ℤ)≤m-n := by
  classical
  let f : ℕ→(Fin M→A) := fun p r=>word (p+r.val)
  obtain ⟨p,q,hne,heq⟩ := Finite.exists_ne_map_eq_of_infinite f
  have hordered : ∃ p q : ℕ,p<q ∧ f p=f q := by
    rcases lt_or_gt_of_ne hne with hp|hp
    · exact ⟨p,q,hp,heq⟩
    · exact ⟨q,p,hp,heq.symm⟩
  obtain ⟨p,q,hpq,heq⟩ := hordered
  let h:=q-p
  have hh : 0<h := by dsimp [h]; omega
  have hoverlap : ∀ r<M,word (p+r)=word (p+h+r) := by
    intro r hr
    have hh := congrFun heq (⟨r,hr⟩ : Fin M)
    change word (p+r)=word (q+r) at hh
    have hq : p+h=q := by dsimp [h]; omega
    rw [hq]; exact hh
  have hhz : 0<(h:ℤ) := by exact_mod_cast hh
  let v : ℤ→A := fun n=>word (p+(n%(h:ℤ)).toNat)
  refine ⟨h,v,hh,?_,?_⟩
  · intro n
    dsimp [v]
    rw [Int.add_emod_right]
  · intro n m hnm he
    by_contra! hbad
    let r := (n%(h:ℤ)).toNat
    let t := r+(m-n).toNat
    have hr : r<h := by dsimp [r]; have hh:=Int.emod_lt_of_pos n hhz; omega
    have htt : t<h+M := by
      have hh := hM (v n)
      have hdiff : (m-n).toNat<M := by omega
      dsimp [t]; omega
    have hmod : (t:ℤ)%(h:ℤ)=m%(h:ℤ) := by
      have hrz : (r:ℤ)=n%(h:ℤ) := Int.toNat_of_nonneg (Int.emod_nonneg _ (ne_of_gt hhz))
      have hdif : ((m-n).toNat:ℤ)=m-n := Int.toNat_of_nonneg (by omega)
      dsimp [t]
      rw [hrz,hdif]
      calc
        _ = (n+(m-n))%(h:ℤ) := by rw [Int.add_emod,Int.emod_emod,←Int.add_emod]
        _ = _ := by congr 1; ring
    have hev : word (p+r)=v n := rfl
    have ht : word (p+t)=v m := by
      rw [overlap_repeat word p h M hh hoverlap t htt]
      change word (p+t%h)=word (p+(m%(h:ℤ)).toNat)
      have hmod' := congrArg Int.toNat hmod
      rw [←Int.natCast_mod,Int.toNat_natCast] at hmod'
      rw [hmod']
    have hlt : p+r<p+t := by dsimp [t]; omega
    have hgap := hcover (p+r) (p+t) hlt (hev.trans (he.trans ht.symm))
    rw [hev] at hgap
    dsimp [t] at hgap
    omega
end PinwheelGap

#print axioms PinwheelGap.overlap_repeat
#print axioms PinwheelGap.periodic_cover_exists
