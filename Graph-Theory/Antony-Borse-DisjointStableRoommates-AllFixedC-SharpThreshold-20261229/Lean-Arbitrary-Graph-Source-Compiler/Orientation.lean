import GraphSource
import Mathlib.Combinatorics.Hall.Finite
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
namespace Roommates
open Finset
open scoped BigOperators
variable {W : Type*} [Fintype W] [DecidableEq W]
variable (H : SimpleGraph W) [DecidableRel H.Adj]

def incidentEdges (v : W) : Finset (Sym2 W) :=
  (H.neighborFinset v).image (fun w=>s(v,w))

theorem incident_hall (hmin : ∀ w,2≤H.degree w) (U : Finset W) :
    U.card≤(U.biUnion (incidentEdges H)).card := by
  classical
  let T : Finset (Σ _ : W,W) := U.sigma (fun v=>H.neighborFinset v)
  let f : (Σ _ : W,W)→Sym2 W := fun p=>s(p.1,p.2)
  have hT : 2*U.card≤T.card := by
    rw [Finset.card_sigma]
    have he : ∀ v∈U,2≤(H.neighborFinset v).card := fun v _=>hmin v
    have hh:=Finset.sum_le_sum he
    simpa [mul_comm] using hh
  have hmap : ∀ p∈T,f p∈U.biUnion (incidentEdges H) := by
    intro p hp
    obtain ⟨h1,h2⟩:=Finset.mem_sigma.mp hp
    exact Finset.mem_biUnion.mpr ⟨p.1,h1,Finset.mem_image.mpr ⟨p.2,h2,rfl⟩⟩
  have htwo : ∀ e∈U.biUnion (incidentEdges H),(T.filter (fun p=>f p=e)).card≤2 := by
    intro e _
    induction e using Sym2.inductionOn with
    | _ v w =>
      have hsub : T.filter (fun p=>f p=s(v,w)) ⊆ {(⟨v,w⟩:Σ _:W,W),⟨w,v⟩} := by
        intro p hp
        obtain ⟨_,he⟩:=Finset.mem_filter.mp hp
        rcases (Sym2.eq_iff).mp he with ⟨ha,hb⟩|⟨ha,hb⟩
        · apply Finset.mem_insert.mpr
          left
          cases p
          simp_all only
        · apply Finset.mem_insert.mpr
          right
          rw [Finset.mem_singleton]
          cases p
          simp_all only
      have hcard:=Finset.card_le_card hsub
      exact hcard.trans (Finset.card_insert_le _ _ |>.trans (by simp))
  have hh:=Finset.card_le_mul_card_image_of_maps_to hmap 2 htwo
  omega

theorem incident_representatives (hmin : ∀ w,2≤H.degree w) :
    ∃ f : W→Sym2 W,Function.Injective f ∧ ∀ v,f v∈incidentEdges H v :=
  (Finset.all_card_le_biUnion_card_iff_existsInjective' (incidentEdges H)).mp (incident_hall H hmin)

noncomputable def headOf (f : W→Sym2 W) (i : Incidence H) : ℕ :=
  if f i.1=s(i.1,i.2.val) then 1 else if f i.2.val=s(i.1,i.2.val) then 0 else
    if Fintype.equivFin W i.1<Fintype.equivFin W i.2.val then 1 else 0

omit [DecidableRel H.Adj] in theorem headOf_flip (f : W→Sym2 W) (hinj : Function.Injective f) (i : Incidence H) :
    headOf H f i+headOf H f (graphFlip H i)=1 := by
  have hs : i.1≠i.2.val := by
    intro he
    have hh:=i.2.property
    change H.Adj i.1 i.2.val at hh
    rw [←he] at hh
    exact H.loopless.irrefl _ hh
  have hsym : s(i.2.val,i.1)=s(i.1,i.2.val) := Sym2.eq_iff.mpr (Or.inr ⟨rfl,rfl⟩)
  unfold headOf
  change (if f i.1=s(i.1,i.2.val) then 1 else if f i.2.val=s(i.1,i.2.val) then 0 else
    if Fintype.equivFin W i.1<Fintype.equivFin W i.2.val then 1 else 0) +
    (if f i.2.val=s(i.2.val,i.1) then 1 else if f i.1=s(i.2.val,i.1) then 0 else
    if Fintype.equivFin W i.2.val<Fintype.equivFin W i.1 then 1 else 0)=1
  rw [hsym]
  have hne : Fintype.equivFin W i.1≠Fintype.equivFin W i.2.val := fun he=>hs ((Fintype.equivFin W).injective he)
  split_ifs <;> first | omega | exfalso; apply hs; apply hinj; aesop

theorem headOf_exists (f : W→Sym2 W) (hf : ∀ v,f v∈incidentEdges H v) (w : W) :
    ∃ u : H.neighborSet w,headOf H f ⟨w,u⟩=1 := by
  obtain ⟨u,hu,he⟩:=Finset.mem_image.mp (hf w)
  refine ⟨⟨u,(H.mem_neighborFinset w u).mp hu⟩,?_⟩
  unfold headOf
  simp [he]

theorem orientation_exists (hmin : ∀ w,2≤H.degree w) :
    ∃ head : Incidence H→ℕ, (∀ i,head i+head (graphFlip H i)=1) ∧
      ∀ w,∃ u : H.neighborSet w,head ⟨w,u⟩=1 := by
  obtain ⟨f,hinj,hf⟩:=incident_representatives H hmin
  exact ⟨headOf H f,headOf_flip H f hinj,headOf_exists H f hf⟩


theorem shiftCount_upper {I : Type*} (next : I→I) (head : I→ℕ) (hh : ∀ i,head i≤1) :
    ∀ n i,shiftCount next head n i≤n := by
  intro n
  induction n with
  | zero => simp [shiftCount]
  | succ n ih =>
    intro i
    rw [shiftCount]
    have h1:=hh i
    have h2:=ih (next i)
    omega

theorem shiftCount_covers {I : Type*} (next : I→I) (head : I→ℕ) :
    ∀ d n i,n<d → head (next^[n] i)≤shiftCount next head d i := by
  intro d
  induction d with
  | zero => intro n i h; omega
  | succ d ih =>
    intro n i hn
    cases n with
    | zero => simp [shiftCount]
    | succ n =>
      rw [shiftCount,Function.iterate_succ_apply]
      have h:=ih n (next i) (by omega)
      omega

omit [DecidableEq W] in theorem graphNext_reaches (hmin : ∀ w,2≤H.degree w) (w : W)
    (u v : H.neighborSet w) :
    ∃ n<H.degree w,(graphNext H : Incidence H→Incidence H)^[n] ⟨w,u⟩=⟨w,v⟩ := by
  let p:=neighborEnum H w u
  let q:=neighborEnum H w v
  have hp:=p.isLt
  have hq:=q.isLt
  have hd:=hmin w
  have hex : ∃ n<H.degree w,(p.val+n)%H.degree w=q.val := by
    by_cases he : p.val≤q.val
    · refine ⟨q.val-p.val,by omega,?_⟩
      have he' : p.val+(q.val-p.val)=q.val := by omega
      rw [he',Nat.mod_eq_of_lt hq]
    · refine ⟨H.degree w+q.val-p.val,by omega,?_⟩
      have he' : p.val+(H.degree w+q.val-p.val)=q.val+H.degree w := by omega
      rw [he',Nat.add_mod_right,Nat.mod_eq_of_lt hq]
  obtain ⟨n,hn,he⟩:=hex
  refine ⟨n,hn,?_⟩
  rw [graphNext_iterate]
  have he' : (finRotate (H.degree w) : Fin (H.degree w)→Fin (H.degree w))^[n] p=q := by
    apply Fin.ext
    rw [finRotate_iterate_val (by omega)]
    exact he
  rw [he',Equiv.symm_apply_apply]

omit [DecidableEq W] in theorem orientation_shift_positive (hmin : ∀ w,2≤H.degree w) (head : Incidence H→ℕ)
    (hpositive : ∀ w,∃ u : H.neighborSet w,head ⟨w,u⟩=1) (i : Incidence H) :
    0<shiftCount (graphNext H) head (H.degree i.1) i := by
  obtain ⟨w,u⟩:=i
  obtain ⟨v,hv⟩:=hpositive w
  obtain ⟨n,hn,he⟩:=graphNext_reaches H hmin w u v
  have h:=shiftCount_covers (graphNext H) head (H.degree w) n ⟨w,u⟩ hn
  rw [he,hv] at h
  exact h

omit [DecidableEq W] in theorem orientation_shift_small (head : Incidence H→ℕ) (hh : ∀ i,head i+head (graphFlip H i)=1)
    (hR : ∀ w,H.degree w<R) (i : Incidence H) :
    shiftCount (graphNext H) head (H.degree i.1) i<R :=
  (shiftCount_upper (graphNext H) head (fun i=>by have h:=hh i; omega) _ i).trans_lt (hR i.1)

noncomputable def graphHead (hmin : ∀ w,2≤H.degree w) : Incidence H→ℕ :=
  Classical.choose (orientation_exists H hmin)

theorem graphHead_flip (hmin : ∀ w,2≤H.degree w) :
    ∀ i,graphHead H hmin i+graphHead H hmin (graphFlip H i)=1 :=
  (Classical.choose_spec (orientation_exists H hmin)).1

theorem graphHead_positive (hmin : ∀ w,2≤H.degree w) :
    ∀ w,∃ u : H.neighborSet w,graphHead H hmin ⟨w,u⟩=1 :=
  (Classical.choose_spec (orientation_exists H hmin)).2

theorem graph_even_exact [Fact R.Prime] (hmin : ∀ w,2≤H.degree w) (hdeg : ∀ w,H.degree w<R)
    (hcs : c=2*s+2) (hs0 : 0<s) (hR : s<R) (hR1 : 1<R) :
    (∃ m,DisjointFamily (evenInstance (R:=R) (sourceFromGraph H hmin) (graphHead H hmin)
      (graphHead_flip H hmin) hcs hR hR1) m) ↔ ∃ A,GraphKneserColoring H c s A := by
  have hreq := even_exact_reduction (R:=R) (sourceFromGraph H hmin) (graphHead H hmin)
    (graphHead_flip H hmin) hcs hs0 hR hR1 (graphRep H hmin) (fun i=>H.degree i.1)
    (graphNext_trans H hmin) (graphNext_return H hmin)
    (orientation_shift_positive H hmin _ (graphHead_positive H hmin))
    (orientation_shift_small H _ (graphHead_flip H hmin) hdeg)
  rw [hreq]
  exact exists_congr (fun A=>(graphKneser_iff H hmin A).symm)

end Roommates
#print axioms Roommates.incidentEdges
#print axioms Roommates.incident_hall
#print axioms Roommates.incident_representatives
#print axioms Roommates.headOf
#print axioms Roommates.headOf_flip
#print axioms Roommates.headOf_exists
#print axioms Roommates.orientation_exists
#print axioms Roommates.shiftCount_upper
#print axioms Roommates.shiftCount_covers
#print axioms Roommates.graphNext_reaches
#print axioms Roommates.orientation_shift_positive
#print axioms Roommates.orientation_shift_small
#print axioms Roommates.graphHead
#print axioms Roommates.graphHead_flip
#print axioms Roommates.graphHead_positive
#print axioms Roommates.graph_even_exact
