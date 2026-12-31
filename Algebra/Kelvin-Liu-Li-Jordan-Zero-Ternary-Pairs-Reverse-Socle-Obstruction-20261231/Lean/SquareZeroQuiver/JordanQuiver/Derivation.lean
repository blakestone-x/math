import JordanQuiver.Pair
namespace JordanQuiver
noncomputable section
open scoped BigOperators
set_option linter.unusedSectionVars false
variable {K V E : Type*} [Field K] {src dst : E→V}
local notation "R" => Q K src dst
variable [DecidableEq V] [DecidableEq E] [Fintype V] [Fintype E]

def NoReverse (src dst : E→V) : Prop := ∀ e f:E, ¬(src e=dst f ∧ dst e=src f)

theorem JDer_square (L : Lin K R) (h : JDer L) (h2 : (2:K)≠0) (x : R) :
    L (x*x)=L x*x+x*L x := by
  have hh := h x x
  unfold jord at hh
  rw [← two_smul K,map_smul] at hh
  apply two_cancel h2
  rw [hh,two_smul]; abel

theorem idemp_der_diag (L : Lin K R) (h : JDer L) (h2 : (2:K)≠0) (v i : V) :
    d (L (idemp v)) i=0 := by
  have hh := JDer_square L h h2 (idemp v)
  rw [idemp_mul,if_pos rfl] at hh
  have hd := congrArg (fun z:R=>d z i) hh
  by_cases hi : i=v
  · subst i; simp at hd; exact hd
  · simpa [hi] using hd

theorem idemp_der_off (L : Lin K R) (h : JDer L) (h2 : (2:K)≠0) (v : V) (e:E)
    (hs : src e≠v) (ht : dst e≠v) : a (L (idemp v)) e=0 := by
  have hh := JDer_square L h h2 (idemp v)
  rw [idemp_mul,if_pos rfl] at hh
  have he := congrArg (fun z:R=>a z e) hh
  simpa [hs,ht] using he

theorem idemp_der_opposite (L : Lin K R) (h : JDer L) (hl : ∀ e,src e≠dst e) (e:E) :
    a (L (idemp (src e))) e = -a (L (idemp (dst e))) e := by
  have hh := h (idemp (src e)) (idemp (dst e))
  rw [jord_idemp,if_neg (hl e),map_zero] at hh
  have he := congrArg (fun z:R=>a z e) hh
  simp [jord,hl,Ne.symm (hl e)] at he
  linear_combination -he

def normalizer (L : Lin K R) : R := ⟨0,fun e => a (L (idemp (dst e))) e⟩
def normal (L : Lin K R) : Lin K R := L-inner (normalizer L)
@[simp] theorem d_normalizer (L : Lin K R) (v:V) : d (normalizer L) v=0 := rfl
@[simp] theorem a_normalizer (L : Lin K R) (e:E) : a (normalizer L) e=a (L (idemp (dst e))) e := rfl

theorem normal_JDer (L : Lin K R) (h : JDer L) : JDer (normal L) :=
  JDer_sub _ _ h (Der_JDer _ (inner_der _))

theorem normal_kills (L : Lin K R) (h : JDer L) (h2 : (2:K)≠0) (hl : ∀ e,src e≠dst e)
    (v:V) : normal L (idemp v)=0 := by
  apply extQ
  · intro i; simp [normal,idemp_der_diag L h h2 v i]
  · intro e
    by_cases hs : src e=v
    · have ht : dst e≠v := by intro he; exact hl e (hs.trans he.symm)
      have he := idemp_der_opposite L h hl e
      rw [hs] at he
      simp [normal,hs,ht,he]
    · by_cases ht : dst e=v
      · simp [normal,hs,ht]
      · simp [normal,hs,ht,idemp_der_off L h h2 v e hs ht]

theorem normalized_arrow_eigen (L : Lin K R) (h : JDer L)
    (hk : ∀ v:V,L (idemp v)=0) (hl : ∀ e,src e≠dst e) (e:E) :
    L (arrow e)=jord (idemp (src e)) (L (arrow e)) ∧
    L (arrow e)=jord (idemp (dst e)) (L (arrow e)) := by
  constructor
  · have hh := h (idemp (src e)) (arrow e)
    rw [jord_arrow hl,if_pos (Or.inl rfl),hk] at hh
    simpa [jord] using hh
  · have hh := h (idemp (dst e)) (arrow e)
    rw [jord_arrow hl,if_pos (Or.inr rfl),hk] at hh
    simpa [jord] using hh

theorem normalized_arrow_diag (L : Lin K R) (h : JDer L)
    (hk : ∀ v:V,L (idemp v)=0) (hl : ∀ e,src e≠dst e) (e:E) (v:V) :
    d (L (arrow e)) v=0 := by
  have ⟨h1,h2⟩ := normalized_arrow_eigen L h hk hl e
  by_cases hv : v=src e
  · have hne : v≠dst e := by intro he; exact hl e (hv.symm.trans he)
    have hd := congrArg (fun z:R=>d z v) h2
    simpa [jord,hne] using hd
  · have hd := congrArg (fun z:R=>d z v) h1
    simpa [jord,hv] using hd

theorem normalized_arrow_support (L : Lin K R) (h : JDer L)
    (hk : ∀ v:V,L (idemp v)=0) (hl : ∀ e,src e≠dst e) (hn : NoReverse src dst)
    (e f:E) (ha : a (L (arrow e)) f≠0) :
    src f=src e ∧ dst f=dst e := by
  have ⟨h1,h2⟩ := normalized_arrow_eigen L h hk hl e
  have hs : src f=src e ∨ dst f=src e := by
    by_contra! hneg
    have hh := congrArg (fun z:R=>a z f) h1
    exact ha (by simpa [jord,hneg.1,hneg.2] using hh)
  have ht : src f=dst e ∨ dst f=dst e := by
    by_contra! hneg
    have hh := congrArg (fun z:R=>a z f) h2
    exact ha (by simpa [jord,hneg.1,hneg.2] using hh)
  rcases hs with hs|hs <;> rcases ht with ht|ht
  · exact (hl e (hs.symm.trans ht)).elim
  · exact ⟨hs,ht⟩
  · exact (hn f e ⟨ht,hs⟩).elim
  · exact (hl e (hs.symm.trans ht)).elim

theorem normalized_left_arrow (L : Lin K R) (h : JDer L) (hk : ∀ v:V,L (idemp v)=0)
    (hl : ∀ e,src e≠dst e) (hn : NoReverse src dst) (v:V) (e:E) :
    (idemp v:R)*L (arrow e)=if src e=v then L (arrow e) else 0 := by
  apply extQ
  · intro i; by_cases hv : src e=v <;> simp [hv,normalized_arrow_diag L h hk hl]
  · intro f
    by_cases hf : a (L (arrow e)) f=0
    · by_cases hv : src e=v <;> simp [hv,hf]
    · have hs := (normalized_arrow_support L h hk hl hn e f hf).1
      by_cases hv : src e=v <;> simp [hs,hv]

theorem normalized_right_arrow (L : Lin K R) (h : JDer L) (hk : ∀ v:V,L (idemp v)=0)
    (hl : ∀ e,src e≠dst e) (hn : NoReverse src dst) (e:E) (v:V) :
    L (arrow e)*idemp v=if dst e=v then L (arrow e) else 0 := by
  apply extQ
  · intro i; by_cases hv : dst e=v <;> simp [hv,normalized_arrow_diag L h hk hl]
  · intro f
    by_cases hf : a (L (arrow e)) f=0
    · by_cases hv : dst e=v <;> simp [hv,hf]
    · have hs := (normalized_arrow_support L h hk hl hn e f hf).2
      by_cases hv : dst e=v <;> simp [hs,hv]

def derivL (L : Lin K R) : R→ₗ[K]R→ₗ[K]R := LinearMap.mk₂ K (fun x y=>L (x*y))
  (by intro x y z; simp [add_mul])
  (by intro c x y; simp)
  (by intro x y z; simp [mul_add])
  (by intro c x y; simp)

def derivR (L : Lin K R) : R→ₗ[K]R→ₗ[K]R := LinearMap.mk₂ K (fun x y=>L x*y+x*L y)
  (by intro x y z; simp [add_mul]; abel)
  (by intro c x y; simp [smul_add])
  (by intro x y z; simp [mul_add]; abel)
  (by intro c x y; simp [smul_add])

@[simp] theorem derivL_apply (L:Lin K R) (x y:R) : derivL L x y=L (x*y) := rfl
@[simp] theorem derivR_apply (L:Lin K R) (x y:R) : derivR L x y=L x*y+x*L y := rfl

theorem normalized_der (L : Lin K R) (h : JDer L) (hk : ∀ v:V,L (idemp v)=0)
    (hl : ∀ e,src e≠dst e) (hn : NoReverse src dst) : Der L := by
  have he : derivL L=derivR L := by
    apply bilinear_eq_basis
    · intro v w; simp [idemp_mul,apply_ite,hk]
    · intro v e
      by_cases hv : src e=v <;> simp [idemp_arrow,hv,hk,normalized_left_arrow L h hk hl hn]
    · intro e v
      by_cases hv : dst e=v <;> simp [arrow_idemp,hv,hk,normalized_right_arrow L h hk hl hn]
    · intro e f
      simp only [derivL_apply,arrow_mul,map_zero,derivR_apply]
      apply extQ
      · intro i; simp
      · intro i; simp [normalized_arrow_diag L h hk hl]
  intro x y
  exact DFunLike.congr_fun (DFunLike.congr_fun he x) y

theorem jder_der_no_reverse (L : Lin K R) (h : JDer L) (h2 : (2:K)≠0)
    (hl : ∀ e,src e≠dst e) (hn : NoReverse src dst) : Der L := by
  have hd := normalized_der (normal L) (normal_JDer L h) (normal_kills L h h2 hl) hl hn
  have hi := inner_der (normalizer L)
  have he : normal L+inner (normalizer L)=L := by unfold normal; abel
  rw [← he]; exact Der_add _ _ hd hi

end
end JordanQuiver

#print axioms JordanQuiver.JDer_square
#print axioms JordanQuiver.idemp_der_diag
#print axioms JordanQuiver.idemp_der_off
#print axioms JordanQuiver.idemp_der_opposite
#print axioms JordanQuiver.d_normalizer
#print axioms JordanQuiver.a_normalizer
#print axioms JordanQuiver.normal_JDer
#print axioms JordanQuiver.normal_kills
#print axioms JordanQuiver.normalized_arrow_eigen
#print axioms JordanQuiver.normalized_arrow_diag
#print axioms JordanQuiver.normalized_arrow_support
#print axioms JordanQuiver.normalized_left_arrow
#print axioms JordanQuiver.normalized_right_arrow
#print axioms JordanQuiver.derivL_apply
#print axioms JordanQuiver.derivR_apply
#print axioms JordanQuiver.normalized_der
#print axioms JordanQuiver.jder_der_no_reverse
