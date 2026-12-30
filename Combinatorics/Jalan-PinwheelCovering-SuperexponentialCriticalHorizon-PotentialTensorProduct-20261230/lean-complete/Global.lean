import Suffix
import Tensor

namespace PinwheelSuffixGlobal

open PinwheelSuffix
open scoped BigOperators
noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p

def LegalGlobal {k : ℕ} (p : Fin k→ℕ) (w : ℤ→Fin k) : Prop :=
  ∀ x y : ℤ, x<y → w x=w y → (p (w x):ℤ)≤y-x

theorem integer_states_legal {k : ℕ} (p : Fin k→ℕ) (s : ℤ→State p) (w : ℤ→Fin k)
    (hready : ∀ n, (s n (w n)).val=0)
    (hstep : ∀ n a, (s (n+1) a).val=if w n=a then p a-1 else (s n a).val-1) :
    LegalGlobal p w := by
  have hdesc (n : ℤ) (d : ℕ) (a : Fin k) : (s n a).val ≤ (s (n+d) a).val+d := by
    induction d with
    | zero => simp
    | succ d ih =>
      rw [show n+((d+1:ℕ):ℤ)=n+d+1 by push_cast; ring,hstep]
      split
      · have hbound := (s (n+d) a).isLt; omega
      · omega
  intro x y hxy he
  let d := (y-x-1).toNat
  have hd : x+1+(d:ℤ)=y := by dsimp [d]; omega
  have hh := hdesc (x+1) d (w x)
  rw [hd,hstep,if_pos rfl,he,hready] at hh
  have hpos := (s y (w y)).isLt
  rw [he]
  dsimp [d] at hh
  omega

theorem repeated_state_int {N k : ℕ} (w : Fin N→Fin k) (p : Fin k→ℕ)
    (hp : ∀ a,0<p a) (hl : LegalWord p w) (i j : Fin (N+1))
    (hij : i<j) (he : wordState w p hp i.val=wordState w p hp j.val) :
    ∃ v : ℤ→Fin k, LegalGlobal p v := by
  let d : ℤ := (j.val:ℤ)-i.val
  have hd : 0<d := by dsimp [d]; change i.val<j.val at hij; omega
  have hN : j.val≤N := by have hh := j.isLt; omega
  let idx : ℤ→Fin N := fun n => ⟨i.val+(n%d).toNat,by
    have hm := Int.emod_lt_of_pos n hd
    have hn := Int.emod_nonneg n (ne_of_gt hd)
    have hde : d=(j.val:ℤ)-i.val := rfl
    omega⟩
  let v : ℤ→Fin k := fun n => w (idx n)
  let s : ℤ→State p := fun n => wordState w p hp (idx n).val
  have hready (n : ℤ) : (s n (v n)).val=0 := wordState_ready w p hp hl (idx n)
  have hstep (n : ℤ) (a : Fin k) : (s (n+1) a).val=if v n=a then p a-1 else (s n a).val-1 := by
    have h := wordState_step w p hp (idx n) a
    have hmod := Int.emod_lt_of_pos n hd
    have hn := Int.emod_nonneg n (ne_of_gt hd)
    have hemod : (n+1)%d=(n%d+1)%d := by rw [Int.add_emod n 1 d,Int.add_emod (n%d) 1 d,Int.emod_emod]
    by_cases hwrap : n%d+1=d
    · have he1 : (idx n).val+1=j.val := by
        have hde : d=(j.val:ℤ)-i.val := rfl
        dsimp [idx]
        omega
      have he2 : (idx (n+1)).val=i.val := by simp [idx,hemod,hwrap]
      change (wordState w p hp (idx (n+1)).val a).val=
        if w (idx n)=a then p a-1 else (wordState w p hp (idx n).val a).val-1
      rw [he2,he,←he1]
      exact h
    · have he1 : (idx (n+1)).val=(idx n).val+1 := by
        dsimp [idx]
        rw [hemod,Int.emod_eq_of_lt (by omega) (by omega : n%d+1<d)]
        omega
      change (wordState w p hp (idx (n+1)).val a).val=
        if w (idx n)=a then p a-1 else (wordState w p hp (idx n).val a).val-1
      rw [he1]
      exact h
  exact ⟨v,integer_states_legal p s v hready hstep⟩

theorem global_restrict {k : ℕ} (p : Fin k→ℕ) (v : ℤ→Fin k) (h : LegalGlobal p v) :
    ∀ N : ℕ, ∃ w : Fin N→Fin k, LegalWord p w := by
  intro N
  refine ⟨fun i => v i.val,?_⟩
  intro x y hxy he
  have hh := h x.val y.val (by exact_mod_cast hxy) he
  change p (v x.val)≤y.val-x.val
  omega

theorem global_iff_unbounded {k : ℕ} (p : Fin k→ℕ) (hp : ∀ a,0<p a) :
    (∃ v : ℤ→Fin k, LegalGlobal p v) ↔ ¬Unschedulable p := by
  constructor
  · rintro ⟨v,hv⟩ hu
    exact hu (global_restrict p v hv)
  · intro hu
    have hex : ∀ n : ℕ, ∃ w : Fin n→Fin k, LegalWord p w := Classical.not_not.mp hu
    let N := ∏ a : Fin k, p a
    obtain ⟨w,hw⟩ := hex N
    let f : Fin (N+1)→State p := fun i => wordState w p hp i.val
    have hn : ¬Function.Injective f := by
      intro hinj
      have hc := Fintype.card_le_of_injective f hinj
      change Fintype.card (Fin (N+1))≤Fintype.card (∀ a : Fin k, Fin (p a)) at hc
      simp only [Fintype.card_fin,Fintype.card_pi] at hc
      change N+1≤N at hc
      omega
    unfold Function.Injective at hn
    push Not at hn
    obtain ⟨i,j,he,hne⟩ := hn
    rcases lt_trichotomy i j with h|h|h
    · exact repeated_state_int w p hp hw i j h he
    · exact (hne h).elim
    · exact repeated_state_int w p hp hw j i h he.symm

theorem no_global_double_exponential {N k : ℕ} (p : Fin k→ℕ) (hp : ∀ a,0<p a)
    (hn : ¬∃ v : ℤ→Fin k, LegalGlobal p v) (w : Fin N→Fin k) (hl : LegalWord p w) :
    N+1≤2^(6*2^k) := by
  apply all_word_double_exponential p hp _ w hl
  by_contra! hu
  exact hn ((global_iff_unbounded p hp).mpr hu)

open PinwheelTensor

theorem global_set_equiv {k : ℕ} (p : Fin k→ℕ) :
    (∃ v : ℤ→Fin k, LegalGlobal p v) ↔
    ∃ use : Fin k→Set ℤ, Legal (fun a => (p a:ℤ)) use ∧ ∀ t, ¬Hole use t := by
  constructor
  · rintro ⟨v,hv⟩
    refine ⟨fun a => {t | v t=a},⟨?_,?_⟩,?_⟩
    · intro a b hn
      rw [Set.disjoint_left]
      intro x ha hb
      exact hn (ha.symm.trans hb)
    · intro a i j hi hj hij
      have hh := hv i j hij (hi.trans hj.symm)
      change v i=a at hi
      rwa [hi] at hh
    · intro t hh
      exact hh (v t) rfl
  · rintro ⟨use,hl,hfull⟩
    have hex (t : ℤ) : ∃ a, t∈use a := by
      by_contra! hn
      exact hfull t hn
    let v : ℤ→Fin k := fun t => Classical.choose (hex t)
    refine ⟨v,?_⟩
    intro x y hxy he
    have hx := Classical.choose_spec (hex x)
    have hy := Classical.choose_spec (hex y)
    change x∈use (v x) at hx
    change y∈use (v y) at hy
    rw [←he] at hy
    exact hl.2 _ _ _ hx hy hxy

theorem window_finite_word {k : ℕ} (p : Fin k→ℕ) (use : Fin k→Set ℤ)
    (hl : Legal (fun a => (p a:ℤ)) use) (a : ℤ) (N : ℕ)
    (hcov : CoversWindow use a N) : ∃ w : Fin N→Fin k, LegalWord p w := by
  have hex (i : Fin N) : ∃ b, a+(i.val:ℤ)+1∈use b := by
    by_contra! hn
    apply hcov (a+i.val+1) (by omega) _ hn
    have h := i.isLt
    omega
  let w : Fin N→Fin k := fun i => Classical.choose (hex i)
  refine ⟨w,?_⟩
  intro i j hij he
  have hi := Classical.choose_spec (hex i)
  have hj := Classical.choose_spec (hex j)
  change a+(i.val:ℤ)+1∈use (w i) at hi
  change a+(j.val:ℤ)+1∈use (w j) at hj
  rw [←he] at hj
  have hh := hl.2 (w i) _ _ hi hj (by change i.val<j.val at hij; omega)
  change (p (w i):ℤ)≤(a+(j.val:ℤ)+1)-(a+(i.val:ℤ)+1) at hh
  omega

theorem no_full_cover_window_bound {k : ℕ} (p : Fin k→ℕ) (hp : ∀ a,0<p a)
    (hn : ¬∃ use : Fin k→Set ℤ, Legal (fun a => (p a:ℤ)) use ∧ ∀ t, ¬Hole use t)
    (use : Fin k→Set ℤ) (hl : Legal (fun a => (p a:ℤ)) use) (a : ℤ) (N : ℕ)
    (hcov : CoversWindow use a N) : N+1≤2^(6*2^k) := by
  obtain ⟨w,hw⟩ := window_finite_word p use hl a N hcov
  exact no_global_double_exponential p hp (fun hv => hn ((global_set_equiv p).mp hv)) w hw

theorem no_full_cover_actual {A : Type*} [Fintype A] (periodA : A→ℤ)
    (hp : ∀ a,0<periodA a)
    (hn : ¬∃ use : A→Set ℤ, Legal periodA use ∧ ∀ t, ¬Hole use t)
    (use : A→Set ℤ) (hl : Legal periodA use) (a N : ℤ) (hN : 0≤N)
    (hcov : CoversWindow use a N) :
    N+1≤(2:ℤ)^(6*2^(Fintype.card A)) := by
  let e := Fintype.equivFin A
  let p : Fin (Fintype.card A)→ℕ := fun i => (periodA (e.symm i)).toNat
  let v : Fin (Fintype.card A)→Set ℤ := fun i => use (e.symm i)
  have hp' (i : Fin (Fintype.card A)) : 0<p i := by dsimp [p]; have hh := hp (e.symm i); omega
  have hpe (i : Fin (Fintype.card A)) : (p i:ℤ)=periodA (e.symm i) := Int.toNat_of_nonneg (hp _).le
  have hnl : ¬∃ u : Fin (Fintype.card A)→Set ℤ, Legal (fun a => (p a:ℤ)) u ∧ ∀ t, ¬Hole u t := by
    rintro ⟨u,hu,hfull⟩
    apply hn
    let w : A→Set ℤ := fun a => u (e a)
    refine ⟨w,⟨?_,?_⟩,?_⟩
    · intro i j hij
      exact hu.1 _ _ (fun h => hij (e.injective h))
    · intro i x y hx hy hxy
      have hh := hu.2 (e i) x y hx hy hxy
      simpa [hpe] using hh
    · intro t hh
      apply hfull t
      intro i hi
      exact hh (e.symm i) (by simpa [w] using hi)
  have hvl : Legal (fun a => (p a:ℤ)) v := by
    constructor
    · intro i j hij
      exact hl.1 _ _ (fun h => hij (e.symm.injective h))
    · intro i x y hx hy hxy
      change (p i:ℤ)≤y-x
      rw [hpe]
      exact hl.2 _ _ _ hx hy hxy
  have hvc : CoversWindow v a (N.toNat:ℤ) := by
    intro t ht ht'
    rw [Int.toNat_of_nonneg hN] at ht'
    intro hh
    apply hcov t ht ht'
    intro i hi
    exact hh (e i) (by simpa [v] using hi)
  have hh := no_full_cover_window_bound p hp' hnl v hvl a N.toNat hvc
  have hcast : ((N.toNat:ℤ)+1)≤(2:ℤ)^(6*2^(Fintype.card A)) := by exact_mod_cast hh
  rwa [Int.toNat_of_nonneg hN] at hcast

end
end PinwheelSuffixGlobal

#print axioms PinwheelSuffixGlobal.integer_states_legal
#print axioms PinwheelSuffixGlobal.repeated_state_int
#print axioms PinwheelSuffixGlobal.global_restrict
#print axioms PinwheelSuffixGlobal.global_iff_unbounded
#print axioms PinwheelSuffixGlobal.no_global_double_exponential
#print axioms PinwheelSuffixGlobal.global_set_equiv
#print axioms PinwheelSuffixGlobal.window_finite_word
#print axioms PinwheelSuffixGlobal.no_full_cover_window_bound
#print axioms PinwheelSuffixGlobal.no_full_cover_actual
