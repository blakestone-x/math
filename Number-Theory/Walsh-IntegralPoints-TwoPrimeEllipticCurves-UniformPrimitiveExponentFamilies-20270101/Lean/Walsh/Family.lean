import Walsh.Scale
open scoped BigOperators
namespace Walsh
noncomputable section
open Classical
variable {I : Type*} [Fintype I]
def residue (a : I → ℕ) : I → Fin 4 := fun i => ⟨(a i-1)%4, Nat.mod_lt _ (by decide)⟩
def exponentQuot (a : I → ℕ) : I → ℕ := fun i => (a i-1)/4
def exponent (r : I → Fin 4) (k : I → ℕ) : I → ℕ := fun i => (r i).val+1+4*k i
omit [Fintype I] in
theorem exponent_decompose (a : I → ℕ) (ha : ∀ i,0<a i) :
    exponent (residue a) (exponentQuot a)=a := by
  funext i
  have := Nat.mod_add_div (a i-1) 4
  simp [exponent,residue,exponentQuot]
  have := ha i
  omega
omit [Fintype I] in
theorem exponent_unique (r : I → Fin 4) (k : I → ℕ) :
    residue (exponent r k)=r ∧ exponentQuot (exponent r k)=k := by
  constructor
  · funext i; apply Fin.ext
    have := (r i).isLt
    simp [residue,exponent]
  · funext i
    have := (r i).isLt
    simp [exponentQuot,exponent]
    omega
def coefficient (p : I → ℕ) (r : I → Fin 4) : ℕ := scale p (fun i => (r i).val+1)
theorem full_coefficient (p : I → ℕ) (r : I → Fin 4) (k : I → ℕ) :
    scale p (exponent r k) = coefficient p r * scale p k ^ 4 := by
  unfold coefficient exponent
  rw [scale_add]
  congr 1
  unfold scale
  rw [← Finset.prod_pow]
  apply Finset.prod_congr rfl
  intro i _
  rw [← pow_mul, Nat.mul_comm]
structure Tuple (I : Type*) where
  r : I → Fin 4
  k : I → ℕ
  x : ℤ
  y : ℤ
omit [Fintype I] in
@[ext] theorem Tuple.ext {u v : Tuple I}
    (hr : u.r=v.r) (hk : u.k=v.k) (hx : u.x=v.x) (hy : u.y=v.y) : u=v := by
  cases u; cases v; simp_all
def OnModel (p : I → ℕ) (u : Tuple I) : Prop :=
  u.y^2=u.x^3-(scale p (exponent u.r u.k):ℤ)*u.x
def PrimitiveTuple (p : I → ℕ) (u : Tuple I) : Prop := OnModel p u ∧ primitive p u.r u.k u.x
def normalize (p : I → ℕ) (u : Tuple I) : (I → Fin 4) × (ℚ × ℚ) :=
  (u.r,normalizeX p u.k u.x,normalizeY p u.k u.y)
def ReducedModel (p : I → ℕ) (r : I → Fin 4) (X Y : ℚ) : Prop :=
  Y^2=X^3-(coefficient p r:ℚ)*X
theorem normalize_on_model {p : I → ℕ} (hp : ∀ i,(p i).Prime) (u : Tuple I)
    (hu : OnModel p u) :
    ReducedModel p u.r (normalizeX p u.k u.x) (normalizeY p u.k u.y) := by
  have h0 : (scale p u.k:ℚ)≠0 := by exact_mod_cast (scale_pos hp u.k).ne'
  have h : (u.y:ℚ)^2=(u.x:ℚ)^3-(scale p (exponent u.r u.k):ℚ)*(u.x:ℚ) := by exact_mod_cast hu
  rw [full_coefficient,Nat.cast_mul,Nat.cast_pow] at h
  unfold ReducedModel normalizeX normalizeY
  field_simp
  nlinarith [h]
theorem normalize_injective {p : I → ℕ} (hp : ∀ i,(p i).Prime)
    (hinj : Function.Injective p) :
    Set.InjOn (normalize p) {u | PrimitiveTuple p u} := by
  intro u hu v hv heq
  have hr : u.r=v.r := congrArg Prod.fst heq
  have hxy : (normalizeX p u.k u.x,normalizeY p u.k u.y)=
      (normalizeX p v.k v.x,normalizeY p v.k v.y) := congrArg Prod.snd heq
  have hX := congrArg Prod.fst hxy
  have hY := congrArg Prod.snd hxy
  have hu' := hu.2
  have hv' := hv.2
  rw [← hr] at hv'
  obtain ⟨hk,hx,hy⟩ := primitive_normalization_inj hp hinj hu' hv' hX hY
  exact Tuple.ext hr hk hx hy
end
end Walsh

#print axioms Walsh.residue
#print axioms Walsh.exponentQuot
#print axioms Walsh.exponent
#print axioms Walsh.exponent_decompose
#print axioms Walsh.exponent_unique
#print axioms Walsh.coefficient
#print axioms Walsh.full_coefficient
#print axioms Walsh.Tuple
#print axioms Walsh.Tuple.ext
#print axioms Walsh.OnModel
#print axioms Walsh.PrimitiveTuple
#print axioms Walsh.normalize
#print axioms Walsh.ReducedModel
#print axioms Walsh.normalize_on_model
#print axioms Walsh.normalize_injective
