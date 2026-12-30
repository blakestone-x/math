import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

namespace MMFGSeparator
open Finset
open scoped BigOperators
noncomputable section
abbrev Old (N : ℕ) := Fin N × Fin 3
abbrev Edge (N s : ℕ) := Fin 3 ⊕ (Old N ⊕ (Fin s × Fin 3))
def initial {N s : ℕ} (k : Fin 3) : Edge N s := Sum.inl k
def old {N s : ℕ} (e : Old N) : Edge N s := Sum.inr (Sum.inl e)
def separator {N s : ℕ} (i : Fin s) (k : Fin 3) : Edge N s := Sum.inr (Sum.inr (i,k))

def position {N s : ℕ} : Edge N s→ℕ
  | .inl k=>k.val
  | .inr (.inl (i,k))=>6*i.val+6+k.val
  | .inr (.inr (i,k))=>6*i.val+3+k.val

def edgeCount (N s : ℕ) := 3+3*N+3*s

def conflict {N s : ℕ} (e f : Edge N s) : Prop :=
  position e+1=position f ∨ position f+1=position e ∨
    (s=N+1 ∧ ((position e=0 ∧ position f+1=edgeCount N s) ∨
      (position f=0 ∧ position e+1=edgeCount N s)))

def oldConflict {N : ℕ} (e f : Old N) : Prop :=
  e.1=f.1 ∧ (e.2.val+1=f.2.val ∨ f.2.val+1=e.2.val)

theorem position_injective (N s : ℕ) : Function.Injective (@position N s) := by
  intro e f h
  rcases e with k|⟨i,k⟩|⟨i,k⟩ <;> rcases f with l|⟨j,l⟩|⟨j,l⟩ <;>
    simp only [position,Sum.inl.injEq,Sum.inr.injEq,Prod.mk.injEq] at *
  all_goals first | (apply Fin.ext; omega) | (constructor <;> apply Fin.ext <;> omega) | omega

theorem position_bound {N s : ℕ} (hNs : N≤s ∧ s≤N+1) (e : Edge N s) :
    position e<edgeCount N s := by
  rcases e with k|⟨i,k⟩|⟨i,k⟩ <;> simp only [position,edgeCount] <;>
    omega

theorem position_surjective {N s : ℕ} (hNs : N≤s ∧ s≤N+1) (n : ℕ) (hn : n<edgeCount N s) :
    ∃ e : Edge N s,position e=n := by
  by_cases h : n<3
  · exact ⟨initial ⟨n,h⟩,rfl⟩
  · let q := (n-3)/6
    let r := (n-3)%6
    have hqr : n=6*q+3+r := by dsimp [q,r]; omega
    have hr : r<6 := by dsimp [r]; omega
    by_cases hh : r<3
    · have hq : q<s := by unfold edgeCount at hn; omega
      exact ⟨separator ⟨q,hq⟩ ⟨r,hh⟩,by simp [separator,position,hqr]⟩
    · have hq : q<N := by unfold edgeCount at hn; omega
      exact ⟨old (⟨q,hq⟩,⟨r-3,by omega⟩),by simp [old,position]; omega⟩

theorem old_conflict_iff {N s : ℕ} (e f : Old N) :
    conflict (old (s:=s) e) (old f) ↔ oldConflict e f := by
  rcases e with ⟨i,k⟩; rcases f with ⟨j,l⟩
  unfold conflict oldConflict
  simp only [old,position]
  constructor
  · intro h
    have hij : i.val=j.val := by
      have hk:=k.isLt; have hl:=l.isLt
      omega
    exact ⟨Fin.ext hij,by omega⟩
  · rintro ⟨he,h⟩
    subst j
    omega

def Matching {N s : ℕ} (M : Edge N s→Bool) : Prop :=
  ∀ e f,conflict e f→M e=true→M f=true→False

def OldFeasible {N : ℕ} (H : Old N→Old N→Prop) (M : Old N→Bool) : Prop :=
  (∀ e f,oldConflict e f→M e=true→M f=true→False) ∧
  (∀ e f,H e f→M e=true ∨ M f=true)

def restrictOld {N s : ℕ} (M : Edge N s→Bool) : Old N→Bool := fun e=>M (old e)

def Feasible {N s : ℕ} (H : Old N→Old N→Prop) (M : Edge N s→Bool) : Prop :=
  Matching M ∧ (∀ e f,H e f→M (old e)=true ∨ M (old f)=true) ∧
  (M (initial 0)=true ∨ M (initial 2)=true) ∧
  (∀ i : Fin s,i.val=0→M (initial 1)=true ∨ M (separator i 1)=true) ∧
  (∀ i j : Fin s,j.val=i.val+1→M (separator i 2)=true ∨ M (separator j 1)=true)

theorem restrict_feasible {N s : ℕ} (H : Old N→Old N→Prop) (M : Edge N s→Bool) (h : Feasible H M) :
    OldFeasible H (restrictOld M) := by
  exact ⟨fun e f hc=>h.1 (old e) (old f) ((old_conflict_iff e f).mpr hc),h.2.1⟩

theorem initial_middle_absent {N s : ℕ} (H : Old N→Old N→Prop) (M : Edge N s→Bool) (h : Feasible H M) :
    M (initial 1)=false := by
  by_contra! hh
  have hm : M (initial 1)=true := Bool.eq_true_of_not_eq_false hh
  have ha : ¬M (initial 0)=true := fun ht=>h.1 (initial 0) (initial 1) (by left; rfl) ht hm
  have hb : ¬M (initial 2)=true := fun ht=>h.1 (initial 1) (initial 2) (by left; rfl) hm ht
  exact h.2.2.1.elim ha hb

theorem separator_centers_forced {N s : ℕ} (H : Old N→Old N→Prop) (M : Edge N s→Bool) (h : Feasible H M) :
    ∀ i : Fin s,M (separator i 1)=true := by
  have hm := initial_middle_absent H M h
  have hh (i : ℕ) (hi : i<s) : M (separator ⟨i,hi⟩ 1)=true := by
    induction i with
    | zero =>
      exact (h.2.2.2.1 ⟨0,hi⟩ rfl).resolve_left (by rw [hm]; decide)
    | succ i ih =>
      have hi' : i<s := by omega
      have hc := ih hi'
      have hn : ¬M (separator ⟨i,hi'⟩ 2)=true := by
        intro ht
        apply h.1 (separator ⟨i,hi'⟩ 1) (separator ⟨i,hi'⟩ 2) _ hc ht
        left; simp [separator,position]
      exact (h.2.2.2.2 ⟨i,hi'⟩ ⟨i+1,hi⟩ rfl).resolve_left hn
  intro i
  exact hh i.val i.isLt

theorem separator_sides_absent {N s : ℕ} (H : Old N→Old N→Prop) (M : Edge N s→Bool) (h : Feasible H M)
    (i : Fin s) :
    M (separator i 0)=false ∧ M (separator i 2)=false := by
  have hc := separator_centers_forced H M h i
  constructor
  · by_contra! hn
    exact h.1 (separator i 0) (separator i 1) (by left; simp [separator,position])
      (Bool.eq_true_of_not_eq_false hn) hc
  · by_contra! hn
    exact h.1 (separator i 1) (separator i 2) (by left; simp [separator,position])
      hc (Bool.eq_true_of_not_eq_false hn)

def extendOld {N s : ℕ} (M : Old N→Bool) : Edge N s→Bool
  | .inl k=>decide (k≠1)
  | .inr (.inl e)=>M e
  | .inr (.inr (_,k))=>decide (k=1)

theorem extension_matching {N s : ℕ} (M : Old N→Bool) (h : ∀ e f,oldConflict e f→M e=true→M f=true→False) :
    Matching (extendOld (s:=s) M) := by
  intro e f hc he hf
  rcases e with k|⟨i,k⟩|⟨i,k⟩ <;> rcases f with l|⟨j,l⟩|⟨j,l⟩
  all_goals simp only [extendOld,decide_eq_true_eq] at he hf
  · have hk : k.val≠1 := by intro hh; exact he (Fin.ext hh)
    have hl : l.val≠1 := by intro hh; exact hf (Fin.ext hh)
    simp only [conflict,position,edgeCount] at hc
    have := k.isLt; have := l.isLt
    omega
  · simp only [conflict,position,edgeCount] at hc
    have := k.isLt; have := l.isLt; have := j.isLt
    omega
  · have hl : l.val=1 := congrArg Fin.val hf
    simp only [conflict,position,edgeCount] at hc
    have := k.isLt; have := j.isLt
    omega
  · simp only [conflict,position,edgeCount] at hc
    have := k.isLt; have := l.isLt; have := i.isLt
    omega
  · exact h (i,k) (j,l) ((old_conflict_iff _ _).mp hc) he hf
  · have hl : l.val=1 := congrArg Fin.val hf
    simp only [conflict,position,edgeCount] at hc
    have := k.isLt; have := i.isLt; have := j.isLt
    omega
  · have hk : k.val=1 := congrArg Fin.val he
    simp only [conflict,position,edgeCount] at hc
    have := l.isLt; have := i.isLt
    omega
  · have hk : k.val=1 := congrArg Fin.val he
    simp only [conflict,position,edgeCount] at hc
    have := l.isLt; have := i.isLt; have := j.isLt
    omega
  · have hk : k.val=1 := congrArg Fin.val he
    have hl : l.val=1 := congrArg Fin.val hf
    simp only [conflict,position,edgeCount] at hc
    have := i.isLt; have := j.isLt
    omega

theorem extension_feasible {N s : ℕ} (H : Old N→Old N→Prop) (M : Old N→Bool) (h : OldFeasible H M) :
    Feasible H (extendOld (s:=s) M) := by
  refine ⟨extension_matching M h.1,h.2,?_,?_,?_⟩
  · left; simp [extendOld,initial]
  · intro i hi; right; simp [extendOld,separator]
  · intro i j hij; right; simp [extendOld,separator]


def count {A : Type*} [Fintype A] (M : A→Bool) : ℕ := ∑ a:A,if M a then 1 else 0

theorem count_decompose {N s : ℕ} (M : Edge N s→Bool) :
    count M=count (fun k:Fin 3=>M (initial k))+count (restrictOld M)+
      ∑ i:Fin s,count (fun k:Fin 3=>M (separator i k)) := by
  unfold count restrictOld initial old separator
  simp only [Fintype.sum_sum_type,Fintype.sum_prod_type]
  omega

theorem count_feasible_upper {N s : ℕ} (H : Old N→Old N→Prop) (M : Edge N s→Bool) (h : Feasible H M) :
    count M≤count (restrictOld M)+s+2 := by
  rw [count_decompose]
  have hmid := initial_middle_absent H M h
  have hinit : count (fun k : Fin 3=>M (initial k))≤2 := by
    unfold count
    rw [Fin.sum_univ_three]
    dsimp only
    simp only [hmid,Bool.false_eq_true,if_false,add_zero]
    split <;> split <;> omega
  have hsep (i : Fin s) : count (fun k:Fin 3=>M (separator i k))=1 := by
    unfold count
    rw [Fin.sum_univ_three]
    dsimp only
    obtain ⟨h0,h2⟩ := separator_sides_absent H M h i
    simp [h0,h2,separator_centers_forced H M h i]
  simp_rw [hsep]
  simp
  omega

theorem count_extension {N s : ℕ} (M : Old N→Bool) :
    count (extendOld (s:=s) M)=count M+s+2 := by
  rw [count_decompose]
  have hinit : count (fun k:Fin 3=>extendOld (s:=s) M (initial k))=2 := by
    unfold count
    rw [Fin.sum_univ_three]
    simp [extendOld,initial]
  have hsep (i : Fin s) : count (fun k:Fin 3=>extendOld M (separator i k))=1 := by
    unfold count
    rw [Fin.sum_univ_three]
    simp [extendOld,separator]
  have hold : restrictOld (extendOld (s:=s) M)=M := rfl
  rw [hinit,hold]
  simp_rw [hsep]
  simp
  omega

theorem exact_threshold {N s : ℕ} (H : Old N→Old N→Prop) (t : ℕ) :
    (∃ M : Edge N s→Bool,Feasible H M ∧ t+s+2≤count M) ↔
      ∃ M : Old N→Bool,OldFeasible H M ∧ t≤count M := by
  constructor
  · rintro ⟨M,hM,ht⟩
    have hb := count_feasible_upper H M hM
    exact ⟨restrictOld M,restrict_feasible H M hM,by omega⟩
  · rintro ⟨M,hM,ht⟩
    exact ⟨extendOld M,extension_feasible H M hM,by rw [count_extension]; omega⟩

theorem exact_opt_gap {N s : ℕ} (H : Old N→Old N→Prop)
    (A : Old N→Bool) (hA : OldFeasible H A)
    (hopt : ∀ B,OldFeasible H B→count B≤count A) :
    Feasible H (extendOld (s:=s) A) ∧ count (extendOld (s:=s) A)=count A+s+2 ∧
      ∀ M : Edge N s→Bool,Feasible H M→count M≤count (extendOld (s:=s) A) := by
  refine ⟨extension_feasible H A hA,count_extension A,?_⟩
  intro M hM
  have hh := count_feasible_upper H M hM
  have hrest := hopt (restrictOld M) (restrict_feasible H M hM)
  rw [count_extension]
  omega

def freshMate {N s : ℕ} : Edge N s→Option (Edge N s)
  | .inl k=>if k=0 then some (initial 2) else if k=2 then some (initial 0)
    else if h:0<s then some (separator ⟨0,h⟩ 1) else none
  | .inr (.inl _)=>none
  | .inr (.inr (i,k))=>if k=1 then
      if hi:i.val=0 then some (initial 1) else some (separator ⟨i.val-1,by have h:=i.isLt; omega⟩ 2)
    else if k=2 then
      if h:i.val+1<s then some (separator ⟨i.val+1,h⟩ 1) else none
    else none

def Forcing {N s : ℕ} (H : Old N→Old N→Prop) (e f : Edge N s) : Prop :=
  (∃ a b,e=old a ∧ f=old b ∧ H a b) ∨ freshMate e=some f

theorem freshMate_initial_zero (N s : ℕ) : freshMate (initial (N:=N) (s:=s) 0)=some (initial 2) := by simp [freshMate,initial]
theorem freshMate_initial_two (N s : ℕ) : freshMate (initial (N:=N) (s:=s) 2)=some (initial 0) := by simp [freshMate,initial]
theorem freshMate_initial_one (N s : ℕ) (hs:0<s) :
    freshMate (initial (N:=N) (s:=s) 1)=some (separator ⟨0,hs⟩ 1) := by simp [freshMate,initial,hs]
theorem freshMate_center_zero {N s : ℕ} (i : Fin s) (hi:i.val=0) :
    freshMate (separator (N:=N) i 1)=some (initial 1) := by simp [freshMate,separator,hi]
theorem freshMate_center_succ {N s : ℕ} (i j : Fin s) (hij:j.val=i.val+1) :
    freshMate (separator (N:=N) j 1)=some (separator i 2) := by
  have hj : j.val≠0 := by omega
  have he : (⟨j.val-1,by have h:=j.isLt; omega⟩:Fin s)=i := Fin.ext (show j.val-1=i.val by omega)
  simp [freshMate,separator,hj,he]
theorem freshMate_right_succ {N s : ℕ} (i j : Fin s) (hij:j.val=i.val+1) :
    freshMate (separator (N:=N) i 2)=some (separator j 1) := by
  have hh : i.val+1<s := by have :=j.isLt; omega
  have he : (⟨i.val+1,hh⟩:Fin s)=j := Fin.ext (show i.val+1=j.val by omega)
  simp [freshMate,separator,hh,he]

theorem forcing_matching {N s : ℕ} (H : Old N→Old N→Prop)
    (hm : ∀ e f g,H e f→H e g→f=g) :
    ∀ e f g : Edge N s,Forcing H e f→Forcing H e g→f=g := by
  intro e f g h1 h2
  rcases h1 with ⟨a,b,he,hf,hH⟩|h1 <;> rcases h2 with ⟨c,d,he',hg,hH'⟩|h2
  · rw [he] at he'
    have heq : a=c := by simpa [old] using he'
    subst c
    rw [hf,hg,hm a b d hH hH']
  · rw [he] at h2
    simp [old,freshMate] at h2
  · rw [he'] at h1
    simp [old,freshMate] at h1
  · exact Option.some.inj (h1.symm.trans h2)


theorem freshMate_symmetric {N s : ℕ} (e f : Edge N s) (h : freshMate e=some f) :
    freshMate f=some e := by
  rcases e with k|⟨i,k⟩|⟨i,k⟩
  · fin_cases k
    · change freshMate (initial 0)=some f at h
      rw [freshMate_initial_zero] at h
      have he := Option.some.inj h
      subst f
      exact freshMate_initial_two N s
    · change freshMate (initial 1)=some f at h
      by_cases hs:0<s
      · rw [freshMate_initial_one N s hs] at h
        have he := Option.some.inj h
        subst f
        exact freshMate_center_zero _ rfl
      · simp [freshMate,initial,hs] at h
    · change freshMate (initial 2)=some f at h
      rw [freshMate_initial_two] at h
      have he := Option.some.inj h
      subst f
      exact freshMate_initial_zero N s
  · simp [freshMate] at h
  · fin_cases k
    · simp [freshMate] at h
    · change freshMate (separator i 1)=some f at h
      by_cases hi:i.val=0
      · rw [freshMate_center_zero i hi] at h
        have he := Option.some.inj h
        subst f
        have hs : 0<s := by have :=i.isLt; omega
        have he : (⟨0,hs⟩ : Fin s)=i := Fin.ext hi.symm
        exact he ▸ freshMate_initial_one N s hs
      · let j : Fin s := ⟨i.val-1,by have :=i.isLt; omega⟩
        have hij : i.val=j.val+1 := by dsimp [j]; omega
        rw [freshMate_center_succ j i hij] at h
        have he := Option.some.inj h
        subst f
        exact freshMate_right_succ j i hij
    · change freshMate (separator i 2)=some f at h
      by_cases hh:i.val+1<s
      · let j : Fin s := ⟨i.val+1,hh⟩
        have hij : j.val=i.val+1 := rfl
        rw [freshMate_right_succ i j hij] at h
        have he := Option.some.inj h
        subst f
        exact freshMate_center_succ i j hij
      · simp [freshMate,separator,hh] at h

theorem forcing_symmetric {N s : ℕ} (H : Old N→Old N→Prop) (hs : Symmetric H) :
    Symmetric (@Forcing N s H) := by
  intro e f h
  rcases h with ⟨a,b,he,hf,hab⟩|h
  · exact Or.inl ⟨b,a,hf,he,hs hab⟩
  · exact Or.inr (freshMate_symmetric e f h)

theorem freshMate_cover {N s : ℕ} (H : Old N→Old N→Prop) (M : Edge N s→Bool) (h : Feasible H M)
    (e f : Edge N s) (hf : freshMate e=some f) : M e=true ∨ M f=true := by
  rcases e with k|⟨i,k⟩|⟨i,k⟩
  · fin_cases k
    · change freshMate (initial 0)=some f at hf
      rw [freshMate_initial_zero] at hf
      have he := Option.some.inj hf
      subst f
      exact h.2.2.1
    · change freshMate (initial 1)=some f at hf
      by_cases hs:0<s
      · rw [freshMate_initial_one N s hs] at hf
        have he := Option.some.inj hf
        subst f
        exact h.2.2.2.1 ⟨0,hs⟩ rfl
      · simp [freshMate,initial,hs] at hf
    · change freshMate (initial 2)=some f at hf
      rw [freshMate_initial_two] at hf
      have he := Option.some.inj hf
      subst f
      exact h.2.2.1.symm
  · simp [freshMate] at hf
  · fin_cases k
    · simp [freshMate] at hf
    · left
      exact separator_centers_forced H M h i
    · change freshMate (separator i 2)=some f at hf
      by_cases hh:i.val+1<s
      · let j : Fin s := ⟨i.val+1,hh⟩
        rw [freshMate_right_succ i j rfl] at hf
        have he := Option.some.inj hf
        subst f
        exact h.2.2.2.2 i j rfl
      · simp [freshMate,separator,hh] at hf

theorem feasible_iff_matching_cover {N s : ℕ} (H : Old N→Old N→Prop) (M : Edge N s→Bool) :
    Feasible H M ↔ Matching M ∧ ∀ e f,Forcing H e f→M e=true ∨ M f=true := by
  constructor
  · intro h
    refine ⟨h.1,?_⟩
    intro e f hf
    rcases hf with ⟨a,b,he,hf,hab⟩|hf
    · subst e; subst f; exact h.2.1 a b hab
    · exact freshMate_cover H M h e f hf
  · rintro ⟨hm,hc⟩
    refine ⟨hm,fun e f hf=>hc (old e) (old f) (Or.inl ⟨e,f,rfl,rfl,hf⟩),?_,?_,?_⟩
    · exact hc (initial 0) (initial 2) (Or.inr (freshMate_initial_zero N s))
    · intro i hi
      have he : (⟨0,by have :=i.isLt; omega⟩:Fin s)=i := Fin.ext (show 0=i.val by omega)
      have hs : 0<s := by have :=i.isLt; omega
      exact hc (initial 1) (separator i 1) (Or.inr (he ▸ freshMate_initial_one N s hs))
    · intro i j hij
      exact hc (separator i 2) (separator j 1) (Or.inr (freshMate_right_succ i j hij))


def positionEquiv (N s : ℕ) (hNs : N≤s ∧ s≤N+1) : Edge N s≃Fin (edgeCount N s) :=
  Equiv.ofBijective (fun e=>⟨position e,position_bound hNs e⟩)
    ⟨fun e f he=>position_injective N s (congrArg Fin.val he),
      fun j=>by
        obtain ⟨e,he⟩ := position_surjective hNs j.val j.isLt
        exact ⟨e,Fin.ext he⟩⟩

def fillEmpty {N : ℕ} (M : Old N→Bool) (e : Old N) : Bool := by
  classical
  exact if ∃ k : Fin 3,M (e.1,k)=true then M e else decide (e.2=0)

theorem fillEmpty_extends {N : ℕ} (M : Old N→Bool) (e : Old N) (h : M e=true) :
    fillEmpty M e=true := by
  classical
  have he : ∃ k : Fin 3,M (e.1,k)=true := ⟨e.2,by simpa using h⟩
  simp [fillEmpty,he,h]

theorem fillEmpty_feasible {N : ℕ} (H : Old N→Old N→Prop) (M : Old N→Bool)
    (h : OldFeasible H M) : OldFeasible H (fillEmpty M) := by
  classical
  constructor
  · intro e f hc he hf
    rcases e with ⟨i,k⟩; rcases f with ⟨j,l⟩
    obtain ⟨hij,hc'⟩ := hc
    dsimp at hij
    subst j
    by_cases hh : ∃ a : Fin 3,M (i,a)=true
    · exact h.1 (i,k) (i,l) ⟨rfl,hc'⟩ (by simpa [fillEmpty,hh] using he) (by simpa [fillEmpty,hh] using hf)
    · have hk : k=0 := by simpa [fillEmpty,hh] using he
      have hl : l=0 := by simpa [fillEmpty,hh] using hf
      subst k; subst l; norm_num at hc'
  · intro e f hf
    exact (h.2 e f hf).imp (fillEmpty_extends M e) (fillEmpty_extends M f)

theorem fillEmpty_count_lower {N : ℕ} (M : Old N→Bool) : N≤count (fillEmpty M) := by
  classical
  unfold count
  rw [Fintype.sum_prod_type]
  calc
    N=(∑ _ : Fin N,(1:ℕ)) := by simp
    _≤_ := sum_le_sum (fun i _=>by
      have hex : ∃ k : Fin 3,fillEmpty M (i,k)=true := by
        by_cases hh : ∃ a : Fin 3,M (i,a)=true
        · obtain ⟨k,hk⟩ := hh
          exact ⟨k,fillEmpty_extends M (i,k) hk⟩
        · exact ⟨0,by simp [fillEmpty,hh]⟩
      obtain ⟨k,hk⟩ := hex
      have hh := single_le_sum (f:=fun k:Fin 3=>if fillEmpty M (i,k) then (1:ℕ) else 0)
        (fun _ _=>Nat.zero_le _) (mem_univ k)
      simpa [hk] using hh)

theorem optimum_at_least_blocks {N : ℕ} (H : Old N→Old N→Prop) (A : Old N→Bool)
    (hA : OldFeasible H A) (hopt : ∀ B,OldFeasible H B→count B≤count A) : N≤count A :=
  (fillEmpty_count_lower A).trans (hopt _ (fillEmpty_feasible H A hA))

theorem approximation_transfer {N s : ℕ} (hN : 0<N) (hs : s≤N+1)
    (H : Old N→Old N→Prop) (A : Old N→Bool) (hA : OldFeasible H A)
    (hopt : ∀ B,OldFeasible H B→count B≤count A) (M : Edge N s→Bool) (hM : Feasible H M) :
    count (extendOld (s:=s) A)≤5*count A ∧
      count A-count (restrictOld M)≤count (extendOld (s:=s) A)-count M := by
  have hNc := optimum_at_least_blocks H A hA hopt
  have hh := count_feasible_upper H M hM
  rw [count_extension]
  omega


theorem freshMate_irrefl {N s : ℕ} (e : Edge N s) : freshMate e≠some e := by
  intro h
  rcases e with k|⟨i,k⟩|⟨i,k⟩
  · fin_cases k
    · simp [freshMate,initial] at h
    · by_cases hs:0<s <;> simp [freshMate,separator,hs] at h
    · simp [freshMate,initial] at h
  · simp [freshMate] at h
  · fin_cases k
    · simp [freshMate] at h
    · by_cases hi:i.val=0 <;> simp [freshMate,initial,separator,hi] at h
    · by_cases hi:i.val+1<s <;> simp [freshMate,separator,hi] at h

theorem forcing_irrefl {N s : ℕ} (H : Old N→Old N→Prop) (hir : ∀ e,¬H e e) :
    ∀ e,¬Forcing (s:=s) H e e := by
  intro e h
  rcases h with ⟨a,b,he,hf,hh⟩|hh
  · have heq : a=b := by simpa [old] using he.symm.trans hf
    exact hir a (heq ▸ hh)
  · exact freshMate_irrefl e hh

end
end MMFGSeparator
#print axioms MMFGSeparator.position_injective
#print axioms MMFGSeparator.position_bound
#print axioms MMFGSeparator.position_surjective
#print axioms MMFGSeparator.old_conflict_iff
#print axioms MMFGSeparator.restrict_feasible
#print axioms MMFGSeparator.initial_middle_absent
#print axioms MMFGSeparator.separator_centers_forced
#print axioms MMFGSeparator.separator_sides_absent
#print axioms MMFGSeparator.extension_matching
#print axioms MMFGSeparator.extension_feasible
#print axioms MMFGSeparator.count_decompose
#print axioms MMFGSeparator.count_feasible_upper
#print axioms MMFGSeparator.count_extension
#print axioms MMFGSeparator.exact_threshold
#print axioms MMFGSeparator.exact_opt_gap
#print axioms MMFGSeparator.freshMate_initial_zero
#print axioms MMFGSeparator.freshMate_initial_two
#print axioms MMFGSeparator.freshMate_initial_one
#print axioms MMFGSeparator.freshMate_center_zero
#print axioms MMFGSeparator.freshMate_center_succ
#print axioms MMFGSeparator.freshMate_right_succ
#print axioms MMFGSeparator.forcing_matching
#print axioms MMFGSeparator.freshMate_symmetric
#print axioms MMFGSeparator.forcing_symmetric
#print axioms MMFGSeparator.freshMate_cover
#print axioms MMFGSeparator.feasible_iff_matching_cover
#print axioms MMFGSeparator.fillEmpty_extends
#print axioms MMFGSeparator.fillEmpty_feasible
#print axioms MMFGSeparator.fillEmpty_count_lower
#print axioms MMFGSeparator.optimum_at_least_blocks
#print axioms MMFGSeparator.approximation_transfer
#print axioms MMFGSeparator.freshMate_irrefl
#print axioms MMFGSeparator.forcing_irrefl
