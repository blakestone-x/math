import Mathlib.Tactic
import Mathlib.Data.List.OfFn
namespace BhoreShortCycle
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev V := Fin 8
abbrev Arc := V × V
abbrev Cycle := List V
abbrev Orient := V → V → Bool

def point (i : V) : ℕ × ℕ :=
  match i.val with
  | 0 => (0,3)
  | 1 => (8,7)
  | 2 => (9,1)
  | 3 => (12,7)
  | 4 => (2,0)
  | 5 => (4,0)
  | 6 => (12,3)
  | _ => (3,0)

def ndist (a b : ℕ) : ℕ := a-b+(b-a)
def dist (i j : V) : ℕ :=
  ndist (point i).1 (point j).1+ndist (point i).2 (point j).2

theorem ndist_triangle (a b c : ℕ) : ndist a c ≤ ndist a b+ndist b c := by unfold ndist; omega
theorem dist_comm (i j : V) : dist i j = dist j i := by unfold dist ndist; omega
theorem dist_triangle (i j k : V) : dist i k ≤ dist i j+dist j k := by unfold dist; have h1:=ndist_triangle (point i).1 (point j).1 (point k).1; have h2:=ndist_triangle (point i).2 (point j).2 (point k).2; omega
theorem point_injective : Function.Injective point := by
  intro i j h
  fin_cases i <;> fin_cases j <;> first | rfl | contradiction

def thirdValues (i j : V) : List ℕ :=
  ((List.finRange 8).filter (fun k => k != i && k != j)).map
    (fun k => dist i j+dist i k+dist k j)

def triMin (i j : V) : ℕ := (thirdValues i j).min?.getD 0

def edges (c : Cycle) : List Arc := c.zip (c.tail++[c.headD 0])
def weight (c : Cycle) : ℕ := (edges c).foldl (fun s e => s+dist e.1 e.2) 0

def directed (O : Orient) (c : Cycle) : Bool := (edges c).all (fun e => O e.1 e.2)
def Tournament (O : Orient) : Prop := ∀ i j : V, i≠j → O i j = !(O j i)
def tight (i j : V) (c : Cycle) : Bool :=
  c.contains i && c.contains j && decide c.Nodup && decide (weight c ≤ triMin i j)
def shortCycles : List Cycle :=
  (List.finRange 8).flatMap (fun a => (List.finRange 8).flatMap (fun b =>
    (List.finRange 8).flatMap (fun c => [ [a,b,c] ] ++
      (List.finRange 8).map (fun d => [a,b,c,d]))))

theorem short_mem (c : Cycle) (hc : c.length=3 ∨ c.length=4) : c∈shortCycles := by
  rcases c with _ | ⟨a,c⟩
  · simp at hc
  rcases c with _ | ⟨b,c⟩
  · simp at hc
  rcases c with _ | ⟨c,cs⟩
  · simp at hc
  have h : cs.length=0 ∨ cs.length=1 := by simp only [List.length_cons] at hc; omega
  rcases cs with _ | ⟨d,ds⟩
  · unfold shortCycles
    exact List.mem_flatMap.mpr ⟨a,List.mem_finRange a,List.mem_flatMap.mpr ⟨b,List.mem_finRange b,
      List.mem_flatMap.mpr ⟨c,List.mem_finRange c,List.mem_append.mpr (Or.inl (by simp))⟩⟩⟩
  · have hz : ds=[] := by cases ds <;> simp_all
    subst ds
    unfold shortCycles
    exact List.mem_flatMap.mpr ⟨a,List.mem_finRange a,List.mem_flatMap.mpr ⟨b,List.mem_finRange b,
      List.mem_flatMap.mpr ⟨c,List.mem_finRange c,List.mem_append.mpr (Or.inr
        (List.mem_map.mpr ⟨d,List.mem_finRange d,rfl⟩))⟩⟩⟩

def compatible (A : List Arc) (c : Cycle) : Bool :=
  (edges c).all (fun e => !(A.contains (e.2,e.1)))

def holds (O : Orient) (A : List Arc) : Prop := ∀ e ∈ A, O e.1 e.2=true

theorem compatible_of_directed {O : Orient} {A : List Arc} {c : Cycle}
    (ht : Tournament O) (ha : holds O A) (hd : directed O c=true)
    (hn : ∀ e ∈ edges c, e.1≠e.2) : compatible A c=true := by
  apply List.all_eq_true.mpr
  intro e he
  have h := List.all_eq_true.mp hd e he
  by_cases hr : (e.2,e.1)∈A
  · have hrev := ha (e.2,e.1) hr
    have ht' := ht e.1 e.2 (hn e he)
    simp [h,hrev] at ht'
  · simp [hr]

theorem short_nodup_edges {c : Cycle} (hc : c.length=3 ∨ c.length=4) (hn : c.Nodup) :
    ∀ e ∈ edges c, e.1≠e.2 := by
  rcases c with _ | ⟨a,c⟩
  · simp at hc
  rcases c with _ | ⟨b,c⟩
  · simp at hc
  rcases c with _ | ⟨c,cs⟩
  · simp at hc
  have h : cs.length=0 ∨ cs.length=1 := by simp only [List.length_cons] at hc; omega
  rcases cs with _ | ⟨d,ds⟩
  · simp [edges,List.nodup_cons] at *
    tauto
  · have hz : ds=[] := by cases ds <;> simp_all
    subst ds
    simp [edges,List.nodup_cons] at *
    tauto


def shortCyclesAt (i : V) : List Cycle :=
  (List.finRange 8).flatMap (fun b => (List.finRange 8).flatMap (fun c => [[i,b,c]] ++
      (List.finRange 8).map (fun d => [i,b,c,d])))

theorem mem_at3 (i b c : V) : [i,b,c]∈shortCyclesAt i :=
  List.mem_flatMap.mpr ⟨b,List.mem_finRange b,List.mem_flatMap.mpr
    ⟨c,List.mem_finRange c,List.mem_append.mpr (Or.inl (by simp))⟩⟩

theorem mem_at4 (i b c d : V) : [i,b,c,d]∈shortCyclesAt i :=
  List.mem_flatMap.mpr ⟨b,List.mem_finRange b,List.mem_flatMap.mpr
    ⟨c,List.mem_finRange c,List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨d,List.mem_finRange d,rfl⟩))⟩⟩

theorem rotate_to_i (i : V) (c : Cycle) (hc : c.length=3 ∨ c.length=4) (hi : i∈c) :
    ∃ c' ∈ shortCyclesAt i, c.Perm c' ∧ (edges c).Perm (edges c') := by
  rcases hc with h3 | h4
  · obtain ⟨a,b,c,rfl⟩ := List.length_eq_three.mp h3
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hi
    rcases hi with rfl | rfl | rfl
    · exact ⟨_,mem_at3 _ _ _,List.Perm.refl _,List.Perm.refl _⟩
    · refine ⟨_,mem_at3 i c a,?_,?_⟩
      · exact List.perm_append_comm (l₁:=[a]) (l₂:=[i,c])
      · exact List.perm_append_comm (l₁:=[(a,i)]) (l₂:=[(i,c),(c,a)])
    · refine ⟨_,mem_at3 i a b,?_,?_⟩
      · exact List.perm_append_comm (l₁:=[a,b]) (l₂:=[i])
      · exact List.perm_append_comm (l₁:=[(a,b),(b,i)]) (l₂:=[(i,a)])
  · obtain ⟨a,b,c,d,rfl⟩ := List.length_eq_four.mp h4
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hi
    rcases hi with rfl | rfl | rfl | rfl
    · exact ⟨_,mem_at4 _ _ _ _,List.Perm.refl _,List.Perm.refl _⟩
    · refine ⟨_,mem_at4 i c d a,?_,?_⟩
      · exact List.perm_append_comm (l₁:=[a]) (l₂:=[i,c,d])
      · exact List.perm_append_comm (l₁:=[(a,i)]) (l₂:=[(i,c),(c,d),(d,a)])
    · refine ⟨_,mem_at4 i d a b,?_,?_⟩
      · exact List.perm_append_comm (l₁:=[a,b]) (l₂:=[i,d])
      · exact List.perm_append_comm (l₁:=[(a,b),(b,i)]) (l₂:=[(i,d),(d,a)])
    · refine ⟨_,mem_at4 i a b c,?_,?_⟩
      · exact List.perm_append_comm (l₁:=[a,b,c]) (l₂:=[i])
      · exact List.perm_append_comm (l₁:=[(a,b),(b,c),(c,i)]) (l₂:=[(i,a)])

theorem weight_perm {a b : Cycle} (h : (edges a).Perm (edges b)) : weight a=weight b := by
  unfold weight
  exact h.foldl_eq' (by intros; omega) 0

theorem tight_perm {i j : V} {a b : Cycle} (hp : a.Perm b) (he : (edges a).Perm (edges b)) :
    tight i j a=true ↔ tight i j b=true := by
  simp only [tight,Bool.and_eq_true,decide_eq_true_eq,List.contains_iff_mem]
  rw [hp.mem_iff,hp.mem_iff,hp.nodup_iff,weight_perm he]

theorem all_edges_perm {a b : Cycle} (he : (edges a).Perm (edges b)) (pred : Arc → Bool) :
    (edges a).all pred=true ↔ (edges b).all pred=true := by
  simp only [List.all_eq_true]
  exact ⟨fun h e he' => h e (he.mem_iff.mpr he'),fun h e he' => h e (he.mem_iff.mp he')⟩

def stepCheck (A : List Arc) (i j : V) (want : Cycle) : Bool :=
  (shortCyclesAt i).all (fun c =>
    if tight i j c && compatible A c then (edges want).all (fun e => (edges c).contains e) else true)

def impossibleCheck (A : List Arc) (i j : V) : Bool :=
  (shortCyclesAt i).all (fun c => !(tight i j c && compatible A c))

def Short (O : Orient) (i j : V) : Prop :=
  ∃ c : Cycle, (c.length=3 ∨ c.length=4) ∧ tight i j c=true ∧ directed O c=true

theorem force_step {O : Orient} {A : List Arc} {i j : V} {want : Cycle}
    (ht : Tournament O) (ha : holds O A) (hs : Short O i j) (hc : stepCheck A i j want=true) :
    holds O (A++edges want) := by
  obtain ⟨c,hl,hb,hd⟩ := hs
  have hn : c.Nodup := by
    unfold tight at hb
    simp only [Bool.and_eq_true,decide_eq_true_eq] at hb
    exact hb.1.2
  have hcompat := compatible_of_directed ht ha hd (short_nodup_edges hl hn)
  have hi : i∈c := by unfold tight at hb; simp only [Bool.and_eq_true,List.contains_iff_mem] at hb; exact hb.1.1.1
  obtain ⟨c',hm,hperm,heperm⟩ := rotate_to_i i c hl hi
  have ht' := (tight_perm hperm heperm).mp hb
  have hc' : compatible A c'=true := (all_edges_perm heperm _).mp hcompat
  have h := List.all_eq_true.mp hc c' hm
  simp only [ht',hc',Bool.and_self,if_true] at h
  intro e he
  rcases List.mem_append.mp he with he | he
  · exact ha e he
  · have hmem := List.contains_iff_mem.mp (List.all_eq_true.mp h e he)
    exact List.all_eq_true.mp hd e (heperm.mem_iff.mpr hmem)

theorem impossible_step {O : Orient} {A : List Arc} {i j : V}
    (ht : Tournament O) (ha : holds O A) (hs : Short O i j) (hc : impossibleCheck A i j=true) : False := by
  obtain ⟨c,hl,hb,hd⟩ := hs
  have hn : c.Nodup := by
    unfold tight at hb
    simp only [Bool.and_eq_true,decide_eq_true_eq] at hb
    exact hb.1.2
  have hcompat := compatible_of_directed ht ha hd (short_nodup_edges hl hn)
  have hi : i∈c := by unfold tight at hb; simp only [Bool.and_eq_true,List.contains_iff_mem] at hb; exact hb.1.1.1
  obtain ⟨c',hm,hperm,heperm⟩ := rotate_to_i i c hl hi
  have ht' := (tight_perm hperm heperm).mp hb
  have hc' : compatible A c'=true := (all_edges_perm heperm _).mp hcompat
  have h := List.all_eq_true.mp hc c' hm
  simp [ht',hc'] at h




def revOrient (O : Orient) : Orient := fun i j => O j i

theorem rev_tournament {O : Orient} (ht : Tournament O) : Tournament (revOrient O) := by
  intro i j h
  exact ht j i h.symm

theorem reverse_short {O : Orient} {i j : V} (hs : Short O i j) : Short (revOrient O) i j := by
  obtain ⟨c,hc,ht,hd⟩ := hs
  refine ⟨c.reverse,by simpa using hc,?_,?_⟩
  · unfold tight at *
    rw [List.contains_reverse,List.contains_reverse]
    simp only [Bool.and_eq_true,decide_eq_true_eq] at ht ⊢
    rw [show c.reverse.Nodup ↔ c.Nodup by simp]
    have hw : weight c.reverse = weight c := by
      rcases c with _ | ⟨a,c⟩
      · simp at hc
      rcases c with _ | ⟨b,c⟩
      · simp at hc
      rcases c with _ | ⟨c,cs⟩
      · simp at hc
      have h : cs.length=0 ∨ cs.length=1 := by simp only [List.length_cons] at hc; omega
      rcases cs with _ | ⟨d,ds⟩
      · simp [weight,edges,dist_comm]
        omega
      · have hz : ds=[] := by cases ds <;> simp_all
        subst ds
        simp [weight,edges,dist_comm]
        omega
    rw [hw]
    exact ht
  · rcases c with _ | ⟨a,c⟩
    · simp at hc
    rcases c with _ | ⟨b,c⟩
    · simp at hc
    rcases c with _ | ⟨c,cs⟩
    · simp at hc
    have h : cs.length=0 ∨ cs.length=1 := by simp only [List.length_cons] at hc; omega
    rcases cs with _ | ⟨d,ds⟩
    · simp [directed,edges,revOrient,Bool.and_eq_true] at *
      tauto
    · have hz : ds=[] := by cases ds <;> simp_all
      subst ds
      simp [directed,edges,revOrient,Bool.and_eq_true] at *
      tauto


def A0 : List Arc := [(4,5)]
def A1 : List Arc := A0++edges [4,5,7]
theorem cert1 : stepCheck A0 4 5 [4,5,7]=true := by decide
def A2 : List Arc := A1++edges [0,7,4]
theorem cert2 : stepCheck A1 0 4 [0,7,4]=true := by decide
def A3 : List Arc := A2++edges [0,5,7,4]
theorem cert3 : stepCheck A2 0 5 [0,5,7,4]=true := by decide
def A4 : List Arc := A3++edges [1,5,7]
theorem cert4 : stepCheck A3 1 7 [1,5,7]=true := by decide
def A5 : List Arc := A4++edges [1,5,7,4]
theorem cert5 : stepCheck A4 1 4 [1,5,7,4]=true := by decide
def A6 : List Arc := A5++edges [2,5,7]
theorem cert6 : stepCheck A5 2 5 [2,5,7]=true := by decide
def A7 : List Arc := A6++edges [2,5,7,4]
theorem cert7 : stepCheck A6 2 4 [2,5,7,4]=true := by decide
def A8 : List Arc := A7++edges [0,7,2]
theorem cert8 : stepCheck A7 0 2 [0,7,2]=true := by decide
def A9 : List Arc := A8++edges [0,6,2]
theorem cert9 : stepCheck A8 0 6 [0,6,2]=true := by decide
def A10 : List Arc := A9++edges [2,3,6]
theorem cert10 : stepCheck A9 2 3 [2,3,6]=true := by decide
def A11 : List Arc := A10++edges [1,3,6]
theorem cert11 : stepCheck A10 1 3 [1,3,6]=true := by decide
def A12 : List Arc := A11++edges [0,1,3]
theorem cert12 : stepCheck A11 0 3 [0,1,3]=true := by decide
def A13 : List Arc := A12++edges [0,1,2]
theorem cert13 : stepCheck A12 0 1 [0,1,2]=true := by decide
theorem certImpossible : impossibleCheck A13 1 2=true := by decide

def AllShort (O : Orient) : Prop := ∀ i j : V, i<j → Short O i j

theorem noShortFixed {O : Orient} (ht : Tournament O) (hs : AllShort O) (h45 : O 4 5=true) : False := by
  have h0 : holds O A0 := by intro e he; simp [A0] at he; subst e; exact h45
  have h1 : holds O A1 := force_step ht h0 (hs 4 5 (by decide)) cert1
  have h2 : holds O A2 := force_step ht h1 (hs 0 4 (by decide)) cert2
  have h3 : holds O A3 := force_step ht h2 (hs 0 5 (by decide)) cert3
  have h4 : holds O A4 := force_step ht h3 (hs 1 7 (by decide)) cert4
  have h5 : holds O A5 := force_step ht h4 (hs 1 4 (by decide)) cert5
  have h6 : holds O A6 := force_step ht h5 (hs 2 5 (by decide)) cert6
  have h7 : holds O A7 := force_step ht h6 (hs 2 4 (by decide)) cert7
  have h8 : holds O A8 := force_step ht h7 (hs 0 2 (by decide)) cert8
  have h9 : holds O A9 := force_step ht h8 (hs 0 6 (by decide)) cert9
  have h10 : holds O A10 := force_step ht h9 (hs 2 3 (by decide)) cert10
  have h11 : holds O A11 := force_step ht h10 (hs 1 3 (by decide)) cert11
  have h12 : holds O A12 := force_step ht h11 (hs 0 3 (by decide)) cert12
  have h13 : holds O A13 := force_step ht h12 (hs 0 1 (by decide)) cert13
  exact impossible_step ht h13 (hs 1 2 (by decide)) certImpossible

theorem noAllShort {O : Orient} (ht : Tournament O) (hs : AllShort O) : False := by
  by_cases h : O 4 5=true
  · exact noShortFixed ht hs h
  · have hr : O 5 4=true := by
      have hh := ht 5 4 (by decide)
      have hf : O 4 5=false := Bool.eq_false_iff.mpr h
      simp [hf] at hh
      exact hh
    exact noShortFixed (rev_tournament ht) (fun i j hij => reverse_short (hs i j hij)) hr

def witnessArcs : List Arc := [(0,1),(2,0),(3,0),(4,0),(0,5),(0,6),(0,7),(2,1),(1,3),(4,1),(1,5),(6,1),(7,1),(2,3),(4,2),(2,5),(6,2),(7,2),(4,3),(5,3),(3,6),(7,3),(4,5),(6,4),(7,4),(5,6),(5,7),(7,6)]
def witness : Orient := fun i j => witnessArcs.contains (i,j)

theorem witness_tournament : Tournament witness := by
  unfold Tournament
  decide

def witnessCycle (i j : V) : Cycle :=
  match i.val,j.val with
  | 0,1 => [0,1,5,7,4]
  | 0,2 => [0,7,2]
  | 0,3 => [0,1,3]
  | 0,4 => [0,7,4]
  | 0,5 => [0,5,7,4]
  | 0,6 => [0,6,2]
  | 0,7 => [0,7,4]
  | 1,2 => [1,3,6,2]
  | 1,3 => [1,3,6]
  | 1,4 => [1,5,7,4]
  | 1,5 => [1,5,7]
  | 1,6 => [1,3,6]
  | 1,7 => [1,5,7]
  | 2,3 => [2,3,6]
  | 2,4 => [2,5,7,4]
  | 2,5 => [2,5,7]
  | 2,6 => [2,3,6]
  | 2,7 => [2,5,7]
  | 3,4 => [3,6,4]
  | 3,5 => [2,5,3,6]
  | 3,6 => [1,3,6]
  | 3,7 => [2,5,7,3,6]
  | 4,5 => [4,5,7]
  | 4,6 => [4,5,6]
  | 4,7 => [4,5,7]
  | 5,6 => [2,5,6]
  | 5,7 => [4,5,7]
  | 6,7 => [2,5,7,6]
  | _,_ => []

def expectedT (i j : V) : ℕ :=
  match i.val,j.val with
  | 0,1 => 30
  | 0,2 => 24
  | 0,3 => 32
  | 0,4 => 12
  | 0,5 => 14
  | 0,6 => 28
  | 0,7 => 12
  | 1,2 => 20
  | 1,3 => 16
  | 1,4 => 26
  | 1,5 => 24
  | 1,6 => 16
  | 1,7 => 24
  | 2,3 => 18
  | 2,4 => 16
  | 2,5 => 14
  | 2,6 => 18
  | 2,7 => 14
  | 3,4 => 34
  | 3,5 => 30
  | 3,6 => 16
  | 3,7 => 32
  | 4,5 => 4
  | 4,6 => 26
  | 4,7 => 4
  | 5,6 => 22
  | 5,7 => 4
  | 6,7 => 24
  | _,_ => 0

theorem triangle_table : ∀ i j : V, i<j → triMin i j=expectedT i j := by decide

theorem actual_triangle_min : ∀ i j : V, i≠j →
    (thirdValues i j).min? = some (triMin i j) := by decide

theorem triangle_min_spec (i j : V) (hij : i≠j) :
    triMin i j ∈ thirdValues i j ∧ ∀ b ∈ thirdValues i j, triMin i j≤b :=
  List.min?_eq_some_iff.mp (actual_triangle_min i j hij)

theorem actual_witness : ∀ i j : V, i<j →
    let c := witnessCycle i j
    c.Nodup ∧ i∈c ∧ j∈c ∧ 3≤c.length ∧ c.length≤8 ∧
    directed witness c=true ∧ weight c=triMin i j := by decide

theorem exact_finite_counterexample :
    (∃ O : Orient, Tournament O ∧ ∀ i j : V, i<j →
      ∃ c : Cycle, c.Nodup ∧ i∈c ∧ j∈c ∧ 3≤c.length ∧ c.length≤8 ∧
        directed O c=true ∧ weight c=triMin i j) ∧
    ¬ ∃ O : Orient, Tournament O ∧ AllShort O := by
  constructor
  · refine ⟨witness,witness_tournament,?_⟩
    intro i j h
    exact ⟨witnessCycle i j,actual_witness i j h⟩
  · rintro ⟨O,ht,hs⟩
    exact noAllShort ht hs

end BhoreShortCycle

#print axioms BhoreShortCycle.ndist_triangle
#print axioms BhoreShortCycle.dist_comm
#print axioms BhoreShortCycle.dist_triangle
#print axioms BhoreShortCycle.point_injective
#print axioms BhoreShortCycle.short_mem
#print axioms BhoreShortCycle.compatible_of_directed
#print axioms BhoreShortCycle.short_nodup_edges
#print axioms BhoreShortCycle.mem_at3
#print axioms BhoreShortCycle.mem_at4
#print axioms BhoreShortCycle.rotate_to_i
#print axioms BhoreShortCycle.weight_perm
#print axioms BhoreShortCycle.tight_perm
#print axioms BhoreShortCycle.all_edges_perm
#print axioms BhoreShortCycle.force_step
#print axioms BhoreShortCycle.impossible_step
#print axioms BhoreShortCycle.rev_tournament
#print axioms BhoreShortCycle.reverse_short
#print axioms BhoreShortCycle.cert1
#print axioms BhoreShortCycle.cert2
#print axioms BhoreShortCycle.cert3
#print axioms BhoreShortCycle.cert4
#print axioms BhoreShortCycle.cert5
#print axioms BhoreShortCycle.cert6
#print axioms BhoreShortCycle.cert7
#print axioms BhoreShortCycle.cert8
#print axioms BhoreShortCycle.cert9
#print axioms BhoreShortCycle.cert10
#print axioms BhoreShortCycle.cert11
#print axioms BhoreShortCycle.cert12
#print axioms BhoreShortCycle.cert13
#print axioms BhoreShortCycle.certImpossible
#print axioms BhoreShortCycle.noShortFixed
#print axioms BhoreShortCycle.noAllShort
#print axioms BhoreShortCycle.witness_tournament
#print axioms BhoreShortCycle.triangle_table
#print axioms BhoreShortCycle.actual_triangle_min
#print axioms BhoreShortCycle.triangle_min_spec
#print axioms BhoreShortCycle.actual_witness
#print axioms BhoreShortCycle.exact_finite_counterexample
