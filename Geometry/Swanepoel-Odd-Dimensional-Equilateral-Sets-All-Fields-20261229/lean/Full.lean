import Mathlib.Tactic
open scoped BigOperators
namespace EquilateralGramFormal
variable {F : Type*} [Field F] {J : Type*} [Fintype J]
def dot (x y : J→F) : F := ∑ j,x j*y j
theorem dot_symm (x y : J→F) : dot x y=dot y x := by
  unfold dot
  apply Finset.sum_congr rfl
  intro j _
  ring
theorem dot_zero_left (y : J→F) : dot 0 y=0 := by simp [dot]
theorem dot_add_left (x y z : J→F) : dot (x+y) z=dot x z+dot y z := by
  simp [dot,Pi.add_apply,add_mul,Finset.sum_add_distrib]
theorem dot_neg_left (x y : J→F) : dot (-x) y= -dot x y := by simp [dot,Pi.neg_apply,neg_mul]
theorem dot_sub_left (x y z : J→F) : dot (x-y) z=dot x z-dot y z := by
  simp [dot,Pi.sub_apply,sub_mul,Finset.sum_sub_distrib]
theorem dot_smul_left (a : F) (x y : J→F) : dot (a • x) y=a*dot x y := by
  simp only [dot,Pi.smul_apply,smul_eq_mul,mul_assoc,Finset.mul_sum]
theorem dot_sum_left {I : Type*} (A : Finset I) (v : I→J→F) (y : J→F) :
    dot (∑ i∈A,v i) y=∑ i∈A,dot (v i) y := by
  classical
  induction A using Finset.induction_on with
  | empty => simp [dot_zero_left]
  | @insert i A hi ih => simp [Finset.sum_insert hi,dot_add_left,ih]
theorem dot_sum_right {I : Type*} (A : Finset I) (v : I→J→F) (y : J→F) :
    dot y (∑ i∈A,v i)=∑ i∈A,dot y (v i) := by
  rw [dot_symm,dot_sum_left]
  apply Finset.sum_congr rfl
  intro i _
  exact dot_symm _ _
def q (x : J→F) : F := dot x x
theorem q_sub (x y : J→F) : q (x-y)=q x+q y-2*dot x y := by
  unfold q
  rw [dot_sub_left]
  rw [dot_symm x (x-y),dot_sub_left,dot_symm y (x-y),dot_sub_left,dot_symm y x]
  ring
theorem q_zero : q (0:J→F)=0 := dot_zero_left _
theorem q_neg (x : J→F) : q (-x)=q x := by
  unfold q
  rw [dot_neg_left,dot_symm x (-x),dot_neg_left]
  ring
theorem q_sub_symm (x y : J→F) : q (x-y)=q (y-x) := by rw [q_sub,q_sub,dot_symm x y]; ring
section Gram
variable {I : Type*} [Fintype I] [DecidableEq I]
def Gram (c : F) (v : I→J→F) : Prop :=
  ∀ i j, dot (v i) (v j)=c+(if i=j then c else 0)
omit [Fintype I] in
theorem gram_diag (c : F) (v : I→J→F) (hg : Gram c v) (i : I) : q (v i)=2*c := by
  rw [q,hg]; simp; ring
omit [Fintype I] in
theorem gram_pair (c : F) (v : I→J→F) (hg : Gram c v) (i j : I) (h : i≠j) :
    q (v i-v j)=2*c := by
  rw [q_sub,gram_diag c v hg i,gram_diag c v hg j,hg]
  simp [h]
theorem gram_column_sum (c : F) (v : I→J→F) (hg : Gram c v) (j : I) :
    dot (∑ i,v i) (v j)=((Fintype.card I:ℕ):F)*c+c := by
  unfold Gram at hg
  rw [dot_sum_left]
  simp only [hg,Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul,Finset.card_univ]
  simp
theorem gram_weighted_column (c : F) (v : I→J→F) (hg : Gram c v) (a : I→F) (j : I) :
    dot (∑ i,a i • v i) (v j) = c*(∑ i,a i)+c*a j := by
  unfold Gram at hg
  rw [dot_sum_left]
  simp only [dot_smul_left,hg,mul_add,mul_ite,mul_zero,Finset.sum_add_distrib]
  rw [← Finset.sum_mul]
  simp
  ring
theorem gram_independent_coefficients (c : F) (v : I→J→F) (hg : Gram c v)
    (hc : c≠0) (hn : ((Fintype.card I:ℕ):F)+1≠0) (a : I→F)
    (ha : ∑ i,a i • v i=0) : ∀ j,a j=0 := by
  let s := ∑ i,a i
  have h : ∀ j, a j= -s := by
    intro j
    have hh := gram_weighted_column c v hg a j
    rw [ha,dot_zero_left] at hh
    have h0 : c*(s+a j)=0 := by dsimp [s]; rw [mul_add,←hh]
    have h1 := (mul_eq_zero.mp h0).resolve_left hc
    linear_combination h1
  have hs : s= -((Fintype.card I:ℕ):F)*s := by
    unfold s at *
    calc
      (∑ i,a i) = ∑ i, -(∑ j,a j) := Finset.sum_congr rfl (fun i _ => h i)
      _ = _ := by simp [Finset.sum_const,nsmul_eq_mul]
  have h0 : (((Fintype.card I:ℕ):F)+1)*s=0 := by linear_combination hs
  have hs0 := (mul_eq_zero.mp h0).resolve_left hn
  intro j
  rw [h,hs0,neg_zero]
def centroid (v : I→J→F) : J→F := -(∑ i,v i)
theorem centroid_dot (c : F) (v : I→J→F) (hg : Gram c v)
    (hn : ((Fintype.card I:ℕ):F) = -2) (j : I) :
    dot (centroid v) (v j)=c := by
  rw [centroid,dot_neg_left,gram_column_sum c v hg j,hn]
  ring
theorem centroid_q (c : F) (v : I→J→F) (hg : Gram c v)
    (hn : ((Fintype.card I:ℕ):F) = -2) : q (centroid v)=2*c := by
  unfold q
  conv_lhs => arg 2; unfold centroid
  rw [dot_symm (centroid v),dot_neg_left,dot_symm (∑ i,v i),dot_sum_right]
  simp only [centroid_dot c v hg hn,Finset.sum_const,nsmul_eq_mul,Finset.card_univ,hn]
  ring
theorem centroid_pair (c : F) (v : I→J→F) (hg : Gram c v)
    (hn : ((Fintype.card I:ℕ):F) = -2) (j : I) :
    q (centroid v-v j)=2*c := by
  rw [q_sub,centroid_q c v hg hn,gram_diag c v hg j,centroid_dot c v hg hn j]
  ring
def extendedPoints (v : I→J→F) : Option (Option I)→J→F
  | none => 0
  | some none => centroid v
  | some (some i) => v i
theorem centroid_extension (c : F) (v : I→J→F) (hg : Gram c v)
    (hn : ((Fintype.card I:ℕ):F) = -2) :
    ∀ a b : Option (Option I), a≠b → q (extendedPoints v a-extendedPoints v b)=2*c := by
  intro a b hab
  rcases a with _|a <;> rcases b with _|b
  · contradiction
  · rcases b with _|b
    · simp only [extendedPoints,zero_sub,q_neg,centroid_q c v hg hn]
    · simp only [extendedPoints,zero_sub,q_neg,gram_diag c v hg]
  · rcases a with _|a
    · simp only [extendedPoints,sub_zero,centroid_q c v hg hn]
    · simp only [extendedPoints,sub_zero,gram_diag c v hg]
  · rcases a with _|a <;> rcases b with _|b
    · contradiction
    · exact centroid_pair c v hg hn b
    · rw [q_sub_symm]; exact centroid_pair c v hg hn a
    · apply gram_pair c v hg
      intro h
      subst b
      exact hab rfl
theorem centroid_extension_injective (c : F) (v : I→J→F) (hg : Gram c v)
    (hn : ((Fintype.card I:ℕ):F) = -2) (hc : 2*c≠0) :
    Function.Injective (extendedPoints v) := by
  intro a b h
  by_contra hh
  have he := centroid_extension c v hg hn a b hh
  rw [h,sub_self,q_zero] at he
  exact hc he.symm
theorem actual_degenerate_extension (c : F) (v : I→J→F) (hg : Gram c v)
    (hn : ((Fintype.card I:ℕ):F) = -2) (hc : 2*c≠0) :
    ∃ S : Finset (J→F), S.card=Fintype.card I+2 ∧
      ∀ x∈S,∀ y∈S,x≠y→q (x-y)=2*c := by
  classical
  refine ⟨Finset.univ.image (extendedPoints v),?_,?_⟩
  · rw [Finset.card_image_of_injective _ (centroid_extension_injective c v hg hn hc)]
    simp
  · intro x hx y hy hxy
    obtain ⟨a,_,rfl⟩ := Finset.mem_image.mp hx
    obtain ⟨b,_,rfl⟩ := Finset.mem_image.mp hy
    apply centroid_extension c v hg hn
    intro he
    exact hxy (congrArg _ he)
omit [Fintype I] in
theorem equilateral_implies_gram (c : F) (v : I→J→F)
    (h2 : (2:F)≠0)
    (hq : ∀ i,q (v i)=2*c) (he : ∀ i j,i≠j→q (v i-v j)=2*c) :
    Gram c v := by
  intro i j
  by_cases h:i=j
  · subst j
    simpa only [q,if_true,two_mul] using hq i
  · have hh := he i j h
    rw [q_sub,hq,hq] at hh
    simp only [if_neg h,add_zero]
    have h0 : 2*(dot (v i) (v j)-c)=0 := by linear_combination -hh
    exact sub_eq_zero.mp ((mul_eq_zero.mp h0).resolve_left h2)
end Gram
theorem three_squares_of_minus_one (a b : F) (h : a^2+b^2= -1) (h2 : (2:F)≠0) (c : F) :
    ∃ x y z : F,c=x^2+y^2+z^2 := by
  refine ⟨(c+1)/2,a*((c-1)/2),b*((c-1)/2),?_⟩
  calc
    c = ((c+1)/2)^2-((c-1)/2)^2 := by field_simp; ring
    _ = ((c+1)/2)^2+(a*((c-1)/2))^2+(b*((c-1)/2))^2 := by
      linear_combination -((c-1)/2)^2*h
theorem split_norm_surjective (r : F) (hr : r≠0) (h2 : (2:F)≠0) (c : F) :
    ∃ x y : F, c=x^2-r^2*y^2 := by
  refine ⟨(c+1)/2,(c-1)/(2*r),?_⟩
  field_simp
  ring
theorem square_eq_iff (a b : F) (h : a^2=b^2) : a=b ∨ a= -b := by
  have h0 : (a-b)*(a+b)=0 := by linear_combination h
  rcases mul_eq_zero.mp h0 with hh|hh
  · exact Or.inl (sub_eq_zero.mp hh)
  · exact Or.inr (eq_neg_of_add_eq_zero_left hh)
theorem finite_two_squares [Fintype F] (c : F) : ∃ a b : F,c=a^2+b^2 := by
  classical
  let U : Finset F := Finset.univ.erase 0
  let S : Finset F := U.image (fun a => a^2)
  have hU : U.card=Fintype.card F-1 := by simp [U]
  have h0 : (0:F)∉S := by
    intro h
    obtain ⟨a,ha,he⟩ := Finset.mem_image.mp h
    have hna : a≠0 := (Finset.mem_erase.mp ha).1
    exact hna (eq_zero_of_pow_eq_zero he)
  have hf : ∀ b∈S,(U.filter (fun a => a^2=b)).card≤2 := by
    intro b hb
    obtain ⟨a,_,ha⟩ := Finset.mem_image.mp hb
    apply (Finset.card_le_card (t:={a,-a}) ?_).trans Finset.card_le_two
    intro z hz
    have he := (Finset.mem_filter.mp hz).2
    rw [←ha] at he
    simpa only [Finset.mem_insert,Finset.mem_singleton] using square_eq_iff z a he
  have hc := Finset.card_le_mul_card_image U 2 hf
  have hc' : Fintype.card F-1≤2*S.card := by simpa only [hU,S] using hc
  let T : Finset F := insert 0 S
  have hT : Fintype.card F<2*T.card := by
    rw [show T.card=S.card+1 from Finset.card_insert_of_notMem h0]
    omega
  let V : Finset F := T.image (fun a => c-a)
  have hv : V.card=T.card := Finset.card_image_of_injective T (fun x y h => by
    exact (sub_right_inj.mp h))
  have hinter : (T∩V).Nonempty := by
    by_contra hn
    have he : T∩V=∅ := Finset.not_nonempty_iff_eq_empty.mp hn
    have hh := Finset.card_union_add_card_inter T V
    rw [he,Finset.card_empty,add_zero,hv] at hh
    have hbound : (T∪V).card≤Fintype.card F := Finset.card_le_univ _
    omega
  have hsq : ∀ z∈T,∃ a:F,a^2=z := by
    intro z hz
    rcases Finset.mem_insert.mp hz with hz|hz
    · exact ⟨0,by simp [hz]⟩
    · obtain ⟨a,_,ha⟩ := Finset.mem_image.mp hz
      exact ⟨a,ha⟩
  obtain ⟨z,hz⟩ := hinter
  obtain ⟨a,ha⟩ := hsq z (Finset.mem_inter.mp hz).1
  obtain ⟨w,hw,he⟩ := Finset.mem_image.mp (Finset.mem_inter.mp hz).2
  obtain ⟨b,hb⟩ := hsq w hw
  exact ⟨a,b,by rw [ha,hb,←he]; ring⟩
theorem positive_prime_characteristic_three_squares (p : ℕ) [Fact p.Prime] [CharP F p]
    (hp : 2<p) (c : F) : ∃ x y z : F,c=x^2+y^2+z^2 := by
  have h2 : (2:F)≠0 := by
    intro hh
    have hd : p∣2 := (CharP.cast_eq_zero_iff F p 2).mp (by exact_mod_cast hh)
    have hp2 := Nat.le_of_dvd (by decide : 0<2) hd
    omega
  obtain ⟨a,b,h⟩ := finite_two_squares (-1 : ZMod p)
  let f : ZMod p→+*F := ZMod.castHom (dvd_refl p) F
  have hh := congrArg f h
  simp only [map_neg,map_one,map_add,map_pow] at hh
  exact three_squares_of_minus_one (f a) (f b) hh.symm h2 c
#print axioms gram_diag
#print axioms gram_pair
#print axioms gram_column_sum
#print axioms gram_weighted_column
#print axioms gram_independent_coefficients
#print axioms centroid_dot
#print axioms centroid_q
#print axioms centroid_pair
#print axioms centroid_extension
#print axioms centroid_extension_injective
#print axioms actual_degenerate_extension
#print axioms equilateral_implies_gram
#print axioms three_squares_of_minus_one
#print axioms split_norm_surjective
#print axioms square_eq_iff
#print axioms finite_two_squares
#print axioms positive_prime_characteristic_three_squares
end EquilateralGramFormal
