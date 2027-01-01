import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic
namespace PrimitiveTransport
open scoped BigOperators
variable {α:Type*} [Fintype α] [DecidableEq α]
variable (R:α→α→Prop) (T:α→Prop) [DecidableRel R] [DecidablePred T]

def down (A:Finset α):Finset α:=Finset.univ.filter fun m=>∃a∈A,R m a
def terminalSet:Finset α:=Finset.univ.filter T

omit [DecidableEq α] in
theorem mem_down (A:Finset α) (m:α):m∈down R A↔∃a∈A,R m a:=by simp [down]

omit [DecidableEq α] in
theorem down_contains (hrefl:∀a,R a a) (A:Finset α):A⊆down R A:=by
  intro a ha
  exact (mem_down R A a).2 ⟨a,ha,hrefl a⟩

theorem edge_stays (htrans:∀a b c,R a b→R b c→R a c) (A:Finset α)
    (hA:∀a∈A,∀b∈A,R a b→a=b) (n m:α) (hn:n∈down R A)
    (hanti:∀a b,R a b→R b a→a=b) (hr:R m n) (hne:m≠n):
    m∈down R A \ A:=by
  obtain ⟨a,ha,hnr⟩:=(mem_down R A n).1 hn
  have hm:R m a:=htrans _ _ _ hr hnr
  apply Finset.mem_sdiff.mpr
  refine ⟨(mem_down R A m).2 ⟨a,ha,hm⟩,?_⟩
  intro hma
  have he:=hA m hma a ha hm
  subst a
  exact hne (hanti _ _ hr hnr)


theorem cut_bound (hrefl:∀a,R a a) (htrans:∀a b c,R a b→R b c→R a c)
    (hanti:∀a b,R a b→R b a→a=b)
    (A:Finset α) (hA:∀a∈A,∀b∈A,R a b→a=b)
    (w:α→ℝ) (P:α→α→ℝ)
    (hw:∀a,0≤w a) (hP:∀n m,0≤P n m)
    (hSupp:∀n m,P n m≠0→R m n ∧ m≠n)
    (hRow:∀n,¬T n→∑m:α,P n m=1)
    (hCap:∀m,∑n:α,w n*P n m≤w m):
    ∑a∈A,w a≤∑p∈terminalSet T,w p:=by
  classical
  let S:=down R A
  let U:=S.filter (fun n=>¬T n)
  let V:=S\A
  let W:=S.filter T
  have ha:A⊆S:=down_contains R hrefl A
  have hrow(n:α) (hn:n∈U):∑m∈V,P n m=1:=by
    have hn' :=Finset.mem_filter.mp hn
    rw [←hRow n hn'.2]
    apply Finset.sum_subset (Finset.subset_univ _)
    intro m _ hm
    by_contra h
    exact hm (edge_stays R htrans A hA n m hn'.1 hanti (hSupp n m h).1 (hSupp n m h).2)
  have H:∑n∈U,w n≤∑m∈V,w m:=calc
    _ = ∑n∈U,∑m∈V,w n*P n m:=by
      apply Finset.sum_congr rfl
      intro n hn
      rw [←Finset.mul_sum,hrow n hn,mul_one]
    _ = ∑m∈V,∑n∈U,w n*P n m:=Finset.sum_comm
    _ ≤ ∑m∈V,∑n:α,w n*P n m:=by
      apply Finset.sum_le_sum
      intro m _
      apply Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
      intro n _ _
      exact mul_nonneg (hw n) (hP n m)
    _ ≤ _ :=Finset.sum_le_sum fun m _=>hCap m
  have H1:∑n∈U,w n+∑p∈W,w p=∑s∈S,w s:=by
    simpa [U,W,add_comm] using (Finset.sum_filter_add_sum_filter_not S T w)
  have H2:∑m∈V,w m+∑a∈A,w a=∑s∈S,w s:=Finset.sum_sdiff ha
  have H3:∑a∈A,w a≤∑p∈W,w p:=by linarith
  exact H3.trans (Finset.sum_le_sum_of_subset_of_nonneg (by intro x hx; exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,(Finset.mem_filter.mp hx).2⟩) (fun p _ _=>hw p))

theorem scaled_repair {N M:Type*} [Fintype N] [Fintype M]
    (flow:N→M→ℕ) (u:N→ℕ) (l:M→ℕ)
    (w:N→ℝ) (B:M→ℝ) (scale margin:ℝ)
    (hs:0<scale) (hu:∀n,0<u n)
    (hw:∀n,0≤w n ∧ w n≤(u n:ℝ)/scale)
    (hl:∀m,(l m:ℝ)/scale≤B m)
    (hrow:∀n,∑m,flow n m=u n)
    (hcol:∀m,(∑n,(flow n m:ℝ))≤(l m:ℝ)-scale*margin):
    (∀n,∑m,(flow n m:ℝ)/(u n:ℝ)=1) ∧
    (∀m,∑n,w n*((flow n m:ℝ)/(u n:ℝ))≤B m-margin):=by
  constructor
  · intro n
    rw [←Finset.sum_div]
    have H:∑m,(flow n m:ℝ)=(u n:ℝ):=by exact_mod_cast hrow n
    rw [H,div_self (by exact_mod_cast Nat.ne_of_gt (hu n))]
  · intro m
    calc
      _ ≤ ∑n,(flow n m:ℝ)/scale:=by
        apply Finset.sum_le_sum
        intro n _
        have hupos:0<(u n:ℝ):=by exact_mod_cast hu n
        calc
          _ ≤ ((u n:ℝ)/scale)*((flow n m:ℝ)/(u n:ℝ)):=mul_le_mul_of_nonneg_right (hw n).2 (div_nonneg (Nat.cast_nonneg _) hupos.le)
          _ = _:=by field_simp
      _ ≤ B m-margin:=by
        rw [←Finset.sum_div]
        apply (div_le_iff₀ hs).2
        have H:= (div_le_iff₀ hs).1 (hl m)
        have HH:=hcol m
        linarith

end PrimitiveTransport
#print axioms PrimitiveTransport.mem_down
#print axioms PrimitiveTransport.down_contains
#print axioms PrimitiveTransport.edge_stays
#print axioms PrimitiveTransport.cut_bound
#print axioms PrimitiveTransport.scaled_repair
