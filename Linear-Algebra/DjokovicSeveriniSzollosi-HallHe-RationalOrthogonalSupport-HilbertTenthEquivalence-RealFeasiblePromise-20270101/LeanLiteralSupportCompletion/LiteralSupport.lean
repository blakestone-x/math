import DenseComplement
open scoped BigOperators
open Finset Matrix
namespace RationalSupport
noncomputable section
set_option linter.unusedSectionVars false
variable {K:Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
def namedSet {m:ℕ} (kind:OrderedPair m→Kind) : Finset (Row m kind) :=
  univ.image (namedIndex kind)
theorem namedIndex_injective {m:ℕ} (kind:OrderedPair m→Kind) : Function.Injective (namedIndex kind) := by
  intro i j H
  simpa [namedIndex] using H
def liftedNamed {m:ℕ} (kind:OrderedPair m→Kind) (w:Fin m→Row m kind→K) : Row m kind→Row m kind→K
  | .inl _ => 0
  | .inr (.inl _) => 0
  | .inr (.inr p) => if p.2=0 then w p.1 else 0
theorem lifted_at_named {m:ℕ} (kind:OrderedPair m→Kind) (w:Fin m→Row m kind→K) (i:Fin m) :
    liftedNamed kind w (namedIndex kind i)=w i := by simp [liftedNamed,namedIndex]
theorem named_lift_orthonormal {m:ℕ} (kind:OrderedPair m→Kind) (w:Fin m→Row m kind→K)
    (hw:∀ i j,dot (w i) (w j)=if i=j then 1 else 0) :
    NamedOrthonormal (namedSet kind) (liftedNamed kind w) := by
  intro a ha b hb
  obtain ⟨i,_,rfl⟩ := mem_image.1 ha
  obtain ⟨j,_,rfl⟩ := mem_image.1 hb
  rw [lifted_at_named,lifted_at_named,hw]
  simp [namedIndex]
theorem named_lift_private {m:ℕ} (kind:OrderedPair m→Kind) (w:Fin m→Row m kind→K)
    (hw:∀ i r,w i r≠0↔namedSupport kind r i) :
    PrivateProperty (namedSet kind) (liftedNamed kind w) := by
  intro c hc r
  obtain ⟨i,_,rfl⟩ := mem_image.1 hc
  let k0 : Row m kind := Sum.inr (Sum.inr (i,0))
  let k1 : Row m kind := Sum.inr (Sum.inr (i,1))
  have hk:k0≠k1 := by simp [k0,k1]
  obtain ⟨k,hr⟩ : ∃ k:Fin 4,(Sum.inr (Sum.inr (i,k)):Row m kind)≠r := by
    by_cases h:k0=r
    · exact ⟨1,fun H=>hk (h.trans H.symm)⟩
    · exact ⟨0,h⟩
  refine ⟨Sum.inr (Sum.inr (i,k)),hr,?_,?_⟩
  · rw [lifted_at_named,hw]
    simp [namedSupport]
  · intro c hc hne
    obtain ⟨j,_,rfl⟩ := mem_image.1 hc
    rw [lifted_at_named]
    have hji:j≠i := fun H=>hne (congrArg (namedIndex kind) H)
    by_contra! H
    exact hji ((hw j _).1 H)
def pattern {m:ℕ} (kind:OrderedPair m→Kind) (r c:Row m kind) : Prop :=
  ∀ i:Fin m,c=namedIndex kind i→namedSupport kind r i
def SupportRealizable {m:ℕ} (kind:OrderedPair m→Kind) (K:Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K] : Prop :=
  ∃ Q:Row m kind→Row m kind→K,NamedOrthonormal univ Q ∧
    ∀ c r,Q c r≠0↔pattern kind r c
theorem selective_to_support {m:ℕ} (kind:OrderedPair m→Kind)
    (hFour:∀ d:K,0<d→∃ u:Fin 4→K,dot u u=d ∧ ∀ k,u k≠0)
    (v:Fin m→Fin 3→K) (hv:Selective kind v) : SupportRealizable kind K := by
  obtain ⟨w,hw,hs⟩ := named_orthonormal_realization kind hFour v hv
  obtain ⟨Q,hQ,hmatch,hdense⟩ := extend_dense (namedSet kind) (liftedNamed kind w)
    (named_lift_orthonormal kind w hw) (named_lift_private kind w hs)
  refine ⟨Q,hQ,?_⟩
  intro c r
  by_cases hc:c∈namedSet kind
  · obtain ⟨i,_,rfl⟩ := mem_image.1 hc
    have hi : namedIndex kind i∈namedSet kind := mem_image.2 ⟨i,mem_univ _,rfl⟩
    rw [hmatch _ hi,lifted_at_named,hs]
    constructor
    · intro H j hj
      rwa [←namedIndex_injective kind hj]
    · intro H
      exact H i rfl
  · constructor
    · intro _ i hi
      exact (hc (mem_image.2 ⟨i,mem_univ _,hi.symm⟩)).elim
    · intro _
      exact hdense c hc r
theorem named_pattern_iff {m:ℕ} (kind:OrderedPair m→Kind) (r:Row m kind) (i:Fin m) :
    pattern kind r (namedIndex kind i)↔namedSupport kind r i := by
  constructor
  · intro H; exact H i rfl
  · intro H j hj
    rwa [←namedIndex_injective kind hj]
theorem pair_other_support_zero {m:ℕ} (kind:OrderedPair m→Kind)
    (w:Fin m→Row m kind→K) (hw:∀ i r,w i r≠0↔namedSupport kind r i)
    (p q:OrderedPair m) (hpq:p≠q) (k:Fin (kind q).rows) :
    w p.val.1 (Sum.inr (Sum.inl ⟨q,k⟩))*w p.val.2 (Sum.inr (Sum.inl ⟨q,k⟩))=0 := by
  by_contra! H
  have ha := (hw _ _).1 (left_ne_zero_of_mul H)
  have hb := (hw _ _).1 (right_ne_zero_of_mul H)
  change p.val.1=q.val.1 ∨ p.val.1=q.val.2 at ha
  change p.val.2=q.val.1 ∨ p.val.2=q.val.2 at hb
  have hp:=p.property
  have hq:=q.property
  apply hpq
  apply Subtype.ext
  apply Prod.ext <;> rcases ha with ha|ha <;> rcases hb with hb|hb <;> omega
theorem named_overlap_exact {m:ℕ} (kind:OrderedPair m→Kind)
    (w:Fin m→Row m kind→K) (hw:∀ i r,w i r≠0↔namedSupport kind r i)
    (p:OrderedPair m) :
    dot (w p.val.1) (w p.val.2)=
      dot (fun k:Fin 3=>w p.val.1 (Sum.inl k)) (fun k:Fin 3=>w p.val.2 (Sum.inl k))+
      ∑ k:Fin (kind p).rows,w p.val.1 (Sum.inr (Sum.inl ⟨p,k⟩)) *
        w p.val.2 (Sum.inr (Sum.inl ⟨p,k⟩)) := by
  classical
  unfold dot dotProduct
  rw [Fintype.sum_sum_type,Fintype.sum_sum_type]
  congr 1
  have hpriv : ∑ k:Fin m×Fin 4,w p.val.1 (Sum.inr (Sum.inr k))*w p.val.2 (Sum.inr (Sum.inr k))=0 := by
    apply sum_eq_zero
    intro k _
    by_contra! H
    have ha := (hw _ _).1 (left_ne_zero_of_mul H)
    have hb := (hw _ _).1 (right_ne_zero_of_mul H)
    change p.val.1=k.1 at ha
    change p.val.2=k.1 at hb
    exact p.property.ne (ha.trans hb.symm)
  rw [hpriv,add_zero,Fintype.sum_sigma,sum_eq_single p]
  · intro q hq hne
    apply sum_eq_zero
    intro k hk
    exact pair_other_support_zero kind w hw p q hne.symm k
  · simp
theorem support_to_selective {m:ℕ} (kind:OrderedPair m→Kind)
    (h:SupportRealizable kind K) :
    ∃ v:Fin m→Fin 3→K,Selective kind v := by
  obtain ⟨Q,hQ,hS⟩ := h
  let w := fun (i:Fin m) r=>Q (namedIndex kind i) r
  have hw : ∀ i r,w i r≠0↔namedSupport kind r i := fun i r=>(hS _ _).trans (named_pattern_iff kind r i)
  let v := fun (i:Fin m) (j:Fin 3)=>w i (Sum.inl j)
  have H : ∀ p:OrderedPair m,dot (w p.val.1) (w p.val.2)=0 := by
    intro p
    exact by simpa [w,namedIndex,p.property.ne] using hQ (namedIndex kind p.val.1) (mem_univ _) (namedIndex kind p.val.2) (mem_univ _)
  refine ⟨v,fun i j=>(hw i _).2 trivial,?_,?_⟩
  · intro p hkind
    have hp := named_overlap_exact kind w hw p
    have hz : ∑ k:Fin (kind p).rows,w p.val.1 (Sum.inr (Sum.inl ⟨p,k⟩)) *
      w p.val.2 (Sum.inr (Sum.inl ⟨p,k⟩))=0 := by
      apply sum_eq_zero
      intro k hk
      have h0 : (kind p).rows=0 := by rw [hkind]; rfl
      have h := k.isLt.trans_le (Nat.le_of_eq h0)
      omega
    rw [H p,hz,add_zero] at hp
    exact hp.symm
  · intro p hkind hz
    have hp := named_overlap_exact kind w hw p
    let k0 : Fin (kind p).rows := ⟨0,by simp [hkind,Kind.rows]⟩
    have he : ∑ k:Fin (kind p).rows,w p.val.1 (Sum.inr (Sum.inl ⟨p,k⟩)) *
      w p.val.2 (Sum.inr (Sum.inl ⟨p,k⟩))=
      w p.val.1 (Sum.inr (Sum.inl ⟨p,k0⟩))*w p.val.2 (Sum.inr (Sum.inl ⟨p,k0⟩)) := by
      apply sum_eq_single k0
      · intro k hk hne
        have h1 : (kind p).rows=1 := by rw [hkind]; rfl
        have h := k.isLt.trans_le (Nat.le_of_eq h1)
        have heq:k=k0 := Fin.ext (by dsimp[k0]; omega)
        exact (hne heq).elim
      · simp
    have hleft : w p.val.1 (Sum.inr (Sum.inl ⟨p,k0⟩))≠0 := (hw _ _).2 (Or.inl rfl)
    have hright : w p.val.2 (Sum.inr (Sum.inl ⟨p,k0⟩))≠0 := (hw _ _).2 (Or.inr rfl)
    change dot (fun k:Fin 3=>w p.val.1 (Sum.inl k)) (fun k:Fin 3=>w p.val.2 (Sum.inl k))=0 at hz
    rw [H p,hz,he,zero_add] at hp
    exact (mul_ne_zero hleft hright) hp.symm
theorem rational_support_iff {m:ℕ} (kind:OrderedPair m→Kind) :
    SupportRealizable kind ℚ ↔ ∃ v:Fin m→Fin 3→ℚ,Selective kind v := by
  constructor
  · exact support_to_selective kind
  · rintro ⟨v,hv⟩
    exact selective_to_support kind four_nonzero_rational_squares v hv
theorem real_support_iff {m:ℕ} (kind:OrderedPair m→Kind) :
    SupportRealizable kind ℝ ↔ ∃ v:Fin m→Fin 3→ℝ,Selective kind v := by
  constructor
  · exact support_to_selective kind
  · rintro ⟨v,hv⟩
    exact selective_to_support kind four_nonzero_real_squares v hv
theorem support_rows_share {m:ℕ} (kind:OrderedPair m→Kind) (r s:Row m kind) :
    ∃ c,pattern kind r c ∧ pattern kind s c := by
  refine ⟨Sum.inl (0:Fin 3),?_,?_⟩ <;>
    intro i H <;> simp [namedIndex] at H
theorem support_columns_share {m:ℕ} (kind:OrderedPair m→Kind) (c d:Row m kind) :
    ∃ r,pattern kind r c ∧ pattern kind r d := by
  exact ⟨Sum.inl (0:Fin 3),fun _ _=>trivial,fun _ _=>trivial⟩
def unionSupport {m:ℕ} (kind:OrderedPair m→Kind) (J:Finset (Row m kind)) : Finset (Row m kind) := by
  classical
  exact univ.filter (fun r=>∃ c∈J,pattern kind r c)
theorem strict_hall {m:ℕ} (kind:OrderedPair m→Kind) (J:Finset (Row m kind))
    (hne:J.Nonempty) (hproper:J≠univ) :
    J.card<(unionSupport kind J).card := by
  classical
  by_cases H:∃ c∈J,c∉namedSet kind
  · obtain ⟨c,hc,hcn⟩ := H
    have he : unionSupport kind J=univ := by
      ext r
      simp only [unionSupport,mem_filter,mem_univ,true_and,iff_true]
      refine ⟨c,hc,?_⟩
      intro i hi
      exact (hcn (mem_image.2 ⟨i,mem_univ _,hi.symm⟩)).elim
    rw [he]
    exact card_lt_card (ssubset_of_subset_of_ne (subset_univ _) hproper)
  · push Not at H
    have hsub : J⊆unionSupport kind J := by
      intro c hc
      obtain ⟨i,_,rfl⟩ := mem_image.1 (H c hc)
      unfold unionSupport
      apply mem_filter.2
      refine ⟨mem_univ _,namedIndex kind i,hc,?_⟩
      exact (named_pattern_iff kind _ i).2 rfl
    have Hcore : Sum.inl (0:Fin 3)∈unionSupport kind J := by
      obtain ⟨c,hc⟩ := hne
      unfold unionSupport
      exact mem_filter.2 ⟨mem_univ _,c,hc,fun _ _=>trivial⟩
    have Hnot : Sum.inl (0:Fin 3)∉J := by
      intro hc
      obtain ⟨i,_,hi⟩ := mem_image.1 (H _ hc)
      simp [namedIndex] at hi
    exact card_lt_card (ssubset_of_subset_of_ne hsub (fun he=>Hnot (he.symm ▸ Hcore)))
theorem row_count {m:ℕ} (kind:OrderedPair m→Kind) :
    Fintype.card (Row m kind)=3+ (∑ p:OrderedPair m,(kind p).rows)+4*m := by
  simp [Fintype.card_sigma]
  omega
end
end RationalSupport

#print axioms RationalSupport.namedSet
#print axioms RationalSupport.namedIndex_injective
#print axioms RationalSupport.liftedNamed
#print axioms RationalSupport.lifted_at_named
#print axioms RationalSupport.named_lift_orthonormal
#print axioms RationalSupport.named_lift_private
#print axioms RationalSupport.pattern
#print axioms RationalSupport.SupportRealizable
#print axioms RationalSupport.selective_to_support
#print axioms RationalSupport.named_pattern_iff
#print axioms RationalSupport.pair_other_support_zero
#print axioms RationalSupport.named_overlap_exact
#print axioms RationalSupport.support_to_selective
#print axioms RationalSupport.rational_support_iff
#print axioms RationalSupport.real_support_iff
#print axioms RationalSupport.support_rows_share
#print axioms RationalSupport.support_columns_share
#print axioms RationalSupport.unionSupport
#print axioms RationalSupport.strict_hall
#print axioms RationalSupport.row_count
