import FWUnitary

noncomputable section
open scoped Matrix

namespace FactorWidth
open Matrix
open scoped Matrix

def coords (u : Fin 2 → ℝ) : Fin 3 → ℝ := ![(u 0)^2,(u 1)^2,u 0*u 1]

theorem plane_outer_expand (j a b : Fin 5) (u : Fin 2→ℝ) :
    (PK ℝ j *ᵥ u) a * (PK ℝ j *ᵥ u) b =
      ∑ k : Fin 3,(coefficient a b j k:ℝ)*coords u k := by
  simp [PK,P,Matrix.mulVec,dotProduct,Fin.sum_univ_succ,coefficient,coords]
  ring

def groupCoeff {m : Type*} [Fintype m] (group : m→Fin 5) (u : m→Fin 2→ℝ)
    (p : Fin 5 × Fin 3) : ℝ :=
  ∑ l, if group l=p.1 then coords (u l) p.2 else 0

theorem group_coeffSum {m : Type*} [Fintype m] (group : m→Fin 5) (u : m→Fin 2→ℝ) (a b : Fin 5) :
    coeffSum (groupCoeff group u) a b =
      ∑ l, (PK ℝ (group l) *ᵥ u l) a*(PK ℝ (group l) *ᵥ u l) b := by
  classical
  unfold coeffSum groupCoeff
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro l _
  rw [plane_outer_expand,Fintype.sum_prod_type]
  simp_rw [mul_ite,mul_zero]
  rw [Finset.sum_comm]
  simp

def baseCoeff (p : Fin 5 × Fin 3) : ℝ :=
  ![(1:ℝ)/(D:ℝ)^2,1/(D:ℝ)^2,0] p.2

theorem base_coeffSum (a b : Fin 5) :
    coeffSum baseCoeff a b = (1 : Matrix (Fin 5) (Fin 5) ℝ) a b := by
  classical
  unfold coeffSum
  rw [Fintype.sum_prod_type]
  have hj (j : Fin 5) : (∑ k : Fin 3,(coefficient a b j k:ℝ)*baseCoeff (j,k)) =
      (XK ℝ a j*XK ℝ b j+YK ℝ a j*YK ℝ b j)/(D:ℝ)^2 := by
    rw [Fin.sum_univ_three]
    change (↑(X a j*X b j):ℝ)*(1/(D:ℝ)^2)+(↑(Y a j*Y b j):ℝ)*(1/(D:ℝ)^2)+
      (↑(X a j*Y b j+Y a j*X b j):ℝ)*0 = _
    simp only [XK,YK,Matrix.map_apply]
    change _ = ((X a j:ℝ)*(X b j:ℝ)+(Y a j:ℝ)*(Y b j:ℝ))/(D:ℝ)^2
    push_cast
    ring
  rw [Finset.sum_congr rfl (fun j _=>hj j),← Finset.sum_div,gram_entry]
  by_cases h:a=b <;> simp [h,Matrix.one_apply,D]

theorem group_coeff_unique {m : Type*} [Fintype m] (group : m→Fin 5) (u : m→Fin 2→ℝ)
    (h : ∀ a b : Fin 5,∑ l, (PK ℝ (group l) *ᵥ u l) a*(PK ℝ (group l) *ᵥ u l) b =
      (1 : Matrix (Fin 5) (Fin 5) ℝ) a b) :
    groupCoeff group u=baseCoeff := by
  apply coeffSum_injective
  intro a b
  rw [group_coeffSum,base_coeffSum,h]

theorem group_has_two {m : Type*} [Fintype m] (group : m→Fin 5) (u : m→Fin 2→ℝ)
    (h : groupCoeff group u=baseCoeff) (j : Fin 5) :
      2≤(Finset.univ.filter (fun l=>group l=j)).card := by
  classical
  let S : Finset m := Finset.univ.filter (fun l=>group l=j)
  have h0 := congrFun h (j,(0:Fin 3))
  have h1 := congrFun h (j,(1:Fin 3))
  have h2 := congrFun h (j,(2:Fin 3))
  change (∑ l,if group l=j then (u l 0)^2 else 0) = 1/(D:ℝ)^2 at h0
  change (∑ l,if group l=j then (u l 1)^2 else 0) = 1/(D:ℝ)^2 at h1
  change (∑ l,if group l=j then u l 0*u l 1 else 0) = 0 at h2
  rw [← Finset.sum_filter] at h0 h1 h2
  change (∑ l ∈ S,(u l 0)^2)=1/(D:ℝ)^2 at h0
  change (∑ l ∈ S,(u l 1)^2)=1/(D:ℝ)^2 at h1
  change (∑ l ∈ S,u l 0*u l 1)=0 at h2
  have hp : 0 < 1/(D:ℝ)^2 := by norm_num [D]
  by_contra! hb
  have hb' : S.card < 2 := hb
  have hcases : S.card=0 ∨ S.card=1 := by omega
  rcases hcases with hs|hs
  · have he := Finset.card_eq_zero.mp hs
    rw [he,Finset.sum_empty] at h0
    linarith
  · obtain ⟨l,hl⟩ := Finset.card_eq_one.mp hs
    rw [hl,Finset.sum_singleton] at h0 h1 h2
    rcases mul_eq_zero.mp h2 with hh|hh
    · rw [hh] at h0; norm_num [D] at h0
    · rw [hh] at h1; norm_num [D] at h1

theorem at_least_ten {m : Type*} [Fintype m] (group : m→Fin 5) (u : m→Fin 2→ℝ)
    (h : ∀ a b : Fin 5,∑ l, (PK ℝ (group l) *ᵥ u l) a*(PK ℝ (group l) *ᵥ u l) b =
      (1 : Matrix (Fin 5) (Fin 5) ℝ) a b) : 10≤Fintype.card m := by
  classical
  have hh := group_coeff_unique group u h
  have hs : (∑ _j : Fin 5,(2:ℕ)) ≤ ∑ j : Fin 5,(Finset.univ.filter (fun l=>group l=j)).card :=
    Finset.sum_le_sum (fun j _=>group_has_two group u hh j)
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at hs
  have he : (∑ j : Fin 5,(Finset.univ.filter (fun l=>group l=j)).card) = Fintype.card m := by
    calc
      _ = ∑ j : Fin 5, ∑ l : m, if group l=j then (1:ℕ) else 0 := by
        apply Finset.sum_congr rfl
        intro j _
        exact (Finset.sum_boole (R:=ℕ) _ _).symm
      _ = ∑ l : m, ∑ j : Fin 5, if group l=j then (1:ℕ) else 0 := Finset.sum_comm
      _ = _ := by simp
  rw [he] at hs
  omega

end FactorWidth

#print axioms FactorWidth.coords
#print axioms FactorWidth.plane_outer_expand
#print axioms FactorWidth.groupCoeff
#print axioms FactorWidth.group_coeffSum
#print axioms FactorWidth.baseCoeff
#print axioms FactorWidth.base_coeffSum
#print axioms FactorWidth.group_coeff_unique
#print axioms FactorWidth.group_has_two
#print axioms FactorWidth.at_least_ten
