import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

namespace BroadcastNormalization
open Finset
open scoped BigOperators
noncomputable section
variable {V : Type*} [DecidableEq V]

structure Protocol (adj : V→V→Prop) (s : V) (T : ℕ) where
  time : V→ℕ
  parent : V→V
  root : time s=0
  byDeadline : ∀ x,time x≤T
  legal : ∀ x,x≠s→adj (parent x) x
  earlier : ∀ x,x≠s→time (parent x)<time x
  capacity : ∀ x y,x≠s→y≠s→parent x=parent y→time x=time y→x=y

def swapTime (time : V→ℕ) (v w : V) (x : V) :=
  if x=v then time w else if x=w then time v else time x

def swapParent (parent : V→V) (u v w x : V) :=
  if x=v then w else if x=w then u else parent x

omit [DecidableEq V] in
theorem child_times (adj : V→V→Prop) (s : V) (T : ℕ) (P : Protocol adj s T)
    (v w : V) (hw : w≠s) (hp : P.parent w=v)
    (hfirst : ∀ x,x≠s→P.parent x=v→P.time w≤P.time x)
    (x : V) (hx : x≠s) (hxw : x≠w) (hpx : P.parent x=v) :
    P.time w<P.time x := by
  have h := hfirst x hx hpx
  by_contra! hh
  exact hxw (P.capacity x w hx hw (hpx.trans hp.symm) (by omega))

theorem swap_local (adj : V→V→Prop) (symm : Symmetric adj) (s : V) (T : ℕ) (P : Protocol adj s T)
    (u v w : V) (hv : v≠s) (hw : w≠s) (hpv : P.parent v=u) (hpw : P.parent w=v)
    (huw : adj u w) (first : ∀ x,x≠s→P.parent x=v→P.time w≤P.time x) :
    ∃ Q : Protocol adj s T,
      Q.time=swapTime P.time v w ∧ Q.parent=swapParent P.parent u v w := by
  have h1 := P.earlier v hv
  have h2 := P.earlier w hw
  rw [hpv] at h1
  rw [hpw] at h2
  have huv : u≠v := by intro h; rw [h] at h1; omega
  have huw' : u≠w := by intro h; rw [h] at h1; omega
  have hvw : v≠w := by intro h; rw [h] at h2; omega
  let t' := swapTime P.time v w
  let p' := swapParent P.parent u v w
  have tV : t' v=P.time w := by simp [t',swapTime]
  have tW : t' w=P.time v := by simp [t',swapTime,hvw.symm]
  have tU : t' u=P.time u := by simp [t',swapTime,huv,huw']
  have pV : p' v=w := by simp [p',swapParent]
  have pW : p' w=u := by simp [p',swapParent,hvw.symm]
  have tOther (x : V) (hxv : x≠v) (hxw : x≠w) : t' x=P.time x := by simp [t',swapTime,hxv,hxw]
  have pOther (x : V) (hxv : x≠v) (hxw : x≠w) : p' x=P.parent x := by simp [p',swapParent,hxv,hxw]
  refine ⟨⟨t',p',?_,?_,?_,?_,?_⟩,rfl,rfl⟩
  · rw [tOther s hv.symm hw.symm,P.root]
  · intro x
    by_cases hxv : x=v
    · rw [hxv,tV]; exact P.byDeadline w
    · by_cases hxw : x=w
      · rw [hxw,tW]; exact P.byDeadline v
      · rw [tOther x hxv hxw]; exact P.byDeadline x
  · intro x hx
    by_cases hxv : x=v
    · subst x
      rw [pV]
      exact symm (hpw ▸ P.legal w hw)
    · by_cases hxw : x=w
      · subst x; rw [pW]; exact huw
      · rw [pOther x hxv hxw]; exact P.legal x hx
  · intro x hx
    by_cases hxv : x=v
    · subst x; rw [pV,tV,tW]; exact h2
    · by_cases hxw : x=w
      · subst x; rw [pW,tW,tU]; exact h1
      · rw [pOther x hxv hxw,tOther x hxv hxw]
        by_cases hpxv : P.parent x=v
        · rw [hpxv,tV]
          exact child_times adj s T P v w hw hpw first x hx hxw hpxv
        · by_cases hpxw : P.parent x=w
          · rw [hpxw,tW]
            have hh := P.earlier x hx
            rw [hpxw] at hh
            omega
          · rw [tOther _ hpxv hpxw]
            exact P.earlier x hx
  · intro x y hx hy hpar htime
    by_cases hxv : x=v
    · subst x
      by_cases hyv : y=v
      · exact hyv.symm
      · by_cases hyw : y=w
        · subst y; rw [pV,pW] at hpar; exact False.elim (huw' hpar.symm)
        · rw [pV,pOther y hyv hyw] at hpar
          rw [tV,tOther y hyv hyw] at htime
          have hh := P.earlier y hy
          rw [←hpar,←htime] at hh
          omega
    · by_cases hxw : x=w
      · subst x
        by_cases hyv : y=v
        · subst y; rw [pW,pV] at hpar; exact False.elim (huw' hpar)
        · by_cases hyw : y=w
          · exact hyw.symm
          · rw [pW,pOther y hyv hyw] at hpar
            rw [tW,tOther y hyv hyw] at htime
            have hh := P.capacity v y hv hy (hpv.trans hpar) htime
            exact False.elim (hyv hh.symm)
      · by_cases hyv : y=v
        · subst y
          rw [pOther x hxv hxw,pV] at hpar
          rw [tOther x hxv hxw,tV] at htime
          have hh := P.earlier x hx
          rw [hpar,htime] at hh
          omega
        · by_cases hyw : y=w
          · subst y
            rw [pOther x hxv hxw,pW] at hpar
            rw [tOther x hxv hxw,tW] at htime
            have hh := P.capacity x v hx hv (hpar.trans hpv.symm) htime
            exact False.elim (hxv hh)
          · rw [pOther x hxv hxw,pOther y hyv hyw] at hpar
            rw [tOther x hxv hxw,tOther y hyv hyw] at htime
            exact P.capacity x y hx hy hpar htime


section Finite
variable [Fintype V]
def bad (adj : V→V→Prop) (s : V) (T : ℕ) (P : Protocol adj s T) (C : V→Prop) : Finset V := by
  classical
  exact univ.filter (fun x=>x≠s ∧ P.parent x≠s ∧ ¬C (P.parent x))

def Split (adj : V→V→Prop) (C : V→Prop) : Prop :=
  (∀ x y,C x→C y→x≠y→adj x y) ∧ (∀ x y,adj x y→C x ∨ C y)

theorem swap_reduces_bad (adj : V→V→Prop) (symm : Symmetric adj) (s : V) (T : ℕ)
    (P : Protocol adj s T) (C : V→Prop) (hsplit : Split adj C)
    (v w : V) (hv : v≠s) (hw : w≠s) (hpw : P.parent w=v) (hIv : ¬C v)
    (first : ∀ x,x≠s→P.parent x=v→P.time w≤P.time x) :
    ∃ Q : Protocol adj s T, bad adj s T Q C=bad adj s T P C\{w} ∧
      (bad adj s T Q C).card<(bad adj s T P C).card := by
  let u := P.parent v
  have hu : C u := (hsplit.2 u v (P.legal v hv)).resolve_right hIv
  have hwC : C w := (hsplit.2 v w (hpw ▸ P.legal w hw)).resolve_left hIv
  have h1 := P.earlier v hv
  have h2 := P.earlier w hw
  rw [hpw] at h2
  change P.time u<P.time v at h1
  have huw : u≠w := by intro h; rw [h] at h1; omega
  have hvw : v≠w := by intro h; rw [h] at h2; omega
  obtain ⟨Q,ht,hp⟩ := swap_local adj symm s T P u v w hv hw rfl hpw
    (hsplit.1 u w hu hwC huw) first
  have hB : bad adj s T Q C=bad adj s T P C\{w} := by
    ext x
    by_cases hxv : x=v
    · subst x
      simp [bad,hp,swapParent,hwC,hu,hvw,u]
    · by_cases hxw : x=w
      · subst x
        simp [bad,hp,swapParent,hvw.symm,hu]
      · simp [bad,hp,swapParent,hxv,hxw]
  have hwB : w∈bad adj s T P C := by simp [bad,hw,hpw,hv,hIv]
  refine ⟨Q,hB,?_⟩
  rw [hB,card_sdiff_of_subset (singleton_subset_iff.mpr hwB),card_singleton]
  have hpos := card_pos.mpr ⟨w,hwB⟩
  omega

theorem normal_protocol_exists (adj : V→V→Prop) (symm : Symmetric adj) (s : V) (T : ℕ)
    (C : V→Prop) (hsplit : Split adj C) (h : Nonempty (Protocol adj s T)) :
    ∃ P : Protocol adj s T, ∀ x,x≠s→P.parent x=s ∨ C (P.parent x) := by
  classical
  obtain ⟨P0⟩ := h
  let pred : ℕ→Prop := fun n=>∃ P : Protocol adj s T,(bad adj s T P C).card=n
  have he : ∃ n,pred n := ⟨(bad adj s T P0 C).card,P0,rfl⟩
  obtain ⟨P,hP⟩ := (Nat.find_spec he : pred (Nat.find he))
  refine ⟨P,?_⟩
  intro x hx
  by_contra! hb
  let v := P.parent x
  let children : Finset V := univ.filter (fun y=>y≠s ∧ P.parent y=v)
  have hn : children.Nonempty := ⟨x,mem_filter.mpr ⟨mem_univ _,hx,rfl⟩⟩
  obtain ⟨w,hw,hmin⟩ := exists_min_image children P.time hn
  have hw' := (mem_filter.mp hw).2
  obtain ⟨Q,hB,hlt⟩ := swap_reduces_bad adj symm s T P C hsplit v w hb.1 hw'.1 hw'.2 hb.2
    (fun y hy hp=>hmin y (mem_filter.mpr ⟨mem_univ _,hy,hp⟩))
  have hle := Nat.find_min' he (show pred (bad adj s T Q C).card from ⟨Q,rfl⟩)
  omega


omit [Fintype V] in
theorem swap_leaf_earlier (adj : V→V→Prop) (s : V) (T : ℕ) (P : Protocol adj s T)
    (v w : V) (hv : v≠s) (hw : w≠s) (hpar : P.parent v=P.parent w)
    (ht : P.time v<P.time w) (hleaf : ∀ x,x≠s→P.parent x≠v) :
    ∃ Q : Protocol adj s T, Q.parent=P.parent ∧ Q.time=swapTime P.time v w := by
  have hvw : v≠w := by intro h; rw [h] at ht; omega
  let t' := swapTime P.time v w
  have tV : t' v=P.time w := by simp [t',swapTime]
  have tW : t' w=P.time v := by simp [t',swapTime,hvw.symm]
  have tOther (x : V) (hxv : x≠v) (hxw : x≠w) : t' x=P.time x := by simp [t',swapTime,hxv,hxw]
  refine ⟨⟨t',P.parent,?_,?_,P.legal,?_,?_⟩,rfl,rfl⟩
  · rw [tOther s hv.symm hw.symm,P.root]
  · intro x
    by_cases h : x=v
    · rw [h,tV]; exact P.byDeadline w
    · by_cases h' : x=w
      · rw [h',tW]; exact P.byDeadline v
      · rw [tOther x h h']; exact P.byDeadline x
  · intro x hx
    have hpv : P.parent x≠v := hleaf x hx
    by_cases h : x=v
    · subst x
      have hh := P.earlier v hv
      have hpw : P.parent v≠w := by intro he; rw [he] at hh; omega
      rw [tV,tOther _ hpv hpw]
      omega
    · by_cases h' : x=w
      · subst x
        have hh := P.earlier v hv
        rw [hpar] at hh
        have hpw : P.parent w≠w := by intro he; rw [he] at hh; omega
        rw [tW,tOther _ hpv hpw]
        exact hh
      · rw [tOther x h h']
        by_cases hpw : P.parent x=w
        · rw [hpw,tW]
          have hh := P.earlier x hx
          rw [hpw] at hh
          omega
        · rw [tOther _ hpv hpw]
          exact P.earlier x hx
  · intro x y hx hy he htime
    by_cases hxv : x=v
    · subst x
      by_cases hyv : y=v
      · exact hyv.symm
      · by_cases hyw : y=w
        · subst y
          rw [tV,tW] at htime
          omega
        · rw [tV,tOther y hyv hyw] at htime
          have hh := P.capacity w y hw hy (hpar.symm.trans he) htime
          exact False.elim (hyw hh.symm)
    · by_cases hxw : x=w
      · subst x
        by_cases hyv : y=v
        · subst y; rw [tW,tV] at htime; omega
        · by_cases hyw : y=w
          · exact hyw.symm
          · rw [tW,tOther y hyv hyw] at htime
            have hh := P.capacity v y hv hy (hpar.trans he) htime
            exact False.elim (hyv hh.symm)
      · by_cases hyv : y=v
        · subst y
          rw [tOther x hxv hxw,tV] at htime
          have hh := P.capacity x w hx hw (he.trans hpar) htime
          exact False.elim (hxw hh)
        · by_cases hyw : y=w
          · subst y
            rw [tOther x hxv hxw,tW] at htime
            have hh := P.capacity x v hx hv (he.trans hpar.symm) htime
            exact False.elim (hxv hh)
          · rw [tOther x hxv hxw,tOther y hyv hyw] at htime
            exact P.capacity x y hx hy he htime

def cliqueTime (adj : V→V→Prop) (s : V) (T : ℕ) (P : Protocol adj s T) (C : V→Prop) : ℕ := by
  classical
  exact ∑ x∈(univ : Finset V).filter C,P.time x

theorem cliqueTime_decreases (adj : V→V→Prop) (s : V) (T : ℕ)
    (P Q : Protocol adj s T) (C : V→Prop) (v w : V) (hIv : ¬C v) (hwC : C w)
    (ht : P.time v<P.time w) (hQ : Q.time=swapTime P.time v w) :
    cliqueTime adj s T Q C<cliqueTime adj s T P C := by
  classical
  unfold cliqueTime
  apply Finset.sum_lt_sum
  · intro x hx
    have hxC := (mem_filter.mp hx).2
    have hxv : x≠v := fun h=>hIv (h▸hxC)
    rw [hQ]
    by_cases hxw : x=w
    · subst x; simp [swapTime,hxv,ht.le]
    · simp [swapTime,hxv,hxw]
  · refine ⟨w,mem_filter.mpr ⟨mem_univ _,hwC⟩,?_⟩
    rw [hQ]
    have hwv : w≠v := fun h=>hIv (h▸hwC)
    simpa [swapTime,hwv] using ht

theorem clique_first_exists (adj : V→V→Prop) (symm : Symmetric adj) (s : V) (T : ℕ)
    (C : V→Prop) (hsplit : Split adj C) (h : Nonempty (Protocol adj s T)) :
    ∃ P : Protocol adj s T,
      (∀ x,x≠s→P.parent x=s ∨ C (P.parent x)) ∧
      (∀ v w,v≠s→w≠s→¬C v→C w→P.parent v=P.parent w→P.time w<P.time v) := by
  classical
  obtain ⟨P0,hP0⟩ := normal_protocol_exists adj symm s T C hsplit h
  let pred : ℕ→Prop := fun n=>∃ P : Protocol adj s T,
    (∀ x,x≠s→P.parent x=s ∨ C (P.parent x)) ∧ cliqueTime adj s T P C=n
  have he : ∃ n,pred n := ⟨cliqueTime adj s T P0 C,P0,hP0,rfl⟩
  obtain ⟨P,hPN,hP⟩ := (Nat.find_spec he : pred (Nat.find he))
  refine ⟨P,hPN,?_⟩
  intro v w hv hw hIv hwC hpar
  by_contra! ht
  have hvw : v≠w := fun h=>hIv (h.symm▸hwC)
  have hlt : P.time v<P.time w := by
    by_contra! hh
    exact hvw (P.capacity v w hv hw hpar (by omega))
  have hleaf : ∀ x,x≠s→P.parent x≠v := by
    intro x hx hp
    rcases hPN x hx with hs|hc
    · exact hv (hp.symm.trans hs)
    · exact hIv (hp ▸ hc)
  obtain ⟨Q,hQp,hQt⟩ := swap_leaf_earlier adj s T P v w hv hw hpar hlt hleaf
  have hQN : ∀ x,x≠s→Q.parent x=s ∨ C (Q.parent x) := by simpa [hQp] using hPN
  have hh := cliqueTime_decreases adj s T P Q C v w hIv hwC hlt hQt
  have hle := Nat.find_min' he (show pred (cliqueTime adj s T Q C) from ⟨Q,hQN,rfl⟩)
  omega


def leavesOf (adj : V→V→Prop) (s : V) (T : ℕ) (P : Protocol adj s T) (C : V→Prop) (v : V) : Finset V := by
  classical
  exact univ.filter (fun x=>x≠s ∧ ¬C x ∧ P.parent x=v)

theorem leaf_count_after (adj : V→V→Prop) (s : V) (T : ℕ) (P : Protocol adj s T)
    (C : V→Prop) (v : V) (t : ℕ)
    (h : ∀ x∈leavesOf adj s T P C v,t<P.time x) :
    (leavesOf adj s T P C v).card≤T-t := by
  classical
  let L := leavesOf adj s T P C v
  let f : V→ℕ := fun x=>P.time x-(t+1)
  have hsub : L.image f⊆range (T-t) := by
    intro n hn
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hn
    apply mem_range.mpr
    dsimp [f]
    have h1 := h x hx
    have h2 := P.byDeadline x
    omega
  have hinj : Set.InjOn f L := by
    intro x hx y hy he
    have hx' := (mem_filter.mp hx).2
    have hy' := (mem_filter.mp hy).2
    have hxt := h x hx
    have hyt := h y hy
    dsimp [f] at he
    exact P.capacity x y hx'.1 hy'.1 (hx'.2.2.trans hy'.2.2.symm) (by omega)
  have hh := card_le_card hsub
  rw [card_image_of_injOn hinj,card_range] at hh
  exact hh

theorem activation_deadline (adj : V→V→Prop) (s : V) (T : ℕ) (P : Protocol adj s T)
    (C : V→Prop) (v : V) :
    P.time v≤T-(leavesOf adj s T P C v).card := by
  classical
  have hh := leaf_count_after adj s T P C v (P.time v) (by
    intro x hx
    have hx' := (mem_filter.mp hx).2
    have hh := P.earlier x hx'.1
    rwa [hx'.2.2] at hh)
  have hT := P.byDeadline v
  omega

theorem clique_child_deadline (adj : V→V→Prop) (s : V) (T : ℕ) (P : Protocol adj s T)
    (C : V→Prop)
    (first : ∀ v w,v≠s→w≠s→¬C v→C w→P.parent v=P.parent w→P.time w<P.time v)
    (v w : V) (hw : w≠s) (hwC : C w) (hp : P.parent w=v) :
    P.time w≤T-(leavesOf adj s T P C v).card := by
  classical
  have hh := leaf_count_after adj s T P C v (P.time w) (by
    intro x hx
    have hx' := (mem_filter.mp hx).2
    exact first x w hx'.1 hw hx'.2.1 hwC (hx'.2.2.trans hp.symm))
  have hT := P.byDeadline w
  omega

theorem normalized_deadline_protocol (adj : V→V→Prop) (symm : Symmetric adj) (s : V) (T : ℕ)
    (C : V→Prop) (hsplit : Split adj C) (h : Nonempty (Protocol adj s T)) :
    ∃ P : Protocol adj s T,
      (∀ x,x≠s→P.parent x=s ∨ C (P.parent x)) ∧
      (∀ v,P.time v≤T-(leavesOf adj s T P C v).card) ∧
      (∀ w,w≠s→C w→P.time w≤T-(leavesOf adj s T P C (P.parent w)).card) := by
  obtain ⟨P,hP,hfirst⟩ := clique_first_exists adj symm s T C hsplit h
  exact ⟨P,hP,activation_deadline adj s T P C,
    fun w hw hC=>clique_child_deadline adj s T P C hfirst (P.parent w) w hw hC rfl⟩

end Finite
end
end BroadcastNormalization
#print axioms BroadcastNormalization.child_times
#print axioms BroadcastNormalization.swap_local
#print axioms BroadcastNormalization.swap_reduces_bad
#print axioms BroadcastNormalization.normal_protocol_exists
#print axioms BroadcastNormalization.swap_leaf_earlier
#print axioms BroadcastNormalization.cliqueTime_decreases
#print axioms BroadcastNormalization.clique_first_exists
#print axioms BroadcastNormalization.leaf_count_after
#print axioms BroadcastNormalization.activation_deadline
#print axioms BroadcastNormalization.clique_child_deadline
#print axioms BroadcastNormalization.normalized_deadline_protocol
