import RadicalTwo
namespace H80
open Classical BigOperators
noncomputable section
variable {F : Type*} [Field F]
def gaugeFn {m:ℕ} (u:Fin m→F) : Fin (m+1)→F := Fin.cases 0 u
theorem gaugeFn_zero {m:ℕ} (u:Fin m→F) : gaugeFn u 0=0 := rfl
theorem gaugeFn_succ {m:ℕ} (u:Fin m→F) (i:Fin m) : gaugeFn u i.succ=u i := rfl
def gaugeMap (F:Type*) [Field F] (m:ℕ) : ((Fin m→F) × F) →ₗ[F] M F (m+1) where
  toFun p := affinePair (gaugeFn p.1) p.2
  map_add' a b := by
    ext e
    obtain ⟨i,j,h,rfl⟩:=edge_rep e
    change affinePair (gaugeFn (a+b).1) (a+b).2 (edge i j h) =
      affinePair (gaugeFn a.1) a.2 (edge i j h)+affinePair (gaugeFn b.1) b.2 (edge i j h)
    rw [affinePair_edge,affinePair_edge,affinePair_edge]
    have H : ∀ i:Fin (m+1),gaugeFn (a+b).1 i=gaugeFn a.1 i+gaugeFn b.1 i := by
      intro i; refine Fin.cases ?_ (fun j=>?_) i <;> simp [gaugeFn_zero,gaugeFn_succ]
    rw [H,H]
    change _+(a.2+b.2)=_
    ring
  map_smul' r a := by
    ext e
    obtain ⟨i,j,h,rfl⟩:=edge_rep e
    change affinePair (gaugeFn (r • a).1) (r • a).2 (edge i j h) =
      r*affinePair (gaugeFn a.1) a.2 (edge i j h)
    rw [affinePair_edge,affinePair_edge]
    have H : ∀ i:Fin (m+1),gaugeFn (r • a).1 i=r*gaugeFn a.1 i := by
      intro i; refine Fin.cases ?_ (fun j=>?_) i <;> simp [gaugeFn_zero,gaugeFn_succ]
    rw [H,H]
    change _+r*a.2=_
    ring
theorem gaugeMap_injective {m:ℕ} (hm:2≤m) : Function.Injective (gaugeMap F m) := by
  rw [← LinearMap.ker_eq_bot]
  apply (Submodule.eq_bot_iff _).mpr
  intro p hp
  change affinePair (gaugeFn p.1) p.2=0 at hp
  have H : ∀ i:Fin m,p.1 i+p.2=0 := by
    intro i
    have hn:(0:Fin (m+1))≠i.succ := by intro h; have H:=congrArg Fin.val h; simp at H
    have h:=congrFun hp (edge 0 i.succ hn)
    change affinePair (gaugeFn p.1) p.2 (edge 0 i.succ hn)=0 at h
    simpa [affinePair_edge,gaugeFn_zero,gaugeFn_succ] using h
  let a:Fin m:=⟨0,by omega⟩
  let b:Fin m:=⟨1,by omega⟩
  have hab:a≠b:=by intro h; have H:=congrArg Fin.val h; simp [a,b] at H
  have hab':a.succ≠b.succ:=fun h=>hab (Fin.succ_injective _ h)
  have h:=congrFun hp (edge a.succ b.succ hab')
  change affinePair (gaugeFn p.1) p.2 (edge a.succ b.succ hab')=0 at h
  rw [affinePair_edge,gaugeFn_succ,gaugeFn_succ] at h
  have he:p.2=0 := by linear_combination H a+H b-h
  apply Prod.ext
  · funext i
    have hi:=H i
    rw [he,add_zero] at hi
    exact hi
  · exact he
theorem gaugeMap_range {m:ℕ} (hm:2≤m) : LinearMap.range (gaugeMap F m) =
    (pairForm F (m+1)).orthogonal (specht F (m+1)) := by
  ext z
  rw [LinearMap.mem_range,orthogonal_iff_affinePair (by omega)]
  constructor
  · rintro ⟨p,rfl⟩
    exact ⟨gaugeFn p.1,p.2,rfl⟩
  · rintro ⟨u,eta,rfl⟩
    let p:((Fin m→F)×F):=(fun i=>u i.succ-u 0,eta+2*u 0)
    refine ⟨p,?_⟩
    change affinePair (gaugeFn p.1) p.2=affinePair u eta
    ext e
    obtain ⟨i,j,h,rfl⟩:=edge_rep e
    rw [affinePair_edge,affinePair_edge]
    have H : ∀ i:Fin (m+1),gaugeFn p.1 i=u i-u 0 := by
      intro i
      refine Fin.cases ?_ (fun j=>?_) i
      · simp [gaugeFn_zero]
      · rfl
    rw [H,H]
    dsimp [p]
    ring
theorem orthogonal_dim {n:ℕ} (hn:3≤n) :
    Module.finrank F ↥((pairForm F n).orthogonal (specht F n))=n := by
  cases n with
  | zero => omega
  | succ m =>
    rw [← gaugeMap_range (F:=F) (by omega)]
    rw [LinearMap.finrank_range_of_inj (gaugeMap_injective (F:=F) (by omega))]
    simp [Module.finrank_prod]
theorem specht_dim {n:ℕ} (hn:3≤n) : Module.finrank F (specht F n)=n.choose 2-n := by
  have H' := orthogonal_dim (F:=F) hn
  have Hcard:Fintype.card (Edge n)=n.choose 2 := by
    unfold Edge
    have h:=Sym2.card_subtype_not_diag (α:=Fin n)
    rw [Fintype.card_fin] at h
    convert h using 1
  have HD : Module.finrank F (M F n)=n.choose 2 := by simp [Hcard]
  have Hsum := LinearMap.BilinForm.finrank_add_finrank_orthogonal' (B:=pairForm F n) (specht F n)
  rw [H',HD,(pairForm_nondegenerate F n).ker_eq_bot,inf_bot_eq] at Hsum
  simp at Hsum
  omega
theorem specht_dim_closed {n:ℕ} (hn:3≤n) : Module.finrank F (specht F n)=n*(n-3)/2 := by
  rw [specht_dim hn,Nat.choose_two_right]
  have H:n-1=n-3+2 := by omega
  rw [H,Nat.mul_add]
  omega
end
end H80

#print axioms H80.gaugeFn
#print axioms H80.gaugeFn_zero
#print axioms H80.gaugeFn_succ
#print axioms H80.gaugeMap
#print axioms H80.gaugeMap_injective
#print axioms H80.gaugeMap_range
#print axioms H80.orthogonal_dim
#print axioms H80.specht_dim
#print axioms H80.specht_dim_closed
