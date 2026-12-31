import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
namespace MaLee
open Finset
noncomputable section

def interpolate (lo hi:Fin 4→ℝ):Fin 4→ℝ := fun i=>
  let W:=∑ j,(hi j-lo j)
  if W=0 then lo i else lo i+(-∑ j,lo j)/W*(hi i-lo i)

theorem interval_fill (lo hi:Fin 4→ℝ)
    (h:∀ i,lo i≤hi i) (hlo:∑ i,lo i≤0) (hhi:0≤∑ i,hi i) :
    (∀ i,lo i≤ interpolate lo hi i ∧ interpolate lo hi i≤hi i) ∧
      ∑ i,interpolate lo hi i=0 := by
  let W:=∑ i,(hi i-lo i)
  have hW:0≤W:=Finset.sum_nonneg (fun i _=>sub_nonneg.mpr (h i))
  have heW:W=(∑ i,hi i)-(∑ i,lo i):=Finset.sum_sub_distrib _ _
  by_cases hz:W=0
  · have he:∑ i,lo i=0:=by linarith
    have hzero : (∑ j:Fin 4,(hi j-lo j))=0 := hz
    simp [interpolate,hzero,h,he]
  · have hp:0<W:=lt_of_le_of_ne hW (Ne.symm hz)
    let θ:=(-∑ i,lo i)/W
    have hθ:0≤θ:=div_nonneg (by linarith) hW
    have hθ':θ≤1:= (div_le_iff₀ hp).mpr (by linarith)
    have hform (i:Fin 4):interpolate lo hi i=lo i+θ*(hi i-lo i) := by
      unfold interpolate; rw [if_neg hz]
    refine ⟨?_,?_⟩
    · intro i; rw [hform]
      constructor
      · nlinarith [mul_nonneg hθ (sub_nonneg.mpr (h i))]
      · have hm:=mul_le_mul_of_nonneg_right hθ' (sub_nonneg.mpr (h i))
        linarith
    · simp only [hform,Finset.sum_add_distrib,←Finset.mul_sum]
      change (∑ i,lo i)+θ*W=0
      unfold θ
      rw [div_mul_cancel₀ _ hz]
      ring

@[simp] theorem f4mk2 (h:2<4) : (⟨2,h⟩:Fin 4)=2 := rfl
@[simp] theorem f4mk3 (h:3<4) : (⟨3,h⟩:Fin 4)=3 := rfl
@[simp] theorem f3mk2 (h:2<3) : (⟨2,h⟩:Fin 3)=2 := rfl

def tetra (i:Fin 4) (p:Fin 3):ℝ :=
  if i.val=0 ∨ i.val=p.val+1 then 1 else -1

@[simp] theorem tetra00 : tetra 0 0 = 1 := rfl
@[simp] theorem tetra01 : tetra 0 1 = 1 := rfl
@[simp] theorem tetra02 : tetra 0 2 = 1 := rfl
@[simp] theorem tetra10 : tetra 1 0 = 1 := rfl
@[simp] theorem tetra11 : tetra 1 1 = -1 := rfl
@[simp] theorem tetra12 : tetra 1 2 = -1 := rfl
@[simp] theorem tetra20 : tetra 2 0 = -1 := rfl
@[simp] theorem tetra21 : tetra 2 1 = 1 := rfl
@[simp] theorem tetra22 : tetra 2 2 = -1 := rfl
@[simp] theorem tetra30 : tetra 3 0 = -1 := rfl
@[simp] theorem tetra31 : tetra 3 1 = -1 := rfl
@[simp] theorem tetra32 : tetra 3 2 = 1 := rfl

def tetraDot (i j:Fin 4):ℝ := ∑ p:Fin 3,tetra i p*tetra j p

theorem tetra_dot (i j:Fin 4) : tetraDot i j=if i=j then 3 else -1 := by
  fin_cases i <;> fin_cases j <;> norm_num [tetraDot,Fin.sum_univ_three] <;> decide

def zOf (y:Fin 4→ℝ) (p:Fin 3):ℝ := (1/4)*∑ i,y i*tetra i p

def dot (z:Fin 3→ℝ) (i:Fin 4):ℝ := ∑ p,z p*tetra i p

theorem tetra_recovery (y:Fin 4→ℝ) (hy:∑ i,y i=0) (i:Fin 4) :
    dot (zOf y) i=y i := by
  rw [Fin.sum_univ_four] at hy
  fin_cases i <;> norm_num [dot,zOf,Fin.sum_univ_three,Fin.sum_univ_four] <;> linarith

def lo (D:ℝ) (dm:Fin 4→ℝ) (i:Fin 4):ℝ := -Real.log (dm i/D)
def hi (D:ℝ) (dp:Fin 4→ℝ) (i:Fin 4):ℝ := Real.log (dp i/D)

theorem log_intervals (D:ℝ) (dp dm:Fin 4→ℝ) (hD:0<D)
    (hp:∀ i,0<dp i) (hm:∀ i,0<dm i)
    (hpair:∀ i,D^2≤dp i*dm i) (hplus:D^4≤∏ i,dp i) (hminus:D^4≤∏ i,dm i) :
    (∀ i,lo D dm i≤hi D dp i) ∧ (∑ i,lo D dm i)≤0 ∧ 0≤∑ i,hi D dp i := by
  refine ⟨?_,?_,?_⟩
  · intro i
    have h:=Real.log_le_log (pow_pos hD 2) (hpair i)
    rw [Real.log_pow,Real.log_mul (hp i).ne' (hm i).ne'] at h
    unfold lo hi
    rw [Real.log_div (hp i).ne' hD.ne',Real.log_div (hm i).ne' hD.ne']
    norm_num at h
    linarith
  · have h:=Real.log_le_log (pow_pos hD 4) hminus
    rw [Real.log_pow,Real.log_prod (fun i _=>(hm i).ne')] at h
    unfold lo
    simp_rw [Real.log_div (hm _).ne' hD.ne']
    rw [Finset.sum_neg_distrib,Finset.sum_sub_distrib]
    norm_num at h ⊢
    linarith
  · have h:=Real.log_le_log (pow_pos hD 4) hplus
    rw [Real.log_pow,Real.log_prod (fun i _=>(hp i).ne')] at h
    unfold hi
    simp_rw [Real.log_div (hp _).ne' hD.ne']
    rw [Finset.sum_sub_distrib]
    norm_num at h ⊢
    linarith

theorem source_filter_bounds (D:ℝ) (dp dm:Fin 4→ℝ) (hD:0<D)
    (hp:∀ i,0<dp i) (hm:∀ i,0<dm i)
    (hpair:∀ i,D^2≤dp i*dm i) (hplus:D^4≤∏ i,dp i) (hminus:D^4≤∏ i,dm i) :
    ∃ z:Fin 3→ℝ,∀ i:Fin 4,D*Real.exp (dot z i)≤dp i ∧ D*Real.exp (-dot z i)≤dm i := by
  obtain ⟨hl,hlo,hhi⟩:=log_intervals D dp dm hD hp hm hpair hplus hminus
  let y:=interpolate (lo D dm) (hi D dp)
  obtain ⟨hy,hy0⟩:=interval_fill (lo D dm) (hi D dp) hl hlo hhi
  refine ⟨zOf y,?_⟩
  intro i
  rw [tetra_recovery y hy0]
  have hyi:=hy i
  have h1:Real.exp (y i)≤dp i/D:=by
    rw [←Real.exp_log (div_pos (hp i) hD)]
    exact Real.exp_le_exp.mpr hyi.2
  have h2:Real.exp (-y i)≤dm i/D:=by
    rw [←Real.exp_log (div_pos (hm i) hD)]
    apply Real.exp_le_exp.mpr
    have hh:=hyi.1
    change -Real.log (dm i/D) ≤ y i at hh
    linarith
  exact ⟨by rw [mul_comm]; exact (le_div_iff₀ hD).mp h1,
    by rw [mul_comm]; exact (le_div_iff₀ hD).mp h2⟩

theorem tetra_sum_dot (z:Fin 3→ℝ) : ∑ i:Fin 4,dot z i=0 := by
  norm_num [dot,Fin.sum_univ_four,Fin.sum_univ_three]
  ring

theorem source_log_filter_iff (D:ℝ) (dp dm:Fin 4→ℝ) (hD:0<D)
    (hp:∀ i,0<dp i) (hm:∀ i,0<dm i) :
    (∃ z:Fin 3→ℝ,∀ i:Fin 4,D*Real.exp (dot z i)≤dp i ∧ D*Real.exp (-dot z i)≤dm i) ↔
    (∀ i,D^2≤dp i*dm i) ∧ D^4≤∏ i,dp i ∧ D^4≤∏ i,dm i := by
  constructor
  · rintro ⟨z,hz⟩
    have hpos (i:Fin 4):0≤D*Real.exp (dot z i):=by positivity
    have hneg (i:Fin 4):0≤D*Real.exp (-dot z i):=by positivity
    refine ⟨?_,?_,?_⟩
    · intro i
      have h:=mul_le_mul (hz i).1 (hz i).2 (hneg i) (hp i).le
      have he:D*Real.exp (dot z i)*(D*Real.exp (-dot z i))=D^2 := by
        calc
          _=D^2*(Real.exp (dot z i)*Real.exp (-dot z i)):=by ring
          _=D^2:=by rw [←Real.exp_add,add_neg_cancel,Real.exp_zero,mul_one]
      rwa [he] at h
    · have h:=Finset.prod_le_prod (s:=univ) (fun i _=>hpos i) (fun i _=>(hz i).1)
      have he:(∏ i:Fin 4,D*Real.exp (dot z i))=D^4 := by
        rw [Finset.prod_mul_distrib,Finset.prod_const,Finset.card_univ,Fintype.card_fin,
          ←Real.exp_sum,tetra_sum_dot,Real.exp_zero,mul_one]
      rwa [he] at h
    · have h:=Finset.prod_le_prod (s:=univ) (fun i _=>hneg i) (fun i _=>(hz i).2)
      have he:(∏ i:Fin 4,D*Real.exp (-dot z i))=D^4 := by
        rw [Finset.prod_mul_distrib,Finset.prod_const,Finset.card_univ,Fintype.card_fin,
          ←Real.exp_sum,Finset.sum_neg_distrib,tetra_sum_dot,neg_zero,Real.exp_zero,mul_one]
      rwa [he] at h
  · rintro ⟨hpair,hplus,hminus⟩
    exact source_filter_bounds D dp dm hD hp hm hpair hplus hminus

end
end MaLee

#print axioms MaLee.interval_fill
#print axioms MaLee.f4mk2
#print axioms MaLee.f4mk3
#print axioms MaLee.f3mk2
#print axioms MaLee.tetra00
#print axioms MaLee.tetra01
#print axioms MaLee.tetra02
#print axioms MaLee.tetra10
#print axioms MaLee.tetra11
#print axioms MaLee.tetra12
#print axioms MaLee.tetra20
#print axioms MaLee.tetra21
#print axioms MaLee.tetra22
#print axioms MaLee.tetra30
#print axioms MaLee.tetra31
#print axioms MaLee.tetra32
#print axioms MaLee.tetra_dot
#print axioms MaLee.tetra_recovery
#print axioms MaLee.log_intervals
#print axioms MaLee.source_filter_bounds
#print axioms MaLee.tetra_sum_dot
#print axioms MaLee.source_log_filter_iff
