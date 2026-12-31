import Mathlib.Tactic
open scoped BigOperators
namespace WeightedPlane235
noncomputable section
open scoped Classical
def count {A:Type*} [Fintype A] (P:A→Prop) : ℕ := by classical exact (Finset.univ.filter P).card
theorem count_eq_sum {A:Type*} [Fintype A] (P:A→Prop) :
    count P=∑ a:A,(if P a then 1 else 0) := by
  classical
  exact Finset.card_filter _ _
theorem count_congr {A:Type*} [Fintype A] (P Q:A→Prop) (h:∀ a,P a↔Q a) :
    count P=count Q := by
  classical
  unfold count
  congr 1
  ext a;simp [h a]
theorem count_all {A:Type*} [Fintype A] : count (fun _:A=>True)=Fintype.card A := by classical simp [count]
theorem count_none {A:Type*} [Fintype A] : count (fun _:A=>False)=0 := by classical simp [count]
theorem count_const {A:Type*} [Fintype A] (p:Prop) : count (fun _:A=>p)=if p then Fintype.card A else 0 := by
  classical
  by_cases h:p <;> simp [count,h]
theorem count_le_one {A:Type*} [Fintype A] (P:A→Prop) (h:∀ a b,P a→P b→a=b) : count P≤1 := by
  classical
  apply Finset.card_le_one.2
  intro a ha b hb
  exact h a b (Finset.mem_filter.1 ha).2 (Finset.mem_filter.1 hb).2
theorem count_eq_one {A:Type*} [Fintype A] (P:A→Prop) (a:A) (h:∀ b,P b↔b=a) : count P=1 := by
  classical
  have he:Finset.univ.filter P={a}:=by ext b;simp [h b]
  unfold count
  rw [he,Finset.card_singleton]
theorem count_le_two {A:Type*} [Fintype A] (P:A→Prop) (a b:A) (h:∀ x,P x→x=a∨x=b) :
    count P≤2 := by
  classical
  have hh : Finset.univ.filter P⊆{a,b}:=by
    intro x hx
    exact Finset.mem_insert.2 ((h x (Finset.mem_filter.1 hx).2).imp id Finset.mem_singleton.2)
  exact (Finset.card_le_card hh).trans Finset.card_le_two
variable {K:Type*} [Field K] [Fintype K]
local instance : DecidableEq K := Classical.decEq K
abbrev Point (K:Type*) [Field K] := (K×Kˣ) ⊕ (Kˣ ⊕ (Kˣ ⊕ Fin 3))
def predicate (chart:K→Kˣ→Prop) (s0 s1:Kˣ→Prop) (vertices:Fin 3→Prop) : Point K→Prop
  | Sum.inl (u,t) => chart u t
  | Sum.inr (Sum.inl v) => s0 v
  | Sum.inr (Sum.inr (Sum.inl v)) => s1 v
  | Sum.inr (Sum.inr (Sum.inr i)) => vertices i
def chartCount (P:K→Kˣ→Prop) : ℕ := ∑ u:K,count (P u)
theorem point_count (chart:K→Kˣ→Prop) (s0 s1:Kˣ→Prop) (vertices:Fin 3→Prop) :
    count (predicate chart s0 s1 vertices)=chartCount chart+count s0+count s1+count vertices := by
  classical
  unfold chartCount
  simp only [count_eq_sum,Fintype.sum_sum_type,Fintype.sum_prod_type,predicate]
  ac_rfl
theorem units_card : Fintype.card Kˣ=Fintype.card K-1 := Fintype.card_units K
theorem q_ge_two : 2≤Fintype.card K:=Fintype.one_lt_card
theorem chart_fiber_bound (P:K→Kˣ→Prop) (N:ℕ) (h:∀ u,count (P u)≤N) :
    chartCount P≤Fintype.card K*N := by
  unfold chartCount
  calc _≤∑ _u:K,N := Finset.sum_le_sum (fun u _=>h u)
    _=_ := by simp
theorem chart_independent (P:K→Prop) :
    chartCount (fun u (_t:Kˣ)=>P u)=count P*(Fintype.card K-1) := by
  classical
  unfold chartCount
  simp only [count_const,units_card]
  rw [count_eq_sum,Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro u hu
  split_ifs <;> simp
theorem unit_count_le_field (P:K→Prop) : count (fun t:Kˣ=>P (t:K))≤count P := by
  classical
  let e:Kˣ↪K:=⟨Units.val,Units.val_injective⟩
  unfold count
  rw [←Finset.card_map e]
  apply Finset.card_le_card
  intro a ha
  obtain ⟨t,ht,rfl⟩:=Finset.mem_map.1 ha
  exact Finset.mem_filter.2 ⟨Finset.mem_univ _, (Finset.mem_filter.1 ht).2⟩
omit [Fintype K] in
theorem linear_eq_root (A B:K) (hB:B≠0) (u:K) :
    A+B*u=0↔u= -A/B := by
  constructor
  · intro h
    apply (eq_div_iff hB).2
    linear_combination h
  · intro h
    have hh: u*B= -A := (eq_div_iff hB).1 h
    linear_combination hh
theorem linear_root_exact (A B:K) (hB:B≠0) : count (fun u:K=>A+B*u=0)=1 :=
    count_eq_one _ (-A/B) (linear_eq_root A B hB)
theorem linear_bound (A B:K) (h:A≠0∨B≠0) :
    count (fun u:K=>A+B*u=0)≤1 := by
  by_cases hB:B=0
  · subst B
    have hA:A≠0:=h.resolve_right (by simp)
    rw [count_congr _ (fun _:K=>False) (by intro u;simp [hA]),count_none]
    omega
  · rw [linear_root_exact A B hB]
theorem quadratic_bound (A B C:K) (h:A≠0∨B≠0∨C≠0) :
    count (fun u:K=>A+B*u+C*u^2=0)≤2 := by
  classical
  by_cases hC:C=0
  · subst C
    have hAB:A≠0∨B≠0:=h.imp_right (fun he=>he.resolve_right (by simp))
    have he:=linear_bound A B hAB
    rw [count_congr _ (fun u:K=>A+B*u=0) (by simp)]
    omega
  · by_cases hx:∃ u:K,A+B*u+C*u^2=0
    · obtain ⟨x,hx⟩:=hx
      apply count_le_two _ x (-B/C-x)
      intro u hu
      have hh : (u-x)*(B+C*(u+x))=0 := by linear_combination hu-hx
      rcases mul_eq_zero.1 hh with h1|h1
      · exact Or.inl (sub_eq_zero.1 h1)
      · right
        have he:= (linear_eq_root B C hC (u+x)).1 h1
        linear_combination he
    · rw [count_congr _ (fun _:K=>False) (by intro u;exact iff_false_intro (fun h=>hx ⟨u,h⟩)),count_none]
      omega

def hpoly (B C D u:K) : K := B+C*u+D*u^2
def main7 (A B:K) (u:K) (_t:Kˣ) : Prop := A+B*u=0
def main10 (A B C D:K) (u:K) (t:Kˣ) : Prop := A+(t:K)*hpoly B C D u=0
def main12 (A B C D E:K) (u:K) (t:Kˣ) : Prop := A+(t:K)*hpoly B C D u+E*(t:K)^2=0
def zeros7 (A B:K) : Point K→Prop :=
  predicate (main7 A B) (fun _=>True) (fun _=>B=0) (fun _=>True)
def zeros10 (A B C D:K) : Point K→Prop :=
  predicate (main10 A B C D) (fun _=>D=0) (fun t=>A+D*(t:K)=0) ![A=0,True,D=0]
def zeros12 (A B C D E:K) : Point K→Prop :=
  predicate (main12 A B C D E) (fun _=>E=0) (fun t=>A+D*(t:K)=0) ![A=0,E=0,True]
theorem count_fin3 (P Q R:Prop) : count (![P,Q,R]:Fin 3→Prop)=(if P then 1 else 0)+(if Q then 1 else 0)+(if R then 1 else 0) := by
  rw [count_eq_sum,Fin.sum_univ_succ,Fin.sum_univ_succ,Fin.sum_univ_succ]
  by_cases hP:P <;> by_cases hQ:Q <;> by_cases hR:R <;> simp [hP,hQ,hR]
theorem chart_congr (P Q:K→Kˣ→Prop) (h:∀ u t,P u t↔Q u t) :
    chartCount P=chartCount Q := by
  unfold chartCount
  exact Finset.sum_congr rfl (fun u _=>count_congr _ _ (h u))
theorem chart7_exact (A B:K) :
    chartCount (main7 A B)=count (fun u:K=>A+B*u=0)*(Fintype.card K-1) :=
  chart_independent _
theorem chart10_A_nonzero (A B C D:K) (hA:A≠0) : chartCount (main10 A B C D)≤Fintype.card K := by
  apply (chart_fiber_bound (main10 A B C D) 1 ?_).trans (by simp)
  intro u
  rw [count_congr _ (fun t:Kˣ=>A+hpoly B C D u*(t:K)=0) (by intro t;unfold main10;rw [mul_comm (t:K)])]
  exact (unit_count_le_field _).trans (linear_bound A _ (Or.inl hA))
theorem chart10_A_zero (B C D:K) : chartCount (main10 0 B C D)=count (fun u=>hpoly B C D u=0)*(Fintype.card K-1) := by
  rw [chart_congr _ (fun u (_t:Kˣ)=>hpoly B C D u=0) (by intro u t;simp [main10,Units.ne_zero]),chart_independent]
theorem chart12_E_zero (A B C D:K) : chartCount (main12 A B C D 0)=chartCount (main10 A B C D) :=
    chart_congr _ _ (by intro u t;simp [main12,main10])
theorem chart12_A_zero (B C D E:K) (hE:E≠0) : chartCount (main12 0 B C D E)≤Fintype.card K := by
  apply (chart_fiber_bound (main12 0 B C D E) 1 ?_).trans (by simp)
  intro u
  rw [count_congr _ (fun t:Kˣ=>hpoly B C D u+E*(t:K)=0) (by
    intro t
    unfold main12
    rw [zero_add,show (t:K)*hpoly B C D u+E*(t:K)^2=(t:K)*(hpoly B C D u+E*(t:K)) by ring]
    simp [Units.ne_zero])]
  exact (unit_count_le_field _).trans (linear_bound _ E (Or.inr hE))
theorem chart12_E_nonzero (A B C D E:K) (hE:E≠0) : chartCount (main12 A B C D E)≤2*Fintype.card K := by
  apply (chart_fiber_bound (main12 A B C D E) 2 ?_).trans (by omega)
  intro u
  rw [count_congr _ (fun t:Kˣ=>A+hpoly B C D u*(t:K)+E*(t:K)^2=0) (by intro t;unfold main12;rw [mul_comm (t:K)])]
  exact (unit_count_le_field _).trans (quadratic_bound A _ E (Or.inr (Or.inr hE)))
theorem side_bound (A D:K) (h:A≠0∨D≠0) : count (fun t:Kˣ=>A+D*(t:K)=0)≤1 :=
    (unit_count_le_field _).trans (linear_bound A D h)
theorem side_A_zero_D_nonzero (D:K) (hD:D≠0) : count (fun t:Kˣ=>0+D*(t:K)=0)=0 := by
  rw [count_congr _ (fun _:Kˣ=>False) (by intro t;simp [hD,Units.ne_zero]),count_none]
theorem side_D_zero (A:K) : count (fun t:Kˣ=>A+0*(t:K)=0)=if A=0 then Fintype.card K-1 else 0 := by
  rw [count_congr _ (fun _:Kˣ=>A=0) (by simp),count_const,units_card]
theorem count7 (A B:K) :
    count (zeros7 A B)=chartCount (main7 A B)+(Fintype.card K-1)+(if B=0 then Fintype.card K-1 else 0)+3 := by
  rw [zeros7,point_count,count_all,count_const,count_all,units_card,Fintype.card_fin]
theorem count10 (A B C D:K) :
    count (zeros10 A B C D)=chartCount (main10 A B C D)+(if D=0 then Fintype.card K-1 else 0)+
      count (fun t:Kˣ=>A+D*(t:K)=0)+(if A=0 then 1 else 0)+1+(if D=0 then 1 else 0) := by
  rw [zeros10,point_count,count_const,units_card,count_fin3]
  simp
  omega
theorem count12 (A B C D E:K) :
    count (zeros12 A B C D E)=chartCount (main12 A B C D E)+(if E=0 then Fintype.card K-1 else 0)+
      count (fun t:Kˣ=>A+D*(t:K)=0)+(if A=0 then 1 else 0)+(if E=0 then 1 else 0)+1 := by
  rw [zeros12,point_count,count_const,units_card,count_fin3]
  simp
  omega

theorem degree7_exact (A B:K) (hn:A≠0∨B≠0) :
    count (zeros7 A B)=2*Fintype.card K+1 := by
  have hq:=q_ge_two (K:=K)
  rw [count7,chart7_exact]
  by_cases hB:B=0
  · subst B
    have hA:A≠0:=hn.resolve_right (by simp)
    rw [count_congr _ (fun _:K=>False) (by intro u;simp [hA]),count_none]
    simp
    omega
  · rw [linear_root_exact A B hB]
    simp [hB]
    omega
theorem hpoly_linear_bound (B C:K) (hn:B≠0∨C≠0) :
    count (fun u=>hpoly B C 0 u=0)≤1 := by
  rw [count_congr _ (fun u:K=>B+C*u=0) (by simp [hpoly])]
  exact linear_bound B C hn
theorem hpoly_quad_bound (B C D:K) (hn:B≠0∨C≠0∨D≠0) :
    count (fun u=>hpoly B C D u=0)≤2 := quadratic_bound B C D hn
theorem degree10_upper (A B C D:K) (hn:A≠0∨B≠0∨C≠0∨D≠0) :
    count (zeros10 A B C D)≤3*Fintype.card K := by
  have hq:=q_ge_two (K:=K)
  rw [count10]
  by_cases hA:A=0
  · subst A
    rw [chart10_A_zero]
    by_cases hD:D=0
    · subst D
      have hBC:B≠0∨C≠0:=(hn.resolve_left (by simp)).imp_right (fun h=>h.resolve_right (by simp))
      have hmain:=Nat.mul_le_mul_right (Fintype.card K-1) (hpoly_linear_bound B C hBC)
      rw [side_D_zero]
      simp at *
      omega
    · have hmain:=Nat.mul_le_mul_right (Fintype.card K-1) (hpoly_quad_bound B C D (Or.inr (Or.inr hD)))
      rw [side_A_zero_D_nonzero D hD]
      simp [hD] at *
      omega
  · have hmain:=chart10_A_nonzero A B C D hA
    by_cases hD:D=0
    · subst D
      rw [side_D_zero]
      simp [hA]
      omega
    · have hs:=side_bound A D (Or.inl hA)
      simp [hA,hD]
      omega
theorem degree12_upper (A B C D E:K) (hn:A≠0∨B≠0∨C≠0∨D≠0∨E≠0) :
    count (zeros12 A B C D E)≤3*Fintype.card K := by
  have hq:=q_ge_two (K:=K)
  rw [count12]
  by_cases hE:E=0
  · subst E
    rw [chart12_E_zero]
    by_cases hA:A=0
    · subst A
      rw [chart10_A_zero]
      by_cases hD:D=0
      · subst D
        have hBC:B≠0∨C≠0:=(hn.resolve_left (by simp)).imp_right (fun h=>h.resolve_right (by simp))
        have hmain:=Nat.mul_le_mul_right (Fintype.card K-1) (hpoly_linear_bound B C hBC)
        rw [side_D_zero]
        simp at *
        omega
      · have hmain:=Nat.mul_le_mul_right (Fintype.card K-1) (hpoly_quad_bound B C D (Or.inr (Or.inr hD)))
        rw [side_A_zero_D_nonzero D hD]
        simp [hD] at *
        omega
    · have hmain:=chart10_A_nonzero A B C D hA
      have hs:=side_bound A D (Or.inl hA)
      simp [hA]
      omega
  · by_cases hA:A=0
    · subst A
      have hmain:=chart12_A_zero B C D E hE
      by_cases hD:D=0
      · subst D
        rw [side_D_zero]
        simp [hE]
        omega
      · rw [side_A_zero_D_nonzero D hD]
        simp [hE]
        omega
    · have hmain:=chart12_E_nonzero A B C D E hE
      have hs:=side_bound A D (Or.inl hA)
      simp [hA,hE]
      omega
theorem hpoly_010 : count (fun u:K=>hpoly 0 1 0 u=0)=1 := by
  apply count_eq_one _ 0
  intro u;simp [hpoly]
theorem degree10_attain : count (zeros10 (0:K) 0 1 0)=3*Fintype.card K := by
  have hq:=q_ge_two (K:=K)
  rw [count10,chart10_A_zero,hpoly_010,side_D_zero]
  simp
  omega
theorem degree12_attain : count (zeros12 (0:K) 0 1 0 0)=3*Fintype.card K := by
  have hq:=q_ge_two (K:=K)
  rw [count12,chart12_E_zero,chart10_A_zero,hpoly_010,side_D_zero]
  simp
  omega


theorem projective_card : Fintype.card (Point K)=Fintype.card K^2+Fintype.card K+1 := by
  have hq:=q_ge_two (K:=K)
  simp [Point,Fintype.card_sum,Fintype.card_prod,units_card]
  have hq' : Fintype.card K=Fintype.card K-1+1:=by omega
  rw [hq']
  simp only [Nat.add_sub_cancel]
  ring
theorem degree7_maximum : IsGreatest {n:ℕ|∃ A B:K,(A≠0∨B≠0)∧n=count (zeros7 A B)} (2*Fintype.card K+1) := by
  constructor
  · exact ⟨1,0,Or.inl one_ne_zero,(degree7_exact 1 0 (Or.inl one_ne_zero)).symm⟩
  · rintro n ⟨A,B,hn,rfl⟩
    exact (degree7_exact A B hn).le
theorem degree10_maximum : IsGreatest {n:ℕ|∃ A B C D:K,(A≠0∨B≠0∨C≠0∨D≠0)∧n=count (zeros10 A B C D)} (3*Fintype.card K) := by
  constructor
  · exact ⟨0,0,1,0,Or.inr (Or.inr (Or.inl one_ne_zero)),(degree10_attain (K:=K)).symm⟩
  · rintro n ⟨A,B,C,D,hn,rfl⟩
    exact degree10_upper A B C D hn
theorem degree12_maximum : IsGreatest {n:ℕ|∃ A B C D E:K,(A≠0∨B≠0∨C≠0∨D≠0∨E≠0)∧n=count (zeros12 A B C D E)} (3*Fintype.card K) := by
  constructor
  · exact ⟨0,0,1,0,0,Or.inr (Or.inr (Or.inl one_ne_zero)),(degree12_attain (K:=K)).symm⟩
  · rintro n ⟨A,B,C,D,E,hn,rfl⟩
    exact degree12_upper A B C D E hn
section Algebra
theorem lattice_basis (a b c:ℤ) (h:2*a+3*b+5*c=0) :
    ∃! m:ℤ,a= -3*m-c∧b=2*m-c := by
  refine ⟨(b+c)/2,?_,?_⟩
  · constructor <;> omega
  · intro m hm;omega
theorem boundary_basis_1 (a c:ℤ) (h:2*a+5*c=0) : ∃! m:ℤ,a= -5*m∧c=2*m := by
  refine ⟨c/2,?_,?_⟩
  · constructor <;> omega
  · intro m hm;omega
theorem boundary_basis_0 (b c:ℤ) (h:3*b+5*c=0) : ∃! m:ℤ,b= -5*m∧c=3*m := by
  refine ⟨c/3,?_,?_⟩
  · constructor <;> omega
  · intro m hm;omega
theorem monomials7 (i j k:ℕ) :
    2*i+3*j+5*k=7↔(i=2∧j=1∧k=0)∨(i=1∧j=0∧k=1) := by omega
theorem monomials10 (i j k:ℕ) :
    2*i+3*j+5*k=10↔(i=5∧j=0∧k=0)∨(i=2∧j=2∧k=0)∨(i=1∧j=1∧k=1)∨(i=0∧j=0∧k=2) := by omega
theorem monomials12 (i j k:ℕ) :
    2*i+3*j+5*k=12↔(i=6∧j=0∧k=0)∨(i=3∧j=2∧k=0)∨(i=2∧j=1∧k=1)∨(i=1∧j=0∧k=2)∨(i=0∧j=4∧k=0) := by omega
def poly7 (A B x y z:K) : K := A*x^2*y+B*x*z
def poly10 (A B C D x y z:K) : K := A*x^5+B*x^2*y^2+C*x*y*z+D*z^2
def poly12 (A B C D E x y z:K) : K := A*x^6+B*x^3*y^2+C*x^2*y*z+D*x*z^2+E*y^4
def chartT (x y:K) : K := y^2/x^3
def chartU (x y z:K) : K := z/(x*y)
omit [Fintype K] in
theorem chartT_nonzero (x y:K) (hx:x≠0) (hy:y≠0) : chartT x y≠0 :=
    div_ne_zero (pow_ne_zero _ hy) (pow_ne_zero _ hx)
omit [Fintype K] in
theorem chart7_eval (A B x y z:K) (hx:x≠0) (hy:y≠0) :
    poly7 A B x y z/(x^2*y)=A+B*chartU x y z := by
  unfold poly7 chartU
  field_simp
omit [Fintype K] in
theorem chart10_eval (A B C D x y z:K) (hx:x≠0) (hy:y≠0) :
    poly10 A B C D x y z/x^5=A+chartT x y*hpoly B C D (chartU x y z) := by
  unfold poly10 chartT chartU hpoly
  field_simp
  ring
omit [Fintype K] in
theorem chart12_eval (A B C D E x y z:K) (hx:x≠0) (hy:y≠0) :
    poly12 A B C D E x y z/x^6=A+chartT x y*hpoly B C D (chartU x y z)+E*(chartT x y)^2 := by
  unfold poly12 chartT chartU hpoly
  field_simp
  ring
omit [Fintype K] in
theorem chart7_zero_iff (A B x y z:K) (hx:x≠0) (hy:y≠0) :
    poly7 A B x y z=0↔main7 A B (chartU x y z) (Units.mk0 _ (chartT_nonzero x y hx hy)) := by
  unfold main7
  rw [←chart7_eval A B x y z hx hy]
  simp [hx,hy]
omit [Fintype K] in
theorem chart10_zero_iff (A B C D x y z:K) (hx:x≠0) (hy:y≠0) :
    poly10 A B C D x y z=0↔main10 A B C D (chartU x y z) (Units.mk0 _ (chartT_nonzero x y hx hy)) := by
  unfold main10
  rw [Units.val_mk0,←chart10_eval A B C D x y z hx hy]
  simp [hx]
omit [Fintype K] in
theorem chart12_zero_iff (A B C D E x y z:K) (hx:x≠0) (hy:y≠0) :
    poly12 A B C D E x y z=0↔main12 A B C D E (chartU x y z) (Units.mk0 _ (chartT_nonzero x y hx hy)) := by
  unfold main12
  rw [Units.val_mk0,←chart12_eval A B C D E x y z hx hy]
  simp [hx]
omit [Fintype K] in
theorem side0_eval (A B C D E y z:K) :
    poly7 A B 0 y z=0∧poly10 A B C D 0 y z=D*z^2∧poly12 A B C D E 0 y z=E*y^4 := by
  simp [poly7,poly10,poly12]
omit [Fintype K] in
theorem side1_eval (A B C D E x z:K) :
    poly7 A B x 0 z=B*x*z∧poly10 A B C D x 0 z=A*x^5+D*z^2∧poly12 A B C D E x 0 z=x*(A*x^5+D*z^2) := by
  simp [poly7,poly10,poly12]
  ring
omit [Fintype K] in
theorem side1_10_zero_iff (A B C D x z:K) (hx:x≠0) :
    poly10 A B C D x 0 z=0↔A+D*(z^2/x^5)=0 := by
  rw [(side1_eval A B C D 0 x z).2.1]
  constructor <;> intro h
  · field_simp
    linear_combination h
  · field_simp at h
    linear_combination h
omit [Fintype K] in
theorem side1_12_zero_iff (A B C D E x z:K) (hx:x≠0) :
    poly12 A B C D E x 0 z=0↔A+D*(z^2/x^5)=0 := by
  rw [(side1_eval A B C D E x z).2.2,mul_eq_zero]
  simp only [hx,false_or]
  constructor <;> intro h
  · field_simp
    linear_combination h
  · field_simp at h
    linear_combination h
end Algebra

section OrbitCoordinates
omit [Fintype K] in
theorem ratio23 (r s:K) (hr:r≠0) (hs:s≠0) (h:s^2=r^3) :
    ∃ scale:K,scale≠0∧scale^2=r∧scale^3=s := by
  let scale:=s/r
  have h2:scale^2=r := by dsimp [scale];field_simp;linear_combination h
  refine ⟨scale,div_ne_zero hs hr,h2,?_⟩
  calc scale^3=scale^2*scale := by ring
    _=s := by rw [h2];dsimp [scale];field_simp
omit [Fintype K] in
theorem ratio25 (r s:K) (hr:r≠0) (hs:s≠0) (h:s^2=r^5) :
    ∃ scale:K,scale≠0∧scale^2=r∧scale^5=s := by
  let scale:=s/r^2
  have h2:scale^2=r := by dsimp [scale];field_simp;linear_combination h
  refine ⟨scale,div_ne_zero hs (pow_ne_zero _ hr),h2,?_⟩
  calc scale^5=(scale^2)^2*scale := by ring
    _=s := by rw [h2];dsimp [scale];field_simp
omit [Fintype K] in
theorem ratio35 (r s:K) (hr:r≠0) (hs:s≠0) (h:s^3=r^5) :
    ∃ scale:K,scale≠0∧scale^3=r∧scale^5=s := by
  let scale:=r^2/s
  have h3:scale^3=r := by dsimp [scale];field_simp;linear_combination -h
  have hscale:scale≠0:=div_ne_zero (pow_ne_zero _ hr) hs
  refine ⟨scale,hscale,h3,?_⟩
  calc scale^5=(scale^3)^2/scale := by field_simp
    _=s := by rw [h3];dsimp [scale];field_simp
omit [Fintype K] in
theorem main_orbit_iff (x y z x' y' z':K) (hx:x≠0) (hy:y≠0) (hx':x'≠0) (hy':y'≠0) :
    (chartT x y=chartT x' y'∧chartU x y z=chartU x' y' z')↔
      ∃ scale:K,scale≠0∧x'=scale^2*x∧y'=scale^3*y∧z'=scale^5*z := by
  constructor
  · rintro ⟨ht,hu⟩
    have hrel:(y'/y)^2=(x'/x)^3 := by
      unfold chartT at ht
      field_simp at ht ⊢
      linear_combination -ht
    obtain ⟨scale,hscale,h2,h3⟩:=ratio23 (x'/x) (y'/y) (div_ne_zero hx' hx) (div_ne_zero hy' hy) hrel
    have hX:x'=scale^2*x:=by rw [h2];field_simp
    have hY:y'=scale^3*y:=by rw [h3];field_simp
    refine ⟨scale,hscale,hX,hY,?_⟩
    unfold chartU at hu
    field_simp at hu
    rw [hX,hY] at hu
    apply (mul_right_cancel₀ (mul_ne_zero hx hy))
    linear_combination -hu
  · rintro ⟨scale,hscale,rfl,rfl,rfl⟩
    unfold chartT chartU
    constructor <;> field_simp
omit [Fintype K] in
theorem main_chart_surjective (t:K) (ht:t≠0) (u:K) :
    chartT t (t^2)=t∧chartU t (t^2) (u*t^3)=u := by
  unfold chartT chartU
  constructor <;> field_simp
def sideT0 (y z:K):K := z^3/y^5
def sideT1 (x z:K):K := z^2/x^5
omit [Fintype K] in
theorem side0_orbit_iff (y z y' z':K) (hy:y≠0) (hz:z≠0) (hy':y'≠0) (hz':z'≠0) :
    sideT0 y z=sideT0 y' z'↔∃ scale:K,scale≠0∧y'=scale^3*y∧z'=scale^5*z := by
  constructor
  · intro ht
    have hrel:(z'/z)^3=(y'/y)^5 := by
      unfold sideT0 at ht
      field_simp at ht ⊢
      linear_combination -ht
    obtain ⟨scale,hscale,h3,h5⟩:=ratio35 (y'/y) (z'/z) (div_ne_zero hy' hy) (div_ne_zero hz' hz) hrel
    exact ⟨scale,hscale,by rw [h3];field_simp,by rw [h5];field_simp⟩
  · rintro ⟨scale,hscale,rfl,rfl⟩
    unfold sideT0
    field_simp
omit [Fintype K] in
theorem side1_orbit_iff (x z x' z':K) (hx:x≠0) (hz:z≠0) (hx':x'≠0) (hz':z'≠0) :
    sideT1 x z=sideT1 x' z'↔∃ scale:K,scale≠0∧x'=scale^2*x∧z'=scale^5*z := by
  constructor
  · intro ht
    have hrel:(z'/z)^2=(x'/x)^5 := by
      unfold sideT1 at ht
      field_simp at ht ⊢
      linear_combination -ht
    obtain ⟨scale,hscale,h2,h5⟩:=ratio25 (x'/x) (z'/z) (div_ne_zero hx' hx) (div_ne_zero hz' hz) hrel
    exact ⟨scale,hscale,by rw [h2];field_simp,by rw [h5];field_simp⟩
  · rintro ⟨scale,hscale,rfl,rfl⟩
    unfold sideT1
    field_simp
omit [Fintype K] in
theorem side_charts_surjective (t:K) (ht:t≠0) :
    sideT0 t (t^2)=t ∧ sideT1 t (t^3)=t := by
  unfold sideT0 sideT1
  constructor <;> field_simp
end OrbitCoordinates

section FixedCoordinates
omit [Fintype K] in
theorem main_fixed_iff (sigma:K→+*K) (x y z:K) (hx:x≠0) (hy:y≠0) :
    (∃ scale:K,scale≠0∧sigma x=scale^2*x∧sigma y=scale^3*y∧sigma z=scale^5*z)↔
    sigma (chartT x y)=chartT x y∧sigma (chartU x y z)=chartU x y z := by
  rw [←main_orbit_iff x y z (sigma x) (sigma y) (sigma z) hx hy ((map_ne_zero sigma).2 hx) ((map_ne_zero sigma).2 hy)]
  unfold chartT chartU
  simp only [map_div₀,map_pow,map_mul]
  exact ⟨fun h=>⟨h.1.symm,h.2.symm⟩,fun h=>⟨h.1.symm,h.2.symm⟩⟩
omit [Fintype K] in
theorem side0_fixed_iff (sigma:K→+*K) (y z:K) (hy:y≠0) (hz:z≠0) :
    (∃ scale:K,scale≠0∧sigma y=scale^3*y∧sigma z=scale^5*z)↔sigma (sideT0 y z)=sideT0 y z := by
  rw [←side0_orbit_iff y z (sigma y) (sigma z) hy hz ((map_ne_zero sigma).2 hy) ((map_ne_zero sigma).2 hz)]
  unfold sideT0
  simp only [map_div₀,map_pow]
  exact eq_comm
omit [Fintype K] in
theorem side1_fixed_iff (sigma:K→+*K) (x z:K) (hx:x≠0) (hz:z≠0) :
    (∃ scale:K,scale≠0∧sigma x=scale^2*x∧sigma z=scale^5*z)↔sigma (sideT1 x z)=sideT1 x z := by
  rw [←side1_orbit_iff x z (sigma x) (sigma z) hx hz ((map_ne_zero sigma).2 hx) ((map_ne_zero sigma).2 hz)]
  unfold sideT1
  simp only [map_div₀,map_pow]
  exact eq_comm
end FixedCoordinates
end
end WeightedPlane235

#print axioms WeightedPlane235.count_eq_sum
#print axioms WeightedPlane235.count_congr
#print axioms WeightedPlane235.count_all
#print axioms WeightedPlane235.count_none
#print axioms WeightedPlane235.count_const
#print axioms WeightedPlane235.count_le_one
#print axioms WeightedPlane235.count_eq_one
#print axioms WeightedPlane235.count_le_two
#print axioms WeightedPlane235.point_count
#print axioms WeightedPlane235.units_card
#print axioms WeightedPlane235.q_ge_two
#print axioms WeightedPlane235.chart_fiber_bound
#print axioms WeightedPlane235.chart_independent
#print axioms WeightedPlane235.unit_count_le_field
#print axioms WeightedPlane235.linear_eq_root
#print axioms WeightedPlane235.linear_root_exact
#print axioms WeightedPlane235.linear_bound
#print axioms WeightedPlane235.quadratic_bound
#print axioms WeightedPlane235.count_fin3
#print axioms WeightedPlane235.chart_congr
#print axioms WeightedPlane235.chart7_exact
#print axioms WeightedPlane235.chart10_A_nonzero
#print axioms WeightedPlane235.chart10_A_zero
#print axioms WeightedPlane235.chart12_E_zero
#print axioms WeightedPlane235.chart12_A_zero
#print axioms WeightedPlane235.chart12_E_nonzero
#print axioms WeightedPlane235.side_bound
#print axioms WeightedPlane235.side_A_zero_D_nonzero
#print axioms WeightedPlane235.side_D_zero
#print axioms WeightedPlane235.count7
#print axioms WeightedPlane235.count10
#print axioms WeightedPlane235.count12
#print axioms WeightedPlane235.degree7_exact
#print axioms WeightedPlane235.hpoly_linear_bound
#print axioms WeightedPlane235.hpoly_quad_bound
#print axioms WeightedPlane235.degree10_upper
#print axioms WeightedPlane235.degree12_upper
#print axioms WeightedPlane235.hpoly_010
#print axioms WeightedPlane235.degree10_attain
#print axioms WeightedPlane235.degree12_attain
#print axioms WeightedPlane235.projective_card
#print axioms WeightedPlane235.degree7_maximum
#print axioms WeightedPlane235.degree10_maximum
#print axioms WeightedPlane235.degree12_maximum
#print axioms WeightedPlane235.lattice_basis
#print axioms WeightedPlane235.boundary_basis_1
#print axioms WeightedPlane235.boundary_basis_0
#print axioms WeightedPlane235.monomials7
#print axioms WeightedPlane235.monomials10
#print axioms WeightedPlane235.monomials12
#print axioms WeightedPlane235.chartT_nonzero
#print axioms WeightedPlane235.chart7_eval
#print axioms WeightedPlane235.chart10_eval
#print axioms WeightedPlane235.chart12_eval
#print axioms WeightedPlane235.chart7_zero_iff
#print axioms WeightedPlane235.chart10_zero_iff
#print axioms WeightedPlane235.chart12_zero_iff
#print axioms WeightedPlane235.side0_eval
#print axioms WeightedPlane235.side1_eval
#print axioms WeightedPlane235.side1_10_zero_iff
#print axioms WeightedPlane235.side1_12_zero_iff
#print axioms WeightedPlane235.ratio23
#print axioms WeightedPlane235.ratio25
#print axioms WeightedPlane235.ratio35
#print axioms WeightedPlane235.main_orbit_iff
#print axioms WeightedPlane235.main_chart_surjective
#print axioms WeightedPlane235.side0_orbit_iff
#print axioms WeightedPlane235.side1_orbit_iff
#print axioms WeightedPlane235.side_charts_surjective
#print axioms WeightedPlane235.main_fixed_iff
#print axioms WeightedPlane235.side0_fixed_iff
#print axioms WeightedPlane235.side1_fixed_iff
