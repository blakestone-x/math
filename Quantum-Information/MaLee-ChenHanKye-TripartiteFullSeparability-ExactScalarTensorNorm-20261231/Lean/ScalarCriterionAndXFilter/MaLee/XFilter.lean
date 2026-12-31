import MaLee.Filter
import Mathlib.Data.Complex.Basic
namespace MaLee
open Finset
noncomputable section

abbrev Basis := Fin 4 × Bool
def opp (v:Basis):Basis := (v.1,!v.2)
def signVec (v:Basis) (p:Fin 3):ℝ := if v.2 then tetra v.1 p else -tetra v.1 p

def Ddiag (dp dm:Fin 4→ℝ) (v:Basis):ℝ := if v.2 then dp v.1 else dm v.1

def amp (z:Fin 3→ℝ) (v:Basis):ℝ := Real.exp ((∑ p,z p*signVec v p)/2)

theorem opp_ne (v:Basis):opp v≠v := by
  rintro h
  have h' : (!v.2) = v.2:=congrArg Prod.snd h
  cases v.2 <;> simp_all

theorem amp_pos (z:Fin 3→ℝ) (v:Basis):0<amp z v:=Real.exp_pos _

theorem amp_plus (z:Fin 3→ℝ) (i:Fin 4):amp z (i,true)=Real.exp (dot z i/2) := by
  simp [amp,signVec,dot]

theorem amp_minus (z:Fin 3→ℝ) (i:Fin 4):amp z (i,false)=Real.exp (-dot z i/2) := by
  simp only [amp,signVec,Bool.false_eq_true,if_false,mul_neg,Finset.sum_neg_distrib,dot]

theorem amp_opp (z:Fin 3→ℝ) (v:Basis):amp z v*amp z (opp v)=1 := by
  obtain ⟨i,s⟩:=v
  cases s <;> simp [opp,amp_plus,amp_minus,←Real.exp_add] <;> ring_nf

theorem amp_sq_bound (D:ℝ) (dp dm:Fin 4→ℝ) (z:Fin 3→ℝ)
    (h:∀ i,D*Real.exp (dot z i)≤dp i ∧ D*Real.exp (-dot z i)≤dm i) :
    ∀ v,D*(amp z v)^2≤Ddiag dp dm v := by
  rintro ⟨i,s⟩
  cases s
  · rw [amp_minus,pow_two,←Real.exp_add,show -dot z i/2 + -dot z i/2 = -dot z i by ring]
    exact (h i).2
  · rw [amp_plus,pow_two,←Real.exp_add,show dot z i/2 + dot z i/2 = dot z i by ring]
    exact (h i).1

/-- A literal complex X-shaped matrix on the eight signed tetrahedron vertices. -/
def Xmat (d:Basis→ℝ) (c:Basis→ℂ) : Basis→Basis→ℂ := fun v w=>
  if w=v then (d v:ℂ) else if w=opp v then c v else 0

def filtered (z:Fin 3→ℝ) (A:Basis→Basis→ℂ) : Basis→Basis→ℂ :=
  fun v w=>(amp z v:ℂ)*A v w*(amp z w:ℂ)

theorem Xmat_diag (d:Basis→ℝ) (c:Basis→ℂ) (v:Basis):Xmat d c v v=(d v:ℂ) := by simp [Xmat]

theorem Xmat_anti (d:Basis→ℝ) (c:Basis→ℂ) (v:Basis):Xmat d c v (opp v)=c v := by simp [Xmat,opp_ne v]

theorem filter_X_exact (z:Fin 3→ℝ) (γ:ℝ) (c:Basis→ℂ) :
    filtered z (Xmat (fun _=>γ) c)=Xmat (fun v=>γ*(amp z v)^2) c := by
  funext v w
  by_cases h:w=v
  · subst w
    simp [filtered,Xmat,Complex.ofReal_mul,Complex.ofReal_pow]
    ring
  · by_cases h':w=opp v
    · subst w
      have he: (amp z v:ℂ)*(amp z (opp v):ℂ)=1 := by exact_mod_cast amp_opp z v
      simp [filtered,Xmat,opp_ne]
      calc
        _=(amp z v:ℂ)*(amp z (opp v):ℂ)*c v:=by ring
        _=c v:=by rw [he,one_mul]
    · simp [filtered,Xmat,h,h']

theorem source_filter_residual (D γ:ℝ) (dp dm:Fin 4→ℝ) (cc:Basis→ℂ)
    (hD:0<D) (hγ:γ≤D) (hp:∀ i,0<dp i) (hm:∀ i,0<dm i)
    (hpair:∀ i,D^2≤dp i*dm i) (hplus:D^4≤∏ i,dp i) (hminus:D^4≤∏ i,dm i) :
    ∃ z:Fin 3→ℝ,∃ residual:Basis→ℝ,
      (∀ v,0≤residual v) ∧
      (∀ v,filtered z (Xmat (fun _=>γ) cc) v (opp v)=cc v) ∧
      (∀ v w,Xmat (Ddiag dp dm) cc v w =
        filtered z (Xmat (fun _=>γ) cc) v w+
          (if w=v then (residual v:ℂ) else 0)) := by
  obtain ⟨z,hz⟩:=source_filter_bounds D dp dm hD hp hm hpair hplus hminus
  let residual (v:Basis):ℝ:=Ddiag dp dm v-γ*(amp z v)^2
  refine ⟨z,residual,?_,?_,?_⟩
  · intro v
    have hb:=amp_sq_bound D dp dm z hz v
    exact sub_nonneg.mpr (le_trans (mul_le_mul_of_nonneg_right hγ (sq_nonneg _)) hb)
  · intro v; rw [filter_X_exact,Xmat_anti]
  · intro v w
    rw [filter_X_exact]
    by_cases he:w=v
    · subst w; simp [Xmat,residual,Complex.ofReal_sub]
    · by_cases h':w=opp v
      · subst w; simp [Xmat,opp_ne]
      · simp [Xmat,he,h']

def localAmp (z:Fin 3→ℝ) (p:Fin 3) (s:ℝ):ℝ := Real.exp (z p*s/2)

theorem amp_product (z:Fin 3→ℝ) (v:Basis) :
    amp z v=∏ p,localAmp z p (signVec v p) := by
  unfold amp localAmp
  rw [Fin.prod_univ_three,←Real.exp_add,←Real.exp_add]
  congr 1
  rw [Fin.sum_univ_three]
  ring

def productVector (u:Fin 3→ℝ→ℂ) (v:Basis):ℂ :=
  ∏ p,u p (signVec v p)

theorem filter_product_vector (z:Fin 3→ℝ) (u:Fin 3→ℝ→ℂ) (v:Basis) :
    (amp z v:ℂ)*productVector u v =
      productVector (fun p s=>(localAmp z p s:ℂ)*u p s) v := by
  rw [amp_product]
  unfold productVector
  push_cast
  rw [←Finset.prod_mul_distrib]

end
end MaLee

#print axioms MaLee.opp_ne
#print axioms MaLee.amp_pos
#print axioms MaLee.amp_plus
#print axioms MaLee.amp_minus
#print axioms MaLee.amp_opp
#print axioms MaLee.amp_sq_bound
#print axioms MaLee.Xmat_diag
#print axioms MaLee.Xmat_anti
#print axioms MaLee.filter_X_exact
#print axioms MaLee.source_filter_residual
#print axioms MaLee.amp_product
#print axioms MaLee.filter_product_vector
