import Mathlib.Tactic
import Mathlib.Data.List.OfFn
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.ZMod.Basic

namespace RobustSeparation
open scoped BigOperators
noncomputable section
open Classical

abbrev E (g : ℕ) := Fin (g+3)

inductive V (n g : ℕ) where
  | s | t | D | C
  | A (i : Fin (n+1))
  | B (i : Fin (n+1))
  | U (k : E g)
  | W (k : E g)
  deriving DecidableEq

inductive A (n g : ℕ) where
  | safeStart | safeEnd
  | ab (i : Fin (n+1))
  | next (i : Fin n)
  | toA (i : Fin (n+1))
  | fromB (i : Fin (n+1))
  | b | fillC
  | enter1 (k : E g)
  | enter2 (k : E g)
  | exit1 (k : E g)
  | exit2 (k : E g)
  deriving DecidableEq

variable {n g : ℕ}

def src : A n g → V n g
  | .safeStart => .s
  | .safeEnd => .B (Fin.last n)
  | .ab i => .A i
  | .next i => .B i.castSucc
  | .toA _ => .D
  | .fromB i => .B i
  | .b => .C
  | .fillC => .s
  | .enter1 _ => .s
  | .enter2 k => .U k
  | .exit1 _ => .D
  | .exit2 k => .W k

def dst : A n g → V n g
  | .safeStart => .A 0
  | .safeEnd => .t
  | .ab i => .B i
  | .next i => .A i.succ
  | .toA i => .A i
  | .fromB _ => .C
  | .b => .t
  | .fillC => .C
  | .enter1 k => .U k
  | .enter2 _ => .D
  | .exit1 k => .W k
  | .exit2 _ => .t

def rank : V n g → ℕ
  | .s => 0
  | .U k => 1+k.val
  | .D => g+4
  | .A i => g+5+2*i.val
  | .B i => g+6+2*i.val
  | .C => g+7+2*n
  | .W k => g+8+2*n+k.val
  | .t => 2*g+11+2*n

theorem rank_increases (e : A n g) : rank (src e)<rank (dst e) := by
  cases e <;> simp [rank,src,dst] <;> omega

theorem simple (e e' : A n g) (h : src e=src e') (h' : dst e=dst e') : e=e' := by
  cases e <;> cases e' <;> simp_all [src,dst]

def cap : A n g → ℝ
  | .b => n+2
  | .enter1 _ | .enter2 _ => n+g+3
  | _ => 1

inductive Walk : V n g → V n g → List (A n g) → Prop
  | nil (v) : Walk v v []
  | cons (e : A n g) {v es} : Walk (dst e) v es → Walk (src e) v (e::es)

theorem walk_arc_rank {u v : V n g} {es : List (A n g)} (h : Walk u v es) :
    ∀ e∈es, rank u≤rank (src e) := by
  induction h with
  | nil => simp
  | @cons e₀ v es h ih =>
    intro e he
    rcases List.mem_cons.mp he with rfl | he
    · exact le_rfl
    · exact (rank_increases e₀).le.trans (ih e he)

theorem walk_nodup {u v : V n g} {es : List (A n g)} (h : Walk u v es) : es.Nodup := by
  induction h with
  | nil => simp
  | @cons e₀ v es h ih =>
    refine List.nodup_cons.mpr ⟨?_,ih⟩
    intro he
    exact (not_le_of_gt (rank_increases e₀)) (walk_arc_rank h e₀ he)

theorem walk_cut {u v : V n g} {es : List (A n g)} (h : Walk u v es)
    (S : V n g → Prop) (hs : S u) (ht : ¬S v) :
    ∃ e∈es,S (src e) ∧ ¬S (dst e) := by
  induction h with
  | nil => exact False.elim (ht hs)
  | @cons e v es h ih =>
    by_cases he : S (dst e)
    · obtain ⟨f,hf,h1,h2⟩ := ih he ht
      exact ⟨f,List.mem_cons_of_mem e hf,h1,h2⟩
    · exact ⟨e,by simp,hs,he⟩

def entranceFree (es : List (A n g)) : Prop := ∀ k : E g,A.enter1 k∉es

def safe (es : List (A n g)) : Prop := A.b∉es ∧ entranceFree es

def cutFor (i : Fin (n+1)) : V n g → Prop
  | .s | .C => True
  | .A j => j ≤ i
  | .B j => j < i
  | _ => False

theorem cutFor_cross (i : Fin (n+1)) (e : A n g)
    (h : cutFor i (src e)) (h' : ¬cutFor i (dst e)) :
    e=A.ab i ∨ e=A.b ∨ ∃ k,e=A.enter1 k := by
  cases e <;> simp [src,dst,cutFor] at *
  all_goals simp only [Fin.lt_def,Fin.le_def,Fin.val_last,Fin.val_castSucc,Fin.val_succ] at *
  all_goals omega

theorem safe_uses_all_ab {es : List (A n g)} (h : Walk V.s V.t es) (hs : safe es)
    (i : Fin (n+1)) : A.ab i∈es := by
  obtain ⟨e,he,h1,h2⟩ := walk_cut h (cutFor i) (by trivial) (by simp [cutFor])
  rcases cutFor_cross i e h1 h2 with rfl | rfl | ⟨k,rfl⟩
  · exact he
  · exact False.elim (hs.1 he)
  · exact False.elim (hs.2 k he)

def tCut : V n g → Prop := fun v => v≠V.t

theorem tCut_cross (e : A n g) (h : tCut (src e)) (h' : ¬tCut (dst e)) :
    e=A.safeEnd ∨ e=A.b ∨ ∃ k,e=A.exit2 k := by
  cases e <;> simp [src,dst,tCut] at *

theorem avoiding_b_ends {es : List (A n g)} (h : Walk V.s V.t es) (hb : A.b∉es) :
    A.safeEnd∈es ∨ ∃ k,A.exit2 k∈es := by
  obtain ⟨e,he,h1,h2⟩ := walk_cut h tCut (by simp [tCut]) (by simp [tCut])
  rcases tCut_cross e h1 h2 with rfl | rfl | ⟨k,rfl⟩
  · exact Or.inl he
  · exact False.elim (hb he)
  · exact Or.inr ⟨k,he⟩

theorem entrance_first {u v : V n g} {es : List (A n g)} (h : Walk u v es)
    (k : E g) (he : A.enter1 k∈es) : u=V.s ∧ es.head?=some (A.enter1 k) := by
  cases h with
  | nil => simp at he
  | @cons e v es h =>
    rcases List.mem_cons.mp he with he | he
    · subst e; exact ⟨rfl,rfl⟩
    · have hr := walk_arc_rank h (A.enter1 k) he
      have ht := rank_increases e
      change rank (dst e)≤0 at hr
      omega

theorem entrance_unique {es : List (A n g)} (h : Walk V.s V.t es)
    {k j : E g} (hk : A.enter1 k∈es) (hj : A.enter1 j∈es) : k=j := by
  have h1 := (entrance_first h k hk).2
  have h2 := (entrance_first h j hj).2
  rw [h1] at h2
  simpa using h2

-- Nominal cut: all A,U,V,D,s on source side, B,C,t on other.
def nominalCut : V n g → Prop
  | .s | .D | .A _ | .U _ | .W _ => True
  | _ => False

theorem nominal_cut_cross (e : A n g) (h : nominalCut (src e)) (h' : ¬nominalCut (dst e)) :
    (∃ i,e=A.ab i) ∨ (∃ k,e=A.exit2 k) ∨ e=A.fillC := by
  cases e <;> simp [src,dst,nominalCut] at *

theorem nominal_path_cross {es : List (A n g)} (h : Walk V.s V.t es) :
    (∃ i,A.ab i∈es) ∨ (∃ k,A.exit2 k∈es) ∨ A.fillC∈es := by
  obtain ⟨e,he,h1,h2⟩ := walk_cut h nominalCut (by trivial) (by simp [nominalCut])
  rcases nominal_cut_cross e h1 h2 with ⟨i,rfl⟩ | ⟨k,rfl⟩ | rfl
  · exact Or.inl ⟨i,he⟩
  · exact Or.inr (Or.inl ⟨k,he⟩)
  · exact Or.inr (Or.inr he)


def rotation (g : ℕ) : Equiv.Perm (E g) := finRotate (g+3)

theorem rotation_distinct (k : E g) : rotation g k≠k := by
  intro h
  have hh := congrArg Fin.val h
  unfold rotation at hh
  rw [coe_finRotate] at hh
  split_ifs at hh with hk
  · rw [hk,Fin.val_last] at hh
    omega
  · omega

def failedScenario (k : E g) : Finset (A n g) :=
  insert A.b (((Finset.univ : Finset (E g)).erase k |>.erase (rotation g k)).image A.enter1)

theorem scenario_card (k : E g) : (failedScenario (n:=n) k).card=g+2 := by
  unfold failedScenario
  rw [Finset.card_insert_of_notMem (by simp),
    Finset.card_image_of_injective _ (show Function.Injective (A.enter1 (n:=n) (g:=g)) by intro i j h; simpa using h)]
  rw [Finset.card_erase_of_mem (by simp [rotation_distinct]),Finset.card_erase_of_mem (by simp)]
  simp

theorem scenario_survives_iff (k : E g) (es : List (A n g)) :
    (∀ e∈es,e∉failedScenario k) ↔
      A.b∉es ∧ ∀ j, A.enter1 j∈es → j=k ∨ j=rotation g k := by
  constructor
  · intro h
    refine ⟨fun hm => h A.b hm (by simp [failedScenario]),?_⟩
    intro j hj
    by_contra hn
    have he : A.enter1 (n:=n) j∈failedScenario k := by
      simp [failedScenario]
      exact ⟨fun he => hn (Or.inr he),fun he => hn (Or.inl he)⟩
    exact h _ hj he
  · rintro ⟨hb,hk⟩ e he hf
    simp only [failedScenario,Finset.mem_insert,Finset.mem_image,Finset.mem_erase,Finset.mem_univ,and_true] at hf
    rcases hf with rfl | ⟨j,hj,rfl⟩
    · exact hb he
    · rcases hk j he with h | h
      · exact hj.2 h
      · exact hj.1 h

variable {P : Type*} [Fintype P]

def load (paths : P → List (A n g)) (x : P → ℝ) (e : A n g) : ℝ :=
  ∑ p, if e∈paths p then x p else 0
def survValue (paths : P → List (A n g)) (x : P → ℝ) (F : Finset (A n g)) : ℝ :=
  ∑ p, if ∀ e∈paths p,e∉F then x p else 0
def safeValue (paths : P → List (A n g)) (x : P → ℝ) : ℝ :=
  ∑ p, if safe (paths p) then x p else 0
def avoidValue (paths : P → List (A n g)) (x : P → ℝ) : ℝ :=
  ∑ p, if A.b∉paths p then x p else 0
def entryValue (paths : P → List (A n g)) (x : P → ℝ) (k : E g) : ℝ :=
  ∑ p, if A.b∉paths p ∧ A.enter1 k∈paths p then x p else 0

theorem scenario_value_upper (paths : P → List (A n g)) (x : P → ℝ) (hx : ∀ p,0≤x p)
    (k : E g) :
    survValue paths x (failedScenario k) ≤ safeValue paths x+entryValue paths x k+entryValue paths x (rotation g k) := by
  unfold survValue safeValue entryValue
  rw [←Finset.sum_add_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro p _
  by_cases h : ∀ e∈paths p,e∉failedScenario k
  · have hh := (scenario_survives_iff k (paths p)).1 h
    rw [if_pos h]
    by_cases hf : safe (paths p)
    · rw [if_pos hf]
      split_ifs <;> linarith [hx p]
    · have hex : ∃ j:A n g, j∈paths p := by
        by_contra hn
        apply hf
        exact ⟨fun he => hn ⟨_,he⟩,fun j he => hn ⟨_,he⟩⟩
      have hE : ∃ j : E g,A.enter1 j∈paths p := by
        by_contra hn
        apply hf
        exact ⟨hh.1,fun j hj => hn ⟨j,hj⟩⟩
      obtain ⟨j,hj⟩ := hE
      rcases hh.2 j hj with hjk | hjk
      · have he : A.b∉paths p ∧ A.enter1 k∈paths p := ⟨hh.1,hjk ▸ hj⟩
        rw [if_neg hf,if_pos he]
        split_ifs <;> linarith [hx p]
      · have he : A.b∉paths p ∧ A.enter1 (rotation g k)∈paths p := ⟨hh.1,hjk ▸ hj⟩
        rw [if_neg hf,if_pos he]
        split_ifs <;> linarith [hx p]
  · rw [if_neg h]
    split_ifs <;> linarith [hx p]

theorem entry_partition (paths : P → List (A n g)) (x : P → ℝ)
    (hpath : ∀ p,Walk V.s V.t (paths p)) :
    safeValue paths x+(∑ k : E g,entryValue paths x k)=avoidValue paths x := by
  unfold safeValue entryValue avoidValue
  rw [Finset.sum_comm,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro p _
  by_cases hb : A.b∈paths p
  · simp [hb,safe]
  · by_cases he : entranceFree (paths p)
    · have hnone : ∀ k : E g, A.enter1 k∉paths p := he
      simp [safe,hb,he,hnone]
    · have hex : ∃ k : E g,A.enter1 k∈paths p := by
        by_contra hn
        apply he
        intro k hk; exact hn ⟨k,hk⟩
      obtain ⟨k,hk⟩ := hex
      have uniq : ∀ j : E g, A.enter1 j∈paths p ↔ j=k := by
        intro j
        exact ⟨fun hj => entrance_unique (hpath p) hj hk,fun hj => hj.symm ▸ hk⟩
      simp [safe,hb,he,uniq]

theorem avoid_value_upper (paths : P → List (A n g)) (x : P → ℝ)
    (hpath : ∀ p,Walk V.s V.t (paths p)) (hx : ∀ p,0≤x p)
    (hcap : ∀ e,load paths x e≤cap e) :
    avoidValue paths x≤(g:ℝ)+4 := by
  have h1 : avoidValue paths x ≤ load paths x A.safeEnd+∑ k : E g,load paths x (A.exit2 k) := by
    unfold avoidValue load
    rw [Finset.sum_comm,←Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro p _
    have hnonneg : 0≤∑ k : E g, if A.exit2 k∈paths p then x p else 0 :=
      Finset.sum_nonneg (fun k _ => by split_ifs <;> linarith [hx p])
    by_cases hb : A.b∈paths p
    · simp [hb]
      split_ifs <;> linarith [hx p]
    · rw [if_pos hb]
      rcases avoiding_b_ends (hpath p) hb with he | ⟨k,hk⟩
      · rw [if_pos he]; linarith
      · have hh := Finset.single_le_sum (s:=(Finset.univ : Finset (E g)))
          (f:=fun k => if A.exit2 k∈paths p then x p else 0)
          (fun _ _ => by dsimp; split_ifs <;> linarith [hx p]) (Finset.mem_univ k)
        dsimp at hh
        rw [if_pos hk] at hh
        split_ifs <;> linarith [hx p]
  have h2 := hcap A.safeEnd
  have h3 := Finset.sum_le_sum (s:=(Finset.univ : Finset (E g))) (fun k _ => hcap (A.exit2 k))
  change load paths x A.safeEnd≤1 at h2
  simp [cap] at h3
  linarith

theorem safe_value_le_one (paths : P → List (A n g)) (x : P → ℝ)
    (hpath : ∀ p,Walk V.s V.t (paths p)) (hx : ∀ p,0≤x p)
    (hcap : ∀ e,load paths x e≤cap e) :
    safeValue paths x≤1 := by
  apply le_trans _ (hcap (A.ab 0))
  unfold safeValue load
  apply Finset.sum_le_sum
  intro p _
  by_cases hs : safe (paths p)
  · have he := safe_uses_all_ab (hpath p) hs 0
    simp [hs,he]
  · simp [hs]
    split_ifs <;> linarith [hx p]

theorem PM_safe_saturation (paths : P → List (A n g)) (x : P → ℝ)
    (hpath : ∀ p,Walk V.s V.t (paths p)) (hx : ∀ p,0≤x p)
    (hcap : ∀ e,load paths x e≤cap e)
    (hrob : ∀ F : Finset (A n g), F.card≤g+2 → 3≤survValue paths x F) :
    safeValue paths x=1 := by
  have h1 := safe_value_le_one paths x hpath hx hcap
  have h2 := avoid_value_upper paths x hpath hx hcap
  have hpart := entry_partition paths x hpath
  have h3 : ∀ k : E g, 3≤safeValue paths x+entryValue paths x k+entryValue paths x (rotation g k) :=
    fun k => (hrob _ (scenario_card k).le).trans (scenario_value_upper paths x hx k)
  have hh := Finset.sum_le_sum (s:=(Finset.univ : Finset (E g))) (f:=fun _ => (3:ℝ)) (fun k _ => h3 k)
  rw [Finset.sum_add_distrib,Finset.sum_add_distrib,Equiv.sum_comp] at hh
  simp at hh
  have hg : (0:ℝ)≤g := by positivity
  nlinarith [mul_nonneg hg (sub_nonneg.mpr h1)]


def unsafeLoad (paths : P → List (A n g)) (x : P → ℝ) (e : A n g) : ℝ :=
  ∑ p, if ¬safe (paths p) ∧ e∈paths p then x p else 0

theorem saturated_ab_unsafe_zero (paths : P → List (A n g)) (x : P → ℝ)
    (hpath : ∀ p,Walk V.s V.t (paths p)) (hx : ∀ p,0≤x p)
    (hcap : ∀ e,load paths x e≤cap e)
    (hy : safeValue paths x=1) (i : Fin (n+1)) :
    unsafeLoad paths x (A.ab i)=0 := by
  have hsplit : load paths x (A.ab i)=safeValue paths x+unsafeLoad paths x (A.ab i) := by
    unfold load safeValue unsafeLoad
    rw [←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro p _
    by_cases hs : safe (paths p)
    · have hm := safe_uses_all_ab (hpath p) hs i
      simp [hs,hm]
    · simp [hs]
  have hn : 0≤unsafeLoad paths x (A.ab i) := Finset.sum_nonneg (fun p _ => by split_ifs <;> linarith [hx p])
  have hc : load paths x (A.ab i)≤1 := hcap _
  linarith

theorem unsafe_ab_zero (paths : P → List (A n g)) (x : P → ℝ)
    (hpath : ∀ p,Walk V.s V.t (paths p)) (hx : ∀ p,0≤x p)
    (hcap : ∀ e,load paths x e≤cap e)
    (hy : safeValue paths x=1) (p : P) (hp : ¬safe (paths p))
    (i : Fin (n+1)) (hi : A.ab i∈paths p) : x p=0 := by
  have h := Finset.single_le_sum (s:=(Finset.univ : Finset P))
    (f:=fun q => if ¬safe (paths q) ∧ A.ab i∈paths q then x q else 0)
    (fun q _ => by dsimp; split_ifs <;> linarith [hx q]) (Finset.mem_univ p)
  change (if ¬safe (paths p) ∧ A.ab i∈paths p then x p else 0)≤unsafeLoad paths x (A.ab i) at h
  rw [if_pos ⟨hp,hi⟩,saturated_ab_unsafe_zero paths x hpath hx hcap hy i] at h
  linarith [hx p]

theorem PM_nominal_upper (paths : P → List (A n g)) (x : P → ℝ)
    (hpath : ∀ p,Walk V.s V.t (paths p)) (hx : ∀ p,0≤x p)
    (hcap : ∀ e,load paths x e≤cap e)
    (hrob : ∀ F : Finset (A n g), F.card≤g+2 → 3≤survValue paths x F) :
    (∑ p,x p)≤(g:ℝ)+5 := by
  have hy := PM_safe_saturation paths x hpath hx hcap hrob
  have h1 : (∑ p,x p)≤safeValue paths x+(∑ k : E g, load paths x (A.exit2 k))+load paths x A.fillC := by
    unfold safeValue load
    rw [Finset.sum_comm,←Finset.sum_add_distrib,←Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro p _
    have hnonneg : 0≤∑ k : E g, if A.exit2 k∈paths p then x p else 0 :=
      Finset.sum_nonneg (fun k _ => by split_ifs <;> linarith [hx p])
    by_cases hs : safe (paths p)
    · rw [if_pos hs]
      split_ifs <;> linarith [hx p]
    · rw [if_neg hs]
      rcases nominal_path_cross (hpath p) with ⟨i,hi⟩ | ⟨k,hk⟩ | hc
      · rw [unsafe_ab_zero paths x hpath hx hcap hy p hs i hi]
        simp
      · have hh := Finset.single_le_sum (s:=(Finset.univ : Finset (E g)))
          (f:=fun k => if A.exit2 k∈paths p then x p else 0)
          (fun k _ => by dsimp; split_ifs <;> linarith [hx p]) (Finset.mem_univ k)
        dsimp at hh
        rw [if_pos hk] at hh
        split_ifs <;> linarith [hx p]
      · rw [if_pos hc]
        linarith
  have h2 := Finset.sum_le_sum (s:=(Finset.univ : Finset (E g))) (fun k _ => hcap (A.exit2 k))
  simp [cap] at h2
  have h3 : load paths x A.fillC≤1 := hcap _
  linarith

theorem nominal_path_upper (paths : P → List (A n g)) (x : P → ℝ)
    (hpath : ∀ p,Walk V.s V.t (paths p)) (hx : ∀ p,0≤x p)
    (hcap : ∀ e,load paths x e≤cap e) :
    (∑ p,x p)≤(n:ℝ)+g+5 := by
  have h1 : (∑ p,x p)≤(∑ i : Fin (n+1), load paths x (A.ab i))+
      (∑ k : E g, load paths x (A.exit2 k))+load paths x A.fillC := by
    unfold load
    rw [Finset.sum_comm,Finset.sum_comm (s:=(Finset.univ : Finset (E g))),←Finset.sum_add_distrib,←Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro p _
    have hna : 0≤∑ i : Fin (n+1), if A.ab i∈paths p then x p else 0 :=
      Finset.sum_nonneg (fun i _ => by split_ifs <;> linarith [hx p])
    have hne : 0≤∑ k : E g, if A.exit2 k∈paths p then x p else 0 :=
      Finset.sum_nonneg (fun k _ => by split_ifs <;> linarith [hx p])
    rcases nominal_path_cross (hpath p) with ⟨i,hi⟩ | ⟨k,hk⟩ | hc
    · have hh := Finset.single_le_sum (s:=(Finset.univ : Finset (Fin (n+1))))
        (f:=fun i => if A.ab i∈paths p then x p else 0)
        (fun i _ => by dsimp; split_ifs <;> linarith [hx p]) (Finset.mem_univ i)
      dsimp at hh
      rw [if_pos hi] at hh
      split_ifs <;> linarith [hx p]
    · have hh := Finset.single_le_sum (s:=(Finset.univ : Finset (E g)))
        (f:=fun k => if A.exit2 k∈paths p then x p else 0)
        (fun k _ => by dsimp; split_ifs <;> linarith [hx p]) (Finset.mem_univ k)
      dsimp at hh
      rw [if_pos hk] at hh
      split_ifs <;> linarith [hx p]
    · rw [if_pos hc]; linarith
  have h2 := Finset.sum_le_sum (s:=(Finset.univ : Finset (Fin (n+1)))) (fun i _ => hcap (A.ab i))
  have h3 := Finset.sum_le_sum (s:=(Finset.univ : Finset (E g))) (fun k _ => hcap (A.exit2 k))
  simp [cap] at h2 h3
  have h4 : load paths x A.fillC≤1 := hcap _
  linarith


abbrev Output (n g : ℕ) := E g ⊕ (Fin (n+1) ⊕ Unit)

def entrance (k : E g) : List (A n g) := [.enter1 k,.enter2 k]

def outpath : Output n g → List (A n g)
  | .inl k => [.exit1 k,.exit2 k]
  | .inr (.inl i) =>
      if i=0 then [.safeStart,.ab i,.fromB i,.b]
      else if i=Fin.last n then [.toA i,.ab i,.safeEnd]
      else [.toA i,.ab i,.fromB i,.b]
  | .inr (.inr _) => [.fillC,.b]

def outstart : Output n g → V n g
  | .inl _ => .D
  | .inr (.inl i) => if i=0 then .s else .D
  | .inr (.inr _) => .s

theorem entrance_walk (k : E g) : Walk (n:=n) V.s V.D (entrance k) :=
  Walk.cons (A.enter1 k) (Walk.cons (A.enter2 k) (Walk.nil V.D))

theorem outpath_walk (o : Output n g) : Walk (outstart o) V.t (outpath o) := by
  rcases o with k | (i | u)
  · exact Walk.cons (A.exit1 k) (Walk.cons (A.exit2 k) (Walk.nil V.t))
  · dsimp [outpath,outstart]
    split_ifs with h0 hl
    · subst i
      exact Walk.cons A.safeStart (Walk.cons (A.ab _) (Walk.cons (A.fromB _) (Walk.cons A.b (Walk.nil V.t))))
    · subst i
      exact Walk.cons (A.toA _) (Walk.cons (A.ab _) (Walk.cons A.safeEnd (Walk.nil V.t)))
    · exact Walk.cons (A.toA _) (Walk.cons (A.ab _) (Walk.cons (A.fromB _) (Walk.cons A.b (Walk.nil V.t))))
  · exact Walk.cons A.fillC (Walk.cons A.b (Walk.nil V.t))

def entranceOwner : A n g → Option (E g)
  | .enter1 k | .enter2 k => some k
  | _ => none

theorem entrance_owner (k : E g) (e : A n g) (h : e∈entrance k) : entranceOwner e=some k := by
  simp [entrance] at h
  rcases h with rfl | rfl <;> rfl

def outowner : A n g → Option (Output n g)
  | .safeStart => some (.inr (.inl 0))
  | .safeEnd => some (.inr (.inl (Fin.last n)))
  | .ab i | .toA i | .fromB i => some (.inr (.inl i))
  | .fillC => some (.inr (.inr ()))
  | .exit1 k | .exit2 k => some (.inl k)
  | _ => none

theorem output_owner (o : Output n g) (e : A n g) (he : e∈outpath o) (hb : e≠A.b) :
    outowner e=some o := by
  rcases o with k | (i | u)
  · simp [outpath] at he
    rcases he with rfl | rfl <;> rfl
  · dsimp [outpath] at he
    split_ifs at he with h0 hl
    · subst i
      simp at he
      rcases he with rfl | rfl | rfl | rfl <;> first | rfl | contradiction
    · subst i
      simp at he
      rcases he with rfl | rfl | rfl <;> rfl
    · simp at he
      rcases he with rfl | rfl | rfl | rfl <;> first | rfl | contradiction
  · cases u
    simp [outpath] at he
    rcases he with rfl | rfl <;> first | rfl | contradiction

theorem output_entrance_disjoint (k : E g) (o : Output n g) (e : A n g) :
    ¬ (e∈entrance k ∧ e∈outpath o) := by
  rintro ⟨h1,h2⟩
  have he := entrance_owner k e h1
  have hn : e≠ A.b := by rintro rfl; simp [entranceOwner] at he
  have ho := output_owner o e h2 hn
  cases e <;> simp [entranceOwner,outowner] at *

theorem output_disjoint_except_b {o o' : Output n g} (ho : o≠o') {e : A n g} (hb : e≠A.b) :
    ¬ (e∈outpath o ∧ e∈outpath o') := by
  rintro ⟨h1,h2⟩
  exact ho (Option.some.inj ((output_owner o e h1 hb).symm.trans (output_owner o' e h2 hb)))

def live {α J : Type*} (paths : J → List α) (F : Finset α) (j : J) : Prop := ∀ e∈paths j,e∉F

theorem surviving_count {α J : Type*} (paths : J → List α) (S : Finset J) (F : Finset α)
    (hdisj : ∀ j∈S,∀ k∈S,j≠k→∀ e∈F,¬(e∈paths j ∧ e∈paths k)) :
    S.card≤(S.filter (live paths F)).card+F.card := by
  let bad := S.filter (fun j => ¬live paths F j)
  have hex : ∀ j∈bad,∃ e,e∈F ∧ e∈paths j := by
    intro j hj
    have hn := (Finset.mem_filter.mp hj).2
    by_contra h
    apply hn
    intro e he hF
    exact h ⟨e,hF,he⟩
  by_cases hb : bad.Nonempty
  · obtain ⟨j,hj⟩ := hb
    obtain ⟨e₀,_,_⟩ := hex j hj
    let f : J → α := fun j => if h : j∈bad then Classical.choose (hex j h) else e₀
    have hspec : ∀ j∈bad, f j∈F ∧ f j∈paths j := by
      intro j hj
      dsimp [f]
      rw [dif_pos hj]
      exact Classical.choose_spec (hex j hj)
    have hc := Finset.card_le_card_of_injOn f (fun j hj => (hspec j hj).1) (by
      intro j hj k hk he
      by_contra hn
      have h1 := hspec j hj
      have h2 := hspec k hk
      exact hdisj j (Finset.mem_filter.mp hj).1 k (Finset.mem_filter.mp hk).1 hn (f j) h1.1
        ⟨h1.2,he.symm ▸ h2.2⟩)
    have hsplit : bad = S \ S.filter (live paths F) := by
      ext j; simp [bad]; tauto
    rw [hsplit,Finset.card_sdiff,Finset.inter_eq_left.mpr (Finset.filter_subset _ _)] at hc
    have hle := Finset.card_filter_le S (live paths F)
    omega
  · have he : S.filter (live paths F)=S := by
      ext j
      constructor
      · exact fun h => (Finset.mem_filter.mp h).1
      · intro hj
        apply Finset.mem_filter.mpr
        refine ⟨hj,?_⟩
        by_contra hh
        exact hb ⟨j,Finset.mem_filter.mpr ⟨hj,hh⟩⟩
    rw [he]
    omega

theorem entrance_survives (F : Finset (A n g)) (hF : F.card≤g+2) :
    ∃ k : E g, live entrance F k := by
  have h := surviving_count (entrance (n:=n) (g:=g)) Finset.univ F (by
    intro j _ k _ hne e _ he
    exact hne (Option.some.inj ((entrance_owner j e he.1).symm.trans (entrance_owner k e he.2))))
  simp only [Finset.card_univ,Fintype.card_fin] at h
  have hp : 0<(Finset.univ.filter (live entrance F)).card := by omega
  obtain ⟨k,hk⟩ := Finset.card_pos.mp hp
  exact ⟨k,(Finset.mem_filter.mp hk).2⟩

def noBOutputs (n g : ℕ) : Finset (Output n g) :=
  insert (.inr (.inl (Fin.last n))) ((Finset.univ : Finset (E g)).image Sum.inl)

theorem noBOutputs_card : (noBOutputs n g).card=g+4 := by
  unfold noBOutputs
  rw [Finset.card_insert_of_notMem (by simp),Finset.card_image_of_injective _ (by intro i j h; simpa using h)]
  simp

theorem noBOutputs_avoid (hn : 0<n) (o : Output n g) (ho : o∈noBOutputs n g) : A.b∉outpath o := by
  simp [noBOutputs] at ho
  rcases ho with rfl | ⟨k,rfl⟩
  · have hlast : Fin.last n≠0 := by intro h; have he:=congrArg Fin.val h; simp at he; omega
    simp [outpath,hlast]
  · simp [outpath]

theorem GM_output_survivor_count (hn : 0<n) (F : Finset (A n g)) (hF : F.card≤g+2) :
    3≤(Finset.univ.filter (live (outpath (n:=n) (g:=g)) F)).card := by
  by_cases hb : A.b∈F
  · let S := noBOutputs n g
    let F' := F.erase A.b
    have h := surviving_count (outpath (n:=n) (g:=g)) S F' (by
      intro j _ k _ hne e he
      exact output_disjoint_except_b hne (Finset.mem_erase.mp he).1)
    have hF' : F'.card=F.card-1 := Finset.card_erase_of_mem hb
    rw [noBOutputs_card,hF'] at h
    have hle : S.filter (live outpath F') ⊆ Finset.univ.filter (live outpath F) := by
      intro o ho
      obtain ⟨ho,hlo⟩ := Finset.mem_filter.mp ho
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _,?_⟩
      intro e he hf
      have hn' : e≠A.b := fun heq => noBOutputs_avoid hn o ho (heq ▸ he)
      exact hlo e he (Finset.mem_erase.mpr ⟨hn',hf⟩)
    have hcard := Finset.card_le_card hle
    omega
  · have h := surviving_count (outpath (n:=n) (g:=g)) Finset.univ F (by
      intro j _ k _ hne e he
      exact output_disjoint_except_b hne (fun h => hb (h ▸ he)))
    simp [Output] at h
    omega


abbrev Combined (n g : ℕ) := E g ⊕ Output n g

def gmPath : Combined n g → List (A n g)
  | .inl k => entrance k
  | .inr o => outpath o
def gmStart : Combined n g → V n g
  | .inl _ => .s
  | .inr o => outstart o
def gmFinish : Combined n g → V n g
  | .inl _ => .D
  | .inr _ => .t
def gmWeight : Combined n g → ℝ
  | .inl _ => n+g+3
  | .inr _ => 1

theorem gm_walk (p : Combined n g) : Walk (gmStart p) (gmFinish p) (gmPath p) := by
  rcases p with k | o
  · exact entrance_walk k
  · exact outpath_walk o

theorem output_load_non_b (e : A n g) (hb : e≠A.b) :
    (∑ o : Output n g, if e∈outpath o then (1:ℝ) else 0)≤1 := by
  cases howner : outowner e with
  | none =>
    have h : ∀ o : Output n g, e∉outpath o := by
      intro o he
      have hh := output_owner o e he hb
      rw [howner] at hh
      contradiction
    simp [h]
  | some o =>
    have hle : ∀ q : Output n g, (if e∈outpath q then (1:ℝ) else 0)≤ if q=o then 1 else 0 := by
      intro q
      by_cases he : e∈outpath q
      · have hh := output_owner q e he hb
        rw [howner] at hh
        have hq : q=o := (Option.some.inj hh).symm
        rw [if_pos he,if_pos hq]
      · simp [he]; split_ifs <;> norm_num
    exact (Finset.sum_le_sum (fun q _ => hle q)).trans (by simp)

theorem output_load_b :
    (∑ o : Output n g, if A.b∈outpath o then (1:ℝ) else 0)≤(n:ℝ)+2 := by
  unfold Output
  rw [Fintype.sum_sum_type,Fintype.sum_sum_type]
  have h1 : (∑ k : E g, if A.b∈outpath (n:=n) (.inl k) then (1:ℝ) else 0)=0 := by
    apply Finset.sum_eq_zero
    intro k _
    simp [outpath]
  have h2 : (∑ i : Fin (n+1), if A.b∈outpath (g:=g) (.inr (.inl i)) then (1:ℝ) else 0)≤n+1 := by
    have h := Finset.sum_le_sum (s:=(Finset.univ : Finset (Fin (n+1)))) (g:=fun _ => (1:ℝ))
      (f:=fun i => if A.b∈outpath (g:=g) (.inr (.inl i)) then (1:ℝ) else 0)
      (fun _ _ => by dsimp; split_ifs <;> norm_num)
    simpa using h
  rw [h1,zero_add]
  have h3 : (∑ u : Unit, if A.b∈outpath (n:=n) (g:=g) (.inr (.inr u)) then (1:ℝ) else 0)=1 := by simp [outpath]
  rw [h3]
  linarith

theorem entrance_load_upper (e : A n g) :
    (∑ k : E g, if e∈entrance k then ((n:ℝ)+g+3) else 0)≤(n:ℝ)+g+3 := by
  cases he : entranceOwner e with
  | none =>
    have h : ∀ k : E g,e∉entrance k := by
      intro k hk
      have h := entrance_owner k e hk
      rw [he] at h
      contradiction
    simp [h]
    positivity
  | some k =>
    have hle : ∀ j : E g, (if e∈entrance j then ((n:ℝ)+g+3) else 0) ≤ if j=k then ((n:ℝ)+g+3) else 0 := by
      intro j
      by_cases h : e∈entrance j
      · have h' := entrance_owner j e h
        rw [he] at h'
        have hj : j=k := (Option.some.inj h').symm
        rw [if_pos h,if_pos hj]
      · simp [h]; split_ifs <;> positivity
    exact (Finset.sum_le_sum (fun j _ => hle j)).trans (by simp)

theorem gm_capacities (e : A n g) : load gmPath gmWeight e≤cap e := by
  unfold load
  rw [Fintype.sum_sum_type]
  change (∑ k : E g, if e∈entrance k then ((n:ℝ)+g+3) else 0)+
    (∑ o : Output n g, if e∈outpath o then (1:ℝ) else 0)≤cap e
  have hentZero : entranceOwner e=none → (∑ k : E g, if e∈entrance k then ((n:ℝ)+g+3) else 0)=0 := by
    intro hh
    apply Finset.sum_eq_zero
    intro k _
    have hm : e∉entrance k := by
      intro he
      have h := entrance_owner k e he
      rw [hh] at h
      contradiction
    simp [hm]
  have houtZero : entranceOwner e≠none → (∑ o : Output n g, if e∈outpath o then (1:ℝ) else 0)=0 := by
    intro hh
    obtain ⟨k,hk⟩ : ∃ k,entranceOwner e=some k := by cases h:entranceOwner e <;> simp_all
    have he : e∈entrance k := by cases e <;> simp_all [entranceOwner,entrance]
    apply Finset.sum_eq_zero
    intro o _
    have hm : e∉outpath o := fun ho => output_entrance_disjoint k o e ⟨he,ho⟩
    simp [hm]
  cases e <;> simp only [cap]
  all_goals first
    | (rw [hentZero rfl,zero_add]; exact (output_load_b (n:=n) (g:=g)))
    | (rw [hentZero rfl,zero_add]; exact output_load_non_b _ (by simp))
    | (rw [houtZero (by simp [entranceOwner]),add_zero]; exact entrance_load_upper _)

theorem output_D_count :
    (∑ o : Output n g, if outstart o=V.D then (1:ℝ) else 0)=(n:ℝ)+g+3 := by
  unfold Output
  rw [Fintype.sum_sum_type,Fintype.sum_sum_type]
  have h : ∀ i : Fin (n+1), (if outstart (g:=g) (.inr (.inl i))=V.D then (1:ℝ) else 0) = if i=0 then 0 else 1 := by
    intro i
    simp [outstart]
  -- use the exact erase count for nonzero shortcut labels
  have h2 : (∑ i : Fin (n+1), if i=0 then (0:ℝ) else 1)=n := by
    have he := Finset.sum_erase_add (Finset.univ : Finset (Fin (n+1)))
      (fun i => if i=0 then (0:ℝ) else 1) (Finset.mem_univ 0)
    have he' : (∑ i∈(Finset.univ : Finset (Fin (n+1))).erase 0, if i=0 then (0:ℝ) else 1)=n := by
      rw [show (∑ i∈(Finset.univ : Finset (Fin (n+1))).erase 0, if i=0 then (0:ℝ) else 1) =
          ∑ _i∈(Finset.univ : Finset (Fin (n+1))).erase 0, (1:ℝ) by
        apply Finset.sum_congr rfl; intro i hi; simp [(Finset.mem_erase.mp hi).1]]
      simp
    rw [he'] at he
    simpa using he.symm
  simp [h2,outstart]
  ring

def endpointStart (v : V n g) : ℝ := ∑ p : Combined n g, if gmStart p=v then gmWeight p else 0
def endpointEnd (F : Finset (A n g)) (v : V n g) : ℝ :=
  ∑ p : Combined n g, if gmFinish p=v ∧ live gmPath F p then gmWeight p else 0

theorem gm_endpoint_robust (F : Finset (A n g)) (hF : F.card≤g+2) (v : V n g)
    (hv : v≠V.s) (ht : v≠V.t) : endpointStart v≤endpointEnd F v := by
  by_cases hD : v=V.D
  · subst v
    have hstart : endpointStart (V.D : V n g)=(n:ℝ)+g+3 := by
      unfold endpointStart
      rw [Fintype.sum_sum_type]
      change (∑ k : E g, if (V.s : V n g)=V.D then ((n:ℝ)+g+3) else 0)+
        (∑ o : Output n g, if outstart o=V.D then (1:ℝ) else 0)=_
      have hz : (∑ k : E g, if (V.s : V n g)=V.D then ((n:ℝ)+g+3) else 0)=0 := by simp
      rw [hz,zero_add,output_D_count]
    rw [hstart]
    unfold endpointEnd
    rw [Fintype.sum_sum_type]
    change (n:ℝ)+g+3≤
      (∑ k : E g, if (V.D : V n g)=V.D ∧ live entrance F k then ((n:ℝ)+g+3) else 0)+
      (∑ o : Output n g, if (V.t : V n g)=V.D ∧ live outpath F o then (1:ℝ) else 0)
    simp only [show (V.t : V n g)≠V.D by simp,false_and,if_false,Finset.sum_const_zero,add_zero,true_and,eq_self]
    obtain ⟨k,hk⟩ := entrance_survives F hF
    have h := Finset.single_le_sum (s:=(Finset.univ : Finset (E g)))
      (f:=fun k => if live entrance F k then ((n:ℝ)+g+3) else 0)
      (fun j _ => by dsimp; split_ifs <;> positivity) (Finset.mem_univ k)
    simpa [hk] using h
  · have hz : endpointStart v=0 := by
      unfold endpointStart
      rw [Fintype.sum_sum_type]
      have h1 : (∑ k : E g, if gmStart (n:=n) (.inl k)=v then gmWeight (n:=n) (.inl k) else 0)=0 := by
        simp [gmStart,Ne.symm hv]
      have h2 : (∑ o : Output n g, if gmStart (.inr o)=v then gmWeight (.inr o) else 0)=0 := by
        apply Finset.sum_eq_zero
        intro o _
        rcases o with k | (i | u)
        · simp [gmStart,outstart,Ne.symm hD]
        · by_cases hi : i=0 <;> simp [gmStart,outstart,hi,Ne.symm hv,Ne.symm hD]
        · simp [gmStart,outstart,Ne.symm hv]
      rw [h1,h2,add_zero]
    rw [hz]
    apply Finset.sum_nonneg
    intro p _
    split_ifs
    · cases p <;> simp [gmWeight]; positivity
    · exact le_rfl

theorem gm_survives_three (hn : 0<n) (F : Finset (A n g)) (hF : F.card≤g+2) :
    3≤endpointEnd F (V.t : V n g) := by
  have h := GM_output_survivor_count hn F hF
  unfold endpointEnd
  rw [Fintype.sum_sum_type]
  change (3:ℝ)≤(∑ k : E g, if (V.D : V n g)=V.t ∧ live entrance F k then ((n:ℝ)+g+3) else 0)+
    (∑ o : Output n g, if (V.t : V n g)=V.t ∧ live outpath F o then (1:ℝ) else 0)
  simp only [show (V.D : V n g)≠V.t by simp,false_and,if_false,Finset.sum_const_zero,zero_add,eq_self,true_and]
  rw [Finset.sum_boole]
  exact_mod_cast h

theorem gm_nominal : endpointEnd (∅ : Finset (A n g)) (V.t : V n g)=(n:ℝ)+g+5 := by
  unfold endpointEnd
  rw [Fintype.sum_sum_type]
  simp [gmFinish,gmPath,gmWeight,live,Output]
  ring


def capScenario : Finset (A n g) :=
  insert A.b (((Finset.univ : Finset (E g)).erase 0 |>.erase 1).image A.exit2)

theorem capScenario_card : (capScenario (n:=n) (g:=g)).card=g+2 := by
  unfold capScenario
  rw [Finset.card_insert_of_notMem (by simp),
    Finset.card_image_of_injective _ (show Function.Injective (A.exit2 (n:=n) (g:=g)) by intro i j h; simpa using h)]
  rw [Finset.card_erase_of_mem (by simp),Finset.card_erase_of_mem (by simp)]
  simp

theorem capScenario_t_entry {es : List (A n g)} {u : V n g} (hw : Walk u V.t es)
    (hu : u≠V.t) (hl : live (fun _ : Unit => es) capScenario ()) :
    A.safeEnd∈es ∨ A.exit2 0∈es ∨ A.exit2 1∈es := by
  obtain ⟨e,he,h1,h2⟩ := walk_cut hw tCut hu (by simp [tCut])
  rcases tCut_cross e h1 h2 with rfl | rfl | ⟨k,rfl⟩
  · exact Or.inl he
  · exact False.elim (hl _ he (by simp [capScenario]))
  · by_cases h0 : k=0
    · subst k; exact Or.inr (Or.inl he)
    · by_cases h1 : k=1
      · subst k; exact Or.inr (Or.inr he)
      · exact False.elim (hl _ he (by simp [capScenario,h0,h1]))

theorem any_robust_upper (paths : P → List (A n g)) (start finish : P → V n g) (x : P → ℝ)
    (hpath : ∀ p,Walk (start p) (finish p) (paths p))
    (hstart : ∀ p,start p≠V.t) (hx : ∀ p,0≤x p)
    (hcap : ∀ e,load paths x e≤cap e) :
    (∑ p, if finish p=V.t ∧ live paths capScenario p then x p else 0)≤3 := by
  have h : (∑ p, if finish p=V.t ∧ live paths capScenario p then x p else 0)≤
      load paths x A.safeEnd+load paths x (A.exit2 0)+load paths x (A.exit2 1) := by
    unfold load
    rw [←Finset.sum_add_distrib,←Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro p _
    by_cases h : finish p=V.t ∧ live paths capScenario p
    · rw [if_pos h]
      have hw := hpath p
      rw [h.1] at hw
      rcases capScenario_t_entry hw (hstart p) h.2 with h | h | h
      · rw [if_pos h]; split_ifs <;> linarith [hx p]
      · rw [if_pos h]; split_ifs <;> linarith [hx p]
      · rw [if_pos h]; split_ifs <;> linarith [hx p]
    · rw [if_neg h]; split_ifs <;> linarith [hx p]
  have h1 : load paths x A.safeEnd≤1 := hcap _
  have h2 : load paths x (A.exit2 0)≤1 := hcap _
  have h3 : load paths x (A.exit2 1)≤1 := hcap _
  linarith

abbrev PMId (g : ℕ) := E g ⊕ (Unit ⊕ Unit)

def safeTail : Fin (n+1) → List (A n g) :=
  Fin.reverseInduction [.ab (Fin.last n),.safeEnd] (fun i tail => .ab i.castSucc :: .next i :: tail)

theorem safeTail_walk (i : Fin (n+1)) : Walk (V.A i) V.t (safeTail (g:=g) i) := by
  induction i using Fin.reverseInduction with
  | last =>
    unfold safeTail; rw [Fin.reverseInduction_last]
    exact Walk.cons (A.ab _) (Walk.cons A.safeEnd (Walk.nil V.t))
  | cast i ih =>
    unfold safeTail; rw [Fin.reverseInduction_castSucc]
    exact Walk.cons (A.ab _) (Walk.cons (A.next i) ih)

def pmPath : PMId g → List (A n g)
  | .inl k => [.enter1 k,.enter2 k,.exit1 k,.exit2 k]
  | .inr (.inl _) => .safeStart :: safeTail 0
  | .inr (.inr _) => [.fillC,.b]

theorem pm_walk (p : PMId g) : Walk (n:=n) V.s V.t (pmPath p) := by
  rcases p with k | (u | u)
  · exact Walk.cons (A.enter1 k) (Walk.cons (A.enter2 k) (Walk.cons (A.exit1 k) (Walk.cons (A.exit2 k) (Walk.nil V.t))))
  · exact Walk.cons A.safeStart (safeTail_walk 0)
  · exact Walk.cons A.fillC (Walk.cons A.b (Walk.nil V.t))

def pmOwner : A n g → Option (PMId g)
  | .enter1 k | .enter2 k | .exit1 k | .exit2 k => some (.inl k)
  | .safeStart | .safeEnd | .ab _ | .next _ => some (.inr (.inl ()))
  | .fillC | .b => some (.inr (.inr ()))
  | _ => none

theorem safeTail_pmOwner (i : Fin (n+1)) : ∀ e∈safeTail (g:=g) i, pmOwner e=some (.inr (.inl ())) := by
  induction i using Fin.reverseInduction with
  | last =>
    unfold safeTail; rw [Fin.reverseInduction_last]
    intro e he
    simp at he
    rcases he with rfl | rfl <;> rfl
  | cast i ih =>
    unfold safeTail; rw [Fin.reverseInduction_castSucc]
    intro e he
    simp only [List.mem_cons] at he
    rcases he with rfl | rfl | he
    · rfl
    · rfl
    · exact ih e he

theorem pm_owner (p : PMId g) (e : A n g) (he : e∈pmPath p) : pmOwner e=some p := by
  rcases p with k | (u | u)
  · simp [pmPath] at he
    rcases he with rfl | rfl | rfl | rfl <;> rfl
  · cases u
    rcases List.mem_cons.mp he with rfl | he
    · rfl
    · exact safeTail_pmOwner 0 e he
  · cases u
    simp [pmPath] at he
    rcases he with rfl | rfl <;> rfl

theorem pm_capacities (e : A n g) : load pmPath (fun _ => 1) e≤cap e := by
  have h : load pmPath (fun _ => 1) e≤1 := by
    unfold load
    cases howner : pmOwner e with
    | none =>
      have h : ∀ p : PMId g,e∉pmPath p := by
        intro p he
        have h := pm_owner p e he
        rw [howner] at h; contradiction
      simp [h]
    | some o =>
      have hle : ∀ p : PMId g, (if e∈pmPath p then (1:ℝ) else 0) ≤ if p=o then 1 else 0 := by
        intro p
        by_cases hp : e∈pmPath p
        · have h := pm_owner p e hp
          rw [howner] at h
          have he : p=o := (Option.some.inj h).symm
          rw [if_pos hp,if_pos he]
        · simp [hp]; split_ifs <;> norm_num
      exact (Finset.sum_le_sum (fun p _ => hle p)).trans (by simp)
  apply h.trans
  cases e <;> simp [cap] <;> linarith [show (0:ℝ)≤n by positivity,show (0:ℝ)≤g by positivity]

theorem pm_guaranteed (F : Finset (A n g)) (hF : F.card≤g+2) :
    3≤survValue pmPath (fun _ => 1) F := by
  have h := surviving_count (pmPath (n:=n) (g:=g)) Finset.univ F (by
    intro j _ k _ hne e _ he
    exact hne (Option.some.inj ((pm_owner j e he.1).symm.trans (pm_owner k e he.2))))
  simp only [Finset.card_univ,Fintype.card_sum,Fintype.card_fin,Fintype.card_unit] at h
  have hh : 3≤(Finset.univ.filter (live (pmPath (n:=n) (g:=g)) F)).card := by omega
  unfold survValue
  rw [Finset.sum_boole]
  have he : (Finset.univ.filter (fun p : PMId g => ∀ e∈pmPath (n:=n) p,e∉F)) =
      Finset.univ.filter (live (pmPath (n:=n) (g:=g)) F) := by ext p; simp [live]
  rw [he]
  exact_mod_cast hh

theorem pm_nominal : (∑ _p : PMId g,(1:ℝ))=(g:ℝ)+5 := by simp [PMId]; ring


def sinkInd (v : V n g) : ℝ := if nominalCut v then 0 else 1
def endAt (f : P → V n g) (x : P → ℝ) (v : V n g) : ℝ := ∑ p,if f p=v then x p else 0

theorem sinkInd_formula (v : V n g) :
    sinkInd v=(if v=V.t then 1 else 0)+(if v=V.C then 1 else 0)+
      ∑ i : Fin (n+1),if v=V.B i then 1 else 0 := by
  cases v <;> simp [sinkInd,nominalCut]

theorem sink_weight_formula (f : P → V n g) (x : P → ℝ) :
    (∑ p,x p*sinkInd (f p))=endAt f x V.t+endAt f x V.C+
       ∑ i : Fin (n+1),endAt f x (V.B i) := by
  unfold endAt
  rw [Finset.sum_comm,←Finset.sum_add_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro p _
  rw [sinkInd_formula,mul_add,mul_add,Finset.mul_sum]
  cases f p <;> simp

theorem sink_net_cut (paths : P → List (A n g)) (start finish : P → V n g) (x : P → ℝ)
    (hw : ∀ p,Walk (start p) (finish p) (paths p)) (hx : ∀ p,0≤x p) :
    (∑ p,x p*sinkInd (finish p))-(∑ p,x p*sinkInd (start p))≤
      (∑ i : Fin (n+1),load paths x (A.ab i))+
      (∑ k : E g,load paths x (A.exit2 k))+load paths x A.fillC := by
  unfold load
  rw [←Finset.sum_sub_distrib,Finset.sum_comm,Finset.sum_comm (s:=(Finset.univ : Finset (E g))),←Finset.sum_add_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro p _
  have hna : 0≤∑ i : Fin (n+1), if A.ab i∈paths p then x p else 0 :=
    Finset.sum_nonneg (fun i _ => by split_ifs <;> linarith [hx p])
  have hne : 0≤∑ k : E g, if A.exit2 k∈paths p then x p else 0 :=
    Finset.sum_nonneg (fun k _ => by split_ifs <;> linarith [hx p])
  by_cases hs : nominalCut (start p) <;> by_cases hf : nominalCut (finish p)
  · simp [sinkInd,hs,hf]; split_ifs <;> linarith [hx p]
  · simp [sinkInd,hs,hf]
    obtain ⟨e,he,h1,h2⟩ := walk_cut (hw p) nominalCut hs hf
    rcases nominal_cut_cross e h1 h2 with ⟨i,rfl⟩ | ⟨k,rfl⟩ | rfl
    · have hh := Finset.single_le_sum (s:=(Finset.univ : Finset (Fin (n+1))))
        (f:=fun i => if A.ab i∈paths p then x p else 0)
        (fun i _ => by dsimp; split_ifs <;> linarith [hx p]) (Finset.mem_univ i)
      dsimp at hh; rw [if_pos he] at hh
      split_ifs <;> linarith [hx p]
    · have hh := Finset.single_le_sum (s:=(Finset.univ : Finset (E g)))
        (f:=fun k => if A.exit2 k∈paths p then x p else 0)
        (fun k _ => by dsimp; split_ifs <;> linarith [hx p]) (Finset.mem_univ k)
      dsimp at hh; rw [if_pos he] at hh
      split_ifs <;> linarith [hx p]
    · rw [if_pos he]; linarith
  · simp [sinkInd,hs,hf]; split_ifs <;> linarith [hx p]
  · simp [sinkInd,hs,hf]; split_ifs <;> linarith [hx p]

theorem GM_nominal_upper (paths : P → List (A n g)) (start finish : P → V n g) (x : P → ℝ)
    (hw : ∀ p,Walk (start p) (finish p) (paths p)) (hx : ∀ p,0≤x p)
    (hn : ∀ p,start p≠V.t)
    (hcon : ∀ v, v≠V.s → v≠V.t → endAt start x v≤endAt finish x v)
    (hcap : ∀ e,load paths x e≤cap e) :
    endAt finish x V.t≤(n:ℝ)+g+5 := by
  have h := sink_net_cut paths start finish x hw hx
  rw [sink_weight_formula,sink_weight_formula] at h
  have ht : endAt start x V.t=0 := by
    unfold endAt
    apply Finset.sum_eq_zero
    intro p _
    simp [hn p]
  rw [ht,zero_add] at h
  have hc := hcon V.C (by simp) (by simp)
  have hb := Finset.sum_le_sum (s:=(Finset.univ : Finset (Fin (n+1))))
    (fun i _ => hcon (V.B i) (by simp) (by simp))
  have h1 := Finset.sum_le_sum (s:=(Finset.univ : Finset (Fin (n+1)))) (fun i _ => hcap (A.ab i))
  have h2 := Finset.sum_le_sum (s:=(Finset.univ : Finset (E g))) (fun k _ => hcap (A.exit2 k))
  simp [cap] at h1 h2
  have h3 : load paths x A.fillC≤1 := hcap _
  linarith

theorem walk_append {u v w : V n g} {es fs : List (A n g)}
    (h1 : Walk u v es) (h2 : Walk v w fs) : Walk u w (es++fs) := by
  induction h1 with
  | nil => exact h2
  | cons e _ ih => exact Walk.cons e (ih h2)

def ordinaryPath (o : Output n g) : List (A n g) :=
  if outstart o=V.D then entrance 0++outpath o else outpath o

theorem ordinary_walk (o : Output n g) : Walk V.s V.t (ordinaryPath o) := by
  unfold ordinaryPath
  split_ifs with h
  · have hw := outpath_walk o
    rw [h] at hw
    exact walk_append (entrance_walk 0) hw
  · have hw := outpath_walk o
    have he : outstart o=V.s := by
      rcases o with k | (i | u)
      · exact False.elim (h rfl)
      · by_cases hi : i=0
        · simp [outstart,hi]
        · exact False.elim (h (by simp [outstart,hi]))
      · rfl
    rwa [he] at hw

theorem ordinary_capacities (e : A n g) : load ordinaryPath (fun _ => 1) e≤cap e := by
  unfold load
  by_cases he : e∈entrance (0 : E g)
  · have hmem : ∀ o : Output n g,e∈ordinaryPath o ↔ outstart o=V.D := by
      intro o
      have hn : e∉outpath o := fun hh => output_entrance_disjoint 0 o e ⟨he,hh⟩
      by_cases h : outstart o=V.D <;> simp [ordinaryPath,h,he,hn]
    simp only [hmem]
    rw [output_D_count]
    simp [entrance] at he
    rcases he with rfl | rfl <;> exact le_rfl
  · have hmem : ∀ o : Output n g,e∈ordinaryPath o ↔ e∈outpath o := by
      intro o
      by_cases h : outstart o=V.D <;> simp [ordinaryPath,h,he]
    simp only [hmem]
    by_cases hb : e=A.b
    · subst e; exact output_load_b
    · apply (output_load_non_b e hb).trans
      cases e <;> simp [cap] <;> linarith [show (0:ℝ)≤n by positivity,show (0:ℝ)≤g by positivity]

theorem ordinary_nominal : (∑ _o : Output n g,(1:ℝ))=(n:ℝ)+g+5 := by simp [Output]; ring

theorem ratio_unbounded (g : ℕ) (R : ℝ) :
    ∃ n : ℕ, 0<n ∧ R<((n:ℝ)+g+5)/((g:ℝ)+5) := by
  obtain ⟨n,hn⟩ := exists_nat_gt (R*((g:ℝ)+5))
  refine ⟨n+1,by omega,(lt_div_iff₀ (by positivity)).2 ?_⟩
  push_cast
  linarith [show (0:ℝ)≤g by positivity]

theorem ratio_strict (n g : ℕ) (hn : 0<n) : 1<((n:ℝ)+g+5)/((g:ℝ)+5) := by
  apply (lt_div_iff₀ (by positivity)).2
  have h : (0:ℝ)<n := by exact_mod_cast hn
  linarith

end
end RobustSeparation

#print axioms RobustSeparation.rank_increases
#print axioms RobustSeparation.simple
#print axioms RobustSeparation.walk_arc_rank
#print axioms RobustSeparation.walk_nodup
#print axioms RobustSeparation.walk_cut
#print axioms RobustSeparation.cutFor_cross
#print axioms RobustSeparation.safe_uses_all_ab
#print axioms RobustSeparation.tCut_cross
#print axioms RobustSeparation.avoiding_b_ends
#print axioms RobustSeparation.entrance_first
#print axioms RobustSeparation.entrance_unique
#print axioms RobustSeparation.nominal_cut_cross
#print axioms RobustSeparation.nominal_path_cross
#print axioms RobustSeparation.rotation_distinct
#print axioms RobustSeparation.scenario_card
#print axioms RobustSeparation.scenario_survives_iff
#print axioms RobustSeparation.scenario_value_upper
#print axioms RobustSeparation.entry_partition
#print axioms RobustSeparation.avoid_value_upper
#print axioms RobustSeparation.safe_value_le_one
#print axioms RobustSeparation.PM_safe_saturation
#print axioms RobustSeparation.saturated_ab_unsafe_zero
#print axioms RobustSeparation.unsafe_ab_zero
#print axioms RobustSeparation.PM_nominal_upper
#print axioms RobustSeparation.nominal_path_upper
#print axioms RobustSeparation.entrance_walk
#print axioms RobustSeparation.outpath_walk
#print axioms RobustSeparation.entrance_owner
#print axioms RobustSeparation.output_owner
#print axioms RobustSeparation.output_entrance_disjoint
#print axioms RobustSeparation.output_disjoint_except_b
#print axioms RobustSeparation.surviving_count
#print axioms RobustSeparation.entrance_survives
#print axioms RobustSeparation.noBOutputs_card
#print axioms RobustSeparation.noBOutputs_avoid
#print axioms RobustSeparation.GM_output_survivor_count
#print axioms RobustSeparation.gm_walk
#print axioms RobustSeparation.output_load_non_b
#print axioms RobustSeparation.output_load_b
#print axioms RobustSeparation.entrance_load_upper
#print axioms RobustSeparation.gm_capacities
#print axioms RobustSeparation.output_D_count
#print axioms RobustSeparation.gm_endpoint_robust
#print axioms RobustSeparation.gm_survives_three
#print axioms RobustSeparation.gm_nominal
#print axioms RobustSeparation.capScenario_card
#print axioms RobustSeparation.capScenario_t_entry
#print axioms RobustSeparation.any_robust_upper
#print axioms RobustSeparation.safeTail_walk
#print axioms RobustSeparation.pm_walk
#print axioms RobustSeparation.safeTail_pmOwner
#print axioms RobustSeparation.pm_owner
#print axioms RobustSeparation.pm_capacities
#print axioms RobustSeparation.pm_guaranteed
#print axioms RobustSeparation.pm_nominal
#print axioms RobustSeparation.sinkInd_formula
#print axioms RobustSeparation.sink_weight_formula
#print axioms RobustSeparation.sink_net_cut
#print axioms RobustSeparation.GM_nominal_upper
#print axioms RobustSeparation.walk_append
#print axioms RobustSeparation.ordinary_walk
#print axioms RobustSeparation.ordinary_capacities
#print axioms RobustSeparation.ordinary_nominal
#print axioms RobustSeparation.ratio_unbounded
#print axioms RobustSeparation.ratio_strict
