import Extend
open scoped BigOperators
namespace PinwheelDaily
open PinwheelGap
variable {I : Type*} [Fintype I] {w : ℕ}

theorem finite_to_perpetual (b δ : I→ℕ) (lo hi : ℤ) (p : I→ℤ) (R : ℤ→I→Fin w→Prop)
    (hR : FiniteDailyProfile b δ lo hi p R) (bmax L : ℕ) (hb : ∀ i,0<b i) (hbmax : ∀ i,b i≤bmax)
    (hL : 0<L) (hdiv : ∀ i,b i∣L) (hLen : hi+1-lo>(bmax:ℤ)+(L:ℤ)*w^(Fintype.card I)) :
    ∃ S : ℤ→I→Fin w→Prop,PerpetualProfile b δ p S ∧ ∃ H : ℤ,0<H ∧ ∀ t i r,S (t+H) i r ↔ S t i r := by
  classical
  let N := L*w^(Fintype.card I)
  let cut : Fin (N+1)→ℤ := fun j=>lo+bmax+j.val
  have hcut0 : ∀ j,(lo:ℤ)+bmax≤cut j := by intro j; dsimp [cut]; omega
  have hcut1 : ∀ j,cut j≤hi+1 := by
    intro j
    have hj : j.val≤N := by have hh:=j.isLt; omega
    have hn : (N:ℤ)=(L:ℤ)*w^(Fintype.card I) := by dsimp [N]
    dsimp [cut]; omega
  have hbz : ∀ i,0<(b i:ℤ) := fun i=>by exact_mod_cast hb i
  have hLz : 0<(L:ℤ) := by exact_mod_cast hL
  have hlast0 : ∀ j i,lo≤lastDay (p i) (b i) (cut j) := by
    intro j i
    have hh := (last_bounds (p i) (b i) (cut j) (hbz i)).1
    have hb' : (b i:ℤ)≤bmax := by exact_mod_cast hbmax i
    have hc:=hcut0 j
    omega
  have hlast1 : ∀ j i,lastDay (p i) (b i) (cut j)≤hi := by
    intro j i
    have hh := (last_bounds (p i) (b i) (cut j) (hbz i)).2
    have hc:=hcut1 j
    omega
  have hrank : ∀ j i,∃ r,R (lastDay (p i) (b i) (cut j)) i r := fun j i=>(hR.1 _ (hlast0 j i) (hlast1 j i) i).mp (last_due _ _ _)
  let rank : Fin (N+1)→I→Fin w := fun j i=>(hrank j i).choose
  let state : Fin (N+1)→Fin L × (I→Fin w) := fun j=>
    (⟨(cut j%(L:ℤ)).toNat,by have h1:=Int.emod_nonneg (cut j) (ne_of_gt hLz); have h2:=Int.emod_lt_of_pos (cut j) hLz; omega⟩,rank j)
  have hcard : Fintype.card (Fin L × (I→Fin w))<Fintype.card (Fin (N+1)) := by simp [N]
  obtain ⟨j,l,hne,he⟩ := Fintype.exists_ne_map_eq_of_card_lt state hcard
  have hordered : ∃ j l : Fin (N+1),j<l ∧ state j=state l := by
    rcases lt_or_gt_of_ne hne with hh|hh
    · exact ⟨j,l,hh,he⟩
    · exact ⟨l,j,hh,he.symm⟩
  obtain ⟨j,l,hjl,he⟩ := hordered
  let a := cut j
  let z := cut l
  let H := z-a
  have hH : 0<H := by dsimp [H,z,a,cut]; have hh : j.val<l.val:=hjl; omega
  have haz : a<z := by dsimp [H] at hH; omega
  have hphase := congrArg (fun s : Fin L × (I→Fin w)=>s.1.val) he
  change (a%(L:ℤ)).toNat=(z%(L:ℤ)).toNat at hphase
  have hphase' : a%(L:ℤ)=z%(L:ℤ) := by
    have h1:=Int.emod_nonneg a (ne_of_gt hLz)
    have h2:=Int.emod_nonneg z (ne_of_gt hLz)
    omega
  have hLH : (L:ℤ)∣H := by
    apply Int.dvd_of_emod_eq_zero
    dsimp [H]; rw [Int.sub_emod,hphase',sub_self,Int.zero_emod]
  have hdivH : ∀ i,(b i:ℤ)∣H := fun i=>(show (b i:ℤ)∣(L:ℤ) from by exact_mod_cast hdiv i).trans hLH
  have hbH : ∀ i,(b i:ℤ)≤H := by
    intro i
    obtain ⟨q,hq⟩ := hdivH i
    have hq0 : 0<q := by
      by_contra! h
      have hh:=mul_nonpos_of_nonneg_of_nonpos (le_of_lt (hbz i)) h
      omega
    have hh:=mul_le_mul_of_nonneg_left (show (1:ℤ)≤q by omega) (le_of_lt (hbz i))
    omega
  let S : ℤ→I→Fin w→Prop := fun t i r=>R (repeatDay a H t) i r
  have hinside : ∀ t,lo≤repeatDay a H t ∧ repeatDay a H t≤hi := by
    intro t
    obtain ⟨h0,h1⟩ := repeat_bounds a H t hH
    have ha : lo+bmax≤a := hcut0 j
    have hz : z≤hi+1 := hcut1 l
    change repeatDay a H t<a+(z-a) at h1
    omega
  refine ⟨S,?_,H,hH,?_⟩
  · refine ⟨?_,?_,?_,?_⟩
    · intro t i
      unfold S
      exact (repeat_preserves_due (p i) (b i) a H t (hdivH i)).symm.trans (hR.1 _ (hinside t).1 (hinside t).2 i)
    · intro t i r q hr hq
      exact hR.2.1 _ (hinside t).1 (hinside t).2 i r q hr hq
    · intro t i j r hr hq
      exact hR.2.2.1 _ (hinside t).1 (hinside t).2 i j r hr hq
    · intro t i r q hr hq
      rcases repeat_forward a H t (b i) hH (hbz i) (hbH i) with hn|hn
      · change R (repeatDay a H t) i r at hr
        change R (repeatDay a H (t+b i)) i q at hq
        rw [hn] at hq
        have hu := (hinside (t+b i)).2
        rw [hn] at hu
        exact hR.2.2.2 _ i r q (hinside t).1 hu hr hq
      · let u := repeatDay a H t
        let v := repeatDay a H (t+b i)
        change v=u+(b i:ℤ)-H at hn
        change R u i r at hr
        change R v i q at hq
        have hu := repeat_bounds a H t hH
        have hv := repeat_bounds a H (t+b i) hH
        have huDue := (hR.1 u (hinside t).1 (hinside t).2 i).mpr ⟨r,hr⟩
        have hulast : u=lastDay (p i) (b i) z := by
          apply last_unique _ _ _ _ (hbz i) huDue
          · dsimp [u,v,H,z,a] at hn hu hv ⊢; omega
          · dsimp [u,H,z,a] at hu ⊢; omega
        have hlastshift : lastDay (p i) (b i) z=lastDay (p i) (b i) a+H := by
          have hz : z=a+H := by dsimp [H]; ring
          nth_rw 1 [hz]
          have hh:=last_shift (p i) (b i) a H 1 (hdivH i)
          simpa using hh
        have hrankEq : rank j i=rank l i := congrFun (congrArg Prod.snd he) i
        have hr_l : R (lastDay (p i) (b i) z) i (rank l i) := (hrank l i).choose_spec
        have hr_j : R (lastDay (p i) (b i) a) i (rank j i) := (hrank j i).choose_spec
        have hre : r=rank l i := hR.2.1 _ (hlast0 l i) (hlast1 l i) i r _ (hulast ▸ hr) hr_l
        have hprev : u-H=lastDay (p i) (b i) a := by omega
        have hrprev : R (u-H) i r := by rw [hprev,hre,←hrankEq]; exact hr_j
        have v_eq : v=(u-H)+b i := by omega
        have hv_in : v≤hi := (hinside (t+b i)).2
        have hp_lo : lo≤u-H := by rw [hprev]; exact hlast0 j i
        rw [v_eq] at hq hv_in
        exact hR.2.2.2 (u-H) i r q hp_lo hv_in hrprev hq
  · intro t i r; unfold S; rw [show t+H=t+1*H from by ring,repeat_shift]
end PinwheelDaily

#print axioms PinwheelDaily.finite_to_perpetual
