import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
namespace HAnchor
open scoped BigOperators
variable {J I : Type*} [Fintype J] [DecidableEq J] [Fintype I] [DecidableEq I]

def IsCore (A:SimpleGraph J) : Prop :=
  ∀f:J→J,(∀a b,A.Adj a b→A.Adj (f a) (f b))→Function.Injective f

theorem no_alternate_color (A:SimpleGraph J) (hc:IsCore A) (f:J→J)
    (hf:∀a b,A.Adj a b→A.Adj (f a) (f b)) (a c:J) (hne:c≠f a) :
    ∃b,A.Adj a b ∧ ¬A.Adj c (f b) := by
  classical
  by_contra H
  push Not at H
  let g:J→J:=fun x=>if x=a then c else f x
  have hg:∀u v,A.Adj u v→A.Adj (g u) (g v) := by
    intro u v huv
    by_cases hu:u=a
    · subst u
      have hva:v≠a:=fun h=>A.irrefl (h ▸ huv)
      simpa [g,hva] using H v huv
    · by_cases hv:v=a
      · subst v
        simpa [g,hu] using (H u huv.symm).symm
      · simpa [g,hu,hv] using hf u v huv
  have hfSurj:=Finite.surjective_of_injective (hc f hf)
  obtain ⟨b,hb⟩:=hfSurj c
  have hba:b≠a:=fun he=>hne (by simpa [he] using hb.symm)
  have hEq:g a=g b:=by simp [g,hba,hb]
  exact hba ((hc g hg hEq).symm)

noncomputable def fiber (color:J×I→J) (a c:J) : Finset I :=
  Finset.univ.filter (fun i=>color (a,i)=c)

omit [Fintype J] [DecidableEq I] in
theorem fiber_mem (color:J×I→J) (a c:J) (i:I) :
    i∈fiber color a c ↔ color (a,i)=c := by simp [fiber]

omit [Fintype J] [DecidableEq I] in
theorem dominant_is_endomorphism (A:SimpleGraph J) (R:SimpleGraph (J×I))
    (color:J×I→J) (f:J→J) (q:ℕ)
    (hmap:∀x y,R.Adj x y→A.Adj (color x) (color y))
    (hdom:∀a,q≤(fiber color a (f a)).card)
    (hmix:∀a b,A.Adj a b→∀C D:Finset I,q≤C.card→q≤D.card→
      ∃i∈C,∃j∈D,R.Adj (a,i) (b,j)) :
    ∀a b,A.Adj a b→A.Adj (f a) (f b) := by
  intro a b hab
  obtain ⟨i,hi,j,hj,hij⟩:=hmix a b hab _ _ (hdom a) (hdom b)
  rw [fiber_mem] at hi hj
  simpa [hi,hj] using hmap (a,i) (b,j) hij

omit [DecidableEq I] in
theorem alternate_small (A:SimpleGraph J) (R:SimpleGraph (J×I))
    (color:J×I→J) (f:J→J) (q:ℕ) (hc:IsCore A)
    (hmap:∀x y,R.Adj x y→A.Adj (color x) (color y))
    (hdom:∀a,q≤(fiber color a (f a)).card)
    (hmix:∀a b,A.Adj a b→∀C D:Finset I,q≤C.card→q≤D.card→
      ∃i∈C,∃j∈D,R.Adj (a,i) (b,j)) :
    ∀a c,c≠f a→(fiber color a c).card<q := by
  have hf:=dominant_is_endomorphism A R color f q hmap hdom hmix
  intro a c hne
  obtain ⟨b,hab,hbad⟩:=no_alternate_color A hc f hf a c hne
  by_contra H
  have H':q≤(fiber color a c).card:=le_of_not_gt H
  obtain ⟨i,hi,j,hj,hij⟩:=hmix a b hab _ _ H' (hdom b)
  rw [fiber_mem] at hi hj
  exact hbad (by simpa [hi,hj] using hmap (a,i) (b,j) hij)


omit [Fintype J] [Fintype I] [DecidableEq I] in
theorem class_bound (color:I→J) (S:Finset I) (T:Finset J) (m:ℕ)
    (hT:∀i∈S,color i∈T) (hcard:∀c∈T,(S.filter (fun i=>color i=c)).card≤m) :
    S.card≤T.card*m := by
  rw [Finset.card_eq_sum_card_fiberwise hT]
  calc
    _ ≤ ∑c∈T,m := Finset.sum_le_sum hcard
    _ = _ := by simp

omit [DecidableEq I] in
theorem dominant_exists (color:J×I→J) (q:ℕ)
    (hsize:Fintype.card J*(q-1)<Fintype.card I) :
    ∃f:J→J,∀a,q≤(fiber color a (f a)).card := by
  classical
  have H (a:J):∃c,q≤(fiber color a c).card := by
    by_contra H
    push Not at H
    have H2:=class_bound (fun i=>color (a,i)) (Finset.univ:Finset I) (Finset.univ:Finset J) (q-1)
      (fun i _=>Finset.mem_univ _) (fun c _=>by have h:=H c; change (fiber color a c).card≤q-1; omega)
    simp only [Finset.card_univ] at H2
    omega
  exact ⟨fun a=>Classical.choose (H a),fun a=>Classical.choose_spec (H a)⟩

noncomputable def neighbors (R:SimpleGraph (J×I)) (a b:J) (i:I) : Finset I := by
  classical
  exact Finset.univ.filter (fun j=>R.Adj (a,i) (b,j))

omit [Fintype J] [DecidableEq J] [DecidableEq I] in
theorem mem_neighbors (R:SimpleGraph (J×I)) (a b:J) (i j:I) :
    j∈neighbors R a b i ↔ R.Adj (a,i) (b,j) := by
  classical
  simp [neighbors]

omit [DecidableEq I] in
theorem core_synchronization (A:SimpleGraph J) (R:SimpleGraph (J×I)) (color:J×I→J)
    (q D:ℕ) (hc:IsCore A)
    (hmap:∀x y,R.Adj x y→A.Adj (color x) (color y))
    (hsize:Fintype.card J*(q-1)<Fintype.card I)
    (hdegree:Fintype.card J*(q-1)<D)
    (hmix:∀a b,A.Adj a b→∀C E:Finset I,q≤C.card→q≤E.card→
      ∃i∈C,∃j∈E,R.Adj (a,i) (b,j))
    (hdeg:∀a b,A.Adj a b→∀i,D≤(neighbors R a b i).card) :
    ∃f:J→J,Function.Bijective f ∧ (∀a b,A.Adj a b→A.Adj (f a) (f b)) ∧
      ∀a i,color (a,i)=f a := by
  classical
  obtain ⟨f,hdom⟩:=dominant_exists color q hsize
  have hf:=dominant_is_endomorphism A R color f q hmap hdom hmix
  have hfinj:=hc f hf
  refine ⟨f,⟨hfinj,Finite.surjective_of_injective hfinj⟩,hf,?_⟩
  have hsmall:=alternate_small A R color f q hc hmap hdom hmix
  intro a i
  by_contra hne
  obtain ⟨b,hab,hbad⟩:=no_alternate_color A hc f hf a (color (a,i)) hne
  let S:=neighbors R a b i
  let T:=(Finset.univ:Finset J).erase (f b)
  have hT:∀j∈S,color (b,j)∈T := by
    intro j hj
    apply Finset.mem_erase.mpr
    refine ⟨?_,Finset.mem_univ _⟩
    intro he
    exact hbad (by simpa [he] using hmap (a,i) (b,j) ((mem_neighbors R a b i j).mp hj))
  have hcard:∀c∈T,(S.filter (fun j=>color (b,j)=c)).card≤q-1 := by
    intro c hcT
    have hne':c≠f b:=(Finset.mem_erase.mp hcT).1
    have H:=hsmall b c hne'
    have Hsub:(S.filter (fun j=>color (b,j)=c))⊆fiber color b c := by
      intro j hj
      exact (fiber_mem color b c j).2 (Finset.mem_filter.mp hj).2
    exact (Finset.card_le_card Hsub).trans (by omega)
  have HH:=class_bound (fun j=>color (b,j)) S T (q-1) hT hcard
  have HT:T.card≤Fintype.card J:=Finset.card_le_univ _
  have Hd:=hdeg a b hab i
  change D≤S.card at Hd
  exact (not_le_of_gt hdegree) (Hd.trans (HH.trans (Nat.mul_le_mul_right _ HT)))


theorem core_automorphism (A:SimpleGraph J) (hc:IsCore A) (f:J→J)
    (hf:∀a b,A.Adj a b→A.Adj (f a) (f b)) :
    ∀a b,A.Adj (f a) (f b)↔A.Adj a b := by
  classical
  have hi:=hc f hf
  let S:Finset (J×J):=Finset.univ.filter (fun p=>A.Adj p.1 p.2)
  let g:J×J→J×J:=fun p=>(f p.1,f p.2)
  have hg:Function.Injective g := by
    intro x y H
    exact Prod.ext (hi (congrArg Prod.fst H)) (hi (congrArg Prod.snd H))
  have Hsub:S.image g⊆S := by
    intro p hp
    obtain ⟨x,hx,rfl⟩:=Finset.mem_image.mp hp
    have hx':A.Adj x.1 x.2:=(Finset.mem_filter.mp hx).2
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,hf _ _ hx'⟩
  have hcard:(S.image g).card=S.card:=Finset.card_image_of_injective _ hg
  have he:S.image g=S:=Finset.eq_of_subset_of_card_le Hsub hcard.ge
  intro a b
  refine ⟨?_,hf a b⟩
  intro H
  have Hmem:(f a,f b)∈S:=Finset.mem_filter.mpr ⟨Finset.mem_univ _,H⟩
  rw [←he] at Hmem
  obtain ⟨x,hx,hEq⟩:=Finset.mem_image.mp Hmem
  have hxEq:x=(a,b):=hg hEq
  subst x
  exact (Finset.mem_filter.mp hx).2

omit [DecidableEq I] in
theorem synchronized_automorphism (A:SimpleGraph J) (R:SimpleGraph (J×I)) (color:J×I→J)
    (q D:ℕ) (hc:IsCore A)
    (hmap:∀x y,R.Adj x y→A.Adj (color x) (color y))
    (hsize:Fintype.card J*(q-1)<Fintype.card I)
    (hdegree:Fintype.card J*(q-1)<D)
    (hmix:∀a b,A.Adj a b→∀C E:Finset I,q≤C.card→q≤E.card→
      ∃i∈C,∃j∈E,R.Adj (a,i) (b,j))
    (hdeg:∀a b,A.Adj a b→∀i,D≤(neighbors R a b i).card) :
    ∃f:J→J,Function.Bijective f ∧ (∀a b,A.Adj (f a) (f b)↔A.Adj a b) ∧
      ∀a i,color (a,i)=f a := by
  obtain ⟨f,hf,hAdj,hcolor⟩:=core_synchronization A R color q D hc hmap hsize hdegree hmix hdeg
  exact ⟨f,hf,core_automorphism A hc f hAdj,hcolor⟩

end HAnchor

#print axioms HAnchor.no_alternate_color
#print axioms HAnchor.fiber_mem
#print axioms HAnchor.dominant_is_endomorphism
#print axioms HAnchor.alternate_small

#print axioms HAnchor.class_bound
#print axioms HAnchor.dominant_exists
#print axioms HAnchor.mem_neighbors
#print axioms HAnchor.core_synchronization

#print axioms HAnchor.core_automorphism
#print axioms HAnchor.synchronized_automorphism
