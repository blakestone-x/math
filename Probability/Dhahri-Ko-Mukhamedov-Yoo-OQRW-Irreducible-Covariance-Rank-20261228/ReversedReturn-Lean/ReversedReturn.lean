import Mathlib.Algebra.BigOperators.Group.List.Lemmas
import Mathlib.Algebra.Star.Basic
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Analysis.Complex.Order
import Mathlib.Tactic
namespace ReversedReturn
open Finset
open scoped ComplexOrder
noncomputable section

section Words
variable {I G : Type*} [AddCommGroup G]

def displacement (s : I→G) (w : List I) : G := (w.map s).sum

def firstReturn (s : I→G) (w : List I) : Prop :=
  w≠[] ∧ displacement s w=0 ∧ ∀ k,0 < k→k < w.length→displacement s (w.take k)≠0

theorem displacement_append (s : I→G) (v w : List I) :
    displacement s (v++w)=displacement s v+displacement s w := by
  simp [displacement,List.sum_append]

theorem displacement_reverse (s : I→G) (w : List I) :
    displacement s w.reverse=displacement s w := by
  simp [displacement,List.map_reverse,List.sum_reverse]

theorem displacement_neg (s : I→G) (w : List I) :
    displacement (fun i=>-s i) w= -displacement s w := by
  induction w with
  | nil => simp [displacement]
  | cons i w ih => simp [displacement] at ih ⊢; rw [ih]; abel

theorem reverse_prefix_displacement (s : I→G) (w : List I) (k : ℕ)
    (hw : displacement s w=0) :
    displacement (fun i=>-s i) (w.reverse.take k) =
       displacement s (w.take (w.length-k)) := by
  rw [List.take_reverse,displacement_neg,displacement_reverse]
  have h:=displacement_append s (w.take (w.length-k)) (w.drop (w.length-k))
  rw [List.take_append_drop,hw] at h
  exact neg_eq_iff_add_eq_zero.mpr (by rw [add_comm]; exact h.symm)

theorem firstReturn_reverse (s : I→G) (w : List I) (hw:firstReturn s w) :
    firstReturn (fun i=>-s i) w.reverse := by
  refine ⟨by simpa using hw.1,by rw [displacement_neg,displacement_reverse,hw.2.1,neg_zero],?_⟩
  intro k hk hkl
  rw [List.length_reverse] at hkl
  rw [reverse_prefix_displacement s w k hw.2.1]
  exact hw.2.2 _ (by omega) (by omega)

theorem firstReturn_reverse_iff (s : I→G) (w : List I) :
    firstReturn (fun i=>-s i) w.reverse ↔ firstReturn s w := by
  constructor
  · intro h
    simpa using firstReturn_reverse (fun i=>-s i) w.reverse h
  · exact firstReturn_reverse s w

theorem firstReturn_prefix_free (s : I→G) (v w : List I)
    (hv:firstReturn s v) (hw:firstReturn s w) (hp:v <+: w) : v=w := by
  have hlen := hp.length_le
  by_cases hEq:v.length=w.length
  · rw [List.prefix_iff_eq_take] at hp
    rw [hEq,List.take_length] at hp
    exact hp
  · have hpos : 0 < v.length := List.length_pos_iff.mpr hv.1
    have hn := hw.2.2 v.length hpos (by omega)
    rw [←List.prefix_iff_eq_take.mp hp,hv.2.1] at hn
    exact False.elim (hn rfl)
theorem return_decomposition_exists (s : I→G) (w : List I)
    (hw : displacement s w=0) :
    ∃ blocks : List (List I),blocks.flatten=w ∧ ∀ v∈blocks,firstReturn s v := by
  classical
  generalize hn : w.length=n
  induction n using Nat.strong_induction_on generalizing w with
  | h n ih =>
    by_cases hnil:w=[]
    · subst w
      exact ⟨[],rfl,by simp⟩
    · have hpos : 0 < w.length := List.length_pos_iff.mpr hnil
      have ex : ∃ k,0 < k ∧ k ≤ w.length ∧ displacement s (w.take k)=0 :=
        ⟨w.length,hpos,le_rfl,by simpa using hw⟩
      let k := Nat.find ex
      have hk : 0 < k ∧ k ≤ w.length ∧ displacement s (w.take k)=0 := Nat.find_spec ex
      have hp : firstReturn s (w.take k) := by
        refine ⟨?_,hk.2.2,?_⟩
        · apply List.length_pos_iff.mp
          rw [List.length_take,Nat.min_eq_left hk.2.1]
          exact hk.1
        · intro j hj hjl
          rw [List.length_take,Nat.min_eq_left hk.2.1] at hjl
          rw [List.take_take,Nat.min_eq_left hjl.le]
          intro hzero
          have hmin := Nat.find_min' ex (show 0 < j ∧ j ≤ w.length ∧ displacement s (w.take j)=0 from
            ⟨hj,hjl.le.trans hk.2.1,hzero⟩)
          omega
      have hdrop : displacement s (w.drop k)=0 := by
        have h := displacement_append s (w.take k) (w.drop k)
        rw [List.take_append_drop,hw,hk.2.2,zero_add] at h
        exact h.symm
      obtain ⟨blocks,hflat,hret⟩:=ih (w.drop k).length (by rw [List.length_drop,hn]; omega) (w.drop k) hdrop rfl
      refine ⟨w.take k::blocks,?_,?_⟩
      · rw [List.flatten_cons,hflat,List.take_append_drop]
      · intro v hv
        rcases List.mem_cons.mp hv with h|h
        · simpa [h] using hp
        · exact hret v h

theorem shared_prefix_compare (a b w : List I) (ha:a <+: w) (hb:b <+: w) :
    a <+: b ∨ b <+: a := by
  rw [List.prefix_iff_eq_take] at ha hb
  by_cases h:a.length ≤ b.length
  · left
    rw [List.prefix_iff_eq_take,hb,List.take_take,Nat.min_eq_left h,←ha]
  · right
    rw [List.prefix_iff_eq_take,ha,List.take_take,Nat.min_eq_left (by omega : b.length ≤ a.length),←hb]

theorem return_decomposition_unique (s : I→G) (a b : List (List I))
    (ha : ∀ v∈a,firstReturn s v) (hb : ∀ v∈b,firstReturn s v)
    (hflat : a.flatten=b.flatten) : a=b := by
  induction a generalizing b with
  | nil =>
    cases b with
    | nil => rfl
    | cons v b =>
      have hv := (hb v (by simp)).1
      simp only [List.flatten_nil,List.flatten_cons] at hflat
      have hn : v=[] := by simpa using (List.append_eq_nil_iff.mp hflat.symm).1
      exact False.elim (hv hn)
  | cons v a ih =>
    cases b with
    | nil =>
      have hv := (ha v (by simp)).1
      simp only [List.flatten_nil,List.flatten_cons] at hflat
      exact False.elim (hv (List.append_eq_nil_iff.mp hflat).1)
    | cons w b =>
      have hpv : v <+: (v::a).flatten := ⟨a.flatten,by simp⟩
      have hpw : w <+: (w::b).flatten := ⟨b.flatten,by simp⟩
      rw [←hflat] at hpw
      have he : v=w := by
        rcases shared_prefix_compare v w _ hpv hpw with h|h
        · exact firstReturn_prefix_free s v w (ha v (by simp)) (hb w (by simp)) h
        · exact (firstReturn_prefix_free s w v (hb w (by simp)) (ha v (by simp)) h).symm
      subst w
      simp only [List.flatten_cons,List.append_cancel_left_eq] at hflat
      rw [ih b (fun u hu=>ha u (List.mem_cons_of_mem _ hu)) (fun u hu=>hb u (List.mem_cons_of_mem _ hu)) hflat]

theorem return_decomposition (s : I→G) (w : List I) (hw : displacement s w=0) :
    ∃! blocks : List (List I), blocks.flatten=w ∧ ∀ v∈blocks,firstReturn s v := by
  obtain ⟨blocks,hflat,hret⟩ := return_decomposition_exists s w hw
  refine ⟨blocks,⟨hflat,hret⟩,?_⟩
  intro other ho
  exact return_decomposition_unique s other blocks ho.2 hret (ho.1.trans hflat.symm)
end Words

section Products
variable {I R : Type*} [Semiring R] [StarRing R]

-- Chronological Kraus product puts the most recent operator on the left.
def Lword (L : I→R) (w : List I) : R := (w.reverse.map L).prod

def Rlabel (P Q : R) (L : I→R) (i : I) : R := P*star (L i)*Q

omit [StarRing R] in
theorem Lword_cons (L : I→R) (i : I) (w : List I) :
    Lword L (i::w)=Lword L w*L i := by
  simp [Lword,List.reverse_cons,List.prod_append]

omit [StarRing R] in
theorem Lword_append (L : I→R) (v w : List I) :
    Lword L (v++w)=Lword L w*Lword L v := by
  simp [Lword,List.reverse_append,List.prod_append]

theorem reversed_word (P Q : R) (L : I→R) (hPQ:P*Q=1) (hQP:Q*P=1)
    (w : List I) :
    Lword (Rlabel P Q L) w.reverse=P*star (Lword L w)*Q := by
  induction w with
  | nil => simp [Lword,hPQ]
  | cons i w ih =>
    rw [List.reverse_cons,Lword_append,ih,Lword_cons L i w,star_mul]
    have h : Lword (Rlabel P Q L) [i]=Rlabel P Q L i := by simp [Lword]
    rw [h,Rlabel]
    -- normalize the central inverse product explicitly
    calc
      _ = P*star (L i)*(Q*P)*star (Lword L w)*Q := by noncomm_ring
      _ = _ := by rw [hQP]; simp [mul_assoc]

theorem reverse_effect (P Q : R) (L : I→R) (hPQ:P*Q=1) (hQP:Q*P=1)
    (hP:star P=P) (hQ:star Q=Q) (w : List I) :
    Lword L w*(P*P)*star (Lword L w) =
       P*(star (Lword (Rlabel P Q L) w.reverse)*Lword (Rlabel P Q L) w.reverse)*P := by
  rw [reversed_word P Q L hPQ hQP,star_mul,star_mul,hQ,hP,star_star]
  calc
    _ = (P*Q)*Lword L w*(P*P)*star (Lword L w)*(Q*P) := by rw [hPQ,hQP,one_mul,mul_one]
    _ = _ := by noncomm_ring
end Products

section EffectTrees
open Matrix
open scoped Matrix

variable {I h : Type*} [Fintype I] [DecidableEq I] [Fintype h] [DecidableEq h]
abbrev Mat (h : Type*) := Matrix h h ℂ

inductive StopTree (I : Type*)
  | reject
  | accept
  | branch (children : I→StopTree I)

def treeEffect (L : I→Mat h) : StopTree I→Mat h
  | .reject => 0
  | .accept => 1
  | .branch children => ∑ i, star (L i)*treeEffect L (children i)*L i

def treeWords : StopTree I→Finset (List I)
  | .reject => ∅
  | .accept => {[]}
  | .branch children => univ.biUnion (fun i=>(treeWords (children i)).image (List.cons i))

omit [DecidableEq I] in
theorem tree_deficit_psd (L : I→Mat h) (hL : (∑ i,star (L i)*L i)=1)
    (t : StopTree I) : (1-treeEffect L t).PosSemidef := by
  induction t with
  | reject => simp only [treeEffect,sub_zero]; exact Matrix.PosSemidef.one
  | accept => simp only [treeEffect,sub_self]; exact Matrix.PosSemidef.zero
  | branch children ih =>
    rw [treeEffect,←hL,←Finset.sum_sub_distrib]
    apply Matrix.posSemidef_sum
    intro i _
    have hh := (ih i).conjTranspose_mul_mul_same (L i)
    rw [←Matrix.star_eq_conjTranspose] at hh
    simpa [mul_sub,sub_mul,mul_one] using hh

theorem tree_effect_as_words (L : I→Mat h) (t : StopTree I) :
    treeEffect L t=∑ w∈treeWords t,star (Lword L w)*Lword L w := by
  induction t with
  | reject => simp [treeEffect,treeWords]
  | accept => simp [treeEffect,treeWords,Lword]
  | branch children ih =>
    rw [treeEffect,treeWords,Finset.sum_biUnion]
    · apply Finset.sum_congr rfl
      intro i _
      rw [ih i,Finset.mul_sum,Finset.sum_mul,Finset.sum_image]
      · apply Finset.sum_congr rfl
        intro w _
        rw [Lword_cons,Matrix.star_mul]
        simp [mul_assoc]
      · intro v _ w _ he
        exact List.cons.inj he |>.2
    · intro i _ j _ hij
      apply Finset.disjoint_left.mpr
      intro w hi hj
      obtain ⟨v,_,rfl⟩:=Finset.mem_image.mp hi
      obtain ⟨u,_,hu⟩:=Finset.mem_image.mp hj
      exact hij (List.cons.inj hu).1.symm

def prefixFree (S : Finset (List I)) : Prop :=
   ∀ v∈S,∀ w∈S,v <+: w→v=w

def childCode (S : Finset (List I)) (i : I) : Finset (List I) :=
  (S.filter (fun w=>w.head?=some i)).image List.tail

omit [Fintype I] in
theorem childCode_mem (S : Finset (List I)) (i : I) (w : List I) :
    w∈childCode S i ↔ i::w∈S := by
  constructor
  · intro hw
    obtain ⟨v,hvf,hv⟩:=Finset.mem_image.mp hw
    obtain ⟨hvm,hh⟩:=Finset.mem_filter.mp hvf
    cases v with
    | nil => simp at hh
    | cons j v =>
      simp at hh hv
      subst j
      subst w
      exact hvm
  · intro hw
    exact Finset.mem_image.mpr ⟨i::w,Finset.mem_filter.mpr ⟨hw,by simp⟩,by simp⟩

omit [Fintype I] in
theorem childCode_prefixFree (S : Finset (List I)) (i : I) (hS : prefixFree S) :
    prefixFree (childCode S i) := by
  intro v hv w hw hp
  have h := hS (i::v) ((childCode_mem S i v).mp hv)
    (i::w) ((childCode_mem S i w).mp hw) (by
      obtain ⟨l,hl⟩:=hp
      exact ⟨l,by simpa using congrArg (List.cons i) hl⟩)
  exact (List.cons.inj h).2

def codeTree : ℕ→Finset (List I)→StopTree I
  | 0,S => if []∈S then .accept else .reject
  | n+1,S => if []∈S then .accept else .branch (fun i=>codeTree n (childCode S i))

omit [Fintype I] [DecidableEq I] in
theorem empty_word_forces_singleton (S : Finset (List I)) (hS:prefixFree S) (h0:[]∈S) :
    S={[]} := by
  ext w
  constructor
  · intro hw
    have h := hS [] h0 w hw (by simp)
    simpa using h.symm
  · intro hw
    simp at hw
    simpa [hw] using h0

theorem treeWords_codeTree (n : ℕ) (S : Finset (List I)) (hS:prefixFree S)
    (hlen : ∀ w∈S,w.length≤n) :
    treeWords (codeTree n S)=S := by
  induction n generalizing S with
  | zero =>
    by_cases h0:[]∈S
    · rw [codeTree,if_pos h0,treeWords,empty_word_forces_singleton S hS h0]
    · rw [codeTree,if_neg h0,treeWords]
      ext w
      simp only [Finset.notMem_empty, false_iff]
      intro hw
      have hl:=hlen w hw
      have hnil : w=[] := List.length_eq_zero_iff.mp (by omega)
      exact h0 (by simpa [hnil] using hw)
  | succ n ih =>
    by_cases h0:[]∈S
    · rw [codeTree,if_pos h0,treeWords,empty_word_forces_singleton S hS h0]
    · rw [codeTree,if_neg h0,treeWords]
      have hch (i : I) : treeWords (codeTree n (childCode S i))=childCode S i :=
        ih _ (childCode_prefixFree S i hS) (fun w hw=>by
          have hh := hlen (i::w) ((childCode_mem S i w).mp hw)
          simpa using hh)
      simp_rw [hch]
      ext w
      constructor
      · intro hw
        obtain ⟨i,_,hi⟩:=Finset.mem_biUnion.mp hw
        obtain ⟨v,hv,rfl⟩:=Finset.mem_image.mp hi
        exact (childCode_mem S i v).mp hv
      · intro hw
        cases w with
        | nil => exact False.elim (h0 hw)
        | cons i w =>
          exact Finset.mem_biUnion.mpr ⟨i,mem_univ _,Finset.mem_image.mpr
            ⟨w,(childCode_mem S i w).mpr hw,rfl⟩⟩

theorem prefixFree_effect_psd (L : I→Mat h)
    (hL : (∑ i,star (L i)*L i)=1) (S : Finset (List I)) (hS:prefixFree S)
    (n : ℕ) (hLen : ∀ w∈S,w.length≤n) :
    (1-∑ w∈S,star (Lword L w)*Lword L w).PosSemidef := by
  have h := tree_deficit_psd L hL (codeTree n S)
  rw [tree_effect_as_words,treeWords_codeTree n S hS hLen] at h
  exact h

omit [DecidableEq I] in
theorem reversed_labels_normalized (P Q : Mat h) (L : I→Mat h)
    (hPQ:P*Q=1) (hQP:Q*P=1) (hP:star P=P) (hQ:star Q=Q)
    (hInvariant : (∑ i,L i*(P*P)*star (L i))=P*P) :
    (∑ i,star (Rlabel P Q L i)*Rlabel P Q L i)=1 := by
  calc
    _ = ∑ i,Q*(L i*(P*P)*star (L i))*Q := by
      apply Finset.sum_congr rfl
      intro i _
      unfold Rlabel
      rw [Matrix.star_mul,Matrix.star_mul,star_star,hP,hQ]
      noncomm_ring
    _ = Q*(∑ i,L i*(P*P)*star (L i))*Q := by rw [Finset.mul_sum,Finset.sum_mul]
    _ = 1 := by rw [hInvariant]; calc
      Q*(P*P)*Q=(Q*P)*(P*Q) := by noncomm_ring
      _ = 1 := by simp [hQP,hPQ]

omit [Fintype I] in
theorem reverse_code_prefixFree {G : Type*} [AddCommGroup G] (s : I→G)
    (S : Finset (List I)) (hS : ∀ w∈S,firstReturn s w) :
    prefixFree (S.image List.reverse) := by
  intro v hv w hw hp
  obtain ⟨v',hv',rfl⟩:=Finset.mem_image.mp hv
  obtain ⟨w',hw',rfl⟩:=Finset.mem_image.mp hw
  exact firstReturn_prefix_free (fun i=>-s i) _ _
    (firstReturn_reverse s v' (hS v' hv')) (firstReturn_reverse s w' (hS w' hw')) hp

theorem reversed_finite_mass_deficit {G : Type*} [AddCommGroup G]
    (s : I→G) (P Q : Mat h) (L : I→Mat h)
    (hPQ:P*Q=1) (hQP:Q*P=1) (hP:star P=P) (hQ:star Q=Q)
    (hInvariant : (∑ i,L i*(P*P)*star (L i))=P*P)
    (S : Finset (List I)) (hS : ∀ w∈S,firstReturn s w)
    (n : ℕ) (hLen : ∀ w∈S,w.length≤n) :
    (P*P-∑ w∈S,Lword L w*(P*P)*star (Lword L w)).PosSemidef := by
  let R:=Rlabel P Q L
  let S' := S.image List.reverse
  have hR : (∑ i,star (R i)*R i)=1 :=
    reversed_labels_normalized P Q L hPQ hQP hP hQ hInvariant
  have hS' : prefixFree S' := reverse_code_prefixFree s S hS
  have hLen' (w : List I) (hw : w∈S') : w.length≤n := by
    obtain ⟨v,hv,rfl⟩:=Finset.mem_image.mp hw
    simpa using hLen v hv
  have hDef := prefixFree_effect_psd R hR S' hS' n hLen'
  have hRew : (∑ w∈S,Lword L w*(P*P)*star (Lword L w)) =
      P*(∑ w∈S',star (Lword R w)*Lword R w)*P := by
    unfold S'
    rw [Finset.sum_image]
    · rw [Finset.mul_sum,Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro w _
      exact reverse_effect P Q L hPQ hQP hP hQ w
    · intro v _ w _ he
      exact List.reverse_injective he
  rw [hRew]
  have hh:=hDef.mul_mul_conjTranspose_same P
  rw [←Matrix.star_eq_conjTranspose,hP] at hh
  simpa [mul_sub,sub_mul,mul_one] using hh

end EffectTrees

#print axioms displacement_append
#print axioms displacement_reverse
#print axioms displacement_neg
#print axioms reverse_prefix_displacement
#print axioms firstReturn_reverse
#print axioms firstReturn_reverse_iff
#print axioms firstReturn_prefix_free
#print axioms return_decomposition_exists
#print axioms shared_prefix_compare
#print axioms return_decomposition_unique
#print axioms return_decomposition
#print axioms Lword_cons
#print axioms Lword_append
#print axioms reversed_word
#print axioms reverse_effect
#print axioms tree_deficit_psd
#print axioms childCode_mem
#print axioms childCode_prefixFree
#print axioms empty_word_forces_singleton
#print axioms treeWords_codeTree
#print axioms prefixFree_effect_psd
#print axioms reversed_labels_normalized
#print axioms reverse_code_prefixFree
#print axioms reversed_finite_mass_deficit
#print axioms tree_effect_as_words

end
end ReversedReturn