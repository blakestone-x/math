import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Finset.SDiff
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

namespace CliqueBroadcast
open Finset
open scoped BigOperators
noncomputable section
variable {V : Type*} [Fintype V] [DecidableEq V]

def expired (D : V→ℕ) (r : ℕ) : Finset V := univ.filter (fun v=>D v≤r)
def E (D : V→ℕ) (r : ℕ) : ℕ := (expired D r).card

omit [DecidableEq V] in
theorem expired_mono (D : V→ℕ) : Monotone (expired D) := by
  intro i j hij v hv
  simp [expired] at hv ⊢
  exact hv.trans hij

omit [DecidableEq V] in
theorem E_mono (D : V→ℕ) : Monotone (E D) :=
  fun _ _ h=>card_le_card (expired_mono D h)

omit [DecidableEq V] in
theorem E_le (D : V→ℕ) (r : ℕ) : E D r≤Fintype.card V := card_le_univ _

def needed (D : V→ℕ) (s : V) (r : ℕ) := insert s (expired D r)

theorem needed_mono (D : V→ℕ) (s : V) : Monotone (needed D s) := by
  intro i j hij v hv
  rcases mem_insert.mp hv with hh|hh
  · exact mem_insert.mpr (Or.inl hh)
  · exact mem_insert.mpr (Or.inr (expired_mono D hij hh))

theorem needed_card (D : V→ℕ) (s : V) (r : ℕ) : (needed D s r).card≤E D r+1 :=
  card_insert_le _ _

def active (D : V→ℕ) (r : ℕ) (S : Finset V) := S \ expired D r

def step (D : V→ℕ) (r : ℕ) (S U : Finset V) : Prop :=
  S⊆U ∧ Nonempty (↥(U \ S) ↪ ↥(active D r S))

theorem step_iff (D : V→ℕ) (r : ℕ) (S U : Finset V) (hE : expired D r⊆S) :
    step D r S U ↔ S⊆U ∧ U.card≤2*S.card-E D r := by
  unfold step active E
  have hEc := card_le_card hE
  constructor
  · rintro ⟨hs,⟨f⟩⟩
    have hh := Fintype.card_le_of_embedding f
    simp only [Fintype.card_coe,card_sdiff_of_subset hs,card_sdiff_of_subset hE] at hh
    have hSc := card_le_card hs
    exact ⟨hs,by omega⟩
  · rintro ⟨hs,hc⟩
    refine ⟨hs,?_⟩
    apply Function.Embedding.nonempty_of_card_le
    simp only [Fintype.card_coe,card_sdiff_of_subset hs,card_sdiff_of_subset hE]
    omega

structure Schedule (D : V→ℕ) (s : V) (T : ℕ) where
  informed : ℕ→Finset V
  initial : informed 0={s}
  final : informed T=univ
  deadlines : ∀ r≤T, expired D r⊆informed r
  calls : ∀ r<T, step D r (informed r) (informed (r+1))

theorem count_realization_aux (D : V→ℕ) (s : V) (X : ℕ→ℕ) (T : ℕ)
    (hX : Monotone X) (hneeded : ∀ r≤T, (needed D s r).card≤X r)
    (U : Finset V) (hU : needed D s T⊆U) (hUc : U.card=X T) :
    ∃ S : ℕ→Finset V,
      S T=U ∧ (∀ r≤T,needed D s r⊆S r ∧ (S r).card=X r) ∧
      (∀ r<T,S r⊆S (r+1)) := by
  induction T generalizing U with
  | zero =>
    refine ⟨fun _=>U,rfl,?_,fun r hr=>by omega⟩
    intro r hr
    have he : r=0 := by omega
    subst r
    exact ⟨hU,hUc⟩
  | succ t ih =>
    have hsub : needed D s t⊆U := (needed_mono D s (by omega : t≤t+1)).trans hU
    obtain ⟨W,hW,hWU,hWc⟩ := exists_subsuperset_card_eq hsub (hneeded t (by omega))
      (hUc.symm▸hX (by omega : t≤t+1))
    obtain ⟨S,hS,hSc,hSm⟩ := ih (fun r hr=>hneeded r (by omega)) W hW hWc
    let S' : ℕ→Finset V := fun r=>if r=t+1 then U else S r
    refine ⟨S',by simp [S'],?_,?_⟩
    · intro r hr
      by_cases he : r=t+1
      · subst r; simpa [S'] using And.intro hU hUc
      · simpa [S',he] using hSc r (by omega)
    · intro r hr
      by_cases he : r=t
      · subst r
        simp [S',hS,hWU]
      · have h1 : r≠t+1 := by omega
        have h2 : r+1≠t+1 := by omega
        simpa [S',h1,h2,he] using hSm r (by omega)

theorem count_realization (D : V→ℕ) (s : V) (X : ℕ→ℕ) (T : ℕ)
    (h0 : X 0=1) (hT : X T=Fintype.card V) (hm : Monotone X)
    (hn : ∀ r≤T, (needed D s r).card≤X r)
    (hc : ∀ r<T, X (r+1)≤2*X r-E D r) :
    Nonempty (Schedule D s T) := by
  obtain ⟨S,hS,hSc,hSm⟩ := count_realization_aux D s X T hm hn univ (subset_univ _) (by simp [hT])
  have hs0 : S 0={s} := by
    apply eq_of_subset_of_card_le
    · exact fun v hv=>by
        exact mem_singleton.mpr (by
          have hs : s∈S 0 := (hSc 0 (by omega)).1 (mem_insert_self _ _)
          have hcard : (S 0).card=1 := (hSc 0 (by omega)).2.trans h0
          obtain ⟨w,hw⟩ := card_eq_one.mp hcard
          rw [hw] at hv hs
          exact (mem_singleton.mp hv).trans (mem_singleton.mp hs).symm)
    · rw [(hSc 0 (by omega)).2,h0,card_singleton]
  have hdead (r : ℕ) (hr : r≤T) : expired D r⊆S r :=
    fun v hv=>(hSc r hr).1 (mem_insert_of_mem hv)
  refine ⟨⟨S,hs0,hS,hdead,?_⟩⟩
  intro r hr
  apply (step_iff D r _ _ (hdead r (by omega))).2
  refine ⟨hSm r hr,?_⟩
  rw [(hSc r (by omega)).2,(hSc (r+1) (by omega)).2]
  exact hc r hr


def Y (D : V→ℕ) : ℕ→ℤ
  | 0=>1
  | r+1=>2*Y D r-E D r

omit [DecidableEq V] in
theorem Y_zero (D : V→ℕ) : Y D 0=1 := rfl
omit [DecidableEq V] in
theorem Y_succ (D : V→ℕ) (r : ℕ) : Y D (r+1)=2*Y D r-E D r := rfl

omit [DecidableEq V] in
theorem Y_stalls (D : V→ℕ) (r : ℕ) (h : Y D r≤E D r) :
    ∀ n, Y D (r+n)≤Y D r := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.add_succ,Y_succ]
    have hE := E_mono D (show r≤r+n by omega)
    omega

omit [DecidableEq V] in
theorem Y_saturated (D : V→ℕ) (r : ℕ) (h : (Fintype.card V:ℤ)≤Y D r) :
    ∀ n, (Fintype.card V:ℤ)≤Y D (r+n) := by
  intro n
  induction n with
  | zero => simpa
  | succ n ih =>
    rw [Nat.add_succ,Y_succ]
    have hE := E_le D (r+n)
    omega

omit [DecidableEq V] in
theorem Y_good (D : V→ℕ) (T : ℕ) (hT : (Fintype.card V:ℤ)≤Y D T) (r : ℕ) :
    (Fintype.card V:ℤ)≤Y D r ∨ (E D r:ℤ)<Y D r := by
  by_cases hr : r≤T
  · by_contra! h
    have hh := Y_stalls D r h.2 (T-r)
    rw [Nat.add_sub_of_le hr] at hh
    omega
  · left
    have hh := Y_saturated D T hT (r-T)
    rwa [Nat.add_sub_of_le (by omega : T≤r)] at hh

def X (D : V→ℕ) (r : ℕ) : ℕ := (min (Fintype.card V:ℤ) (Y D r)).toNat

omit [DecidableEq V] in
theorem X_cast (D : V→ℕ) (T : ℕ) (hT : (Fintype.card V:ℤ)≤Y D T) (r : ℕ) :
    (X D r:ℤ)=min (Fintype.card V:ℤ) (Y D r) := by
  unfold X
  apply Int.toNat_of_nonneg
  rcases Y_good D T hT r with h|h <;> exact le_min (by omega) (by omega)

omit [DecidableEq V] in
theorem X_saturated (D : V→ℕ) (r : ℕ) (h : (Fintype.card V:ℤ)≤Y D r) :
    X D r=Fintype.card V := by simp [X,min_eq_left h]

omit [DecidableEq V] in
theorem X_step (D : V→ℕ) (T : ℕ) (hT : (Fintype.card V:ℤ)≤Y D T) (r : ℕ) :
    E D r≤X D r ∧ X D r≤X D (r+1) ∧ X D (r+1)≤2*X D r-E D r := by
  have h0 := X_cast D T hT r
  have h1 := X_cast D T hT (r+1)
  have hY := Y_succ D r
  have hE := E_le D r
  rcases Y_good D T hT r with hs|hs
  · have hx := X_saturated D r hs
    have hy := X_saturated D (r+1) (by omega)
    omega
  · by_cases hh : (Fintype.card V:ℤ)≤Y D r
    · have hx := X_saturated D r hh
      have hy := X_saturated D (r+1) (by omega)
      omega
    · rw [min_eq_right (by omega : Y D r≤(Fintype.card V:ℤ))] at h0
      have hmin := min_le_right (Fintype.card V:ℤ) (Y D (r+1))
      have hmin' := le_min (show Y D r≤(Fintype.card V:ℤ) by omega) (show Y D r≤Y D (r+1) by omega)
      omega

theorem X_needed (D : V→ℕ) (s : V) (T : ℕ) (hT : (Fintype.card V:ℤ)≤Y D T) (r : ℕ) :
    (needed D s r).card≤X D r := by
  by_cases h : (Fintype.card V:ℤ)≤Y D r
  · rw [X_saturated D r h]; exact card_le_univ _
  · have hg : (E D r:ℤ)<Y D r := (Y_good D T hT r).resolve_left h
    have hx := X_cast D T hT r
    rw [min_eq_right (by omega : Y D r≤(Fintype.card V:ℤ))] at hx
    have hc := needed_card D s r
    omega

theorem schedule_of_Y (D : V→ℕ) (s : V) (T : ℕ) (hT : (Fintype.card V:ℤ)≤Y D T) :
    Nonempty (Schedule D s T) := by
  have hcard : 1≤Fintype.card V := Fintype.card_pos_iff.mpr ⟨s⟩
  have hzero : X D 0=1 := by simp [X,Y,min_eq_right (by omega : (1:ℤ)≤Fintype.card V)]
  exact count_realization D s (X D) T hzero (X_saturated D T hT)
    (monotone_nat_of_le_succ (fun r=>(X_step D T hT r).2.1))
    (fun r _=>X_needed D s T hT r) (fun r _=>(X_step D T hT r).2.2)

theorem Y_of_schedule (D : V→ℕ) (s : V) (T : ℕ) (S : Schedule D s T) :
    (Fintype.card V:ℤ)≤Y D T := by
  have h (r : ℕ) (hr : r≤T) : ((S.informed r).card:ℤ)≤Y D r := by
    induction r with
    | zero => simp [S.initial,Y]
    | succ r ih =>
      have hprev := ih (by omega)
      have hd := S.deadlines r (by omega)
      have hc := ((step_iff D r _ _ hd).1 (S.calls r (by omega))).2
      have he : E D r≤(S.informed r).card := card_le_card hd
      rw [Y_succ]
      omega
  simpa [S.final] using h T le_rfl

theorem schedule_iff_Y (D : V→ℕ) (s : V) (T : ℕ) :
    Nonempty (Schedule D s T) ↔ (Fintype.card V:ℤ)≤Y D T :=
  ⟨fun ⟨S⟩=>Y_of_schedule D s T S,schedule_of_Y D s T⟩


def penalty (d r : ℕ) : ℤ := if d≤r then (2:ℤ)^(r-d)-1 else 0

theorem penalty_zero (d : ℕ) : penalty d 0=0 := by
  unfold penalty
  split <;> simp

theorem penalty_succ (d r : ℕ) :
    penalty d (r+1)=2*penalty d r+(if d≤r then 1 else 0) := by
  unfold penalty
  by_cases h : d≤r
  · have h1 : d≤r+1 := by omega
    rw [if_pos h,if_pos h1,if_pos h,show r+1-d=r-d+1 by omega,pow_succ]
    ring
  · rw [if_neg h,if_neg h]
    by_cases h1 : d≤r+1
    · rw [if_pos h1,show r+1-d=0 by omega]
      norm_num
    · rw [if_neg h1]
      norm_num

omit [DecidableEq V] in
theorem E_sum (D : V→ℕ) (r : ℕ) :
    (E D r:ℤ)=∑ v:V, if D v≤r then (1:ℤ) else 0 := by
  classical
  unfold E expired
  rw [←Finset.sum_filter]
  simp

omit [DecidableEq V] in
theorem Y_closed (D : V→ℕ) (r : ℕ) :
    Y D r=(2:ℤ)^r-∑ v:V, penalty (D v) r := by
  induction r with
  | zero => simp [Y,penalty_zero]
  | succ r ih =>
    rw [Y_succ,ih,E_sum,pow_succ]
    simp_rw [penalty_succ]
    rw [sum_add_distrib,←mul_sum]
    ring

omit [DecidableEq V] in
theorem Y_deadline_closed (D : V→ℕ) (T : ℕ) (hD : ∀ v,D v≤T) :
    Y D T=(Fintype.card V:ℤ)+2^T-∑ v:V, (2:ℤ)^(T-D v) := by
  rw [Y_closed]
  simp_rw [penalty,if_pos (hD _)]
  rw [sum_sub_distrib]
  simp
  ring

theorem schedule_iff_power (D : V→ℕ) (s : V) (T : ℕ) (hD : ∀ v,D v≤T) :
    Nonempty (Schedule D s T) ↔ (∑ v:V,(2:ℕ)^(T-D v))≤2^T := by
  rw [schedule_iff_Y,Y_deadline_closed D T hD]
  have he : ((∑ v:V,(2:ℕ)^(T-D v)):ℤ)=∑ v:V,(2:ℤ)^(T-D v) := by push_cast; rfl
  rw [←he]
  exact_mod_cast (show (Fintype.card V:ℤ)≤(Fintype.card V:ℤ)+2^T-((∑ v:V,(2:ℕ)^(T-D v)):ℤ) ↔
      ((∑ v:V,(2:ℕ)^(T-D v)):ℤ)≤(2:ℤ)^T by omega)

theorem clique_source_exact (l : V→ℕ) (s : V) (T : ℕ) :
    ((∀ v,l v≤T) ∧ Nonempty (Schedule (fun v=>T-l v) s T)) ↔
      (∑ v:V,(2:ℕ)^(l v))≤2^T := by
  rw [schedule_iff_power _ _ _ (fun v=>Nat.sub_le _ _)]
  constructor
  · rintro ⟨hl,h⟩
    simpa only [Nat.sub_sub_self (hl _)] using h
  · intro h
    have hl (v : V) : l v≤T := by
      have he : (2:ℕ)^l v≤∑ u:V,(2:ℕ)^l u :=
        single_le_sum (f:=fun u:V=>(2:ℕ)^l u) (fun u _=>Nat.zero_le _) (mem_univ v)
      exact (Nat.pow_le_pow_iff_right (by norm_num : 1<2)).mp (he.trans h)
    refine ⟨hl,?_⟩
    simpa only [Nat.sub_sub_self (hl _)] using h


section Leaves
variable {L : Type*} [Fintype L] [DecidableEq L]
abbrev Fiber (parent : L→V) (v : V) := {w : L // parent w=v}

def load (parent : L→V) (v : V) := Fintype.card (Fiber parent v)

def localSlot (parent : L→V) (T : ℕ) (v : V) (w : Fiber parent v) : ℕ :=
  T-load parent v+1+(Fintype.equivFin (Fiber parent v) w).val

def slot (parent : L→V) (T : ℕ) (w : L) := localSlot parent T (parent w) ⟨w,rfl⟩

omit [Fintype V] [DecidableEq L] in
theorem localSlot_eq (parent : L→V) (T : ℕ) (v : V) (w : Fiber parent v) :
    slot parent T w.val=localSlot parent T v w := by
  rcases w with ⟨w,hw⟩
  subst v
  rfl

omit [Fintype V] [DecidableEq L] in
theorem localSlot_inj (parent : L→V) (T : ℕ) (v : V) :
    Function.Injective (localSlot parent T v) := by
  intro w z h
  unfold localSlot at h
  apply (Fintype.equivFin (Fiber parent v)).injective
  exact Fin.ext (by omega)

omit [Fintype V] [DecidableEq L] in
theorem slot_parent_inj (parent : L→V) (T : ℕ) (w z : L)
    (hp : parent w=parent z) (ht : slot parent T w=slot parent T z) : w=z := by
  let a : Fiber parent (parent w) := ⟨w,rfl⟩
  let b : Fiber parent (parent w) := ⟨z,hp.symm⟩
  have he : localSlot parent T (parent w) a=localSlot parent T (parent w) b := by
    rw [←localSlot_eq,←localSlot_eq]
    exact ht
  exact congrArg Subtype.val (localSlot_inj parent T _ he)

omit [Fintype V] [DecidableEq L] in
theorem slot_after_deadline (parent : L→V) (T : ℕ) (w : L) :
    T-load parent (parent w)<slot parent T w := by
  unfold slot localSlot
  omega

omit [Fintype V] [DecidableEq L] in
theorem slot_le (parent : L→V) (T : ℕ) (w : L) (h : load parent (parent w)≤T) :
    slot parent T w≤T := by
  unfold slot localSlot
  have he := (Fintype.equivFin (Fiber parent (parent w)) ⟨w,rfl⟩).isLt
  change _<load parent (parent w) at he
  omega

theorem informed_mono (D : V→ℕ) (s : V) (T : ℕ) (S : Schedule D s T)
    (r u : ℕ) (hru : r≤u) (huT : u≤T) : S.informed r⊆S.informed u := by
  obtain ⟨n,rfl⟩ := Nat.exists_eq_add_of_le hru
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 := (S.calls (r+n) (by omega)).1
    exact (ih (by omega : r≤r+n) (by omega : r+n≤T)).trans h1

omit [DecidableEq L] in
theorem leaf_sender_already_informed (parent : L→V) (s : V) (T : ℕ)
    (hl : ∀ v,load parent v≤T)
    (S : Schedule (fun v=>T-load parent v) s T) (w : L) :
    parent w∈S.informed (slot parent T w-1) := by
  have h1 := slot_after_deadline parent T w
  have h2 := slot_le parent T w (hl _)
  have hD : T-load parent (parent w)≤slot parent T w-1 := by omega
  have hE : parent w∈expired (fun v=>T-load parent v) (T-load parent (parent w)) := by
    exact mem_filter.mpr ⟨mem_univ _,le_rfl⟩
  exact informed_mono _ s T S _ _ hD (by omega) (S.deadlines _ (by omega) hE)

omit [DecidableEq L] in
theorem leaf_no_clique_conflict (parent : L→V) (T : ℕ) (w : L) (S : Finset V) :
    parent w∉active (fun v=>T-load parent v) (slot parent T w-1) S := by
  intro h
  have he := (mem_sdiff.mp h).2
  apply he
  simp [expired]
  have hh := slot_after_deadline parent T w
  omega

structure FixedAssignmentProtocol (allowed : L→V→Prop) (parent : L→V) (s : V) (T : ℕ) where
  legalParents : ∀ w,allowed w (parent w)
  loadsFit : ∀ v,load parent v≤T
  clique : Schedule (fun v=>T-load parent v) s T
  leafTime : L→ℕ
  leafTimeBounds : ∀ w,0<leafTime w ∧ leafTime w≤T
  leafSender : ∀ w,parent w∈clique.informed (leafTime w-1)
  distinctLeafCalls : ∀ w z,parent w=parent z→leafTime w=leafTime z→w=z
  noCliqueConflict : ∀ w,parent w∉active (fun v=>T-load parent v) (leafTime w-1)
    (clique.informed (leafTime w-1))

omit [DecidableEq L] in
theorem fixed_assignment_protocol (allowed : L→V→Prop) (parent : L→V) (s : V) (T : ℕ) :
    Nonempty (FixedAssignmentProtocol allowed parent s T) ↔
      (∀ w,allowed w (parent w)) ∧ (∑ v:V,(2:ℕ)^(load parent v))≤2^T := by
  constructor
  · rintro ⟨P⟩
    exact ⟨P.legalParents,(clique_source_exact (load parent) s T).mp ⟨P.loadsFit,⟨P.clique⟩⟩⟩
  · rintro ⟨ha,hp⟩
    obtain ⟨hl,⟨S⟩⟩ := (clique_source_exact (load parent) s T).mpr hp
    exact ⟨⟨ha,hl,S,slot parent T,
      fun w=>⟨by have h:=slot_after_deadline parent T w; omega,slot_le parent T w (hl _)⟩,
      leaf_sender_already_informed parent s T hl S,slot_parent_inj parent T,
      fun w=>leaf_no_clique_conflict parent T w _⟩⟩


def assignmentCosts (allowed : L→V→Prop) : Finset ℕ := by
  classical
  exact ((univ : Finset (L→V)).filter (fun parent=>∀ w,allowed w (parent w))).image
    (fun parent=>∑ v:V,(2:ℕ)^(load parent v))

theorem mem_assignmentCosts (allowed : L→V→Prop) (c : ℕ) :
    c∈assignmentCosts allowed ↔ ∃ parent : L→V,(∀ w,allowed w (parent w)) ∧
      (∑ v:V,(2:ℕ)^(load parent v))=c := by
  classical
  simp [assignmentCosts]

theorem assignmentCosts_nonempty (allowed : L→V→Prop) (h : ∀ w,∃ v,allowed w v) :
    (assignmentCosts allowed).Nonempty := by
  classical
  choose parent hp using h
  exact ⟨_,(mem_assignmentCosts allowed _).mpr ⟨parent,hp,rfl⟩⟩

theorem all_assignments_exact (allowed : L→V→Prop) (s : V) (T : ℕ)
    (h : ∀ w,∃ v,allowed w v) :
    (∃ parent : L→V,Nonempty (FixedAssignmentProtocol allowed parent s T)) ↔
      (assignmentCosts allowed).min' (assignmentCosts_nonempty allowed h)≤2^T := by
  constructor
  · rintro ⟨parent,hp⟩
    obtain ⟨ha,hc⟩ := (fixed_assignment_protocol allowed parent s T).mp hp
    exact (Finset.min'_le _ _ ((mem_assignmentCosts allowed _).mpr ⟨parent,ha,rfl⟩)).trans hc
  · intro hh
    obtain ⟨parent,ha,hc⟩ := (mem_assignmentCosts allowed _).mp
      (Finset.min'_mem _ (assignmentCosts_nonempty allowed h))
    exact ⟨parent,(fixed_assignment_protocol allowed parent s T).mpr ⟨ha,hc ▸ hh⟩⟩

end Leaves
end
end CliqueBroadcast
#print axioms CliqueBroadcast.expired_mono
#print axioms CliqueBroadcast.E_mono
#print axioms CliqueBroadcast.E_le
#print axioms CliqueBroadcast.needed_mono
#print axioms CliqueBroadcast.needed_card
#print axioms CliqueBroadcast.step_iff
#print axioms CliqueBroadcast.count_realization_aux
#print axioms CliqueBroadcast.count_realization
#print axioms CliqueBroadcast.Y_zero
#print axioms CliqueBroadcast.Y_succ
#print axioms CliqueBroadcast.Y_stalls
#print axioms CliqueBroadcast.Y_saturated
#print axioms CliqueBroadcast.Y_good
#print axioms CliqueBroadcast.X_cast
#print axioms CliqueBroadcast.X_saturated
#print axioms CliqueBroadcast.X_step
#print axioms CliqueBroadcast.X_needed
#print axioms CliqueBroadcast.schedule_of_Y
#print axioms CliqueBroadcast.Y_of_schedule
#print axioms CliqueBroadcast.schedule_iff_Y
#print axioms CliqueBroadcast.penalty_zero
#print axioms CliqueBroadcast.penalty_succ
#print axioms CliqueBroadcast.E_sum
#print axioms CliqueBroadcast.Y_closed
#print axioms CliqueBroadcast.Y_deadline_closed
#print axioms CliqueBroadcast.schedule_iff_power
#print axioms CliqueBroadcast.clique_source_exact
#print axioms CliqueBroadcast.localSlot_eq
#print axioms CliqueBroadcast.localSlot_inj
#print axioms CliqueBroadcast.slot_parent_inj
#print axioms CliqueBroadcast.slot_after_deadline
#print axioms CliqueBroadcast.slot_le
#print axioms CliqueBroadcast.informed_mono
#print axioms CliqueBroadcast.leaf_sender_already_informed
#print axioms CliqueBroadcast.leaf_no_clique_conflict
#print axioms CliqueBroadcast.fixed_assignment_protocol
#print axioms CliqueBroadcast.mem_assignmentCosts
#print axioms CliqueBroadcast.assignmentCosts_nonempty
#print axioms CliqueBroadcast.all_assignments_exact
