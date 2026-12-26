import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

open scoped BigOperators
namespace CliqueCover
set_option linter.unusedSectionVars false
variable {V W I : Type*} [DecidableEq V] [DecidableEq W] [DecidableEq I]
variable (G : SimpleGraph V) (H : SimpleGraph W)

def clique {X : Type*} (K : SimpleGraph X) (C : Finset X) : Prop :=
  ∀ x∈C, ∀ y∈C, x≠y → K.Adj x y

structure Cover (f : V→W) : Prop where
  surjective : Function.Surjective f
  map_adj : ∀ {x y}, G.Adj x y → H.Adj (f x) (f y)
  local_injective : ∀ {v x y}, G.Adj v x → G.Adj v y → f x=f y → x=y
  local_surjective : ∀ {v w}, H.Adj (f v) w → ∃ z, G.Adj v z ∧ f z=w

variable {G H}
theorem cover_clique_image (f : V→W) (h : Cover G H f) (C : Finset V) (hc : clique G C) :
    clique H (C.image f) ∧ (C.image f).card=C.card := by
  constructor
  · intro a ha b hb hab
    obtain ⟨x,hx,rfl⟩:=Finset.mem_image.mp ha
    obtain ⟨y,hy,rfl⟩:=Finset.mem_image.mp hb
    exact h.map_adj (hc x hx y hy (fun hz=>hab (congrArg f hz)))
  · apply Finset.card_image_of_injOn
    intro x hx y hy hxy
    by_contra hn
    exact H.irrefl (hxy ▸ h.map_adj (hc x hx y hy hn))

def cross (F : I→Finset V) (i j : I) : Prop :=
  ∃ x∈F i, ∃ y∈F j, G.Adj x y

structure Fibers (F : I→Finset V) (L : ℕ) : Prop where
  size : ∀ i,(F i).card=L
  isClique : ∀ i,clique G (F i)
  covers : ∀ x,∃ i,x∈F i
  disjoint : ∀ {i j},i≠j → Disjoint (F i) (F j)
  two_neighbors : ∀ {i j},i≠j → cross (G:=G) F i j → ∀ y∈F j,
    ∃ a∈F i,∃ b∈F i, a≠b ∧ G.Adj y a ∧ G.Adj y b

theorem adjacent_fiber_images_disjoint (f : V→W) (h : Cover G H f)
    (F : I→Finset V) (L : ℕ) (hf : Fibers (G:=G) F L)
    (i j : I) (hij : i≠j) (hc : cross (G:=G) F i j) :
    Disjoint ((F i).image f) ((F j).image f) := by
  apply Finset.disjoint_left.mpr
  intro u hu1 hu2
  obtain ⟨x,hx,hx'⟩:=Finset.mem_image.mp hu1
  obtain ⟨y,hy,hy'⟩:=Finset.mem_image.mp hu2
  have hxy : f x=f y := hx'.trans hy'.symm
  have hneq : x≠y := by
    intro he
    subst y
    exact (Finset.disjoint_left.mp (hf.disjoint hij)) hx hy
  obtain ⟨a,ha,b,hb,hab,hya,hyb⟩:=hf.two_neighbors hij hc y hy
  have exists_z : ∃ z∈F i, z≠x ∧ G.Adj y z := by
    by_cases he : a=x
    · exact ⟨b,hb,fun hbx=>hab (he.trans hbx.symm),hyb⟩
    · exact ⟨a,ha,he,hya⟩
  obtain ⟨z,hz,hzx,hyz⟩:=exists_z
  have hz_x : G.Adj z x := hf.isClique i z hz x hx hzx
  exact hneq (h.local_injective hz_x (G.symm hyz) hxy)

def closedDegreeBound (H : SimpleGraph W) (n : ℕ) : Prop :=
  ∀ v, ∃ N : Finset W,N.card≤n ∧
    ∀ w, w=v ∨ H.Adj v w → w∈N

theorem large_cliques_overlap (L d : ℕ) (hd : closedDegreeBound H (L+d))
    (C Q : Finset W) (hc : clique H C) (hq : clique H Q)
    (hCs : C.card=L) (hQs : Q.card=L) (v : W) (hvC : v∈C) (hvQ : v∈Q) :
    L-d≤(C∩Q).card := by
  obtain ⟨N,hN,hCover⟩:=hd v
  have hsub : C∪Q⊆N := by
    intro w hw
    rcases Finset.mem_union.mp hw with hw|hw
    · by_cases h : w=v
      · exact hCover w (Or.inl h)
      · exact hCover w (Or.inr (hc v hvC w hw (Ne.symm h)))
    · by_cases h : w=v
      · exact hCover w (Or.inl h)
      · exact hCover w (Or.inr (hq v hvQ w hw (Ne.symm h)))
  have hh:=Finset.card_le_card hsub
  have he:=Finset.card_union_add_card_inter C Q
  omega

theorem canonical_image_clique (f : V→W) (h : Cover G H f)
    (F : I→Finset V) (L d : ℕ) (hf : Fibers (G:=G) F L)
    (hd : closedDegreeBound H (L+d)) (hL : 2*d<L)
    (i : I) (Q : Finset W) (hq : clique H Q) (hQs : Q.card=L)
    (v : W) (hv : v∈(F i).image f) (hvQ : v∈Q) :
    Q=(F i).image f := by
  let C := (F i).image f
  have hc := cover_clique_image f h (F i) (hf.isClique i)
  have hCs : C.card=L := hc.2.trans (hf.size i)
  have hC : clique H C := hc.1
  have hVC : v∈C := hv
  by_contra hn
  have hnon : ∃ w∈Q,w∉C := by
    by_contra! hh
    apply hn
    change Q=C at ⊢
    exact Finset.eq_of_subset_of_card_le hh (hCs.trans hQs.symm).le
  obtain ⟨w,hw,hwC⟩:=hnon
  have hvw : H.Adj v w := hq v hvQ w hw (fun he=>hwC (he ▸ hVC))
  obtain ⟨x,hx,hxv⟩:=Finset.mem_image.mp hv
  obtain ⟨y,hxy,hyw⟩:=h.local_surjective (hxv.symm ▸ hvw)
  obtain ⟨j,hyj⟩:=hf.covers y
  have hij : i≠j := by
    intro he
    subst j
    exact hwC (Finset.mem_image.mpr ⟨y,hyj,hyw⟩)
  have hcross : cross (G:=G) F i j := ⟨x,hx,y,hyj,hxy⟩
  let B := (F j).image f
  have hb := cover_clique_image f h (F j) (hf.isClique j)
  have hBs : B.card=L := hb.2.trans (hf.size j)
  have hwB : w∈B := Finset.mem_image.mpr ⟨y,hyj,hyw⟩
  have hdis : Disjoint C B := adjacent_fiber_images_disjoint f h F L hf i j hij hcross
  have hCQ := large_cliques_overlap L d hd C Q hC hq hCs hQs v hVC hvQ
  have hBQ := large_cliques_overlap L d hd B Q hb.1 hq hBs hQs w hwB hw
  have hdis2 : Disjoint (C∩Q) (B∩Q) := Finset.disjoint_left.mpr (by
    intro z hz1 hz2
    exact Finset.disjoint_left.mp hdis (Finset.mem_inter.mp hz1).1 (Finset.mem_inter.mp hz2).1)
  have hsub : (C∩Q)∪(B∩Q)⊆Q := by
    intro z hz
    rcases Finset.mem_union.mp hz with hz|hz
    · exact (Finset.mem_inter.mp hz).2
    · exact (Finset.mem_inter.mp hz).2
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_union_of_disjoint hdis2] at hcard
  omega

theorem canonical_unique_clique (f : V→W) (h : Cover G H f)
    (F : I→Finset V) (L d : ℕ) (hf : Fibers (G:=G) F L)
    (hd : closedDegreeBound H (L+d)) (hL : 2*d<L) (v : W) :
    ∃! C : Finset W, clique H C ∧ C.card=L ∧ v∈C := by
  obtain ⟨x,hx⟩:=h.surjective v
  obtain ⟨i,hi⟩:=hf.covers x
  have hv : v∈(F i).image f := Finset.mem_image.mpr ⟨x,hi,hx⟩
  have hC := cover_clique_image f h (F i) (hf.isClique i)
  refine ⟨(F i).image f,⟨hC.1,hC.2.trans (hf.size i),hv⟩,?_⟩
  intro Q hQ
  exact canonical_image_clique f h F L d hf hd hL i Q hQ.1 hQ.2.1 v hv hQ.2.2


def digitCode {m : ℕ} (a : Fin m→ℕ) : ℕ := ∑ i, 3^i.val*a i

theorem digitCode_succ {m : ℕ} (a : Fin (m+1)→ℕ) :
    digitCode a = a 0 + 3*digitCode (fun i : Fin m => a i.succ) := by
  unfold digitCode
  rw [Fin.sum_univ_succ,Finset.mul_sum]
  congr 1
  · simp
  · apply Finset.sum_congr rfl
    intro i _
    simp [pow_succ]
    ring

theorem digitCode_injective {m : ℕ} (a b : Fin m→ℕ)
    (ha : ∀ i,a i≤2) (hb : ∀ i,b i≤2) (h : digitCode a=digitCode b) : a=b := by
  induction m with
  | zero=>funext i; exact Fin.elim0 i
  | succ m ih=>
    rw [digitCode_succ,digitCode_succ] at h
    have h0 : a 0=b 0 := by
      have hc := congrArg (fun n : ℕ=>n%3) h
      have ha0:=ha 0
      have hb0:=hb 0
      omega
    have htail : digitCode (fun i : Fin m=>a i.succ)=digitCode (fun i : Fin m=>b i.succ) := by omega
    have he := ih _ _ (fun i=>ha i.succ) (fun i=>hb i.succ) htail
    funext i
    refine Fin.cases h0 ?_ i
    intro j
    exact congrFun he j

noncomputable section
open Classical
variable [DecidableRel G.Adj] [DecidableRel H.Adj]
def nearPart (G : SimpleGraph V) [DecidableRel G.Adj] (C : Finset V) (x : V) : Finset V :=
  C.filter (G.Adj x)
def imageEdgeCount (H : SimpleGraph W) [DecidableRel H.Adj] (B : Finset W) (v : W) : ℕ :=
  (B.filter (H.Adj v)).card
def targets {M : ℕ} (f : V→W) (F : I→Finset V) (nbr : Fin M×Bool→I) (B : Finset W) :
    Finset (Fin M×Bool) := Finset.univ.filter (fun k=>(F (nbr k)).image f=B)
def decodedDigits {M : ℕ} (f : V→W) (F : I→Finset V) (nbr : Fin M×Bool→I) (B : Finset W)
    (i : Fin M) : ℕ := (Finset.univ.filter (fun e : Bool=>(F (nbr (i,e))).image f=B)).card

theorem decodedDigits_bound {M : ℕ} (f : V→W) (F : I→Finset V) (nbr : Fin M×Bool→I)
    (B : Finset W) (i : Fin M) :
    decodedDigits f F nbr B i≤2 := by
  unfold decodedDigits
  exact le_trans (Finset.card_filter_le _ _) (by decide)

theorem selected_neighbor_union_image (f : V→W) (h : Cover G H f)
    (F : I→Finset V) (L d : ℕ) (hf : Fibers (G:=G) F L) (hd : closedDegreeBound H (L+d)) (hL : 2*d<L)
    {M : ℕ} (nbr : Fin M×Bool→I) (i : I) (x : V) (_hx : x∈F i)
    (hExt : ∀ y,G.Adj x y → y∉F i → ∃ k,y∈F (nbr k))
    (B : Finset W) (hb : clique H B) (hbL : B.card=L) (hbneq : B≠(F i).image f) :
    ((targets f F nbr B).biUnion (fun k=>nearPart G (F (nbr k)) x)).image f =
      B.filter (H.Adj (f x)) := by
  ext w
  constructor
  · intro hw
    obtain ⟨y,hy,rfl⟩:=Finset.mem_image.mp hw
    obtain ⟨k,hk,hy⟩:=Finset.mem_biUnion.mp hy
    have hkB : (F (nbr k)).image f=B := (Finset.mem_filter.mp hk).2
    obtain ⟨hyF,hyAdj⟩:=Finset.mem_filter.mp hy
    exact Finset.mem_filter.mpr ⟨hkB ▸ Finset.mem_image.mpr ⟨y,hyF,rfl⟩, h.map_adj hyAdj⟩
  · intro hw
    obtain ⟨hwB,hwAdj⟩:=Finset.mem_filter.mp hw
    obtain ⟨y,hyAdj,hyw⟩:=h.local_surjective hwAdj
    have hyNot : y∉F i := by
      intro hy
      have hwin : w∈(F i).image f := Finset.mem_image.mpr ⟨y,hy,hyw⟩
      exact hbneq (canonical_image_clique f h F L d hf hd hL i B hb hbL w hwin hwB)
    obtain ⟨k,hk⟩:=hExt y hyAdj hyNot
    have hwk : w∈(F (nbr k)).image f := Finset.mem_image.mpr ⟨y,hk,hyw⟩
    have heq : B=(F (nbr k)).image f :=
      canonical_image_clique f h F L d hf hd hL (nbr k) B hb hbL w hwk hwB
    refine Finset.mem_image.mpr ⟨y,?_,hyw⟩
    apply Finset.mem_biUnion.mpr
    exact ⟨k,Finset.mem_filter.mpr ⟨Finset.mem_univ _,heq.symm⟩,Finset.mem_filter.mpr ⟨hk,hyAdj⟩⟩

theorem actual_external_weighted_count (f : V→W) (h : Cover G H f)
    (F : I→Finset V) (L d : ℕ) (hf : Fibers (G:=G) F L) (hd : closedDegreeBound H (L+d)) (hL : 2*d<L)
    {M : ℕ} (nbr : Fin M×Bool→I) (hnbr : Function.Injective nbr)
    (i : I) (x : V) (hx : x∈F i)
    (hExt : ∀ y,G.Adj x y → y∉F i → ∃ k,y∈F (nbr k))
    (hW : ∀ k,(nearPart G (F (nbr k)) x).card=2*3^k.1.val)
    (B : Finset W) (hb : clique H B) (hbL : B.card=L) (hbneq : B≠(F i).image f) :
    imageEdgeCount H B (f x)=2*digitCode (decodedDigits f F nbr B) := by
  let A := (targets f F nbr B).biUnion (fun k=>nearPart G (F (nbr k)) x)
  have hi : Set.InjOn f A := by
    intro y hy z hz hEq
    obtain ⟨k,hk,hy⟩:=Finset.mem_biUnion.mp hy
    obtain ⟨l,hl,hz⟩:=Finset.mem_biUnion.mp hz
    exact h.local_injective (Finset.mem_filter.mp hy).2 (Finset.mem_filter.mp hz).2 hEq
  have heq : A.image f=B.filter (H.Adj (f x)) :=
    selected_neighbor_union_image f h F L d hf hd hL nbr i x hx hExt B hb hbL hbneq
  unfold imageEdgeCount
  rw [←heq,Finset.card_image_of_injOn hi]
  unfold A
  rw [Finset.card_biUnion]
  · simp only [hW,targets,Finset.sum_filter]
    rw [Fintype.sum_prod_type]
    unfold digitCode decodedDigits
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k _
    rw [←Finset.sum_filter]
    simp [Finset.sum_const]
    ring
  · intro a ha b hb hab
    apply Finset.disjoint_left.mpr
    intro y hya hyb
    have hne : nbr a≠nbr b := fun he=>hab (hnbr he)
    exact Finset.disjoint_left.mp (hf.disjoint hne) (Finset.mem_filter.mp hya).1 (Finset.mem_filter.mp hyb).1


theorem decoded_count_uniqueness {M : ℕ} (f : V→W) (F : I→Finset V)
    (nbr nbr' : Fin M×Bool→I) (B : Finset W)
    (h : 2*digitCode (decodedDigits f F nbr B)=2*digitCode (decodedDigits f F nbr' B)) :
    decodedDigits f F nbr B=decodedDigits f F nbr' B := by
  apply digitCode_injective
  · exact decodedDigits_bound f F nbr B
  · exact decodedDigits_bound f F nbr' B
  · omega

theorem same_target_lifts_decoded_digits (f : V→W) (h : Cover G H f)
    (F : I→Finset V) (L d : ℕ) (hf : Fibers (G:=G) F L) (hd : closedDegreeBound H (L+d)) (hL : 2*d<L)
    {M : ℕ} (nbr nbr' : Fin M×Bool→I) (hnbr : Function.Injective nbr) (hnbr' : Function.Injective nbr')
    (i i' : I) (x x' : V) (hx : x∈F i) (hx' : x'∈F i')
    (hxx : f x=f x')
    (hExt : ∀ y,G.Adj x y → y∉F i → ∃ k,y∈F (nbr k))
    (hExt' : ∀ y,G.Adj x' y → y∉F i' → ∃ k,y∈F (nbr' k))
    (hW : ∀ k,(nearPart G (F (nbr k)) x).card=2*3^k.1.val)
    (hW' : ∀ k,(nearPart G (F (nbr' k)) x').card=2*3^k.1.val)
    (B : Finset W) (hb : clique H B) (hbL : B.card=L) (hbneq : B≠(F i).image f) :
    decodedDigits f F nbr B=decodedDigits f F nbr' B := by
  have hi := cover_clique_image f h (F i) (hf.isClique i)
  have hi' := cover_clique_image f h (F i') (hf.isClique i')
  have hv : f x∈(F i).image f := Finset.mem_image.mpr ⟨x,hx,rfl⟩
  have hv' : f x∈(F i').image f := Finset.mem_image.mpr ⟨x',hx',hxx.symm⟩
  have hEq : (F i').image f=(F i).image f :=
    canonical_image_clique f h F L d hf hd hL i _ hi'.1 (hi'.2.trans (hf.size i')) _ hv hv'
  have hbneq' : B≠(F i').image f := fun he=>hbneq (he.trans hEq)
  have h1 := actual_external_weighted_count f h F L d hf hd hL nbr hnbr i x hx hExt hW B hb hbL hbneq
  have h2 := actual_external_weighted_count f h F L d hf hd hL nbr' hnbr' i' x' hx' hExt' hW' B hb hbL hbneq'
  rw [hxx] at h1
  exact decoded_count_uniqueness f F nbr nbr' B (h1.symm.trans h2)

end
end CliqueCover
#print axioms CliqueCover.cover_clique_image
#print axioms CliqueCover.adjacent_fiber_images_disjoint
#print axioms CliqueCover.large_cliques_overlap
#print axioms CliqueCover.canonical_image_clique
#print axioms CliqueCover.canonical_unique_clique
#print axioms CliqueCover.digitCode_succ
#print axioms CliqueCover.digitCode_injective
#print axioms CliqueCover.decodedDigits_bound
#print axioms CliqueCover.selected_neighbor_union_image
#print axioms CliqueCover.actual_external_weighted_count
#print axioms CliqueCover.decoded_count_uniqueness
#print axioms CliqueCover.same_target_lifts_decoded_digits
