import Mathlib.Tactic
import Mathlib.Data.Nat.Factorization.Basic
namespace DMP
open Finset

def pp (p r a:ℕ) : ℚ :=
  if p^r∣a then (p:ℚ)^r-(p:ℚ)^(r-1)
  else if p^(r-1)∣a then -(p:ℚ)^(r-1) else 0

def ram (d a:ℕ) : ℚ := ∏ p∈d.primeFactors, pp p (d.factorization p) a

theorem pp_pow (p r:ℕ) (hr:1≤r) :
    (p:ℚ)^r = (p:ℚ)^(r-1)*p := by
  rw [←pow_succ,show r-1+1=r by omega]

theorem pp_bounds (p r a:ℕ) (hp:Nat.Prime p) (hr:1≤r) :
    let l:ℚ := (p:ℚ)^(r-1)
    let u:ℚ := (p:ℚ)^r-l
    0≤l ∧ l≤u ∧ -l≤pp p r a ∧ pp p r a≤u ∧ u+l=(p:ℚ)^r := by
  dsimp
  have hp2 : (2:ℚ)≤p := by exact_mod_cast hp.two_le
  have hl : 0≤(p:ℚ)^(r-1) := by positivity
  have hpw := pp_pow p r hr
  have hu : (p:ℚ)^(r-1)≤(p:ℚ)^r-(p:ℚ)^(r-1) := by nlinarith
  refine ⟨hl,hu,?_,?_,by ring⟩ <;> unfold pp <;> split <;> first | linarith | (split <;> linarith)

theorem interval_mul (l u L U x y:ℚ)
    (hl:0≤l) (hlu:l≤u) (hL:0≤L) (hLU:L≤U)
    (hx:-l≤x) (hx':x≤u) (hy:-L≤y) (hy':y≤U) :
    -(max (l*U) (u*L)) ≤ x*y ∧ x*y≤u*U := by
  by_cases sx:0≤x <;> by_cases sy:0≤y
  · constructor
    · have : 0≤max (l*U) (u*L) := le_trans (mul_nonneg hl (by linarith)) (le_max_left _ _)
      nlinarith [mul_nonneg sx sy]
    · exact mul_le_mul hx' hy' sy (by linarith)
  · constructor
    · have h : x*(-y)≤u*L := mul_le_mul hx' (by linarith) (by linarith) (by linarith)
      linarith [le_max_right (l*U) (u*L)]
    · nlinarith [mul_nonneg sx (show 0≤-y by linarith),mul_nonneg (show 0≤u by linarith) (show 0≤U by linarith)]
  · constructor
    · have h : (-x)*y≤l*U := mul_le_mul (by linarith) hy' sy hl
      linarith [le_max_left (l*U) (u*L)]
    · nlinarith [mul_nonneg (show 0≤-x by linarith) sy,mul_nonneg (show 0≤u by linarith) (show 0≤U by linarith)]
  · constructor
    · have : 0≤max (l*U) (u*L) := le_trans (mul_nonneg hl (by linarith)) (le_max_left _ _)
      nlinarith [mul_nonneg (show 0≤-x by linarith) (show 0≤-y by linarith)]
    · have h : (-x)*(-y)≤u*U := mul_le_mul (by linarith) (by linarith) (by linarith) (by linarith)
      linarith

theorem product_bounds {ι:Type*} [DecidableEq ι] (s:Finset ι) (l u v:ι→ℚ)
    (f:ι→ℕ→ℚ) (h:∀ i∈s,0≤l i ∧ l i≤u i ∧ u i+l i≤v i ∧
      ∀ a, -l i≤f i a ∧ f i a≤u i) :
    ∃ L U:ℚ, 0≤L ∧ L≤U ∧ U+L≤∏ i∈s,v i ∧
      ∀ a, -L≤∏ i∈s,f i a ∧ ∏ i∈s,f i a≤U := by
  induction s using Finset.induction_on with
  | empty => exact ⟨0,1,by norm_num,by norm_num,by simp,by simp⟩
  | @insert i s hi ih =>
    have hi' := h i (by simp)
    obtain ⟨L,U,hL,hLU,hwidth,hb⟩ := ih (fun j hj => h j (Finset.mem_insert_of_mem hj))
    have hl := hi'.1
    have hlu := hi'.2.1
    have hv := hi'.2.2.1
    have hul:0≤u i := by linarith
    have hU:0≤U := by linarith
    refine ⟨max (l i*U) (u i*L),u i*U,?_,?_,?_,?_⟩
    · exact le_trans (mul_nonneg hl hU) (le_max_left _ _)
    · apply max_le
      · exact mul_le_mul_of_nonneg_right hlu hU
      · exact mul_le_mul_of_nonneg_left hLU hul
    · rw [Finset.prod_insert hi]
      have hmax : max (l i*U) (u i*L) ≤ l i*U+u i*L := by
        apply max_le <;> nlinarith [mul_nonneg hl hU,mul_nonneg hul hL]
      calc
        u i*U+max (l i*U) (u i*L) ≤ (u i+l i)*(U+L) := by nlinarith [mul_nonneg hl hL]
        _ ≤ v i * (∏ j∈s,v j) := mul_le_mul hv hwidth (by linarith) (by linarith)
    · intro a; rw [Finset.prod_insert hi]
      exact interval_mul _ _ _ _ _ _ hl hlu hL hLU (hi'.2.2.2 a).1 (hi'.2.2.2 a).2 (hb a).1 (hb a).2

theorem factor_mem (d p:ℕ) (hp:p∈d.primeFactors) :
    Nat.Prime p ∧ 1≤d.factorization p ∧ p^d.factorization p∣d := by
  obtain ⟨hpp,hpd,hd⟩:=Nat.mem_primeFactors.mp hp
  exact ⟨hpp,hpp.factorization_pos_of_dvd hd hpd,
    (hpp.pow_dvd_iff_le_factorization hd).2 le_rfl⟩

theorem ram_range (d a b:ℕ) (hd:0<d) : |ram d a-ram d b|≤d := by
  let l (p:ℕ):ℚ := (p:ℚ)^(d.factorization p-1)
  let u (p:ℕ):ℚ := (p:ℚ)^d.factorization p-l p
  let v (p:ℕ):ℚ := (p:ℚ)^d.factorization p
  have h : ∀ p∈d.primeFactors, 0≤l p ∧ l p≤u p ∧ u p+l p≤v p ∧
      ∀ a, -l p≤pp p (d.factorization p) a ∧ pp p (d.factorization p) a≤u p := by
    intro p hp
    have hf:=factor_mem d p hp
    have h0:=pp_bounds p (d.factorization p) 0 hf.1 hf.2.1
    refine ⟨h0.1,h0.2.1,h0.2.2.2.2.le,?_⟩
    intro a
    have h1:=pp_bounds p (d.factorization p) a hf.1 hf.2.1
    exact ⟨h1.2.2.1,h1.2.2.2.1⟩
  obtain ⟨L,U,hL,hLU,hw,hb⟩:=product_bounds d.primeFactors l u v (fun p a=>pp p (d.factorization p) a) h
  have hv : ∏ p∈d.primeFactors,v p = (d:ℚ) := by
    unfold v
    exact_mod_cast (by rw [←Nat.prod_factorization_eq_prod_primeFactors,Nat.prod_factorization_pow_eq_self (by omega)] :
      ∏ p∈d.primeFactors,p^d.factorization p=d)
  rw [hv] at hw
  unfold ram
  exact abs_le.mpr ⟨by linarith [(hb a).1,(hb b).2],by linarith [(hb a).2,(hb b).1]⟩

theorem ram_primepow (p r a:ℕ) (hp:Nat.Prime p) (hr:1≤r) :
    ram (p^r) a=pp p r a := by
  have hpf:p.primeFactors={p} := by
    ext q; simp only [Nat.mem_primeFactors,Finset.mem_singleton]
    constructor
    · intro h; exact (Nat.prime_dvd_prime_iff_eq h.1 hp).mp h.2.1
    · rintro rfl; exact ⟨hp,dvd_rfl,hp.ne_zero⟩
  simp [ram,Nat.primeFactors_pow p (by omega : r≠0),hpf,hp.factorization_self]

end DMP

#print axioms DMP.pp_pow
#print axioms DMP.pp_bounds
#print axioms DMP.interval_mul
#print axioms DMP.product_bounds
#print axioms DMP.factor_mem
#print axioms DMP.ram_range
#print axioms DMP.ram_primepow
