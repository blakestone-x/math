import PairCorrections
open scoped BigOperators
open Finset Matrix
namespace RationalSupport
noncomputable section
set_option linter.unusedSectionVars false
variable {K:Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
def scale (x:K):K := (1+x)⁻¹
theorem scale_pos (x:K) (hx:0≤x):0<scale x := inv_pos.2 (by linarith)
theorem scaled_norm_lt (x:K) (hx:0≤x) : scale x^2*x<1 := by
  unfold scale
  have hp:0<1+x:=by linarith
  rw [inv_pow,inv_mul_eq_div]
  apply (div_lt_iff₀ (by positivity)).2
  nlinarith
def fillPrivate {m:ℕ} (kind:OrderedPair m→Kind) (v:Fin m→Fin 3→K)
    (u:Fin m→Fin 4→K) (i:Fin m) : Row m kind→K
  | .inl j=>scale (dot (rawNamed kind v i) (rawNamed kind v i))*v i j
  | .inr (.inl p)=>scale (dot (rawNamed kind v i) (rawNamed kind v i))*correction kind v p i
  | .inr (.inr p)=>if p.1=i then u i p.2 else 0
theorem fillPrivate_dot {m:ℕ} (kind:OrderedPair m→Kind) (v:Fin m→Fin 3→K)
    (u:Fin m→Fin 4→K) (i j:Fin m) :
    dot (fillPrivate kind v u i) (fillPrivate kind v u j)=
      scale (dot (rawNamed kind v i) (rawNamed kind v i)) *
      scale (dot (rawNamed kind v j) (rawNamed kind v j)) *
      dot (rawNamed kind v i) (rawNamed kind v j) +
      (if i=j then dot (u i) (u j) else 0) := by
  classical
  let a := scale (dot (rawNamed kind v i) (rawNamed kind v i))
  let b := scale (dot (rawNamed kind v j) (rawNamed kind v j))
  have Hprivate : (∑ p:Fin m×Fin 4, (if p.1=i then u i p.2 else 0)*(if p.1=j then u j p.2 else 0))
      = if i=j then dot (u i) (u j) else 0 := by
    rw [Fintype.sum_prod_type]
    by_cases h:i=j
    · subst j
      rw [if_pos rfl]
      rw [sum_eq_single i]
      · simp [dot,dotProduct]
      · intro z hz hzi
        simp [hzi]
      · simp
    · rw [if_neg h]
      apply sum_eq_zero
      intro z hz
      by_cases hz':z=i
      · subst z; simp [h]
      · simp [hz']
  have he1 : (∑ k:Fin 3,(a*v i k)*(b*v j k))=a*b*∑ k:Fin 3,v i k*v j k := by
    rw [mul_sum]
    apply sum_congr rfl
    intro k hk
    ring
  have he2 : (∑ k:PairRow m kind,(a*correction kind v k i)*(b*correction kind v k j))=
      a*b*∑ k:PairRow m kind,correction kind v k i*correction kind v k j := by
    rw [mul_sum]
    apply sum_congr rfl
    intro k hk
    ring
  change dot (fillPrivate kind v u i) (fillPrivate kind v u j)=
    a*b*dot (rawNamed kind v i) (rawNamed kind v j)+(if i=j then dot (u i) (u j) else 0)
  unfold dot dotProduct at ⊢
  simp only [Fintype.sum_sum_type,fillPrivate,rawNamed,zero_mul,sum_const_zero,add_zero]
  change (∑ k:Fin 3,(a*v i k)*(b*v j k))+
    ((∑ k:PairRow m kind,(a*correction kind v k i)*(b*correction kind v k j))+
      (∑ p:Fin m×Fin 4, (if p.1=i then u i p.2 else 0)*(if p.1=j then u j p.2 else 0))) =
    a*b*((∑ k:Fin 3,v i k*v j k)+(∑ k:PairRow m kind,correction kind v k i*correction kind v k j))+
    (if i=j then _ else 0)
  rw [he1,he2,Hprivate]
  simp [dot,dotProduct,mul_add,add_assoc]
theorem fillPrivate_support {m:ℕ} (kind:OrderedPair m→Kind) (v:Fin m→Fin 3→K)
    (hv:Selective kind v) (u:Fin m→Fin 4→K) (hu:∀ i j,u i j≠0) (i:Fin m) (r:Row m kind) :
    fillPrivate kind v u i r≠0↔namedSupport kind r i := by
  have hscale := (scale_pos _ (dot_nonneg (rawNamed kind v i))).ne'
  rcases r with r|r
  · simp [fillPrivate,namedSupport,hscale,hv.1]
  · rcases r with r|r
    · simp [fillPrivate,namedSupport,hscale,correction_support kind v hv]
    · simp [fillPrivate,namedSupport,hu,eq_comm]
theorem named_orthonormal_realization {m:ℕ} (kind:OrderedPair m→Kind)
    (hFour:∀ d:K,0<d→∃ u:Fin 4→K,dot u u=d∧∀ k,u k≠0)
    (v:Fin m→Fin 3→K) (hv:Selective kind v) :
    ∃ w:Fin m→Row m kind→K,
      (∀ i j,dot (w i) (w j)=if i=j then 1 else 0) ∧
      (∀ i r,w i r≠0↔namedSupport kind r i) := by
  classical
  have H : ∀ i:Fin m,∃ u:Fin 4→K,
      dot u u=1-scale (dot (rawNamed kind v i) (rawNamed kind v i))^2*
        dot (rawNamed kind v i) (rawNamed kind v i) ∧ ∀ k,u k≠0 := by
    intro i
    apply hFour
    linarith [scaled_norm_lt _ (dot_nonneg (rawNamed kind v i))]
  choose u hu using H
  refine ⟨fillPrivate kind v u,?_,fun i r=>fillPrivate_support kind v hv u (fun i=>(hu i).2) i r⟩
  intro i j
  rw [fillPrivate_dot]
  by_cases h:i=j
  · subst j
    rw [(hu i).1]
    simp
    ring
  · rw [rawNamed_orthogonal kind v hv i j h]
    simp [h]
end
end RationalSupport

#print axioms RationalSupport.scale
#print axioms RationalSupport.scale_pos
#print axioms RationalSupport.scaled_norm_lt
#print axioms RationalSupport.fillPrivate
#print axioms RationalSupport.fillPrivate_dot
#print axioms RationalSupport.fillPrivate_support
#print axioms RationalSupport.named_orthonormal_realization
