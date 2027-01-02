import CutPeeling

noncomputable section

namespace AldousLi
open Finset
open scoped BigOperators
variable {V : Type*} [DecidableEq V] [Fintype V]

def energy (w : V→V→ℝ) (U : Finset V) (f : V→ℝ) : ℝ :=
  cut (fun a b=>w a b*(f a-f b)^2) U U / 2

def GapAtLeast (w : V→V→ℝ) (U : Finset V) (g : ℝ) : Prop :=
  ∀ f : V→ℝ, (∑ a∈U,f a)=0 → g*(∑ a∈U,(f a)^2)≤energy w U f

def trial (A B : Finset V) (v : V) : ℝ :=
  if v∈A then (B.card:ℝ) else -(A.card:ℝ)

omit [Fintype V] in
theorem trial_mean {A B : Finset V} (hd : Disjoint A B) :
    ∑ a∈A∪B,trial A B a=0 := by
  rw [Finset.sum_union hd]
  have hA : (∑ a∈A,trial A B a)=A.card*(B.card:ℝ) := by
    calc
      _ = ∑ _a∈A,(B.card:ℝ) := Finset.sum_congr rfl (fun a ha=>by simp [trial,ha])
      _ = _ := by simp
  have hB : (∑ a∈B,trial A B a)=B.card*(-(A.card:ℝ)) := by
    calc
      _ = ∑ _a∈B,-(A.card:ℝ) := Finset.sum_congr rfl (fun a ha=>by
        rw [trial,if_neg (fun h=>Finset.disjoint_left.mp hd h ha)])
      _ = _ := by simp
  rw [hA,hB]
  ring

omit [Fintype V] in
theorem trial_norm {A B : Finset V} (hd : Disjoint A B) :
    ∑ a∈A∪B,(trial A B a)^2=(A.card:ℝ)*B.card*(A.card+B.card) := by
  rw [Finset.sum_union hd]
  have hA : (∑ a∈A,(trial A B a)^2)=A.card*(B.card:ℝ)^2 := by
    calc
      _ = ∑ _a∈A,(B.card:ℝ)^2 := Finset.sum_congr rfl (fun a ha=>by simp [trial,ha])
      _ = _ := by simp
  have hB : (∑ a∈B,(trial A B a)^2)=B.card*((-(A.card:ℝ))^2) := by
    apply Eq.trans (Finset.sum_congr rfl (fun a ha=>by
      rw [trial,if_neg (fun h=>Finset.disjoint_left.mp hd h ha)]))
    simp
  rw [hA,hB]
  ring

omit [Fintype V] in
theorem trial_energy (w : V→V→ℝ) (hs : ∀ a b,w a b=w b a)
    {A B : Finset V} (hd : Disjoint A B) :
    energy w (A∪B) (trial A B)=cut w A B*((A.card:ℝ)+B.card)^2 := by
  let e (a b : V) := w a b*(trial A B a-trial A B b)^2
  have he : ∀ a b,e a b=e b a := by
    intro a b
    unfold e
    rw [hs a b]
    ring
  have hAA : cut e A A=0 := by
    unfold cut e
    apply Finset.sum_eq_zero
    intro a ha
    apply Finset.sum_eq_zero
    intro b hb
    simp [trial,ha,hb]
  have hBB : cut e B B=0 := by
    unfold cut e
    apply Finset.sum_eq_zero
    intro a ha
    apply Finset.sum_eq_zero
    intro b hb
    have h1 : a∉A := fun hh=>Finset.disjoint_left.mp hd hh ha
    have h2 : b∉A := fun hh=>Finset.disjoint_left.mp hd hh hb
    simp [trial,h1,h2]
  have hAB : cut e A B=cut w A B*((A.card:ℝ)+B.card)^2 := by
    unfold cut e
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro a ha
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro b hb
    have h1 : b∉A := fun hh=>Finset.disjoint_left.mp hd hh hb
    simp [trial,ha,h1,add_comm]
  change cut e (A∪B) (A∪B)/2=_
  rw [cut_union_left e hd,cut_union_right e hd,cut_union_right e hd,hAA,hBB,cut_swap e he B A,hAB]
  ring

omit [Fintype V] in
theorem gap_cut_lower (w : V→V→ℝ) (hs : ∀ a b,w a b=w b a)
    (U A : Finset V) (g : ℝ) (ha : A⊆U) (hA : 0<A.card) (hB : 0<(U\A).card)
    (hg : GapAtLeast w U g) :
    g*(A.card:ℝ)*(U\A).card ≤ cut w A (U\A)*(U.card:ℝ) := by
  let B := U\A
  have hd : Disjoint A B := Finset.disjoint_sdiff
  have hu : A∪B=U := Finset.union_sdiff_of_subset ha
  have hcard : U.card=A.card+B.card := by rw [← hu,Finset.card_union_of_disjoint hd]
  have hmean := trial_mean (A:=A) (B:=B) hd
  have hnorm := trial_norm (A:=A) (B:=B) hd
  have henergy := trial_energy w hs (A:=A) (B:=B) hd
  rw [hu] at hmean hnorm henergy
  have hgap := hg (trial A B) hmean
  rw [hnorm,henergy] at hgap
  have hp : 0<(A.card:ℝ)+(B.card:ℝ) := by positivity
  change g*(A.card:ℝ)*B.card ≤ cut w A B*(U.card:ℝ)
  rw [hcard,Nat.cast_add]
  apply (mul_le_mul_iff_right₀ hp).mp
  nlinarith

omit [Fintype V] in
theorem gap_expansion (w : V→V→ℝ) (hs : ∀ a b,w a b=w b a)
    (U : Finset V) (g : ℝ) (hgp : 0≤g) (hg : GapAtLeast w U g) :
    Expands w U (g/2) := by
  intro A ha hA hhalf
  have hBcard : (U\A).card=U.card-A.card := Finset.card_sdiff_of_subset ha
  have hB : 0<(U\A).card := by omega
  have h := gap_cut_lower w hs U A g ha hA hB hg
  have hU : 0<(U.card:ℝ) := by exact_mod_cast (hA.trans_le (Finset.card_le_card ha))
  have hB' : (U.card:ℝ)≤2*((U\A).card:ℝ) := by exact_mod_cast (show U.card≤2*(U\A).card by omega)
  have hpos : 0≤g*(A.card:ℝ) := by positivity
  have hm := mul_le_mul_of_nonneg_left hB' hpos
  apply (mul_le_mul_iff_right₀ hU).mp
  nlinarith

end AldousLi

#print axioms AldousLi.energy
#print axioms AldousLi.GapAtLeast
#print axioms AldousLi.trial
#print axioms AldousLi.trial_mean
#print axioms AldousLi.trial_norm
#print axioms AldousLi.trial_energy
#print axioms AldousLi.gap_cut_lower
#print axioms AldousLi.gap_expansion
