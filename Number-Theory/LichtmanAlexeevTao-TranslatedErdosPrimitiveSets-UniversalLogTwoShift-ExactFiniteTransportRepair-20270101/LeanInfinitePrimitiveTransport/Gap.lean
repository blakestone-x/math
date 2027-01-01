import Cut
namespace PrimitiveTransport
open scoped BigOperators
variable {α:Type*} [Fintype α] [DecidableEq α]
variable (R:α→α→Prop) (T:α→Prop) [DecidableRel R] [DecidablePred T]

theorem strict_gap (hrefl:∀a,R a a) (htrans:∀a b c,R a b→R b c→R a c)
    (hanti:∀a b,R a b→R b a→a=b)
    (A:Finset α) (hA:∀a∈A,∀b∈A,R a b→a=b)
    (w:α→ℝ) (P:α→α→ℝ)
    (hw:∀a,0≤w a) (hP:∀n m,0≤P n m)
    (hSupp:∀n m,P n m≠0→R m n ∧ m≠n)
    (hRow:∀n,¬T n→∑m:α,P n m=1)
    (hCap:∀m,∑n:α,w n*P n m≤w m)
    (p:α) (hp:T p) (hpA:p∉A) (δ:ℝ) (hδ:0≤δ) (hδw:δ≤w p)
    (hδCap:∑n:α,w n*P n p≤w p-δ):
    (∑a∈A,w a)+δ≤∑q∈terminalSet T,w q:=by
  classical
  let w':α→ℝ:=fun a=>w a-if a=p then δ else 0
  have hw'(a:α):0≤w' a:=by
    by_cases h:a=p
    · subst a; simp [w',hδw]
    · simp [w',h,hw a]
  have hle(a:α):w' a≤w a:=by
    by_cases h:a=p <;> simp [w',h,hδ]
  have hcol(m:α):∑n:α,w' n*P n m≤w' m:=by
    calc
      _ ≤ ∑n:α,w n*P n m:=Finset.sum_le_sum (fun n _=>mul_le_mul_of_nonneg_right (hle n) (hP n m))
      _ ≤ _ :=by
        by_cases h:m=p
        · subst m; simpa [w'] using hδCap
        · simpa [w',h] using hCap m
  have H:=cut_bound R T hrefl htrans hanti A hA w' P hw' hP hSupp hRow hcol
  have HA:∑a∈A,w' a=∑a∈A,w a:=by
    apply Finset.sum_congr rfl
    intro a ha
    have hn:a≠p:=fun h=>hpA (h ▸ ha)
    simp [w',hn]
  have HT:∑q∈terminalSet T,w' q=(∑q∈terminalSet T,w q)-δ:=by
    simp only [w',Finset.sum_sub_distrib]
    congr 1
    simp [terminalSet,hp]
  rw [HA,HT] at H
  linarith

theorem ratio_monotone (m n lm ln h₁ h₂ : ℝ) (hm0 : 0 < m) (hn0 : 0 < n)
    (hmn : lm ≤ ln) (hlo : 0 < lm + h₁) (hord : h₁ ≤ h₂):
    m/n*((lm+h₁)/(ln+h₁))≤m/n*((lm+h₂)/(ln+h₂)):=by
  apply mul_le_mul_of_nonneg_left _ (div_nonneg hm0.le hn0.le)
  apply (div_le_div_iff₀ (by linarith) (by linarith)).2
  nlinarith [mul_nonneg (sub_nonneg.mpr hmn) (sub_nonneg.mpr hord)]

end PrimitiveTransport
#print axioms PrimitiveTransport.strict_gap
#print axioms PrimitiveTransport.ratio_monotone
