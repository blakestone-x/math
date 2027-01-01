import Scan
open scoped BigOperators
namespace SimultaneousUCT
variable {V D : Type*} [Fintype V] [DecidableEq V] [DecidableEq D]
def exactActive (R : Repr V D) (S : Finset V) (t : ℤ) (s : FullState V (Finset D)) : Prop :=
  ∀ L : Finset D,∀ v : V, v∈(s L).map Prod.fst ↔ v∈S ∧ Active R t v ∧ R.lab v=L
def assignedTypes (R : Repr V D) (C : Finset V) (t : ℤ) (F : Finset (Finset D)) : Prop :=
  ∀ v, v∈C ↔ Active R t v ∧ R.lab v∈F
omit [Fintype V] [DecidableEq V] [DecidableEq D] in
theorem sorted_vertex_nodup (r : V→ℤ) (s : FullType V) (h : sorted r s) : (s.map Prod.fst).Nodup := by
  change List.Pairwise (fun a b : V=>a≠b) _
  rw [List.pairwise_map]
  apply h.imp
  intro a b hab he
  change a.1=b.1 at he
  rw [he] at hab
  exact (lt_irrefl _) hab
omit [Fintype V] [DecidableEq D] in
theorem exact_clique_intersection_count (R : Repr V D) (S C : Finset V) (t : ℤ) (F : Finset (Finset D))
    (s : FullState V (Finset D)) (hs : exactActive R S t s)
    (hF : assignedTypes R C t F) (hInv : stateInvariant R.r s) :
    (S∩C).card = ∑ L∈F,(s L).length := by
  let B := fun L : Finset D=>(s L |>.map Prod.fst).toFinset
  have hEq : S∩C=F.biUnion B := by
    ext v
    simp only [Finset.mem_inter,Finset.mem_biUnion,B,List.mem_toFinset]
    constructor
    · rintro ⟨hv,hvC⟩
      obtain ⟨ha,hF'⟩ := (hF v).mp hvC
      exact ⟨R.lab v,hF',(hs (R.lab v) v).mpr ⟨hv,ha,rfl⟩⟩
    · rintro ⟨L,hL,hv⟩
      obtain ⟨hS',ha,he⟩ := (hs L v).mp hv
      exact ⟨hS',(hF v).mpr ⟨ha,he.symm ▸ hL⟩⟩
  rw [hEq,Finset.card_biUnion]
  · apply Finset.sum_congr rfl
    intro L _
    rw [List.toFinset_card_of_nodup (sorted_vertex_nodup R.r (s L) (hInv L).1),List.length_map]
  · intro L hL M hM hne
    change Disjoint (B L) (B M)
    rw [Finset.disjoint_left]
    intro v hvL hvM
    have hL' := (hs L v).mp (List.mem_toFinset.mp hvL)
    have hM' := (hs M v).mp (List.mem_toFinset.mp hvM)
    exact hne (hL'.2.2.symm.trans hM'.2.2)
omit [Fintype V] [DecidableEq D] in
theorem exact_clique_capped_count (R : Repr V D) (S C : Finset V) (t : ℤ) (F : Finset (Finset D))
    (s : FullState V (Finset D)) (hs : exactActive R S t s)
    (hF : assignedTypes R C t F) (hInv : stateInvariant R.r s) :
    min 2 (S∩C).card=min 2 (∑ L∈F,cap (compressState s L)) := by
  rw [exact_clique_intersection_count R S C t F s hs hF hInv,cap_sum_eq F s]
omit [Fintype V] [DecidableEq D] in
theorem selected_start_guard (R : Repr V D) (time : Finset V→ℤ) (ha : Assignment R time)
    (S : Finset V) (hS : MinHits R S) (v : V) (hv : v∈S)
    (s : FullType V)
    (hs : ∀ a∈s, a.1∈S ∧ R.l a.1<R.l v ∧ R.l v<R.r a.1 ∧ R.lab a.1=R.lab v)
    (hw : ∀ a∈s, (∃ C,MaxClique R C ∧ Private S C a.1 ∧ time C<R.l v)→a.2=true) :
    ∃ s',fullSelect R.r v s=some s' := by
  cases s with
  | nil => exact ⟨_,rfl⟩
  | cons a rest =>
    obtain ⟨hS',hL,hR,hLab⟩ := hs a (by simp)
    obtain ⟨hr,hP⟩ := same_type_order R time ha S hS a.1 v hS' hv hL hR hLab
    exact ⟨(v,false)::a::rest,by simp [fullSelect,hr,hw a (by simp) hP]⟩
omit [Fintype V] [DecidableEq D] in
theorem selected_expiry_guard (R : Repr V D) (time : Finset V→ℤ) (ha : Assignment R time)
    (S : Finset V) (hS : MinHits R S) (v : V) (s : FullType V)
    (hs : ∀ a∈s,a.1∈S)
    (hw : ∀ a∈s,(∃ C,MaxClique R C ∧ Private S C a.1 ∧ time C<R.r v)→a.2=true) :
    ∃ s',fullExpire v s=some s' := by
  cases s with
  | nil => exact ⟨_,rfl⟩
  | cons a rest =>
    by_cases he : a.1=v
    · obtain ⟨C,hC,hP⟩ := minHits_private R S hS a.1 (hs a (by simp))
      have ht := (ha C hC a.1 hP.2.1).2
      rw [he] at ht
      have hb := hw a (by simp) ⟨C,hC,hP,ht⟩
      exact ⟨rest,by simp [fullExpire,he,hb]⟩
    · exact ⟨(a::rest).filter (fun b=>b.1≠v),by simp [fullExpire,he]⟩
end SimultaneousUCT
#print axioms SimultaneousUCT.exactActive
#print axioms SimultaneousUCT.assignedTypes
#print axioms SimultaneousUCT.sorted_vertex_nodup
#print axioms SimultaneousUCT.exact_clique_intersection_count
#print axioms SimultaneousUCT.exact_clique_capped_count
#print axioms SimultaneousUCT.selected_start_guard
#print axioms SimultaneousUCT.selected_expiry_guard
