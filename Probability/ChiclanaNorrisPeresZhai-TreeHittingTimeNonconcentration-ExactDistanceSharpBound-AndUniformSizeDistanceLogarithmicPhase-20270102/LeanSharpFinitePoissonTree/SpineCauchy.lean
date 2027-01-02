import BridgeFlow
noncomputable section
open scoped BigOperators
namespace TreeHit
open SimpleGraph
variable {V : Type*} [Fintype V] [DecidableEq V]

omit [Fintype V] in
theorem walkFlow_zero_outside {G : SimpleGraph V} {a b : V} (p : G.Walk a b) (u v : V)
    (hu : u∉p.support) : walkFlow p u v=0 := by
  induction p with
  | nil=>rfl
  | @cons a b c hab p ih=>
      have hu' : u≠a ∧ u∉p.support := by simpa [Walk.support_cons] using hu
      have hub : u≠b := fun he=>hu'.2 (he ▸ p.start_mem_support)
      simp [walkFlow,edgeFlow,hu'.1,hub,ih hu'.2]

omit [Fintype V] in
theorem walkFlow_head {G : SimpleGraph V} {a b c : V} (hab : G.Adj a b) (p : G.Walk b c)
    (hp : (Walk.cons hab p).IsPath) : walkFlow (Walk.cons hab p) a b=1 := by
  have hn := (Walk.cons_isPath_iff hab p).mp hp
  have hz := walkFlow_zero_outside p a b hn.2
  simp [walkFlow,edgeFlow,hz,hab.ne]

def FlowAgrees (G : SimpleGraph V) [DecidableRel G.Adj] (g : V→ℝ)
    {a b : V} (p : G.Walk a b) : Prop :=
  ∀ u∈p.support,∀ v∈p.support,gradFlow G g u v=walkFlow p u v

omit [Fintype V] in
theorem flowAgrees_tail {G : SimpleGraph V} [DecidableRel G.Adj] (g : V→ℝ)
    {a b c : V} (hab : G.Adj a b) (p : G.Walk b c)
    (hp : (Walk.cons hab p).IsPath) (h : FlowAgrees G g (Walk.cons hab p)) :
    FlowAgrees G g p := by
  intro u hu v hv
  have hn := (Walk.cons_isPath_iff hab p).mp hp
  have hua : u≠a := fun he=>hn.2 (he ▸ hu)
  have hva : v≠a := fun he=>hn.2 (he ▸ hv)
  have hh := h u (by simp [Walk.support_cons,hu]) v (by simp [Walk.support_cons,hv])
  simpa [walkFlow,edgeFlow,hua,hva] using hh

omit [Fintype V] in
theorem flowAgrees_head {G : SimpleGraph V} [DecidableRel G.Adj] (g : V→ℝ)
    {a b c : V} (hab : G.Adj a b) (p : G.Walk b c)
    (hp : (Walk.cons hab p).IsPath) (h : FlowAgrees G g (Walk.cons hab p)) :
    g a-g b=1 := by
  have hh := h a (by simp) b (by simp [Walk.support_cons,p.start_mem_support])
  rw [walkFlow_head hab p hp] at hh
  simpa [gradFlow,graphWeight,hab] using hh

omit [Fintype V] in
theorem path_voltage {G : SimpleGraph V} [DecidableRel G.Adj] (g : V→ℝ)
    {a b : V} (p : G.Walk a b) (hp:p.IsPath) (h : FlowAgrees G g p) :
    g a=g b+p.length := by
  induction p with
  | nil=>simp
  | cons hab p ih=>
      have htail:=flowAgrees_tail g hab p hp h
      have hhead:=flowAgrees_head g hab p hp h
      have he:=ih ((Walk.cons_isPath_iff hab p).mp hp).1 htail
      simp only [Walk.length_cons,Nat.cast_add,Nat.cast_one]
      linarith

def oddSum : Nat→ℝ
  | 0=>0
  | n+1=>oddSum n+1/(2*(n:ℝ)+1)

theorem oddSum_nonneg (n : Nat) : 0≤oddSum n := by
  induction n with
  | zero=>rfl
  | succ n ih=>have h : 0≤1/(2*(n:ℝ)+1) := by positivity
               exact add_nonneg ih h

theorem oddSum_range (n : Nat) : oddSum n=∑ i∈Finset.range n,1/(2*(i:ℝ)+1) := by
  induction n with
  | zero=>simp [oddSum]
  | succ n ih=>rw [oddSum,ih,Finset.sum_range_succ]

def pathEnergy {G : SimpleGraph V} (g h : V→ℝ) : {a b : V}→G.Walk a b→ℝ
  | _,_,.nil=>0
  | _,_,Walk.cons' a b _ _ p=>(g a+g b)*(h a-h b)^2+pathEnergy g h p

omit [Fintype V] [DecidableEq V] in
theorem pathEnergy_nonneg {G : SimpleGraph V} (g h : V→ℝ) (hg : ∀ a,0≤g a)
    {a b : V} (p : G.Walk a b) : 0≤pathEnergy g h p := by
  induction p with
  | nil=>rfl
  | cons hab p ih=>exact add_nonneg (mul_nonneg (add_nonneg (hg _) (hg _)) (sq_nonneg _)) ih

theorem weighted_cauchy_step (w S E a b : ℝ) (hw:0<w) (hS:0≤S) (hE:0≤E)
    (hb:b^2≤S*E) :
    (a+b)^2≤(1/w+S)*(w*a^2+E) := by
  by_cases hs:S=0
  · subst S
    have hb0:b=0 := by nlinarith
    subst b
    have he : a^2≤a^2+E/w := by linarith [div_nonneg hE hw.le]
    calc
      _ = a^2 := by ring
      _ ≤ _ := he
      _ = _ := by field_simp; ring
  · have hpos:0<w*S := mul_pos hw (lt_of_le_of_ne hS (Ne.symm hs))
    have hc : 2*a*b≤w*S*a^2+E/w := by
      apply (mul_le_mul_iff_right₀ hpos).mp
      calc
        _ ≤ (w*S*a)^2+b^2 := by nlinarith [sq_nonneg (w*S*a-b)]
        _ ≤ (w*S*a)^2+S*E := add_le_add le_rfl hb
        _ = _ := by field_simp
    have he : (1/w+S)*(w*a^2+E)=a^2+w*S*a^2+E/w+S*E := by field_simp; ring
    rw [he]
    nlinarith

omit [Fintype V] in
theorem path_cauchy {G : SimpleGraph V} [DecidableRel G.Adj] (g h : V→ℝ) (hg:∀ a,0≤g a)
    {a b : V} (p : G.Walk a b) (hp:p.IsPath) (ha:FlowAgrees G g p) (hg0:g b=0) :
    (h a-h b)^2≤oddSum p.length*pathEnergy g h p := by
  induction p with
  | nil=>simp [oddSum,pathEnergy]
  | @cons a b c hab p ih=>
      have htail:=flowAgrees_tail g hab p hp ha
      have hhead:=flowAgrees_head g hab p hp ha
      have ht := ih ((Walk.cons_isPath_iff hab p).mp hp).1 htail hg0
      have hgb:=path_voltage g p ((Walk.cons_isPath_iff hab p).mp hp).1 htail
      have hweight : g a+g b=2*(p.length:ℝ)+1 := by linarith
      have hw:0<g a+g b := by rw [hweight]; positivity
      have hh := weighted_cauchy_step (g a+g b) (oddSum p.length) (pathEnergy g h p)
        (h a-h b) (h b-h c) hw (oddSum_nonneg _) (pathEnergy_nonneg g h hg p) ht
      have he : h a-h b+(h b-h c)=h a-h c := by ring
      rw [he,hweight] at hh
      simp only [Walk.length_cons,oddSum,pathEnergy,hweight]
      simpa [add_comm] using hh

end TreeHit

#print axioms TreeHit.walkFlow_zero_outside
#print axioms TreeHit.walkFlow_head
#print axioms TreeHit.FlowAgrees
#print axioms TreeHit.flowAgrees_tail
#print axioms TreeHit.flowAgrees_head
#print axioms TreeHit.path_voltage
#print axioms TreeHit.oddSum
#print axioms TreeHit.oddSum_nonneg
#print axioms TreeHit.oddSum_range
#print axioms TreeHit.pathEnergy
#print axioms TreeHit.pathEnergy_nonneg
#print axioms TreeHit.weighted_cauchy_step
#print axioms TreeHit.path_cauchy
