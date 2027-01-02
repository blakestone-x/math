import Mathlib.Analysis.Convex.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.Compact
import Mathlib.Data.Set.Card
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
namespace FreyerHenk
open Set
def hexK : Set (ℝ×ℝ) :=
  {p | |2*p.1+p.2|≤3/2 ∧ |p.1+2*p.2|≤3/2 ∧ |p.1-p.2|≤3/2}
def hexP : Set (ℝ×ℝ) :=
  {p | |2*p.1+p.2|≤3 ∧ |p.1+2*p.2|≤3 ∧ |p.1-p.2|≤3}
def dilateTwo (K : Set (ℝ×ℝ)) : Set (ℝ×ℝ) := (fun p=>(2:ℝ) • p) '' K
theorem abs_convex_bound {a b u v r : ℝ} (ha : 0≤a) (hb : 0≤b) (hab : a+b=1)
    (hu : |u|≤r) (hv : |v|≤r) : |a*u+b*v|≤r := by
  calc
    _ ≤ |a*u|+|b*v| := abs_add_le _ _
    _ = a*|u|+b*|v| := by rw [abs_mul,abs_mul,abs_of_nonneg ha,abs_of_nonneg hb]
    _ ≤ a*r+b*r := add_le_add (mul_le_mul_of_nonneg_left hu ha) (mul_le_mul_of_nonneg_left hv hb)
    _ = r := by rw [←add_mul,hab,one_mul]
theorem hex_convex : Convex ℝ hexK := by
  intro x hx y hy a b ha hb hab
  change |2*x.1+x.2|≤3/2 ∧ |x.1+2*x.2|≤3/2 ∧ |x.1-x.2|≤3/2 at hx
  change |2*y.1+y.2|≤3/2 ∧ |y.1+2*y.2|≤3/2 ∧ |y.1-y.2|≤3/2 at hy
  change |2*(a*x.1+b*y.1)+(a*x.2+b*y.2)|≤3/2 ∧
    |(a*x.1+b*y.1)+2*(a*x.2+b*y.2)|≤3/2 ∧
    |(a*x.1+b*y.1)-(a*x.2+b*y.2)|≤3/2
  constructor
  · rw [show 2*(a*x.1+b*y.1)+(a*x.2+b*y.2)=a*(2*x.1+x.2)+b*(2*y.1+y.2) by ring]
    exact abs_convex_bound ha hb hab hx.1 hy.1
  · constructor
    · rw [show (a*x.1+b*y.1)+2*(a*x.2+b*y.2)=a*(x.1+2*x.2)+b*(y.1+2*y.2) by ring]
      exact abs_convex_bound ha hb hab hx.2.1 hy.2.1
    · rw [show (a*x.1+b*y.1)-(a*x.2+b*y.2)=a*(x.1-x.2)+b*(y.1-y.2) by ring]
      exact abs_convex_bound ha hb hab hx.2.2 hy.2.2
theorem hex_symmetric : ∀ p∈hexK,-p∈hexK := by
  intro p hp
  change |2*p.1+p.2|≤3/2 ∧ |p.1+2*p.2|≤3/2 ∧ |p.1-p.2|≤3/2 at hp
  change |2*(-p.1)+(-p.2)|≤3/2 ∧ |(-p.1)+2*(-p.2)|≤3/2 ∧ |(-p.1)-(-p.2)|≤3/2
  rw [show 2*(-p.1)+(-p.2)=-(2*p.1+p.2) by ring,
      show (-p.1)+2*(-p.2)=-(p.1+2*p.2) by ring,show (-p.1)-(-p.2)=-(p.1-p.2) by ring]
  simpa only [abs_neg] using hp
theorem hex_closed : IsClosed hexK := by
  exact (isClosed_le (((continuous_const.mul continuous_fst).add continuous_snd).abs) continuous_const).inter
    ((isClosed_le ((continuous_fst.add (continuous_const.mul continuous_snd)).abs) continuous_const).inter
      (isClosed_le ((continuous_fst.sub continuous_snd).abs) continuous_const))
theorem linear_forms_bound {x y r : ℝ} (h1 : |2*x+y|≤r) (h2 : |x+2*y|≤r) (h3 : |x-y|≤r) :
    |x|≤2*r/3 ∧ |y|≤2*r/3 := by
  have hX := abs_le.mp h1
  have hY := abs_le.mp h2
  have hZ := abs_le.mp h3
  constructor <;> apply abs_le.mpr <;> constructor <;> linarith [hX.1,hX.2,hY.1,hY.2,hZ.1,hZ.2]
theorem hex_compact : IsCompact hexK := by
  apply (isCompact_Icc (a:=((-1:ℝ),(-1:ℝ))) (b:=((1:ℝ),(1:ℝ)))).of_isClosed_subset hex_closed
  intro p hp
  have h := linear_forms_bound hp.1 hp.2.1 hp.2.2
  have hx := abs_le.mp h.1
  have hy := abs_le.mp h.2
  change ((-1:ℝ)≤p.1 ∧ (-1:ℝ)≤p.2) ∧ (p.1≤1 ∧ p.2≤1)
  exact ⟨⟨by linarith [hx.1],by linarith [hy.1]⟩,⟨by linarith [hx.2],by linarith [hy.2]⟩⟩
theorem hex_interior : (interior hexK).Nonempty := by
  let U : Set (ℝ×ℝ) := Ioo (-1/4:ℝ) (1/4) ×ˢ Ioo (-1/4:ℝ) (1/4)
  have hU : IsOpen U := isOpen_Ioo.prod isOpen_Ioo
  have hsub : U⊆hexK := by
    intro p hp
    change ((-1/4:ℝ)<p.1 ∧ p.1<1/4) ∧ ((-1/4:ℝ)<p.2 ∧ p.2<1/4) at hp
    change |2*p.1+p.2|≤3/2 ∧ |p.1+2*p.2|≤3/2 ∧ |p.1-p.2|≤3/2
    refine ⟨abs_le.mpr ⟨?_,?_⟩,abs_le.mpr ⟨?_,?_⟩,abs_le.mpr ⟨?_,?_⟩⟩ <;>
      linarith [hp.1.1,hp.1.2,hp.2.1,hp.2.2]
  have hzero : ((0:ℝ),(0:ℝ))∈U := by norm_num [U]
  exact ⟨_,(interior_maximal hsub hU) hzero⟩
theorem hex_dilation : dilateTwo hexK=hexP := by
  ext p
  constructor
  · rintro ⟨x,hx,rfl⟩
    change |2*x.1+x.2|≤3/2 ∧ |x.1+2*x.2|≤3/2 ∧ |x.1-x.2|≤3/2 at hx
    change |2*(2*x.1)+2*x.2|≤3 ∧ |2*x.1+2*(2*x.2)|≤3 ∧ |2*x.1-2*x.2|≤3
    rw [show 2*(2*x.1)+2*x.2=2*(2*x.1+x.2) by ring,
      show 2*x.1+2*(2*x.2)=2*(x.1+2*x.2) by ring,show 2*x.1-2*x.2=2*(x.1-x.2) by ring]
    simp only [abs_mul,show |(2:ℝ)|=2 by norm_num]
    exact ⟨by linarith [hx.1],by linarith [hx.2.1],by linarith [hx.2.2]⟩
  · intro hp
    change |2*p.1+p.2|≤3 ∧ |p.1+2*p.2|≤3 ∧ |p.1-p.2|≤3 at hp
    refine ⟨(p.1/2,p.2/2),?_,?_⟩
    · change |2*(p.1/2)+p.2/2|≤3/2 ∧ |p.1/2+2*(p.2/2)|≤3/2 ∧ |p.1/2-p.2/2|≤3/2
      rw [show 2*(p.1/2)+p.2/2=(2*p.1+p.2)/2 by ring,
        show p.1/2+2*(p.2/2)=(p.1+2*p.2)/2 by ring,show p.1/2-p.2/2=(p.1-p.2)/2 by ring]
      simp only [abs_div,show |(2:ℝ)|=2 by norm_num]
      exact ⟨by linarith [hp.1],by linarith [hp.2.1],by linarith [hp.2.2]⟩
    · ext <;> simp <;> ring
def latticePoints (K : Set (ℝ×ℝ)) : Set (ℤ×ℤ) := {p | ((p.1:ℝ),(p.2:ℝ))∈K}
theorem int_abs_bound (z : ℤ) (h : |(z:ℝ)|≤3/2) : |z|≤1 := by
  obtain ⟨hl,hu⟩ := abs_le.mp h
  have hl' : (-2:ℤ)<z := by exact_mod_cast (show (-2:ℝ)<(z:ℝ) by linarith)
  have hu' : z<2 := by exact_mod_cast (show (z:ℝ)<2 by linarith)
  exact abs_le.mpr ⟨by omega,by omega⟩
theorem hex_lattice_singleton : latticePoints hexK={((0:ℤ),(0:ℤ))} := by
  ext p
  constructor
  · intro hp
    change |2*(p.1:ℝ)+(p.2:ℝ)|≤3/2 ∧ |(p.1:ℝ)+2*(p.2:ℝ)|≤3/2 ∧ |(p.1:ℝ)-(p.2:ℝ)|≤3/2 at hp
    have h1 := abs_le.mp (int_abs_bound (2*p.1+p.2) (by exact_mod_cast hp.1))
    have h2 := abs_le.mp (int_abs_bound (p.1+2*p.2) (by exact_mod_cast hp.2.1))
    have h3 := abs_le.mp (int_abs_bound (p.1-p.2) (by exact_mod_cast hp.2.2))
    exact Prod.ext (by omega) (by omega)
  · intro hp
    rw [Set.mem_singleton_iff] at hp
    subst p
    norm_num [latticePoints,hexK]
noncomputable def thirteenPoints : Finset (ℤ×ℤ) :=
  ((Finset.Icc (-2:ℤ) 2) ×ˢ (Finset.Icc (-2:ℤ) 2)).filter
    (fun p=>|2*p.1+p.2|≤3 ∧ |p.1+2*p.2|≤3 ∧ |p.1-p.2|≤3)
theorem thirteenPoints_card : thirteenPoints.card=13 := by decide
theorem hex_lattice_thirteen : latticePoints hexP=(thirteenPoints : Set (ℤ×ℤ)) := by
  ext p
  change (|2*(p.1:ℝ)+(p.2:ℝ)|≤3 ∧ |(p.1:ℝ)+2*(p.2:ℝ)|≤3 ∧ |(p.1:ℝ)-(p.2:ℝ)|≤3) ↔ p∈thirteenPoints
  constructor
  · intro hp
    have h := linear_forms_bound hp.1 hp.2.1 hp.2.2
    have h1 : |(p.1:ℝ)|≤2 := by linarith [h.1]
    have h2 : |(p.2:ℝ)|≤2 := by linarith [h.2]
    have hx : |p.1|≤2 := by exact_mod_cast h1
    have hy : |p.2|≤2 := by exact_mod_cast h2
    have hz : |2*p.1+p.2|≤3 ∧ |p.1+2*p.2|≤3 ∧ |p.1-p.2|≤3 :=
      ⟨by exact_mod_cast hp.1,by exact_mod_cast hp.2.1,by exact_mod_cast hp.2.2⟩
    exact Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨Finset.mem_Icc.mpr (abs_le.mp hx),Finset.mem_Icc.mpr (abs_le.mp hy)⟩,hz⟩
  · intro hp
    have hz := (Finset.mem_filter.mp hp).2
    exact ⟨by exact_mod_cast hz.1,by exact_mod_cast hz.2.1,by exact_mod_cast hz.2.2⟩
theorem freyer_henk_sharp_planar_counterexample :
    ∃ K : Set (ℝ×ℝ), Convex ℝ K ∧ IsCompact K ∧ (interior K).Nonempty ∧
       (∀ p∈K,-p∈K) ∧ (latticePoints K).ncard=1 ∧ (latticePoints (dilateTwo K)).ncard=13 := by
  refine ⟨hexK,hex_convex,hex_compact,hex_interior,hex_symmetric,?_,?_⟩
  · rw [hex_lattice_singleton,Set.ncard_singleton]
  · rw [hex_dilation,hex_lattice_thirteen,Set.ncard_coe_finset,thirteenPoints_card]
end FreyerHenk
#print axioms FreyerHenk.abs_convex_bound
#print axioms FreyerHenk.hex_convex
#print axioms FreyerHenk.hex_symmetric
#print axioms FreyerHenk.hex_closed
#print axioms FreyerHenk.linear_forms_bound
#print axioms FreyerHenk.hex_compact
#print axioms FreyerHenk.hex_interior
#print axioms FreyerHenk.hex_dilation
#print axioms FreyerHenk.int_abs_bound
#print axioms FreyerHenk.hex_lattice_singleton
#print axioms FreyerHenk.thirteenPoints_card
#print axioms FreyerHenk.hex_lattice_thirteen
#print axioms FreyerHenk.freyer_henk_sharp_planar_counterexample
