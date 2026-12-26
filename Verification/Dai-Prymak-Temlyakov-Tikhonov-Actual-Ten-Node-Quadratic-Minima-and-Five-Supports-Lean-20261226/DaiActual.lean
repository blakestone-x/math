import DaiNodeCert
open Finset
namespace DaiNodes
def Exact (S : Finset (Fin 10)) (w : Fin 10→ℝ) : Prop :=
  ∀ k : Fin 6, ∑ i∈S,w i*(column i k:ℝ)=(target k:ℝ)
theorem dual_exact (S : Finset (Fin 10)) (w : Fin 10→ℝ) (h : Exact S w)
    (l : Fin 6→ℤ) :
    (∑ i∈S,w i*(dot l i:ℝ))=(td l:ℝ) := by
  unfold dot td
  push_cast
  calc
    _ = ∑ i∈S,∑ k,(l k:ℝ)*(w i*(column i k:ℝ)) := by
      apply Finset.sum_congr rfl
      intro i hi
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro k hk
      ring
    _ = ∑ k,∑ i∈S,(l k:ℝ)*(w i*(column i k:ℝ)) := Finset.sum_comm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro k hk
      rw [←Finset.mul_sum,h k]
theorem no_positive_five (S : Finset (Fin 10)) (w : Fin 10→ℝ) (hS : S.card=5)
    (hw : ∀ i∈S,0≤w i) : ¬Exact S w := by
  intro h
  obtain ⟨ht,hc⟩ := cert5_verified S hS
  have hh := dual_exact S w h (cert5 S)
  have hn : 0≤∑ i∈S,w i*(dot (cert5 S) i:ℝ) :=
    Finset.sum_nonneg (fun i hi=>mul_nonneg (hw i hi) (by exact_mod_cast hc i hi))
  have hneg : (td (cert5 S):ℝ)<0 := by exact_mod_cast ht
  linarith
theorem no_signed_three (S : Finset (Fin 10)) (w : Fin 10→ℝ) (hS : S.card=3) : ¬Exact S w := by
  intro h
  obtain ⟨ht,hc⟩ := cert3_verified S hS
  have hh := dual_exact S w h (cert3 S)
  have hz : (∑ i∈S,w i*(dot (cert3 S) i:ℝ))=0 := Finset.sum_eq_zero (fun i hi=>by rw [hc i hi]; simp)
  have hneg : (td (cert3 S):ℝ)<0 := by exact_mod_cast ht
  linarith
noncomputable def extendWeight (S : Finset (Fin 10)) (w : Fin 10→ℝ) (i : Fin 10) : ℝ :=
  if i∈S then w i else 0
theorem exact_extend (S T : Finset (Fin 10)) (hST : S⊆T) (w : Fin 10→ℝ) (h : Exact S w) :
    Exact T (extendWeight S w) := by
  intro k
  calc
    _ = ∑ i∈S,extendWeight S w i*(column i k:ℝ) := by
      symm
      apply Finset.sum_subset hST
      intro i hi hni
      simp [extendWeight,hni]
    _ = _ := by
      convert h k using 1
      apply Finset.sum_congr rfl
      intro i hi
      simp [extendWeight,hi]
theorem no_positive_at_most_five (S : Finset (Fin 10)) (w : Fin 10→ℝ)
    (hS : S.card≤5) (hw : ∀ i∈S,0≤w i) : ¬Exact S w := by
  intro h
  obtain ⟨T,hST,_,hT⟩ := Finset.exists_subsuperset_card_eq (Finset.subset_univ S) hS
    (show 5≤(Finset.univ : Finset (Fin 10)).card by decide)
  exact no_positive_five T (extendWeight S w) hT (fun i _=>by
    unfold extendWeight
    split_ifs with hi
    · exact hw i hi
    · norm_num) (exact_extend S T hST w h)
theorem no_signed_at_most_three (S : Finset (Fin 10)) (w : Fin 10→ℝ) (hS : S.card≤3) :
    ¬Exact S w := by
  intro h
  obtain ⟨T,hST,_,hT⟩ := Finset.exists_subsuperset_card_eq (Finset.subset_univ S) hS
    (show 3≤(Finset.univ : Finset (Fin 10)).card by decide)
  exact no_signed_three T (extendWeight S w) hT (exact_extend S T hST w h)
def signedS : Finset (Fin 10) := {0,1,2,3}
def positiveS : Finset (Fin 10) := {0,1,2,4,5,7}
noncomputable def signedWeight : Fin 10→ℝ := ![1/9,1/9,1/9,-1,0,0,0,0,0,0]
noncomputable def positiveWeight : Fin 10→ℝ := fun i=> (![1568,245,686,0,270,324,0,27,0,0] i : ℝ)/35280
noncomputable def fullWeight : Fin 10→ℝ := fun i=> (![9604,9604,9604,9604,49409,49609,46009,48209,47369,47809] i : ℝ)/9604000
theorem signedS_card : signedS.card=4 := by decide
theorem positiveS_card : positiveS.card=6 := by decide
theorem signed_rule : Exact signedS signedWeight := by
  intro k
  have hz (i : Fin 10) (hi : i ∉ signedS) : signedWeight i=0 := by
    fin_cases i <;> norm_num [signedS,signedWeight,Fin.ext_iff] at *
  rw [Finset.sum_subset (Finset.subset_univ signedS) (fun i _ hi=>by rw [hz i hi,zero_mul])]
  fin_cases k <;> norm_num [signedWeight,column,target,Fin.sum_univ_succ]
theorem positive_rule : Exact positiveS positiveWeight ∧ ∀ i∈positiveS,0<positiveWeight i := by
  constructor
  · intro k
    have hz (i : Fin 10) (hi : i ∉ positiveS) : positiveWeight i=0 := by
      fin_cases i <;> norm_num [positiveS,positiveWeight,Fin.ext_iff] at *
    rw [Finset.sum_subset (Finset.subset_univ positiveS) (fun i _ hi=>by rw [hz i hi,zero_mul])]
    fin_cases k <;> norm_num [positiveWeight,column,target,Fin.sum_univ_succ]
  · intro i hi
    fin_cases i <;> norm_num [positiveS,positiveWeight,Fin.ext_iff] at *
theorem full_rule : Exact Finset.univ fullWeight ∧ ∀ i,0<fullWeight i := by
  constructor
  · intro k
    fin_cases k <;> norm_num [fullWeight,column,target,Fin.sum_univ_succ]
  · intro i
    fin_cases i <;> norm_num [fullWeight]
theorem signed_minimum : (∃ S w,S.card=4 ∧ Exact S w) ∧
    ∀ S w,Exact S w→4≤S.card := by
  refine ⟨⟨signedS,signedWeight,signedS_card,signed_rule⟩,?_⟩
  intro S w h
  by_contra! hn
  exact no_signed_at_most_three S w (by omega) h
theorem positive_minimum : (∃ S w,S.card=6∧Exact S w∧∀ i∈S,0<w i) ∧
    ∀ S w,Exact S w→(∀ i∈S,0≤w i)→6≤S.card := by
  refine ⟨⟨positiveS,positiveWeight,positiveS_card,positive_rule.1,positive_rule.2⟩,?_⟩
  intro S w h hw
  by_contra! hn
  exact no_positive_at_most_five S w (by omega) hw h
#print axioms dual_exact
#print axioms no_positive_at_most_five
#print axioms no_signed_at_most_three
#print axioms signed_minimum
#print axioms positive_minimum
#print axioms full_rule
def node : Fin 10→Fin 3→ℤ :=
  ![![4,1,1],![1,4,1],![1,1,4],![1,1,1],![-5,3,8],![-1,9,-4],![3,8,5],![-9,4,-1],![4,-1,9],![-8,-5,3]]
def nodeColumn (i : Fin 10) : Fin 6→ℤ :=
  ![(node i 0)^2,(node i 1)^2,(node i 2)^2,node i 0*node i 1,node i 0*node i 2,node i 1*node i 2]
theorem column_matches : ∀ i k,column i k=nodeColumn i k := by decide
noncomputable def evaluate (i : Fin 10) (f : Fin 3→ℝ) : ℝ :=
  ∑ k,f k*(node i k:ℝ)
noncomputable def moment (S : Finset (Fin 10)) (w : Fin 10→ℝ) (k : Fin 6) :=
  ∑ i∈S,w i*(column i k:ℝ)
def QuadExact (S : Finset (Fin 10)) (w : Fin 10→ℝ) : Prop :=
  ∀ f : Fin 3→ℝ, ∑ i∈S,w i*(evaluate i f)^2=∑ k,(f k)^2
theorem quadratic_expansion (S : Finset (Fin 10)) (w : Fin 10→ℝ) (f : Fin 3→ℝ) :
    (∑ i∈S,w i*(evaluate i f)^2)=
      (f 0)^2*moment S w 0+(f 1)^2*moment S w 1+(f 2)^2*moment S w 2+
      2*f 0*f 1*moment S w 3+2*f 0*f 2*moment S w 4+2*f 1*f 2*moment S w 5 := by
  have he (i : Fin 10) : w i*(evaluate i f)^2 =
      (f 0)^2*(w i*(column i 0:ℝ))+(f 1)^2*(w i*(column i 1:ℝ))+(f 2)^2*(w i*(column i 2:ℝ))+
      2*f 0*f 1*(w i*(column i 3:ℝ))+2*f 0*f 2*(w i*(column i 4:ℝ))+2*f 1*f 2*(w i*(column i 5:ℝ)) := by
    unfold evaluate
    rw [Fin.sum_univ_three]
    have h0 : column i 0=(node i 0)^2 := (column_matches i 0).trans rfl
    have h1 : column i 1=(node i 1)^2 := (column_matches i 1).trans rfl
    have h2 : column i 2=(node i 2)^2 := (column_matches i 2).trans rfl
    have h3 : column i 3=node i 0*node i 1 := (column_matches i 3).trans rfl
    have h4 : column i 4=node i 0*node i 2 := (column_matches i 4).trans rfl
    have h5 : column i 5=node i 1*node i 2 := (column_matches i 5).trans rfl
    rw [h0,h1,h2,h3,h4,h5]
    push_cast
    ring
  simp_rw [he,Finset.sum_add_distrib,←Finset.mul_sum,moment]
theorem target_pattern : ∀ k : Fin 6,target k=(if k.val<3 then 1 else 0) := by decide
theorem exact_iff_quadExact (S : Finset (Fin 10)) (w : Fin 10→ℝ) :
    Exact S w ↔ QuadExact S w := by
  constructor
  · intro h f
    have hm (k : Fin 6) : moment S w k=(target k:ℝ) := h k
    rw [quadratic_expansion,hm,hm,hm,hm,hm,hm,Fin.sum_univ_three]
    simp [target_pattern]
  · intro h
    have h0 := h ![1,0,0]
    have h1 := h ![0,1,0]
    have h2 := h ![0,0,1]
    have h01 := h ![1,1,0]
    have h02 := h ![1,0,1]
    have h12 := h ![0,1,1]
    rw [quadratic_expansion,Fin.sum_univ_three] at h0 h1 h2 h01 h02 h12
    norm_num [show (![1,0,0]:Fin 3→ℝ) 2=0 by rfl,show (![0,1,0]:Fin 3→ℝ) 2=0 by rfl,
      show (![0,0,1]:Fin 3→ℝ) 2=1 by rfl,show (![1,1,0]:Fin 3→ℝ) 2=0 by rfl,
      show (![1,0,1]:Fin 3→ℝ) 2=1 by rfl,show (![0,1,1]:Fin 3→ℝ) 2=1 by rfl] at h0 h1 h2 h01 h02 h12
    intro k
    change moment S w k=(target k:ℝ)
    rw [target_pattern]
    fin_cases k
    · norm_num; exact h0
    · norm_num; exact h1
    · norm_num; exact h2
    · norm_num; change moment S w 3=0; linarith
    · norm_num; change moment S w 4=0; linarith
    · norm_num; change moment S w 5=0; linarith
theorem actual_quadratic_signed_minimum : (∃ S w,S.card=4 ∧ QuadExact S w) ∧
    ∀ S w,QuadExact S w→4≤S.card := by
  simpa only [←exact_iff_quadExact] using signed_minimum
theorem actual_quadratic_positive_minimum : (∃ S w,S.card=6∧QuadExact S w∧∀ i∈S,0<w i) ∧
    ∀ S w,QuadExact S w→(∀ i∈S,0≤w i)→6≤S.card := by
  simpa only [←exact_iff_quadExact] using positive_minimum
#print axioms column_matches
#print axioms exact_iff_quadExact
#print axioms actual_quadratic_signed_minimum
#print axioms actual_quadratic_positive_minimum
noncomputable def normalization : ℝ := ∑ i,(fullWeight i)
noncomputable def probability (i : Fin 10) : ℝ := fullWeight i/normalization
theorem normalization_pos : 0<normalization := by
  unfold normalization
  apply Finset.sum_pos
  · exact fun i _=>full_rule.2 i
  · simp
theorem probability_pos : ∀ i,0<probability i := fun i=>div_pos (full_rule.2 i) normalization_pos
theorem probability_sum : ∑ i,probability i=1 := by
  unfold probability
  rw [←Finset.sum_div,←normalization,div_self normalization_pos.ne']
theorem probability_quadratic (f : Fin 3→ℝ) :
    (∑ i,probability i*(evaluate i f)^2)=(∑ k,(f k)^2)/normalization := by
  simp_rw [show ∀ i, probability i*(evaluate i f)^2=(fullWeight i*(evaluate i f)^2)/normalization by intro i; unfold probability; ring,←Finset.sum_div]
  rw [(exact_iff_quadExact _ _).mp full_rule.1 f]

def ProbQuadExact (S : Finset (Fin 10)) (w : Fin 10→ℝ) : Prop :=
  ∀ f : Fin 3→ℝ, ∑ i∈S,w i*(evaluate i f)^2=∑ i,probability i*(evaluate i f)^2
theorem probExact_iff_scaled (S : Finset (Fin 10)) (w : Fin 10→ℝ) :
    ProbQuadExact S w ↔ QuadExact S (fun i=>normalization*w i) := by
  constructor
  · intro h f
    have hh := h f
    rw [probability_quadratic] at hh
    have he : (∑ i∈S,normalization*w i*(evaluate i f)^2)=normalization*(∑ i∈S,w i*(evaluate i f)^2) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [he,hh]
    field_simp [normalization_pos.ne']
  · intro h f
    have hh := h f
    have he : (∑ i∈S,normalization*w i*(evaluate i f)^2)=normalization*(∑ i∈S,w i*(evaluate i f)^2) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i hi
      ring
    rw [he] at hh
    rw [probability_quadratic]
    exact (eq_div_iff normalization_pos.ne').2 (by linarith)
theorem probability_signed_minimum : (∃ S w,S.card=4 ∧ ProbQuadExact S w) ∧
    ∀ S w,ProbQuadExact S w→4≤S.card := by
  obtain ⟨⟨S,w,hS,hw⟩,hmin⟩ := actual_quadratic_signed_minimum
  refine ⟨⟨S,fun i=>w i/normalization,hS,?_⟩,?_⟩
  · apply (probExact_iff_scaled _ _).2
    have he : (fun i=>normalization*(w i/normalization))=w := by funext i; field_simp [normalization_pos.ne']
    rw [he]
    exact hw
  · intro T v hv
    exact hmin _ _ ((probExact_iff_scaled _ _).1 hv)
theorem probability_positive_minimum : (∃ S w,S.card=6∧ProbQuadExact S w∧∀ i∈S,0<w i) ∧
    ∀ S w,ProbQuadExact S w→(∀ i∈S,0≤w i)→6≤S.card := by
  obtain ⟨⟨S,w,hS,hw,hwp⟩,hmin⟩ := actual_quadratic_positive_minimum
  refine ⟨⟨S,fun i=>w i/normalization,hS,?_ ,?_⟩,?_⟩
  · apply (probExact_iff_scaled _ _).2
    have he : (fun i=>normalization*(w i/normalization))=w := by funext i; field_simp [normalization_pos.ne']
    rw [he]
    exact hw
  · exact fun i hi=>div_pos (hwp i hi) normalization_pos
  · intro T v hv hvp
    exact hmin _ _ ((probExact_iff_scaled _ _).1 hv) (fun i hi=>mul_nonneg normalization_pos.le (hvp i hi))
#print axioms probability_pos
#print axioms probability_sum
#print axioms probability_quadratic
#print axioms probability_signed_minimum
#print axioms probability_positive_minimum
theorem merge_repeated_nodes (m : ℕ) (n : Fin m→Fin 10) (w : Fin m→ℝ) (f : Fin 3→ℝ) :
    (∑ i∈(Finset.univ.image n), (∑ j:Fin m,if n j=i then w j else 0)*(evaluate i f)^2)=
      ∑ j,w j*(evaluate (n j) f)^2 := by
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j hj
  rw [Finset.sum_eq_single (n j)]
  · simp
  · intro i hi hne
    rw [if_neg (Ne.symm hne),zero_mul]
  · intro h
    exact (h (Finset.mem_image.mpr ⟨j,Finset.mem_univ _,rfl⟩)).elim
theorem repeated_signed_lower (m : ℕ) (n : Fin m→Fin 10) (w : Fin m→ℝ)
    (h : ∀ f : Fin 3→ℝ, ∑ j,w j*(evaluate (n j) f)^2=∑ i,probability i*(evaluate i f)^2) :
    4 ≤ m := by
  let S := Finset.univ.image n
  let w' : Fin 10→ℝ := fun i=>∑ j:Fin m,if n j=i then w j else 0
  have hp : ProbQuadExact S w' := by
    intro f
    unfold S w'
    rw [merge_repeated_nodes,h f]
  exact (probability_signed_minimum.2 S w' hp).trans (Finset.card_image_le.trans_eq (Fintype.card_fin m))
theorem repeated_positive_lower (m : ℕ) (n : Fin m→Fin 10) (w : Fin m→ℝ)
    (hw : ∀ j,0≤w j)
    (h : ∀ f : Fin 3→ℝ, ∑ j,w j*(evaluate (n j) f)^2=∑ i,probability i*(evaluate i f)^2) :
    6 ≤ m := by
  let S := Finset.univ.image n
  let w' : Fin 10→ℝ := fun i=>∑ j:Fin m,if n j=i then w j else 0
  have hp : ProbQuadExact S w' := by
    intro f
    unfold S w'
    rw [merge_repeated_nodes,h f]
  have hwp : ∀ i∈S,0≤w' i := by
    intro i _
    unfold w'
    apply Finset.sum_nonneg
    intro j hj
    split_ifs <;> simp [hw j]
  exact (probability_positive_minimum.2 S w' hp hwp).trans (Finset.card_image_le.trans_eq (Fintype.card_fin m))
#print axioms merge_repeated_nodes
#print axioms repeated_signed_lower
#print axioms repeated_positive_lower
end DaiNodes
