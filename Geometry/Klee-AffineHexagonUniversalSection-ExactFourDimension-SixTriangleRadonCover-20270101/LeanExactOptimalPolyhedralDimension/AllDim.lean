import TargetGeometry
noncomputable section
namespace KleeHexagon
open Set
abbrev Hd (d:ℕ):=Fin d→ℝ
def dotD {d:ℕ} (a b:Hd d):ℝ:=∑ i:Fin d,a i*b i
def hostD {d m:ℕ} (n:Fin m→Hd d) (c:Fin m→ℝ):Set (Hd d):={x|∀ j,dotD (n j) x≤c j}
def liftD {d:ℕ} (_hd:d≤3) : Hd d→ₗ[ℝ] H3 where
  toFun y i:=if h:i.val<d then y ⟨i.val,h⟩ else 0
  map_add' := by
    intro x y
    funext i
    by_cases h:i.val<d <;> simp [h]
  map_smul' := by
    intro t y
    funext i
    by_cases h:i.val<d <;> simp [h]
theorem liftD_dot {d:ℕ} (hd:d≤3) (a b:Hd d) :
    dot3 (liftD hd a) (liftD hd b)=dotD a b := by
  interval_cases d
  · simp [dot3,dotD,liftD]
  · simp only [dot3,dotD,liftD,Fin.sum_univ_succ,Fin.sum_univ_zero]
    change a 0*b 0+0*0+0*0=a 0*b 0+0
    ring
  · simp only [dot3,dotD,liftD,Fin.sum_univ_succ,Fin.sum_univ_zero]
    change a 0*b 0+a 1*b 1+0*0=a 0*b 0+(a 1*b 1+0)
    ring
  · simp only [dot3,dotD,liftD,Fin.sum_univ_succ,Fin.sum_univ_zero]
    change a 0*b 0+a 1*b 1+a 2*b 2=a 0*b 0+(a 1*b 1+(a 2*b 2+0))
    ring
theorem liftD_host {d m:ℕ} (hd:d≤3) (n:Fin m→Hd d) (c:Fin m→ℝ) (y:Hd d) :
    liftD hd y∈host3 (fun j=>liftD hd (n j)) c ↔ y∈hostD n c := by
  change (∀ j,dot3 (liftD hd (n j)) (liftD hd y)≤c j) ↔ ∀ j,dotD (n j) y≤c j
  simp only [liftD_dot]
theorem preimage_of_section {d m:ℕ} {n:Fin m→Hd d} {c:Fin m→ℝ} {v:HexArray}
    {A:V→ₗ[ℝ]Hd d} {b:Hd d} (hA:Function.Injective A)
    (he:(Set.range (fun x=>b+A x))∩hostD n c=(fun x=>b+A x) '' targetFinite v) :
    (fun x=>b+A x)⁻¹'hostD n c=targetFinite v := by
  ext x
  change b+A x∈hostD n c ↔ x∈targetFinite v
  constructor
  · intro hx
    have H : b+A x∈(Set.range (fun x=>b+A x))∩hostD n c:=⟨⟨x,rfl⟩,hx⟩
    rw [he] at H
    obtain ⟨y,hy,he⟩:=H
    have hyx:y=x:=hA (add_left_cancel he)
    rwa [hyx] at hy
  · intro hx
    have H : b+A x∈(fun x=>b+A x) '' targetFinite v:=⟨x,hx,rfl⟩
    rw [← he] at H
    exact H.2
theorem no_low_dimensional_affine_host {d m:ℕ} (hd:d≤3) (n:Fin m→Hd d) (c:Fin m→ℝ) :
    ∃ v:HexArray,v∈GoodHex ∧ IsCompact (targetFinite v) ∧ Convex ℝ (targetFinite v) ∧
      (0:V)∈interior (targetFinite v) ∧
      ¬∃ A:V→ₗ[ℝ]Hd d,∃ b:Hd d,Function.Injective A ∧
      (Set.range (fun x=>b+A x))∩hostD n c=(fun x=>b+A x) '' targetFinite v := by
  have H:=no_universal_3d (fun j=>liftD hd (n j)) c
  push Not at H
  obtain ⟨v,hv,hN⟩:=H
  refine ⟨v,hv,targetFinite_compact hv,targetFinite_convex v,targetFinite_interior_zero v,?_⟩
  rintro ⟨A,b,hA,he⟩
  have Hp:=preimage_of_section hA he
  obtain ⟨p,hp⟩:=affineChart_representation ((liftD hd).comp A) (liftD hd b)
  apply hN
  refine ⟨p,?_⟩
  ext x
  change affineChart p x∈host3 (fun j=>liftD hd (n j)) c ↔ x∈targetFinite v
  rw [hp]
  change liftD hd b+liftD hd (A x)∈host3 _ _ ↔ _
  rw [← map_add,liftD_host]
  change x∈(fun x=>b+A x)⁻¹'hostD n c ↔ _
  rw [Hp]
theorem exact_four_dimensional_model :
    (Module.finrank ℝ W=4 ∧ IsCompact host ∧ Convex ℝ host ∧ (interior host).Nonempty ∧
      ∀ v:HexArray,v∈GoodHex → ∃ A:V→ₗ[ℝ] W,∃ b:W,Function.Injective A ∧ b∈interior host ∧
       (Set.range (fun x=>b+A x))∩host=(fun x=>b+A x) '' targetFinite v) ∧
    (∀ d m:ℕ,d≤3→∀ n:Fin m→Hd d,∀ c:Fin m→ℝ,∃ v:HexArray,v∈GoodHex ∧
      ¬∃ A:V→ₗ[ℝ]Hd d,∃ b:Hd d,Function.Injective A ∧
      (Set.range (fun x=>b+A x))∩hostD n c=(fun x=>b+A x) '' targetFinite v) := by
  constructor
  · refine ⟨host_dimension,host_compact,host_convex,host_has_interior,?_⟩
    intro v hv
    rw [targetFinite_eq_target]
    exact universal_affine_host (good_cyclic hv)
  · intro d m hd n c
    obtain ⟨v,hv,hc,hcv,hi,hN⟩:=no_low_dimensional_affine_host hd n c
    exact ⟨v,hv,hN⟩
def HexClass (v:HexArray):Prop :=
    StrictOrder (seqOf v) ∧ (0:V)∈interior (convexHull ℝ (Set.range (seqOf v)))
theorem good_hex_class {v:HexArray} (h:v∈GoodHex) : HexClass v :=
  ⟨good_strictOrder h,good_origin h⟩
def fixedHostNormals : Fin 6→Hd 4 :=
    ![![1,1,-1/6,-1/6],![-1,1,-1/6,-1/6],![-1,-1,-1/6,-1/6],![1,-1,-1/6,-1/6],
      ![0,0,5/6,-1/6],![0,0,-1/6,5/6]]
theorem fixed_host_rows (y:Hd 4) (j:Fin 6) : dotD (fixedHostNormals j) y=rows y j := by
  unfold dotD
  rw [Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_zero]
  fin_cases j
  · change 1*y 0+(1*y 1+((-1/6)*y 2+((-1/6)*y 3+0)))=y 0+y 1-(y 2+y 3)/6
    ring
  · change (-1)*y 0+(1*y 1+((-1/6)*y 2+((-1/6)*y 3+0)))= -y 0+y 1-(y 2+y 3)/6
    ring
  · change (-1)*y 0+((-1)*y 1+((-1/6)*y 2+((-1/6)*y 3+0)))= -y 0-y 1-(y 2+y 3)/6
    ring
  · change 1*y 0+((-1)*y 1+((-1/6)*y 2+((-1/6)*y 3+0)))= y 0-y 1-(y 2+y 3)/6
    ring
  · change 0*y 0+(0*y 1+((5/6)*y 2+((-1/6)*y 3+0)))=(5*y 2-y 3)/6
    ring
  · change 0*y 0+(0*y 1+((-1/6)*y 2+((5/6)*y 3+0)))=(5*y 3-y 2)/6
    ring
theorem fixed_host_polyhedral : host=hostD fixedHostNormals (fun _=>1) := by
  ext y
  change (∀ j,rows y j≤1) ↔ ∀ j,dotD (fixedHostNormals j) y≤1
  simp only [fixed_host_rows]
def UniversalHexHost {d m:ℕ} (n:Fin m→Hd d) (c:Fin m→ℝ):Prop :=
    IsCompact (hostD n c) ∧ Convex ℝ (hostD n c) ∧ (interior (hostD n c)).Nonempty ∧
    ∀ v:HexArray,HexClass v → ∃ A:V→ₗ[ℝ]Hd d,∃ b:Hd d,Function.Injective A ∧
      b∈interior (hostD n c) ∧
      (Set.range (fun x=>b+A x))∩hostD n c=(fun x=>b+A x) '' targetFinite v
theorem four_is_optimal_polyhedral_host :
    UniversalHexHost fixedHostNormals (fun _=>1) ∧
    ∀ d m:ℕ,d<4→∀ n:Fin m→Hd d,∀ c:Fin m→ℝ,¬UniversalHexHost n c := by
  constructor
  · unfold UniversalHexHost
    rw [← fixed_host_polyhedral]
    refine ⟨host_compact,host_convex,host_has_interior,?_⟩
    intro v hv
    rw [targetFinite_eq_target]
    exact literal_universal_host hv.1 hv.2
  · intro d m hd n c h
    obtain ⟨v,hv,hcmp,hcv,hint,hN⟩:=no_low_dimensional_affine_host (by omega : d≤3) n c
    obtain ⟨A,b,hA,hb,hsec⟩:=h.2.2.2 v (good_hex_class hv)
    exact hN ⟨A,b,hA,hsec⟩
end KleeHexagon

#print axioms KleeHexagon.Hd
#print axioms KleeHexagon.dotD
#print axioms KleeHexagon.hostD
#print axioms KleeHexagon.liftD
#print axioms KleeHexagon.liftD_dot
#print axioms KleeHexagon.liftD_host
#print axioms KleeHexagon.preimage_of_section
#print axioms KleeHexagon.no_low_dimensional_affine_host
#print axioms KleeHexagon.exact_four_dimensional_model
#print axioms KleeHexagon.HexClass
#print axioms KleeHexagon.good_hex_class
#print axioms KleeHexagon.fixedHostNormals
#print axioms KleeHexagon.fixed_host_rows
#print axioms KleeHexagon.fixed_host_polyhedral
#print axioms KleeHexagon.UniversalHexHost
#print axioms KleeHexagon.four_is_optimal_polyhedral_host
