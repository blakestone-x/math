import Host
noncomputable section
namespace KleeHexagon
def decodeLinear : (Fin 6→ℝ) →ₗ[ℝ] W where
  toFun:=decode
  map_add' := by
    intro x y
    funext i
    fin_cases i
    · change ((x 0+y 0)-(x 1+y 1))/2=(x 0-x 1)/2+(y 0-y 1)/2;ring
    · change ((x 1+y 1)-(x 2+y 2))/2=(x 1-x 2)/2+(y 1-y 2)/2;ring
    · change (5*(x 4+y 4)+(x 5+y 5))/4=(5*x 4+x 5)/4+(5*y 4+y 5)/4;ring
    · change ((x 4+y 4)+5*(x 5+y 5))/4=(x 4+5*x 5)/4+(y 4+5*y 5)/4;ring
  map_smul' := by
    intro t x
    funext i
    fin_cases i
    · change (t*x 0-t*x 1)/2=t*((x 0-x 1)/2);ring
    · change (t*x 1-t*x 2)/2=t*((x 1-x 2)/2);ring
    · change (5*(t*x 4)+t*x 5)/4=t*((5*x 4+x 5)/4);ring
    · change (t*x 4+5*(t*x 5))/4=t*((x 4+5*x 5)/4);ring
def weightedDotLinear (v:Fin 6→V) (l:Fin 6→ℝ) : V→ₗ[ℝ] (Fin 6→ℝ) where
  toFun x i:=l i*dot (v i) x
  map_add' := by intro x y;funext i;simp [dot];ring
  map_smul' := by intro t x;funext i;simp [dot];ring
def slack (v:Fin 6→V) (l:Fin 6→ℝ) (x:V) (i:Fin 6):ℝ:=1-l i+l i*dot (v i) x
def offset (l:Fin 6→ℝ):W:=decode (fun i=>1-l i)
def embedLinear (v:Fin 6→V) (l:Fin 6→ℝ):V→ₗ[ℝ] W:=decodeLinear.comp (weightedDotLinear v l)
theorem embed_decode (v:Fin 6→V) (l:Fin 6→ℝ) (x:V) :
    offset l+embedLinear v l x=decode (slack v l x) := by
  change decodeLinear (fun i=>1-l i)+decodeLinear (weightedDotLinear v l x)=decodeLinear (slack v l x)
  rw [← map_add]
  rfl
theorem slack_sum {v:Fin 6→V} {l:Fin 6→ℝ} (h:Balanced l v) (x:V) :
    sumSix (slack v l x)=0 := by
  have H1:=congrArg Prod.fst h.center
  have H2:=congrArg Prod.snd h.center
  simp [weightedTotal] at H1 H2
  have H:=h.total
  unfold sumSix at H
  unfold sumSix slack dot
  linear_combination -H+x.1*H1+x.2*H2
theorem slack_circuit {v:Fin 6→V} {l:Fin 6→ℝ} (h:Balanced l v) (x:V) :
    circuit (slack v l x)=0 := by
  have H1:=congrArg Prod.fst h.circuit_center
  have H2:=congrArg Prod.snd h.circuit_center
  simp [weightedCircuit] at H1 H2
  have H:=h.circ
  unfold circuit at H
  unfold circuit slack dot
  linear_combination -H+x.1*H1+x.2*H2
theorem rows_embed {v:Fin 6→V} {l:Fin 6→ℝ} (h:Balanced l v) (x:V) :
    rows (offset l+embedLinear v l x)=slack v l x := by
  rw [embed_decode,rows_decode (slack_sum h x) (slack_circuit h x)]
theorem host_section_iff {v:Fin 6→V} {l:Fin 6→ℝ} (h:Balanced l v) (x:V) :
    offset l+embedLinear v l x∈host ↔ ∀ i:Fin 6,dot (v i) x≤1 := by
  unfold host
  change (∀ i:Fin 6,rows (offset l+embedLinear v l x) i≤1) ↔ _
  rw [rows_embed h x]
  constructor
  · intro H i
    have H:=H i
    unfold slack at H
    have HH:l i*dot (v i) x≤l i*1:=by linarith
    exact le_of_mul_le_mul_left HH (h.pos i)
  · intro H i
    unfold slack
    linarith [mul_le_mul_of_nonneg_left (H i) (h.pos i).le]
theorem dot_separating {a b x y:V} (h:cross a b≠0) (ha:dot a x=dot a y) (hb:dot b x=dot b y) : x=y := by
  apply Prod.ext
  · have H : cross a b*(x.1-y.1)=0:=by
      unfold cross dot at *
      linear_combination b.2*ha-a.2*hb
    exact sub_eq_zero.mp ((mul_eq_zero.mp H).resolve_left h)
  · have H : cross a b*(x.2-y.2)=0:=by
      unfold cross dot at *
      linear_combination a.1*hb-b.1*ha
    exact sub_eq_zero.mp ((mul_eq_zero.mp H).resolve_left h)
theorem embed_injective {v:Fin 6→V} {l:Fin 6→ℝ} (h:Balanced l v)
    (hc:cross (v 4) (v 5)≠0) : Function.Injective (embedLinear v l) := by
  intro x y H
  have H' : rows (offset l+embedLinear v l x)=rows (offset l+embedLinear v l y):=by rw [H]
  rw [rows_embed h x,rows_embed h y] at H'
  have Hd (i:Fin 6) : dot (v i) x=dot (v i) y := by
    have H:=congrFun H' i
    unfold slack at H
    apply mul_left_cancel₀ (h.pos i).ne'
    linarith
  exact dot_separating hc (Hd 4) (Hd 5)
theorem embed_offset_interior {v:Fin 6→V} {l:Fin 6→ℝ} (h:Balanced l v) :
    offset l∈interior host := by
  have H:=rows_embed h (0:V)
  rw [map_zero,add_zero] at H
  apply interior_of_strict
  intro i
  rw [H]
  unfold slack dot
  simp
  exact h.pos i
theorem universal_affine_host {v:ℕ→V} (h:CyclicHex v) :
    ∃ A:V→ₗ[ℝ] W,∃ b:W,
      Function.Injective A ∧ b∈interior host ∧
      (Set.range (fun x=>b+A x))∩host=(fun x=>b+A x) '' target v := by
  obtain ⟨i,l,hl⟩:=positive_balancing h
  let A:=embedLinear (relabel v i) l
  let b:=offset l
  have hcross:cross (relabel v i 4) (relabel v i 5)≠0:= (h.origin i).ne'
  refine ⟨A,b,embed_injective hl hcross,embed_offset_interior hl,?_⟩
  have H (x:V) : b+A x∈host ↔ x∈target v :=
    (host_section_iff hl x).trans (relabel_target_iff h i x).symm
  ext y
  constructor
  · rintro ⟨⟨x,rfl⟩,hx⟩
    exact ⟨x,(H x).mp hx,rfl⟩
  · rintro ⟨x,hx,rfl⟩
    exact ⟨⟨x,rfl⟩,(H x).mpr hx⟩
theorem fixed_four_dimensional_host :
    Module.finrank ℝ W=4 ∧ IsCompact host ∧ Convex ℝ host ∧ (interior host).Nonempty ∧
    ∀ v:ℕ→V,CyclicHex v → ∃ A:V→ₗ[ℝ] W,∃ b:W,
      Function.Injective A ∧ b∈interior host ∧
      (Set.range (fun x=>b+A x))∩host=(fun x=>b+A x) '' target v :=
  ⟨host_dimension,host_compact,host_convex,host_has_interior,fun _=>universal_affine_host⟩
end KleeHexagon

#print axioms KleeHexagon.decodeLinear
#print axioms KleeHexagon.weightedDotLinear
#print axioms KleeHexagon.slack
#print axioms KleeHexagon.offset
#print axioms KleeHexagon.embedLinear
#print axioms KleeHexagon.embed_decode
#print axioms KleeHexagon.slack_sum
#print axioms KleeHexagon.slack_circuit
#print axioms KleeHexagon.rows_embed
#print axioms KleeHexagon.host_section_iff
#print axioms KleeHexagon.dot_separating
#print axioms KleeHexagon.embed_injective
#print axioms KleeHexagon.embed_offset_interior
#print axioms KleeHexagon.universal_affine_host
#print axioms KleeHexagon.fixed_four_dimensional_host
