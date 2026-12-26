import NechitaCut
open scoped BigOperators
namespace NechitaGeneral
open NechitaRigidity NechitaCut
noncomputable section
set_option maxHeartbeats 3000000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false
def UGram (u : L→Vec) : Mat := fun i j=>dot (u i) (u j)
def UCont (u : L→Vec) : Mat := fun i j=>((if i=j then 1 else 0)+2*UGram u i j)/3
def UObj (u : L→Vec) (A : Mat) : ℝ := ∑ i,∑ j,UGram u i j*A i j
def USum (u : L→Vec) (a b : Fin 3→ℝ) : Vec := fun k=>∑ i : L,pair a b i*u i k
def UFacet (u : L→Vec) (c d : Fin 3→ℝ) : ℝ := (coeffNorm c d+2*normSq (USum u c d))/3
def UMax (u : L→Vec) : Prop := ∀ a b : Fin 3→ℝ,AllSigns a→AllSigns b→normSq (USum u a b)≤10
def UFullTight (u : L→Vec) : Prop := ∀ k l : Fin 3,(∑ i : L,u i k*u i l)=(if k=l then 2 else 0)
theorem ugram_diag (u : L→Vec) (hu : ∀ i,normSq (u i)=1) :
    ∀ i : L,UGram u i i=1 := by
  intro i
  simpa [UGram,dot,normSq,pow_two] using hu i
theorem ucont_diag (u : L→Vec) (hu : ∀ i,normSq (u i)=1) : DiagOne (UCont u) := by
  intro i; simp [UCont,ugram_diag u hu i]; norm_num
theorem ucont_sym (u : L→Vec) : Symmetric (UCont u) := by
  intro i j; simp [UCont,UGram,dot,eq_comm,mul_comm]

theorem u_obj_ray (u : L→Vec) (C V : Mat) (t : ℝ) :
    UObj u (Ray C V t)=UObj u C+t*(UObj u C-UObj u V) := by
  simp only [UObj,Ray,Finset.mul_sum,←Finset.sum_sub_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl; intro i hi
  apply Finset.sum_congr rfl; intro j hj
  ring


theorem u_obj_vertex (u : L→Vec) (a b : Fin 3→ℝ) :
    UObj u (Vertex a b)=normSq (USum u a b) := by
  simp only [UObj,UGram,dot,Vertex,normSq,USum,pow_two,Finset.sum_mul,Finset.mul_sum]
  conv_lhs => arg 2; ext i; rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro k hk
  apply Finset.sum_congr rfl; intro i hi
  apply Finset.sum_congr rfl; intro j hj
  ring


theorem u_facet_gram (u : L→Vec) (c d : Fin 3→ℝ) :
    FacetEval c d (UGram u)=normSq (USum u c d) := by
  have he : FacetEval c d (UGram u)=UObj u (Vertex c d) := by
    simp only [FacetEval,UObj,Vertex]
    apply Finset.sum_congr rfl; intro i hi
    apply Finset.sum_congr rfl; intro j hj
    ring
  rw [he,u_obj_vertex]


theorem u_facet_cont (u : L→Vec) (c d : Fin 3→ℝ) :
    FacetEval c d (UCont u)=UFacet u c d := by
  have hG := u_facet_gram u c d
  have hD : (∑ i : L,∑ j : L,pair c d i*pair c d j*(if i=j then 1 else 0))=coeffNorm c d := by
    simp only [mul_ite,mul_one,mul_zero,Finset.sum_ite_eq',Finset.mem_univ,if_true]
    simp [Fintype.sum_sum_type,pair,coeffNorm,pow_two]
  simp only [FacetEval,UCont,UFacet]
  calc
    _ = ((∑ i : L,∑ j : L,pair c d i*pair c d j*(if i=j then 1 else 0))+
          2*FacetEval c d (UGram u))/3 := by
      simp only [FacetEval,div_eq_mul_inv,Finset.sum_mul,Finset.mul_sum,←Finset.sum_add_distrib]
      apply Finset.sum_congr rfl; intro i hi
      apply Finset.sum_congr rfl; intro j hj
      ring
    _ = _ := by rw [hD,hG]


theorem u_cut_obj_bound (u : L→Vec) (A : Mat) (hA : CutHull A) (hm : UMax u) :
    UObj u A≤10 := by
  obtain ⟨w,hw,hws,hAe⟩ := hA
  have he : UObj u A=∑ e,w e*UObj u (cutVertex e) := by
    simp only [UObj,hAe,Finset.mul_sum]
    conv_lhs => arg 2; ext i; rw [Finset.sum_comm]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro e he
    apply Finset.sum_congr rfl; intro i hi
    apply Finset.sum_congr rfl; intro j hj
    ring
  rw [he]
  calc
    _ ≤ ∑ e,w e*10 := by
      apply Finset.sum_le_sum
      intro e he
      apply mul_le_mul_of_nonneg_left _ (hw e)
      rw [cutVertex,u_obj_vertex]
      exact hm _ _ (cutSign_valid e.1) (cutSign_valid e.2)
    _ = 10 := by rw [←Finset.sum_mul,hws,one_mul]


theorem u_gram_square_sum (u : L→Vec) (ht : UFullTight u) :
    (∑ i : L,∑ j : L,(UGram u i j)^2)=12 := by
  have he : (∑ i : L,∑ j : L,(UGram u i j)^2)=
      ∑ k : Fin 3,∑ l : Fin 3, (∑ i : L,u i k*u i l)^2 := by
    simp only [UGram,dot,pow_two,Finset.sum_mul,Finset.mul_sum]
    conv_lhs => arg 2; ext i; rw [Finset.sum_comm]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro k hk
    conv_lhs => arg 2; ext i; rw [Finset.sum_comm]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro l hl
    apply Finset.sum_congr rfl; intro i hi
    apply Finset.sum_congr rfl; intro j hj
    ring
  rw [he]
  unfold UFullTight at ht
  simp [ht] <;> norm_num


theorem u_cont_obj_tight (u : L→Vec) 
    (hu : ∀ j,normSq (u j)=1) (ht : UFullTight u) : UObj u (UCont u)=10 := by
  have hD : (∑ i : L,∑ j : L, UGram u i j*(if i=j then 1 else 0))=6 := by
    simp [mul_ite,ugram_diag u hu]
  have hS := u_gram_square_sum u ht
  calc
    _ = ((∑ i : L,∑ j : L,UGram u i j*(if i=j then 1 else 0))+
        2*(∑ i : L,∑ j : L,(UGram u i j)^2))/3 := by
      simp only [UObj,UCont,div_eq_mul_inv,Finset.sum_mul,Finset.mul_sum,←Finset.sum_add_distrib]
      apply Finset.sum_congr rfl; intro i hi
      apply Finset.sum_congr rfl; intro j hj
      ring
    _ = _ := by rw [hD,hS]; norm_num



def UTotal (u : L→Vec) : Vec := fun k=>∑ i : L,u i k
def flipCoeff (i j : L) : ℝ := if j=i then -1 else 1

theorem flip_a_valid (i : L) : AllSigns (fun j=>flipCoeff i (Sum.inl j)) := by
  intro j
  by_cases h : Sum.inl j=i <;> simp [flipCoeff,h]
theorem flip_b_valid (i : L) : AllSigns (fun j=>flipCoeff i (Sum.inr j)) := by
  intro j
  by_cases h : Sum.inr j=i <;> simp [flipCoeff,h]

theorem all_plus_sum (u : L→Vec) : USum u (fun _=>1) (fun _=>1)=UTotal u := by
  ext k
  have h : ∀ i : L,pair (fun _=>1) (fun _=>1) i=1 := by intro i; cases i <;> rfl
  simp [USum,UTotal,h]

theorem flip_sum (u : L→Vec) (i : L) :
    USum u (fun j=>flipCoeff i (Sum.inl j)) (fun j=>flipCoeff i (Sum.inr j))=
      (fun k=>UTotal u k-2*u i k) := by
  ext k
  have he : ∀ j : L,pair (fun j=>flipCoeff i (Sum.inl j)) (fun j=>flipCoeff i (Sum.inr j)) j
      = 1-2*(if j=i then 1 else 0) := by
    intro j; cases j <;> simp [pair,flipCoeff] <;> split <;> norm_num
  simp only [USum,he,sub_mul,one_mul,mul_assoc,Finset.sum_sub_distrib,←Finset.mul_sum,UTotal]
  simp [ite_mul]

theorem norm_flip (x y : Vec) :
    normSq (fun k=>x k-2*y k)=normSq x-4*dot x y+4*normSq y := by
  simp [normSq,dot,Fin.sum_univ_three]
  ring

theorem total_dot_sum (u : L→Vec) :
    (∑ i : L,dot (UTotal u) (u i))=normSq (UTotal u) := by
  simp only [dot,normSq,UTotal,pow_two,Finset.sum_mul,Finset.mul_sum]
  rw [Finset.sum_comm]

/-- At least one sign vertex has objective <10 if every sign vertex has
objective ≤10. Proof uses just the all-plus and each one-label-flip patterns. -/
theorem exists_strict_sign_vertex (u : L→Vec) (hu : ∀ i,normSq (u i)=1) (hm : UMax u) :
    ∃ a b : Fin 3→ℝ,AllSigns a ∧ AllSigns b ∧ normSq (USum u a b)<10 := by
  by_contra h
  push Not at h
  have he : ∀ a b,AllSigns a→AllSigns b→normSq (USum u a b)=10 := by
    intro a b ha hb
    exact le_antisymm (hm a b ha hb) (h a b ha hb)
  have hT : normSq (UTotal u)=10 := by
    rw [← all_plus_sum]
    exact he _ _ constant_sign_valid constant_sign_valid
  have hd : ∀ i : L,dot (UTotal u) (u i)=1 := by
    intro i
    have hh := he (fun j=>flipCoeff i (Sum.inl j)) (fun j=>flipCoeff i (Sum.inr j)) (flip_a_valid _) (flip_b_valid _)
    rw [flip_sum,norm_flip,hT,hu i] at hh
    linarith only [hh]
  have hsum : (∑ i : L,dot (UTotal u) (u i))=6 := by simp [hd]
  rw [total_dot_sum,hT] at hsum
  norm_num at hsum

def UZeroTriangle (u : L→Vec) (c d : Fin 3→ℝ) : Prop :=
  (∀ j,SignedZero (c j))∧(∀ j,SignedZero (d j))∧coeffNorm c d=3∧∀ k,USum u c d k=0

theorem u_facet_active (u : L→Vec) (c d : Fin 3→ℝ)
    (hc : 3≤coeffNorm c d)
    (ht : coeffNorm c d=3→(∀ j,SignedZero (c j))∧(∀ j,SignedZero (d j))) :
    1≤FacetEval c d (UCont u) ∧ (FacetEval c d (UCont u)=1→UZeroTriangle u c d) := by
  rw [u_facet_cont]
  have hn := normSq_nonneg (USum u c d)
  constructor
  · unfold UFacet; linarith only [hc,hn]
  · intro h; unfold UFacet at h
    have hz : normSq (USum u c d)=0 := by linarith only [hc,hn,h]
    have he : coeffNorm c d=3 := by linarith only [hz,h]
    obtain ⟨h1,h2⟩ := ht he
    exact ⟨h1,h2,he,normSq_zero _ hz⟩

/-- The initial zero triangle exists for arbitrary six real unit vectors
with the actual 2I tight frame and signed bound, conditional solely on the
credited finite CUT6 facet description and triangle coefficient types. -/
theorem actual_arbitrary_six_has_zero_triangle {F : Type*} [Fintype F] (u : L→Vec)
    (c d : F→Fin 3→ℝ) (hfacet : FacetTypes c d) (hcomplete : CompleteFacets c d)
    (hu : ∀ i,normSq (u i)=1) (ht : UFullTight u) (hm : UMax u) :
    ∃ p : F,UZeroTriangle u (c p) (d p) := by
  by_contra h
  push Not at h
  have hC : ∀ p,1≤FacetEval (c p) (d p) (UCont u) := fun p =>
      (u_facet_active u (c p) (d p) (hfacet p).1 (hfacet p).2).1
  have hstrict : ∀ p,FacetEval (c p) (d p) (UCont u)≠1 := by
    intro p he
    exact h p ((u_facet_active u (c p) (d p) (hfacet p).1 (hfacet p).2).2 he)
  obtain ⟨a,b,ha,hb,hy⟩ := exists_strict_sign_vertex u hu hm
  have hray : ∀ t : ℝ,0<t→
      (∀ p,1≤FacetEval (c p) (d p) (UCont u)+t*(FacetEval (c p) (d p) (UCont u)-FacetEval (c p) (d p) (Vertex a b)))→
      10+t*(10-normSq (USum u a b))≤10 := by
    intro t ht' hf
    let A := Ray (UCont u) (Vertex a b) t
    have hA : CutHull A := hcomplete A
      (ray_sym _ _ _ (ucont_sym u) (vertex_sym a b))
      (ray_diag _ _ _ (ucont_diag u hu) (vertex_diag a b ha hb))
      (by intro p; dsimp [A]; rw [facet_ray]; exact hf p)
    have ho := u_cut_obj_bound u A hA hm
    dsimp [A] at ho
    rw [u_obj_ray,u_cont_obj_tight u hu ht,u_obj_vertex] at ho
    exact ho
  have he := finite_face_ray
    (fun p=>FacetEval (c p) (d p) (UCont u))
    (fun p=>FacetEval (c p) (d p) (Vertex a b)) 10 (normSq (USum u a b))
    hC (fun p hp => False.elim (hstrict p hp)) hray hy.le
  exact (ne_of_lt hy) he


theorem zero_triangle_actual_labels (u : L→Vec) (c d : Fin 3→ℝ) (hz : UZeroTriangle u c d) :
    ∃ i j k : L, i≠j ∧ i≠k ∧ j≠k ∧
      (pair c d i=1 ∨ pair c d i= -1) ∧
      (pair c d j=1 ∨ pair c d j= -1) ∧
      (pair c d k=1 ∨ pair c d k= -1) ∧
      ∀ l : Fin 3,pair c d i*u i l+pair c d j*u j l+pair c d k*u k l=0 := by
  classical
  obtain ⟨hc,hd,hn,he⟩ := hz
  let f := pair c d
  let S : Finset L := Finset.univ.filter fun i=>f i≠0
  have hsig : ∀ i,SignedZero (f i) := by
    intro i; cases i with
    | inl j => exact hc j
    | inr j => exact hd j
  have hsq : ∀ i,(f i)^2=if f i≠0 then 1 else 0 := by
    intro i
    rcases hsig i with h|h|h <;> simp [h]
  have htotal : (∑ i : L,(f i)^2)=3 := by
    simpa [f,Fintype.sum_sum_type,pair,coeffNorm] using hn
  have hcard : S.card=3 := by
    have hh : (∑ i : L,(f i)^2)=(S.card:ℝ) := by
      calc
        _ = ∑ i ∈ S,(1:ℝ) := by
          unfold S
          rw [Finset.sum_filter]
          apply Finset.sum_congr rfl
          intro i hi
          exact hsq i
        _ = _ := by simp
    rw [htotal] at hh
    exact_mod_cast hh.symm
  obtain ⟨i,j,k,hij,hik,hjk,hS⟩ := Finset.card_eq_three.mp hcard
  have hi : i∈S := by rw [hS]; simp
  have hj : j∈S := by rw [hS]; simp
  have hk : k∈S := by rw [hS]; simp
  have hnonzero : ∀ p∈S, f p=1 ∨ f p= -1 := by
    intro p hp
    have hne : f p≠0 := (Finset.mem_filter.mp hp).2
    rcases hsig p with h|h|h
    · exact Or.inr h
    · exact False.elim (hne h)
    · exact Or.inl h
  refine ⟨i,j,k,hij,hik,hjk,hnonzero i hi,hnonzero j hj,hnonzero k hk,?_⟩
  intro l
  have hsum : (∑ p ∈ S,f p*u p l)=(∑ p : L,f p*u p l) := by
    rw [Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro p hp
    by_cases hh : f p=0 <;> simp [hh]
  have hzsum : (∑ p : L,f p*u p l)=0 := he l
  rw [hzsum,hS] at hsum
  simpa [Finset.sum_insert,Finset.mem_insert,Finset.mem_singleton,hij,hik,hjk,add_assoc,f] using hsum

theorem actual_distinct_signed_zero_triangle {F : Type*} [Fintype F] (u : L→Vec)
    (c d : F→Fin 3→ℝ) (hfacet : FacetTypes c d) (hcomplete : CompleteFacets c d)
    (hu : ∀ i,normSq (u i)=1) (ht : UFullTight u) (hm : UMax u) :
    ∃ i j k : L,i≠j ∧ i≠k ∧ j≠k ∧
      ∃ a b e : ℝ,(a=1 ∨ a= -1) ∧ (b=1 ∨ b= -1) ∧ (e=1 ∨ e= -1) ∧
        ∀ l : Fin 3,a*u i l+b*u j l+e*u k l=0 := by
  obtain ⟨p,hp⟩ := actual_arbitrary_six_has_zero_triangle u c d hfacet hcomplete hu ht hm
  obtain ⟨i,j,k,hij,hik,hjk,hi,hj,hk,he⟩ := zero_triangle_actual_labels u (c p) (d p) hp
  exact ⟨i,j,k,hij,hik,hjk,_,_,_,hi,hj,hk,he⟩

end
end NechitaGeneral
