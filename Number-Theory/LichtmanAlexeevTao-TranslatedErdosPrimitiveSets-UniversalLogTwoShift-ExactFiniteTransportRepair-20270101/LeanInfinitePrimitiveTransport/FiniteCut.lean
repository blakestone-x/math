import Gap
namespace PrimitiveTransport
open scoped BigOperators
variable {α:Type*} [DecidableEq α]
variable (R:α→α→Prop) (T:α→Prop) [DecidableRel R] [DecidablePred T]

theorem finite_cut_bound (D:Finset α) (hrefl:∀a,R a a) (htrans:∀a b c,R a b→R b c→R a c)
    (hanti:∀a b,R a b→R b a→a=b)
    (A:Finset α) (hAD:A⊆D) (hA:∀a∈A,∀b∈A,R a b→a=b)
    (w:α→ℝ) (P:α→α→ℝ)
    (hw:∀a,0≤w a) (hP:∀n m,0≤P n m)
    (hSupp:∀n∈D,∀m,P n m≠0→m∈D ∧ R m n ∧ m≠n)
    (hRow:∀n∈D,¬T n→∑m∈D,P n m=1)
    (hCap:∀m∈D,∑n∈D,w n*P n m≤w m):
    ∑a∈A,w a≤∑p∈D.filter T,w p:=by
  classical
  let S:=D.filter (fun m=>∃a∈A,R m a)
  let U:=S.filter (fun n=>¬T n)
  let V:=S\A
  let W:=S.filter T
  have ha:A⊆S:=by
    intro a ha
    exact Finset.mem_filter.mpr ⟨hAD ha,⟨a,ha,hrefl a⟩⟩
  have hrow(n:α) (hn:n∈U):∑m∈V,P n m=1:=by
    have hn' :=Finset.mem_filter.mp hn
    rw [←hRow n (Finset.mem_filter.mp hn'.1).1 hn'.2]
    apply Finset.sum_subset (fun m hm=>(Finset.mem_filter.mp (Finset.mem_sdiff.mp hm).1).1)
    intro m _ hm
    by_contra h
    have hS:=Finset.mem_filter.mp hn'.1
    obtain ⟨a,ha,hna⟩:=hS.2
    obtain ⟨hmD,hmn,hne⟩:=hSupp n hS.1 m h
    have hma:=htrans _ _ _ hmn hna
    apply hm
    refine Finset.mem_sdiff.mpr ⟨Finset.mem_filter.mpr ⟨hmD,⟨a,ha,hma⟩⟩,?_⟩
    intro hmA
    have he:=hA m hmA a ha hma
    subst a
    exact hne (hanti _ _ hmn hna)
  have H:∑n∈U,w n≤∑m∈V,w m:=calc
    _ = ∑n∈U,∑m∈V,w n*P n m:=by
      apply Finset.sum_congr rfl
      intro n hn
      rw [←Finset.mul_sum,hrow n hn,mul_one]
    _ = ∑m∈V,∑n∈U,w n*P n m:=Finset.sum_comm
    _ ≤ ∑m∈V,∑n∈D,w n*P n m:=by
      apply Finset.sum_le_sum
      intro m _
      apply Finset.sum_le_sum_of_subset_of_nonneg (fun n hn=>(Finset.mem_filter.mp (Finset.mem_filter.mp hn).1).1)
      intro n _ _
      exact mul_nonneg (hw n) (hP n m)
    _ ≤ _ :=Finset.sum_le_sum fun m hm=>hCap m (Finset.mem_filter.mp (Finset.mem_sdiff.mp hm).1).1
  have H1:∑n∈U,w n+∑p∈W,w p=∑s∈S,w s:=by
    simpa [U,W,add_comm] using (Finset.sum_filter_add_sum_filter_not S T w)
  have H2:∑m∈V,w m+∑a∈A,w a=∑s∈S,w s:=Finset.sum_sdiff ha
  have H3:∑a∈A,w a≤∑p∈W,w p:=by linarith
  exact H3.trans (Finset.sum_le_sum_of_subset_of_nonneg (by intro x hx; exact Finset.mem_filter.mpr ⟨(Finset.mem_filter.mp (Finset.mem_filter.mp hx).1).1,(Finset.mem_filter.mp hx).2⟩) (fun p _ _=>hw p))


theorem finite_strict_gap (D:Finset α) (hrefl:∀a,R a a) (htrans:∀a b c,R a b→R b c→R a c)
    (hanti:∀a b,R a b→R b a→a=b)
    (A:Finset α) (hAD:A⊆D) (hA:∀a∈A,∀b∈A,R a b→a=b)
    (w:α→ℝ) (P:α→α→ℝ)
    (hw:∀a,0≤w a) (hP:∀n m,0≤P n m)
    (hSupp:∀n∈D,∀m,P n m≠0→m∈D ∧ R m n ∧ m≠n)
    (hRow:∀n∈D,¬T n→∑m∈D,P n m=1)
    (hCap:∀m∈D,∑n∈D,w n*P n m≤w m)
    (p:α) (hpD:p∈D) (hp:T p) (hpA:p∉A) (δ:ℝ) (hδ:0≤δ) (hδw:δ≤w p)
    (hδCap:∑n∈D,w n*P n p≤w p-δ):
    (∑a∈A,w a)+δ≤∑q∈D.filter T,w q:=by
  classical
  let w':α→ℝ:=fun a=>w a-if a=p then δ else 0
  have hw'(a:α):0≤w' a:=by
    by_cases h:a=p
    · subst a; simp [w',hδw]
    · simp [w',h,hw a]
  have hle(a:α):w' a≤w a:=by
    by_cases h:a=p <;> simp [w',h,hδ]
  have hcol(m:α) (hm:m∈D):∑n∈D,w' n*P n m≤w' m:=by
    calc
      _ ≤ ∑n∈D,w n*P n m:=Finset.sum_le_sum (fun n _=>mul_le_mul_of_nonneg_right (hle n) (hP n m))
      _ ≤ _ :=by
        by_cases h:m=p
        · subst m; simpa [w'] using hδCap
        · simpa [w',h] using hCap m hm
  have H:=finite_cut_bound R T D hrefl htrans hanti A hAD hA w' P hw' hP hSupp hRow hcol
  have HA:∑a∈A,w' a=∑a∈A,w a:=by
    apply Finset.sum_congr rfl
    intro a ha
    have hn:a≠p:=fun h=>hpA (h ▸ ha)
    simp [w',hn]
  have HT:∑q∈D.filter T,w' q=(∑q∈D.filter T,w q)-δ:=by
    simp only [w',Finset.sum_sub_distrib]
    congr 1
    simp [hpD,hp]
  rw [HA,HT] at H
  linarith


end PrimitiveTransport
#print axioms PrimitiveTransport.finite_cut_bound
#print axioms PrimitiveTransport.finite_strict_gap
