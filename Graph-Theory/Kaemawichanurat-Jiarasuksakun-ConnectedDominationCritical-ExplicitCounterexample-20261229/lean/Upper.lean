import Base
import Mathlib.Algebra.Order.BigOperators.Group.Finset
namespace DomCrit
open Finset SimpleGraph Kind

def endpoint : Bool→Kind | false=>c | true=>d
def arm : Bool→Kind | false=>a | true=>b

theorem C_endpoint (t:Bool):IsC (endpoint t):=by cases t <;> trivial
theorem I_arm (t:Bool):IsI (arm t):=by cases t <;> trivial
theorem endpoint_ne_arm (s t:Bool):endpoint s≠arm t:=by cases s <;> cases t <;> decide
theorem endpoint_ne_x (s:Bool):endpoint s≠x:=by cases s <;> decide
theorem arm_ne_x (s:Bool):arm s≠x:=by cases s <;> decide
theorem endpoint_flip_ne (s:Bool):endpoint (!s)≠endpoint s:=by cases s <;> decide
theorem arm_flip_ne (s:Bool):arm (!s)≠arm s:=by cases s <;> decide
theorem kind_cases (s:Bool) (k:Kind):k=endpoint s∨k=endpoint (!s)∨k=arm s∨k=arm (!s)∨k=x:=by
  cases s <;> cases k <;> decide

theorem base_end_arm {r:ℕ} (i:Fin r) (s:Bool):(base r).Adj (i,endpoint s) (i,arm s):=by
  cases s <;> simp [base,endpoint,arm,IsC,Local]
theorem base_arm_x {r:ℕ} (i:Fin r) (s:Bool):(base r).Adj (i,arm s) (i,x):=by
  cases s <;> simp [base,arm,IsC,Local]

def ends {r:ℕ} (s:Fin r→Bool):Finset (V r):=univ.image (fun i=>(i,endpoint (s i)))
def arms {r:ℕ} (s:Fin r→Bool):Finset (V r):=univ.image (fun i=>(i,arm (s i)))
def mids {r:ℕ} (T:Finset (Fin r)):Finset (V r):=T.image (fun i=>(i,x))
def selected {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)):Finset (V r):=ends s ∪ arms s ∪ mids T

theorem end_mem {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)) (i:Fin r):(i,endpoint (s i))∈selected s T:=by
  simp [selected,ends]
theorem arm_mem {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)) (i:Fin r):(i,arm (s i))∈selected s T:=by
  simp [selected,arms]
theorem mid_mem {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)) (i:Fin r) (hi:i∈T):(i,x)∈selected s T:=by
  simp [selected,mids,hi]
theorem selected_cases {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)) {v:V r} (h:v∈selected s T):
    (∃ i,v=(i,endpoint (s i)))∨(∃ i,v=(i,arm (s i)))∨(∃ i∈T,v=(i,x)):=by
  rcases mem_union.mp h with h|h
  · rcases mem_union.mp h with h|h
    · obtain ⟨i,_,hi⟩:=mem_image.mp h
      exact Or.inl ⟨i,hi.symm⟩
    · obtain ⟨i,_,hi⟩:=mem_image.mp h
      exact Or.inr (Or.inl ⟨i,hi.symm⟩)
  · obtain ⟨i,hi,hv⟩:=mem_image.mp h
    exact Or.inr (Or.inr ⟨i,hi,hv.symm⟩)

theorem ends_card {r:ℕ} (s:Fin r→Bool):(ends s).card=r:=by
  unfold ends
  rw [card_image_of_injective]
  · simp
  · intro i j he; exact congrArg Prod.fst he

theorem arms_card {r:ℕ} (s:Fin r→Bool):(arms s).card=r:=by
  unfold arms
  rw [card_image_of_injective]
  · simp
  · intro i j he; exact congrArg Prod.fst he

theorem mids_card {r:ℕ} (T:Finset (Fin r)):(mids T).card=T.card:=by
  unfold mids
  rw [card_image_of_injective]
  intro i j he; exact congrArg Prod.fst he

theorem ends_arms_disj {r:ℕ} (s:Fin r→Bool):Disjoint (ends s) (arms s):=by
  rw [Finset.disjoint_left]
  intro v hv hw
  simp [ends] at hv; simp [arms] at hw
  obtain ⟨i,hi⟩:=hv
  obtain ⟨j,hj⟩:=hw
  exact endpoint_ne_arm _ _ (congrArg Prod.snd (hi.trans hj.symm))

theorem ends_mids_disj {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)):Disjoint (ends s) (mids T):=by
  rw [Finset.disjoint_left]
  intro v hv hw
  simp [ends] at hv; simp [mids] at hw
  obtain ⟨i,hi⟩:=hv
  obtain ⟨j,_,hj⟩:=hw
  exact endpoint_ne_x _ (congrArg Prod.snd (hi.trans hj.symm))

theorem arms_mids_disj {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)):Disjoint (arms s) (mids T):=by
  rw [Finset.disjoint_left]
  intro v hv hw
  simp [arms] at hv; simp [mids] at hw
  obtain ⟨i,hi⟩:=hv
  obtain ⟨j,_,hj⟩:=hw
  exact arm_ne_x _ (congrArg Prod.snd (hi.trans hj.symm))

theorem selected_card {r:ℕ} (s:Fin r→Bool) (T:Finset (Fin r)):
    (selected s T).card=2*r+T.card:=by
  unfold selected
  rw [card_union_of_disjoint (disjoint_union_left.mpr ⟨ends_mids_disj s T,arms_mids_disj s T⟩),
    card_union_of_disjoint (ends_arms_disj s),ends_card,arms_card,mids_card]
  omega

theorem selected_connected {r:ℕ} (i0:Fin r) (s:Fin r→Bool) (T:Finset (Fin r))
    {H:SimpleGraph (V r)} (hle:base r≤H):
    (H.induce (selected s T:Set (V r))).Connected:=by
  let root:V r := (i0,endpoint (s i0))
  let D:=selected s T
  have hroot:root∈D:=end_mem s T i0
  apply conn_from_root root hroot
  have reachEnd (i:Fin r): (H.induce (D:Set (V r))).Reachable ⟨root,hroot⟩ ⟨(i,endpoint (s i)),end_mem s T i⟩:=by
    by_cases he:root=(i,endpoint (s i))
    · have hh : (⟨root,hroot⟩ : (D:Set (V r)))=⟨(i,endpoint (s i)),end_mem s T i⟩:=Subtype.ext he
      rw [hh]
    · exact induced_adj_reach hroot (end_mem s T i) (hle (base_clique (C_endpoint _) (C_endpoint _) he))
  have reachArm (i:Fin r): (H.induce (D:Set (V r))).Reachable ⟨root,hroot⟩ ⟨(i,arm (s i)),arm_mem s T i⟩:=
    (reachEnd i).trans (induced_adj_reach (end_mem s T i) (arm_mem s T i) (hle (base_end_arm i (s i))))
  intro v hv
  rcases selected_cases s T hv with ⟨i,hi⟩|⟨i,hi⟩|⟨i,hi,hv'⟩
  · subst v; exact reachEnd i
  · subst v; exact reachArm i
  · subst v
    exact (reachArm i).trans (induced_adj_reach (arm_mem s T i) (mid_mem s T i hi) (hle (base_arm_x i (s i))))

theorem selected_CD {r:ℕ} (i0:Fin r) (s:Fin r→Bool) (T:Finset (Fin r))
    {H:SimpleGraph (V r)} (hle:base r≤H)
    (hmiss:∀ i:Fin r,i∉T→∃ v∈selected s T,H.Adj (i,arm (!(s i))) v):
    CD H (selected s T):=by
  refine ⟨selected_connected i0 s T hle,?_⟩
  rintro ⟨i,k⟩
  rcases kind_cases (s i) k with rfl|rfl|rfl|rfl|rfl
  · exact Or.inl (end_mem s T i)
  · refine Or.inr ⟨(i,endpoint (s i)),end_mem s T i,hle (base_clique (C_endpoint _) (C_endpoint _) ?_)⟩
    intro he; exact endpoint_flip_ne _ (congrArg Prod.snd he)
  · exact Or.inl (arm_mem s T i)
  · by_cases hi:i∈T
    · exact Or.inr ⟨(i,x),mid_mem s T i hi,hle (base_arm_x i _)⟩
    · exact Or.inr (hmiss i hi)
  · exact Or.inr ⟨(i,arm (s i)),arm_mem s T i,hle ((base_arm_x i _).symm)⟩

theorem base_CD_upper {r:ℕ} (hr:0<r):∃ D:Finset (V r),CD (base r) D∧D.card=3*r:=by
  let i:Fin r:=⟨0,hr⟩
  refine ⟨selected (fun _=>false) univ,selected_CD i _ _ le_rfl (by simp),?_⟩
  simp [selected_card]
  omega

end DomCrit

#print axioms DomCrit.C_endpoint
#print axioms DomCrit.I_arm
#print axioms DomCrit.endpoint_ne_arm
#print axioms DomCrit.endpoint_ne_x
#print axioms DomCrit.arm_ne_x
#print axioms DomCrit.endpoint_flip_ne
#print axioms DomCrit.arm_flip_ne
#print axioms DomCrit.kind_cases
#print axioms DomCrit.base_end_arm
#print axioms DomCrit.base_arm_x
#print axioms DomCrit.end_mem
#print axioms DomCrit.arm_mem
#print axioms DomCrit.mid_mem
#print axioms DomCrit.selected_cases
#print axioms DomCrit.ends_card
#print axioms DomCrit.arms_card
#print axioms DomCrit.mids_card
#print axioms DomCrit.ends_arms_disj
#print axioms DomCrit.ends_mids_disj
#print axioms DomCrit.arms_mids_disj
#print axioms DomCrit.selected_card
#print axioms DomCrit.selected_connected
#print axioms DomCrit.selected_CD
#print axioms DomCrit.base_CD_upper
