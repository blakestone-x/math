import Mathlib.Tactic
import Mathlib.Data.List.OfFn
import Mathlib.Data.Fintype.Pi

namespace RobustDAG
open scoped BigOperators
inductive Vertex (n g : ℕ) where
  | s | t | D | C
  | A (i : Fin (n+1))
  | B (i : Fin (n+1))
  | F (j : Fin g)
  deriving DecidableEq

inductive Arc (n g : ℕ) where
  | safeStart | safeEnd
  | AB (i : Fin (n+1))
  | next (i : Fin n)
  | a | b
  | toA (i : Fin (n+1))
  | fromB (i : Fin (n+1))
  | fillD | fillC
  | fs (j : Fin g)
  | ft (j : Fin g)
  deriving DecidableEq

variable {n g : ℕ}
open Vertex
open Arc

def src : Arc n g → Vertex n g
  | .safeStart => .s
  | .safeEnd => .B (Fin.last n)
  | .AB i => .A i
  | .next i => .B i.castSucc
  | .a => .s
  | .b => .C
  | .toA _ => .D
  | .fromB i => .B i
  | .fillD => .D
  | .fillC => .s
  | .fs _ => .s
  | .ft j => .F j

def dst : Arc n g → Vertex n g
  | .safeStart => .A 0
  | .safeEnd => .t
  | .AB i => .B i
  | .next i => .A i.succ
  | .a => .D
  | .b => .t
  | .toA i => .A i
  | .fromB _ => .C
  | .fillD => .t
  | .fillC => .C
  | .fs j => .F j
  | .ft _ => .t

def rank : Vertex n g → ℕ
  | .s => 0
  | .D => 1
  | .F j => 2+j.val
  | .A i => 2+g+2*i.val
  | .B i => 3+g+2*i.val
  | .C => 4+g+2*n
  | .t => 5+g+2*n

theorem acyclic_rank (e : Arc n g) : rank (src e) < rank (dst e) := by
  cases e <;> simp [rank,src,dst] <;> omega

theorem simple_arcs (e f : Arc n g) (hs : src e=src f) (hd : dst e=dst f) : e=f := by
  cases e <;> cases f <;> simp_all [src,dst]

def cap : Arc n g → ℝ
  | .a | .b => n+2
  | _ => 1

theorem cap_positive (e : Arc n g) : 0 < cap e := by cases e <;> simp [cap] <;> linarith [show (0:ℝ)≤n by positivity]

def before (i : Fin (n+1)) : Arc n g :=
  if h : i=0 then .safeStart else .next (i.pred h)
def after (i : Fin (n+1)) : Arc n g :=
  if h : i=Fin.last n then .safeEnd else .next (i.castPred h)

theorem before_zero : before (g:=g) (0 : Fin (n+1)) = .safeStart := by simp [before]
theorem after_last : after (g:=g) (Fin.last n) = .safeEnd := by simp [after]
theorem before_succ (i : Fin n) : before (g:=g) i.succ = .next i := by simp [before]
theorem after_castSucc (i : Fin n) : after (g:=g) i.castSucc = .next i := by simp [after]

def incoming : Vertex n g → List (Arc n g)
  | .s => []
  | .t => [.safeEnd,.b,.fillD] ++ (List.finRange g).map Arc.ft
  | .D => [.a]
  | .C => .fillC :: (List.finRange (n+1)).map Arc.fromB
  | .A i => [before i,.toA i]
  | .B i => [.AB i]
  | .F j => [.fs j]

def outgoing : Vertex n g → List (Arc n g)
  | .s => [.safeStart,.a,.fillC] ++ (List.finRange g).map Arc.fs
  | .t => []
  | .D => .fillD :: (List.finRange (n+1)).map Arc.toA
  | .C => [.b]
  | .A i => [.AB i]
  | .B i => [after i,.fromB i]
  | .F j => [.ft j]

theorem incoming_exact (e : Arc n g) (v : Vertex n g) : e∈incoming v ↔ dst e=v := by
  cases e <;> cases v <;> simp [incoming,dst,List.mem_finRange,before]
  all_goals try (split_ifs <;> simp_all)
  all_goals first | exact eq_comm | omega | (constructor <;> intro h <;> subst_vars <;> simp_all)

theorem outgoing_exact (e : Arc n g) (v : Vertex n g) : e∈outgoing v ↔ src e=v := by
  cases e <;> cases v <;> simp [outgoing,src,List.mem_finRange,after]
  all_goals try (split_ifs <;> simp_all)
  all_goals first | exact eq_comm | omega | (constructor <;> intro h <;> subst_vars <;> simp_all)

def arcSum (h : Arc n g → ℝ) (es : List (Arc n g)) : ℝ := (es.map h).sum
def inload (h : Arc n g → ℝ) (v : Vertex n g) : ℝ := arcSum h (incoming v)
def outload (h : Arc n g → ℝ) (v : Vertex n g) : ℝ := arcSum h (outgoing v)
def Weak (h : Arc n g → ℝ) : Prop := ∀ v, v≠Vertex.s → v≠Vertex.t → outload h v ≤ inload h v
def Bounded (h : Arc n g → ℝ) : Prop := ∀ e, 0≤h e ∧ h e≤cap e
def objective (h : Arc n g → ℝ) : ℝ := inload h Vertex.t

theorem arcSum_nonneg (h : Arc n g → ℝ) (es : List (Arc n g)) (hh : ∀ e, 0≤h e) :
    0≤arcSum h es := by
  apply List.sum_nonneg
  intro x hx
  obtain ⟨e,_,rfl⟩ := List.mem_map.mp hx
  exact hh e

theorem arcSum_ge (h : Arc n g → ℝ) (es : List (Arc n g)) (hh : ∀ e, 0≤h e)
    (e : Arc n g) (he : e∈es) : h e≤arcSum h es := by
  apply List.single_le_sum (fun x hx => by obtain ⟨e,_,rfl⟩ := List.mem_map.mp hx; exact hh e)
  exact List.mem_map.mpr ⟨e,he,rfl⟩

theorem arcSum_zero (h : Arc n g → ℝ) (es : List (Arc n g)) (hh : ∀ e∈es,h e=0) :
    arcSum h es=0 := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    have h1 := hh e (by simp)
    have h2 := ih (fun e he => hh e (by simp [he]))
    change h e + arcSum h es=0
    rw [h1,h2,add_zero]

theorem aux_sum_bound (h : Arc n g → ℝ) (hh : Bounded h) :
    arcSum h ((List.finRange g).map Arc.ft) ≤ g := by
  unfold arcSum
  rw [List.map_map]
  have h1 : ∀ j : Fin g, (h (.ft j))≤1 := fun j => (hh (.ft j)).2
  -- direct finite-list summation
  have haux : ∀ l : List (Fin g), (l.map (fun j => h (.ft j))).sum ≤ (l.length:ℝ) := by
    intro l
    induction l with
    | nil => simp
    | cons j l ih => simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.cast_add,Nat.cast_one]; linarith [h1 j]
  have h2 := haux (List.finRange g)
  simpa using h2

def Failed (h : Arc n g → ℝ) : Prop :=
  h .a=0 ∧ h .b=0 ∧ ∀ j, h (.fs j)=0

theorem failed_D_zero {h : Arc n g → ℝ} (hb : Bounded h) (hw : Weak h) (hf : Failed h) :
    h .fillD=0 ∧ ∀ i, h (.toA i)=0 := by
  have hd := hw Vertex.D (by simp) (by simp)
  change arcSum h (_::_) ≤ h Arc.a+0 at hd
  rw [hf.1,zero_add] at hd
  have h0 := fun e => (hb e).1
  constructor
  · have hp := arcSum_ge h (Arc.fillD :: (List.finRange (n+1)).map Arc.toA) h0 Arc.fillD (by simp)
    linarith [h0 Arc.fillD]
  · intro i
    have hp := arcSum_ge h (Arc.fillD :: (List.finRange (n+1)).map Arc.toA) h0 (Arc.toA i) (by simp)
    linarith [h0 (Arc.toA i)]

theorem failed_F_zero {h : Arc n g → ℝ} (hb : Bounded h) (hw : Weak h) (hf : Failed h) :
    ∀ j, h (.ft j)=0 := by
  intro j
  have hF := hw (Vertex.F j) (by simp) (by simp)
  change h (.ft j)+0 ≤ h (.fs j)+0 at hF
  rw [hf.2.2 j] at hF
  linarith [(hb (.ft j)).1]

theorem failed_objective {h : Arc n g → ℝ} (hb : Bounded h) (hw : Weak h) (hf : Failed h) :
    objective h=h .safeEnd := by
  have hd := (failed_D_zero hb hw hf).1
  have haux := failed_F_zero hb hw hf
  have hsum : arcSum h ((List.finRange g).map Arc.ft)=0 := by
    apply arcSum_zero
    intro e he
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp he
    exact haux i
  change h .safeEnd+(h .b+(h .fillD+arcSum h ((List.finRange g).map Arc.ft))) = _
  rw [hf.2.1,hd,hsum]
  ring

theorem failed_opt_upper {h : Arc n g → ℝ} (hb : Bounded h) (hw : Weak h) (hf : Failed h) :
    objective h≤1 := by
  rw [failed_objective hb hw hf]
  exact (hb .safeEnd).2

theorem saturation_at {h : Arc n g → ℝ} (hb : Bounded h) (hw : Weak h) (hf : Failed h)
    (i : Fin (n+1)) (hs : h (after i)=1) :
    h (.AB i)=1 ∧ h (before i)=1 := by
  have hB := hw (Vertex.B i) (by simp) (by simp)
  change h (after i)+(h (.fromB i)+0) ≤ h (.AB i)+0 at hB
  rw [hs] at hB
  have hAB : h (.AB i)=1 := by
    have hc : h (.AB i)≤1 := (hb (.AB i)).2
    linarith [(hb (.fromB i)).1]
  have hA := hw (Vertex.A i) (by simp) (by simp)
  change h (.AB i)+0≤h (before i)+(h (.toA i)+0) at hA
  rw [hAB,(failed_D_zero hb hw hf).2 i] at hA
  have hcap : cap (before (g:=g) i)=1 := by unfold before; split_ifs <;> rfl
  have hc := (hb (before i)).2
  rw [hcap] at hc
  exact ⟨hAB,by linarith⟩

theorem saturation_all {h : Arc n g → ℝ} (hb : Bounded h) (hw : Weak h) (hf : Failed h)
    (ho : 1≤objective h) :
    (∀ i : Fin (n+1), h (after i)=1 ∧ h (.AB i)=1 ∧ h (before i)=1) := by
  have hlast : h .safeEnd=1 := by
    rw [failed_objective hb hw hf] at ho
    exact le_antisymm (hb .safeEnd).2 ho
  have aux : ∀ i : Fin (n+1), h (after i)=1 := by
    intro i
    induction i using Fin.reverseInduction with
    | last => simpa [after_last] using hlast
    | cast i ih =>
      have hp := (saturation_at hb hw hf i.succ ih).2
      rw [before_succ] at hp
      simpa [after_castSucc] using hp
  intro i
  exact ⟨aux i,saturation_at hb hw hf i (aux i)⟩

theorem nominal_robust_upper {h h0 : Arc n g → ℝ}
    (hb : Bounded h) (hw : Weak h) (hf : Failed h)
    (ho : 1≤objective h)
    (hb0 : Bounded h0) (hw0 : Weak h0) (hle : ∀ e,h e≤h0 e) :
    objective h0≤g+3 := by
  have hs := saturation_all hb hw hf ho
  have hsat : ∀ i : Fin (n+1), h0 (after i)=1 ∧ h0 (.AB i)=1 := by
    intro i
    have hc : cap (after (g:=g) i)=1 := by unfold after; split_ifs <;> rfl
    have h1 := (hb0 (after i)).2
    rw [hc] at h1
    have h2 := hle (after i)
    rw [(hs i).1] at h2
    have h3 := hle (.AB i)
    rw [(hs i).2.1] at h3
    exact ⟨by linarith,le_antisymm (hb0 (.AB i)).2 h3⟩
  have hc : ∀ i, h0 (.fromB i)=0 := by
    intro i
    have hB := hw0 (Vertex.B i) (by simp) (by simp)
    change h0 (after i)+(h0 (.fromB i)+0) ≤ h0 (.AB i)+0 at hB
    rw [(hsat i).1,(hsat i).2] at hB
    linarith [(hb0 (.fromB i)).1]
  have hcoll : arcSum h0 ((List.finRange (n+1)).map Arc.fromB)=0 := by
    apply arcSum_zero
    intro e he
    obtain ⟨i,_,rfl⟩ := List.mem_map.mp he
    exact hc i
  have hC := hw0 Vertex.C (by simp) (by simp)
  change h0 Arc.b+0≤h0 .fillC+arcSum h0 ((List.finRange (n+1)).map Arc.fromB) at hC
  rw [hcoll] at hC
  have haux := aux_sum_bound h0 hb0
  change h0 .safeEnd+(h0 .b+(h0 .fillD+arcSum h0 ((List.finRange g).map Arc.ft)))≤_
  have h1 : h0 .safeEnd≤1 := (hb0 .safeEnd).2
  have h2 : h0 .fillC≤1 := (hb0 .fillC).2
  have h3 : h0 .fillD≤1 := (hb0 .fillD).2
  linarith


def conserved (h : Arc n g → ℝ) : Prop := ∀ v, v≠Vertex.s → v≠Vertex.t → outload h v=inload h v

theorem ordinary_weak_upper {h : Arc n g → ℝ} (hb : Bounded h) (hw : Weak h) :
    objective h≤(n:ℝ)+g+3 := by
  have hB : ∀ i : Fin (n+1), h (after i)+h (.fromB i)≤1 := by
    intro i
    have h := hw (Vertex.B i) (by simp) (by simp)
    change _ + (_+0) ≤ _+0 at h
    have hc : _ ≤ (1:ℝ) := (hb (.AB i)).2
    linarith
  have hs := List.sum_le_sum (l:=List.finRange (n+1)) (g:=fun _ => (1:ℝ)) (fun i _ => hB i)
  rw [List.sum_map_add] at hs
  have h1 : (List.map (fun _ : Fin (n+1) => (1:ℝ)) (List.finRange (n+1))).sum=(n:ℝ)+1 := by
    change (List.map (Function.const _ 1) _).sum=_
    rw [List.map_const,List.sum_replicate,List.length_finRange]; simp
  rw [h1] at hs
  have hEnd : h .safeEnd≤(List.map (fun i : Fin (n+1) => h (after i)) (List.finRange (n+1))).sum := by
    have he : h (after (Fin.last n))≤(List.map (fun i : Fin (n+1) => h (after i)) (List.finRange (n+1))).sum :=
      List.single_le_sum (fun x hx => by obtain ⟨i,_,rfl⟩ := List.mem_map.mp hx; exact (hb (after i)).1) _
        (List.mem_map.mpr ⟨Fin.last n,List.mem_finRange _,rfl⟩)
    simpa [after_last] using he
  have hC := hw Vertex.C (by simp) (by simp)
  change h .b+0≤h .fillC+arcSum h ((List.finRange (n+1)).map Arc.fromB) at hC
  unfold arcSum at hC
  rw [List.map_map] at hC
  change h .b+0≤h .fillC+(List.map (fun i : Fin (n+1) => h (.fromB i)) (List.finRange (n+1))).sum at hC
  have haux := aux_sum_bound h hb
  have hD : h .fillD≤1 := (hb .fillD).2
  have hCfill : h .fillC≤1 := (hb .fillC).2
  change h .safeEnd+(h .b+(h .fillD+arcSum h ((List.finRange g).map Arc.ft)))≤_
  linarith

def ordinaryFlow : Arc n g → ℝ
  | .safeStart | .safeEnd | .next _ => 0
  | .a | .b => n+2
  | _ => 1

theorem ordinary_bounded : Bounded (ordinaryFlow (n:=n) (g:=g)) := by
  intro e
  cases e <;> simp [ordinaryFlow,cap] <;> positivity

theorem ordinary_before (i : Fin (n+1)) : ordinaryFlow (g:=g) (before i)=0 := by
  unfold before
  split_ifs <;> rfl
theorem ordinary_after (i : Fin (n+1)) : ordinaryFlow (g:=g) (after i)=0 := by
  unfold after
  split_ifs <;> rfl

theorem constant_arc_sum (k : ℕ) (f : Fin k → Arc n g) (h : Arc n g → ℝ)
    (hc : ∀ i,h (f i)=1) : arcSum h ((List.finRange k).map f)=k := by
  unfold arcSum
  rw [List.map_map]
  have he : (h∘f) = Function.const _ 1 := by funext i; exact hc i
  rw [he]
  rw [List.map_const,List.sum_replicate,List.length_finRange]; simp

theorem ordinary_conserved : conserved (ordinaryFlow (n:=n) (g:=g)) := by
  intro v hs ht
  cases v with
  | s => contradiction
  | t => contradiction
  | D =>
    change 1+arcSum ordinaryFlow ((List.finRange (n+1)).map Arc.toA) = (n:ℝ)+2+0
    rw [constant_arc_sum _ _ _ (fun _ => rfl)]
    push_cast
    ring
  | C =>
    change (n:ℝ)+2+0=1+arcSum ordinaryFlow ((List.finRange (n+1)).map Arc.fromB)
    rw [constant_arc_sum _ _ _ (fun _ => rfl)]
    push_cast
    ring
  | A i =>
    change (1:ℝ)+0=ordinaryFlow (before i)+(1+0)
    rw [ordinary_before]
    ring
  | B i =>
    change ordinaryFlow (after i)+(1+0)=(1:ℝ)+0
    rw [ordinary_after]
    ring
  | F j => rfl

theorem ordinary_objective : objective (ordinaryFlow (n:=n) (g:=g))=(n:ℝ)+g+3 := by
  change 0+((n:ℝ)+2+(1+arcSum ordinaryFlow ((List.finRange g).map Arc.ft)))=_
  rw [constant_arc_sum _ _ _ (fun _ => rfl)]
  ring

-- Literal routes as lists of actual graph arcs with endpoint continuity.
inductive Walk : Vertex n g → Vertex n g → List (Arc n g) → Prop
  | nil (v) : Walk v v []
  | cons (e : Arc n g) {v es} : Walk (dst e) v es → Walk (src e) v (e::es)

def safeTail : Fin (n+1) → List (Arc n g) :=
  Fin.reverseInduction [.AB (Fin.last n),.safeEnd] (fun i tail => .AB i.castSucc :: .next i :: tail)

theorem safeTail_walk (i : Fin (n+1)) : Walk (Vertex.A i) Vertex.t (safeTail (g:=g) i) := by
  induction i using Fin.reverseInduction with
  | last =>
    unfold safeTail
    rw [Fin.reverseInduction_last]
    exact Walk.cons (Arc.AB _) (Walk.cons Arc.safeEnd (Walk.nil Vertex.t))
  | cast i ih =>
    unfold safeTail
    rw [Fin.reverseInduction_castSucc]
    exact Walk.cons (Arc.AB _) (Walk.cons (Arc.next i) ih)

def safePath : List (Arc n g) := .safeStart :: safeTail 0
theorem safePath_walk : Walk (n:=n) (g:=g) Vertex.s Vertex.t safePath :=
  Walk.cons Arc.safeStart (safeTail_walk 0)

def owner : Arc n g → ℕ
  | .safeStart | .safeEnd | .AB _ | .next _ => 0
  | .a | .fillD => 1
  | .b | .fillC => 2
  | .fs j | .ft j => j.val+3
  | _ => g+3

theorem safeTail_owner (i : Fin (n+1)) : ∀ e∈safeTail (g:=g) i, owner e=0 := by
  induction i using Fin.reverseInduction with
  | last =>
    unfold safeTail
    rw [Fin.reverseInduction_last]
    intro e he
    simp at he
    rcases he with rfl | rfl <;> rfl
  | cast i ih =>
    unfold safeTail
    rw [Fin.reverseInduction_castSucc]
    intro e he
    simp only [List.mem_cons] at he
    rcases he with rfl | rfl | he
    · rfl
    · rfl
    · exact ih e he

def route (k : ℕ) (hk : k<g+3) : List (Arc n g) :=
  if h0 : k=0 then safePath else if h1 : k=1 then [.a,.fillD] else if h2 : k=2 then [.fillC,.b]
    else [.fs ⟨k-3,by omega⟩,.ft ⟨k-3,by omega⟩]

theorem route_walk (k : ℕ) (hk : k<g+3) : Walk (n:=n) Vertex.s Vertex.t (route k hk) := by
  unfold route
  split_ifs with h0 h1 h2
  · exact safePath_walk
  · exact Walk.cons Arc.a (Walk.cons Arc.fillD (Walk.nil Vertex.t))
  · exact Walk.cons Arc.fillC (Walk.cons Arc.b (Walk.nil Vertex.t))
  · exact Walk.cons (Arc.fs _) (Walk.cons (Arc.ft _) (Walk.nil Vertex.t))

theorem route_owner (k : ℕ) (hk : k<g+3) (e : Arc n g) (he : e∈route k hk) : owner e=k := by
  unfold route at he
  split_ifs at he with h0 h1 h2
  · subst k
    rcases List.mem_cons.mp he with rfl | he
    · rfl
    · exact safeTail_owner 0 e he
  · subst k; simp at he
    rcases he with rfl | rfl <;> rfl
  · subst k; simp at he
    rcases he with rfl | rfl <;> rfl
  · simp at he
    rcases he with rfl | rfl <;> simp [owner] <;> omega

theorem route_disjoint (k k' : ℕ) (hk : k<g+3) (hk' : k'<g+3) (h : k≠k')
    (e : Arc n g) : ¬ (e∈route k hk ∧ e∈route k' hk') := by
  rintro ⟨he,he'⟩
  exact h ((route_owner _ _ _ he).symm.trans (route_owner _ _ _ he'))

theorem some_route_survives (F : Finset (Arc n g)) (hF : F.card≤g+2) :
    ∃ k, ∃ hk : k<g+3, ∀ e∈route k hk,e∉F := by
  have hcard : (F.image owner).card < (Finset.range (g+3)).card := by
    have h := Finset.card_image_le (s:=F) (f:=owner)
    simp only [Finset.card_range]
    omega
  obtain ⟨k,hk,hnot⟩ := Finset.exists_mem_notMem_of_card_lt_card hcard
  have hk' := Finset.mem_range.mp hk
  refine ⟨k,hk',?_⟩
  intro e he hF
  exact hnot (Finset.mem_image.mpr ⟨e,hF,route_owner _ _ _ he⟩)


theorem incoming_nodup (v : Vertex n g) : (incoming v).Nodup := by
  cases v with
  | s => simp [incoming]
  | t =>
    simp [incoming,List.nodup_cons,List.nodup_map_iff (show Function.Injective (Arc.ft (n:=n) (g:=g)) by intro i j h; simpa using h),List.nodup_finRange]
  | D => simp [incoming]
  | C =>
    simp [incoming,List.nodup_cons,List.nodup_map_iff (show Function.Injective (Arc.fromB (n:=n) (g:=g)) by intro i j h; simpa using h),List.nodup_finRange]
  | A i => simp [incoming,List.nodup_cons,before]; split_ifs <;> simp
  | B i => simp [incoming]
  | F i => simp [incoming]

theorem outgoing_nodup (v : Vertex n g) : (outgoing v).Nodup := by
  cases v with
  | s =>
    simp [outgoing,List.nodup_cons,List.nodup_map_iff (show Function.Injective (Arc.fs (n:=n) (g:=g)) by intro i j h; simpa using h),List.nodup_finRange]
  | t => simp [outgoing]
  | D =>
    simp [outgoing,List.nodup_cons,List.nodup_map_iff (show Function.Injective (Arc.toA (n:=n) (g:=g)) by intro i j h; simpa using h),List.nodup_finRange]
  | C => simp [outgoing]
  | A i => simp [outgoing]
  | B i => simp [outgoing,List.nodup_cons,after]; split_ifs <;> simp
  | F i => simp [outgoing]

theorem walk_rank_le {u v : Vertex n g} {es : List (Arc n g)} (hw : Walk u v es) :
    rank u≤rank v := by
  induction hw with
  | nil => exact le_rfl
  | cons e _ ih => exact (acyclic_rank e).le.trans ih

theorem walk_arc_rank {u v : Vertex n g} {es : List (Arc n g)} (hw : Walk u v es) :
    ∀ e∈es, rank u≤rank (src e) := by
  induction hw with
  | nil => simp
  | @cons e₀ v es hw ih =>
    intro e he
    rcases List.mem_cons.mp he with rfl | he
    · exact le_rfl
    · exact (acyclic_rank e₀).le.trans (ih e he)

theorem walk_nodup {u v : Vertex n g} {es : List (Arc n g)} (hw : Walk u v es) : es.Nodup := by
  induction hw with
  | nil => simp
  | @cons e₀ v es hw ih =>
    apply List.nodup_cons.mpr
    refine ⟨?_,ih⟩
    intro ha
    have hr := walk_arc_rank hw e₀ ha
    exact (not_le_of_gt (acyclic_rank e₀)) hr

def indicator (v u : Vertex n g) : ℝ := if u=v then 1 else 0
def walkIn (v : Vertex n g) (es : List (Arc n g)) : ℝ := (es.map (fun e => indicator v (dst e))).sum
def walkOut (v : Vertex n g) (es : List (Arc n g)) : ℝ := (es.map (fun e => indicator v (src e))).sum

theorem walk_balance {u w : Vertex n g} {es : List (Arc n g)} (hw : Walk u w es)
    (v : Vertex n g) :
    walkIn v es-walkOut v es=indicator v w-indicator v u := by
  induction hw with
  | nil => simp [walkIn,walkOut]
  | cons e _ ih =>
    change (indicator v (dst e)+walkIn v _)-(indicator v (src e)+walkOut v _) = _
    linarith

theorem list_count_indicator {α : Type*} [DecidableEq α] (l : List α) (a : α) :
    (l.map (fun b => if a=b then (1:ℝ) else 0)).sum = (l.count a:ℝ) := by
  induction l with
  | nil => simp
  | cons b l ih =>
    rw [List.count_cons,List.map_cons,List.sum_cons,ih,Nat.cast_add]
    by_cases h : a=b
    · simp [h,add_comm]
    · have h' := Ne.symm h
      simp [h,h']

theorem sum_counts {α : Type*} [DecidableEq α] (es ps : List α) (hn : es.Nodup) :
    (es.map (fun e => (ps.count e:ℝ))).sum =
      (ps.map (fun e => if e∈es then (1:ℝ) else 0)).sum := by
  induction ps with
  | nil =>
    simp
  | cons p ps ih =>
    have he : (fun e => ((p::ps).count e:ℝ)) =
      (fun e => (ps.count e:ℝ)+(if p=e then 1 else 0)) := by
      funext e
      rw [List.count_cons,Nat.cast_add]
      by_cases h : p=e <;> simp [h]
    rw [he,List.sum_map_add,ih,list_count_indicator,hn.count]
    simp
    split_ifs <;> simp [add_comm]

theorem count_inload (v : Vertex n g) (es : List (Arc n g)) :
    arcSum (fun e => (es.count e:ℝ)) (incoming v) = walkIn v es := by
  unfold arcSum walkIn
  rw [sum_counts _ _ (incoming_nodup v)]
  congr 1
  apply List.map_congr_left
  intro e _
  simp [incoming_exact,indicator]

theorem count_outload (v : Vertex n g) (es : List (Arc n g)) :
    arcSum (fun e => (es.count e:ℝ)) (outgoing v) = walkOut v es := by
  unfold arcSum walkOut
  rw [sum_counts _ _ (outgoing_nodup v)]
  congr 1
  apply List.map_congr_left
  intro e _
  simp [outgoing_exact,indicator]

theorem list_finset_sum (es : List (Arc n g)) {P : Type*} [Fintype P]
    (f : P → Arc n g → ℝ) :
    (es.map (fun e => ∑ p, f p e)).sum = ∑ p, (es.map (f p)).sum := by
  induction es with
  | nil => simp
  | cons e es ih =>
    simp only [List.map_cons,List.sum_cons,Finset.sum_add_distrib]
    rw [ih]

def loads {P : Type*} [Fintype P] (paths : P → List (Arc n g))
    (w : P → ℝ) (e : Arc n g) : ℝ := ∑ p, w p*(paths p).count e

theorem inload_aggregate {P : Type*} [Fintype P] (paths : P → List (Arc n g))
    (w : P → ℝ) (v : Vertex n g) : inload (loads paths w) v = ∑ p,w p*walkIn v (paths p) := by
  unfold inload loads arcSum
  rw [list_finset_sum]
  apply Finset.sum_congr rfl
  intro p _
  rw [List.sum_map_mul_left]
  congr 1
  exact count_inload v (paths p)

theorem outload_aggregate {P : Type*} [Fintype P] (paths : P → List (Arc n g))
    (w : P → ℝ) (v : Vertex n g) : outload (loads paths w) v = ∑ p,w p*walkOut v (paths p) := by
  unfold outload loads arcSum
  rw [list_finset_sum]
  apply Finset.sum_congr rfl
  intro p _
  rw [List.sum_map_mul_left]
  congr 1
  exact count_outload v (paths p)

theorem aggregate_balance {P : Type*} [Fintype P] (paths : P → List (Arc n g))
    (start finish : P → Vertex n g) (hw : ∀ p,Walk (start p) (finish p) (paths p))
    (w : P → ℝ) (v : Vertex n g) :
    inload (loads paths w) v-outload (loads paths w) v =
      (∑ p,w p*indicator v (finish p))-(∑ p,w p*indicator v (start p)) := by
  rw [inload_aggregate,outload_aggregate,←Finset.sum_sub_distrib,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro p _
  rw [←mul_sub,walk_balance (hw p) v,mul_sub]

def surviving {P : Type*} (paths : P → List (Arc n g)) (x : P → ℝ) (F : Finset (Arc n g)) :
    P → ℝ := fun p => if ∀ e∈paths p,e∉F then x p else 0

theorem surviving_le {P : Type*} (paths : P → List (Arc n g)) (x : P → ℝ) (F : Finset (Arc n g))
    (hx : ∀ p,0≤x p) :
    ∀ p, 0≤surviving paths x F p ∧ surviving paths x F p≤x p := by
  intro p
  unfold surviving
  split_ifs <;> simp [hx]

theorem GM_surviving_weak {P : Type*} [Fintype P] (paths : P → List (Arc n g))
    (start finish : P → Vertex n g) (hw : ∀ p,Walk (start p) (finish p) (paths p))
    (x : P → ℝ) (hx : ∀ p,0≤x p) (F : Finset (Arc n g))
    (hrob : ∀ v, v≠Vertex.s → v≠Vertex.t →
      (∑ p,x p*indicator v (start p)) ≤
        ∑ p,surviving paths x F p*indicator v (finish p)) :
    Weak (loads paths (surviving paths x F)) := by
  intro v hs ht
  have h := aggregate_balance paths start finish hw (surviving paths x F) v
  have hh := hrob v hs ht
  have hle : (∑ p,surviving paths x F p*indicator v (start p)) ≤
      ∑ p,x p*indicator v (start p) := Finset.sum_le_sum (fun p _ =>
        mul_le_mul_of_nonneg_right (surviving_le paths x F hx p).2 (by unfold indicator; split_ifs <;> norm_num))
  linarith

theorem GM_load_monotone {P : Type*} [Fintype P] (paths : P → List (Arc n g))
    (x : P → ℝ) (hx : ∀ p,0≤x p) (F : Finset (Arc n g))
    (e : Arc n g) : 0≤loads paths (surviving paths x F) e ∧
      loads paths (surviving paths x F) e≤loads paths x e := by
  constructor
  · exact Finset.sum_nonneg (fun p _ => mul_nonneg (surviving_le paths x F hx p).1 (by positivity))
  · exact Finset.sum_le_sum (fun p _ => mul_le_mul_of_nonneg_right (surviving_le paths x F hx p).2 (by positivity))

theorem GM_failed_load_zero {P : Type*} [Fintype P] (paths : P → List (Arc n g))
    (x : P → ℝ) (F : Finset (Arc n g)) (e : Arc n g) (he : e∈F) :
    loads paths (surviving paths x F) e=0 := by
  apply Finset.sum_eq_zero
  intro p _
  unfold surviving
  by_cases hm : e∈paths p
  · have hn : ¬∀ e∈paths p,e∉F := fun h => h e hm he
    simp [hn]
  · rw [List.count_eq_zero.mpr hm,Nat.cast_zero,mul_zero]

theorem GM_objective_exact {P : Type*} [Fintype P] (paths : P → List (Arc n g))
    (start finish : P → Vertex n g) (hw : ∀ p,Walk (start p) (finish p) (paths p))
    (hn : ∀ p,start p≠Vertex.t) (w : P → ℝ) :
    objective (loads paths w)=∑ p,w p*indicator Vertex.t (finish p) := by
  have h := aggregate_balance paths start finish hw w Vertex.t
  have h0 : outload (loads paths w) Vertex.t=0 := rfl
  have hs : (∑ p,w p*indicator Vertex.t (start p))=0 := by
    apply Finset.sum_eq_zero
    intro p _
    simp [indicator,hn p]
  rw [h0,hs,sub_zero,sub_zero] at h
  exact h


def failureSet : Finset (Arc n g) :=
  insert Arc.a (insert Arc.b ((Finset.univ : Finset (Fin g)).image Arc.fs))

theorem failureSet_card : (failureSet (n:=n) (g:=g)).card=g+2 := by
  unfold failureSet
  rw [Finset.card_insert_of_notMem (by simp),Finset.card_insert_of_notMem (by simp)]
  rw [Finset.card_image_of_injective _ (show Function.Injective (Arc.fs (n:=n) (g:=g)) by intro i j h; simpa using h)]
  simp

theorem failureSet_members : Arc.a∈failureSet (n:=n) (g:=g) ∧ Arc.b∈failureSet (n:=n) (g:=g) ∧
    ∀ j, Arc.fs j∈failureSet (n:=n) (g:=g) := by simp [failureSet]

def GMFeasible {P : Type*} [Fintype P] (paths : P → List (Arc n g))
    (start finish : P → Vertex n g) (x : P → ℝ) : Prop :=
  (∀ p,0≤x p) ∧ Bounded (loads paths x) ∧
    ∀ F : Finset (Arc n g), F.card≤g+2 → ∀ v, v≠Vertex.s → v≠Vertex.t →
      (∑ p,x p*indicator v (start p)) ≤ ∑ p,surviving paths x F p*indicator v (finish p)

def guaranteed {P : Type*} [Fintype P] (paths : P → List (Arc n g)) (x : P → ℝ) (q : ℝ) : Prop :=
  ∀ F : Finset (Arc n g), F.card≤g+2 → q≤objective (loads paths (surviving paths x F))

theorem scenario_props {P : Type*} [Fintype P] {paths : P → List (Arc n g)}
    {start finish : P → Vertex n g} {x : P → ℝ}
    (hw : ∀ p,Walk (start p) (finish p) (paths p)) (hf : GMFeasible paths start finish x)
    (F : Finset (Arc n g)) (hF : F.card≤g+2) :
    Bounded (loads paths (surviving paths x F)) ∧ Weak (loads paths (surviving paths x F)) := by
  refine ⟨?_,GM_surviving_weak paths start finish hw x hf.1 F (hf.2.2 F hF)⟩
  intro e
  have z := GM_load_monotone paths x hf.1 F e
  exact ⟨z.1,z.2.trans (hf.2.1 e).2⟩

theorem GM_guaranteed_upper {P : Type*} [Fintype P] {paths : P → List (Arc n g)}
    {start finish : P → Vertex n g} {x : P → ℝ} {q : ℝ}
    (hw : ∀ p,Walk (start p) (finish p) (paths p)) (hf : GMFeasible paths start finish x)
    (hq : guaranteed paths x q) : q≤1 := by
  have hcard : (failureSet (n:=n) (g:=g)).card≤g+2 := failureSet_card.le
  have hs := scenario_props hw hf failureSet hcard
  have hF : Failed (loads paths (surviving paths x failureSet)) :=
    ⟨GM_failed_load_zero paths x _ _ failureSet_members.1,
      GM_failed_load_zero paths x _ _ failureSet_members.2.1,
      fun j => GM_failed_load_zero paths x _ _ (failureSet_members.2.2 j)⟩
  exact (hq _ hcard).trans (failed_opt_upper hs.1 hs.2 hF)

theorem GM_optimal_nominal_upper {P : Type*} [Fintype P] {paths : P → List (Arc n g)}
    {start finish : P → Vertex n g} {x : P → ℝ}
    (hw : ∀ p,Walk (start p) (finish p) (paths p)) (hf : GMFeasible paths start finish x)
    (hq : guaranteed paths x 1) : objective (loads paths x)≤g+3 := by
  have hcard : (failureSet (n:=n) (g:=g)).card≤g+2 := failureSet_card.le
  have hs := scenario_props hw hf failureSet hcard
  have hF : Failed (loads paths (surviving paths x failureSet)) :=
    ⟨GM_failed_load_zero paths x _ _ failureSet_members.1,
      GM_failed_load_zero paths x _ _ failureSet_members.2.1,
      fun j => GM_failed_load_zero paths x _ _ (failureSet_members.2.2 j)⟩
  have hempty : surviving paths x ∅=x := by funext p; simp [surviving]
  have hweak0 := (scenario_props hw hf ∅ (by simp)).2
  rw [hempty] at hweak0
  exact nominal_robust_upper hs.1 hs.2 hF (hq _ hcard) hf.2.1 hweak0
    (fun e => (GM_load_monotone paths x hf.1 failureSet e).2)

def witnessPaths (k : Fin (g+3)) : List (Arc n g) := route k.val k.isLt

theorem witnessPaths_walk (k : Fin (g+3)) :
    Walk Vertex.s Vertex.t (witnessPaths (n:=n) k) :=
  route_walk _ _

theorem witness_load_bound (e : Arc n g) : 0≤loads (witnessPaths (n:=n) (g:=g)) (fun _ => 1) e ∧
    loads (witnessPaths (n:=n) (g:=g)) (fun _ => 1) e≤1 := by
  constructor
  · exact Finset.sum_nonneg (fun k _ => by positivity)
  · unfold loads
    have hcount : ∀ k : Fin (g+3), (witnessPaths (n:=n) k).count e =
        if e∈witnessPaths (n:=n) k then 1 else 0 :=
      fun k => (walk_nodup (witnessPaths_walk k)).count
    have hle : ∀ k : Fin (g+3), (1:ℝ)*((witnessPaths (n:=n) k).count e:ℝ) ≤
        if k.val=owner e then 1 else 0 := by
      intro k
      rw [hcount,one_mul]
      by_cases he : e∈witnessPaths (n:=n) k
      · have h := route_owner k.val k.isLt e he
        simp [he,h.symm]
      · simp [he]; split_ifs <;> norm_num
    have h := Finset.sum_le_sum (s:=(Finset.univ : Finset (Fin (g+3)))) (fun k _ => hle k)
    apply h.trans
    by_cases ho : owner e<g+3
    · let k : Fin (g+3) := ⟨owner e,ho⟩
      have he : ∀ j : Fin (g+3), (j.val=owner e) ↔ j=k := by
        intro j
        constructor
        · intro hh; apply Fin.ext; exact hh
        · intro hh; rw [hh]
      simp [he]
    · have he : ∀ j : Fin (g+3), j.val≠owner e := by intro j h; exact ho (h ▸ j.isLt)
      simp [he]

theorem witness_feasible : GMFeasible (witnessPaths (n:=n) (g:=g))
    (fun _ => Vertex.s) (fun _ => Vertex.t) (fun _ => 1) := by
  refine ⟨fun _ => by norm_num,?_,?_⟩
  · intro e
    have h := witness_load_bound e
    refine ⟨h.1,h.2.trans ?_⟩
    cases e <;> simp [cap] <;> linarith [show (0:ℝ)≤n by positivity]
  · intro F _ v hs ht
    have h1 : indicator v (Vertex.s : Vertex n g)=0 := by simp [indicator,Ne.symm hs]
    have h2 : indicator v (Vertex.t : Vertex n g)=0 := by simp [indicator,Ne.symm ht]
    simp [h1,h2]

theorem witness_guaranteed : guaranteed (witnessPaths (n:=n) (g:=g)) (fun _ => 1) 1 := by
  intro F hF
  rw [GM_objective_exact _ (fun _ => Vertex.s) (fun _ => Vertex.t) witnessPaths_walk (fun _ => by simp)]
  simp [indicator]
  obtain ⟨k,hk,hs⟩ := some_route_survives F hF
  let i : Fin (g+3) := ⟨k,hk⟩
  have hi : surviving (witnessPaths (n:=n)) (fun _ => (1:ℝ)) F i = 1 := by
    unfold surviving
    exact if_pos hs
  have hle := Finset.single_le_sum (s:=(Finset.univ : Finset (Fin (g+3))))
    (fun j _ => (surviving_le (witnessPaths (n:=n)) (fun _ => 1) F (by intro; norm_num) j).1)
    (Finset.mem_univ i)
  rwa [hi] at hle

theorem witness_objective :
    objective (loads (witnessPaths (n:=n) (g:=g)) (fun _ => 1))=(g:ℝ)+3 := by
  rw [GM_objective_exact _ (fun _ => Vertex.s) (fun _ => Vertex.t) witnessPaths_walk (fun _ => by simp)]
  simp [indicator]

theorem exact_family :
    (∀ h : Arc n g → ℝ, Bounded h → Weak h → objective h≤(n:ℝ)+g+3) ∧
    (∃ h : Arc n g → ℝ, Bounded h ∧ conserved h ∧ objective h=(n:ℝ)+g+3) ∧
    GMFeasible (witnessPaths (n:=n) (g:=g)) (fun _ => Vertex.s) (fun _ => Vertex.t) (fun _ => 1) ∧
    guaranteed (witnessPaths (n:=n) (g:=g)) (fun _ => 1) 1 ∧
    objective (loads (witnessPaths (n:=n) (g:=g)) (fun _ => 1))=(g:ℝ)+3 :=
  ⟨fun _ hb hw => ordinary_weak_upper hb hw,
    ⟨ordinaryFlow,ordinary_bounded,ordinary_conserved,ordinary_objective⟩,
    witness_feasible,witness_guaranteed,witness_objective⟩


theorem PM_embeds_GM {P : Type*} [Fintype P] (paths : P → List (Arc n g))
    (x : P → ℝ) (hx : ∀ p,0≤x p) (hb : Bounded (loads paths x)) :
    GMFeasible paths (fun _ => Vertex.s) (fun _ => Vertex.t) x := by
  refine ⟨hx,hb,?_⟩
  intro F _ v hs ht
  have h1 : indicator v (Vertex.s : Vertex n g)=0 := by simp [indicator,Ne.symm hs]
  have h2 : indicator v (Vertex.t : Vertex n g)=0 := by simp [indicator,Ne.symm ht]
  simp [h1,h2]

theorem unbounded_ratio (g : ℕ) (R : ℝ) :
    ∃ n : ℕ, R < ((n:ℝ)+g+3)/((g:ℝ)+3) := by
  obtain ⟨n,hn⟩ := exists_nat_gt (R*((g:ℝ)+3))
  refine ⟨n,(lt_div_iff₀ (by positivity)).2 ?_⟩
  linarith [show (0:ℝ)≤g by positivity]

end RobustDAG

#print axioms RobustDAG.acyclic_rank
#print axioms RobustDAG.simple_arcs
#print axioms RobustDAG.cap_positive
#print axioms RobustDAG.before_zero
#print axioms RobustDAG.after_last
#print axioms RobustDAG.before_succ
#print axioms RobustDAG.after_castSucc
#print axioms RobustDAG.incoming_exact
#print axioms RobustDAG.outgoing_exact
#print axioms RobustDAG.arcSum_nonneg
#print axioms RobustDAG.arcSum_ge
#print axioms RobustDAG.arcSum_zero
#print axioms RobustDAG.aux_sum_bound
#print axioms RobustDAG.failed_D_zero
#print axioms RobustDAG.failed_F_zero
#print axioms RobustDAG.failed_objective
#print axioms RobustDAG.failed_opt_upper
#print axioms RobustDAG.saturation_at
#print axioms RobustDAG.saturation_all
#print axioms RobustDAG.nominal_robust_upper
#print axioms RobustDAG.ordinary_weak_upper
#print axioms RobustDAG.ordinary_bounded
#print axioms RobustDAG.ordinary_before
#print axioms RobustDAG.ordinary_after
#print axioms RobustDAG.constant_arc_sum
#print axioms RobustDAG.ordinary_conserved
#print axioms RobustDAG.ordinary_objective
#print axioms RobustDAG.safeTail_walk
#print axioms RobustDAG.safePath_walk
#print axioms RobustDAG.safeTail_owner
#print axioms RobustDAG.route_walk
#print axioms RobustDAG.route_owner
#print axioms RobustDAG.route_disjoint
#print axioms RobustDAG.some_route_survives
#print axioms RobustDAG.incoming_nodup
#print axioms RobustDAG.outgoing_nodup
#print axioms RobustDAG.walk_rank_le
#print axioms RobustDAG.walk_arc_rank
#print axioms RobustDAG.walk_nodup
#print axioms RobustDAG.walk_balance
#print axioms RobustDAG.list_count_indicator
#print axioms RobustDAG.sum_counts
#print axioms RobustDAG.count_inload
#print axioms RobustDAG.count_outload
#print axioms RobustDAG.list_finset_sum
#print axioms RobustDAG.inload_aggregate
#print axioms RobustDAG.outload_aggregate
#print axioms RobustDAG.aggregate_balance
#print axioms RobustDAG.surviving_le
#print axioms RobustDAG.GM_surviving_weak
#print axioms RobustDAG.GM_load_monotone
#print axioms RobustDAG.GM_failed_load_zero
#print axioms RobustDAG.GM_objective_exact
#print axioms RobustDAG.failureSet_card
#print axioms RobustDAG.failureSet_members
#print axioms RobustDAG.scenario_props
#print axioms RobustDAG.GM_guaranteed_upper
#print axioms RobustDAG.GM_optimal_nominal_upper
#print axioms RobustDAG.witnessPaths_walk
#print axioms RobustDAG.witness_load_bound
#print axioms RobustDAG.witness_feasible
#print axioms RobustDAG.witness_guaranteed
#print axioms RobustDAG.witness_objective
#print axioms RobustDAG.exact_family
#print axioms RobustDAG.PM_embeds_GM
#print axioms RobustDAG.unbounded_ratio
