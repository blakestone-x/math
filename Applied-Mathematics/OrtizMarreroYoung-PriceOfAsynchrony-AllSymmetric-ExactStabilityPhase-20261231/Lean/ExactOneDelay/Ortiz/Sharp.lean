import Ortiz.Full
open scoped BigOperators Matrix
namespace Ortiz
set_option linter.unusedSectionVars false
variable {ι β : Type*} [Fintype ι] [DecidableEq ι] [Fintype β] [DecidableEq β]

theorem Q_formula {a b l : ℝ} :
    Q a b l=(|center a b l| + Real.sqrt ((center a b l)^2+4*(b-center a b l)))/2 := by
  unfold Q qp qm
  rcases le_or_gt 0 (center a b l) with h|h
  · rw [abs_of_nonneg h,max_eq_left (by linarith)]
  · rw [abs_of_neg h,max_eq_right (by linarith)]

theorem complex_act_real (M : Matrix ι ι ℝ) (v : ι→ℝ) :
    act M (fun i=>(v i:ℂ))=fun i=>((M.mulVec v i:ℝ):ℂ) := by
  funext i
  simp [act,Matrix.mulVec,dotProduct]

theorem companionC_real (B : ι→β) (M : Matrix ι ι ℝ) (p : (ι→ℝ)×(ι→ℝ)) :
    companionC B M ((fun i=>(p.1 i:ℂ)),fun i=>(p.2 i:ℂ)) =
      ((fun i=>((companion B M p).1 i:ℂ)),fun i=>((companion B M p).2 i:ℂ)) := by
  simp [companionC,companion,complex_act_real]
  funext i
  simp

theorem companionC_attains_Q (a b : ℝ) (hab : a<b) (B : ι→β)
    (hB : Function.Surjective B) (hcard : 2≤Fintype.card β) :
    ∃ M : Matrix ι ι ℝ, (∀ i j,M i j=M j i) ∧
      (∀ v : ι→ℝ,a*(∑ i,v i^2) ≤ ∑ i,v i*(M.mulVec v i) ∧
        ∑ i,v i*(M.mulVec v i) ≤ b*(∑ i,v i^2)) ∧
      ∃ z : ℂ, ∃ p : (ι→ℂ)×(ι→ℂ), p≠(0,0) ∧
        companionC B M p=((fun i=>z*p.1 i),fun i=>z*p.2 i) ∧
        ‖z‖=Q a b (Fintype.card β) := by
  classical
  have hc : (2:ℝ)≤Fintype.card β := by exact_mod_cast hcard
  obtain ⟨u,hu,hs,hi,he⟩ := companion_attainment a b hab B hB hcard
  let l : ℝ := Fintype.card β
  have ⟨hp,hm,_,_⟩ := root_facts hab hc
  have hh : ∃ z : ℝ, z∈({qp a b l,-qm a b l}:Finset ℝ) ∧ |z|=Q a b l := by
    rcases le_or_gt (qm a b l) (qp a b l) with h|h
    · exact ⟨qp a b l,by simp,by rw [abs_of_pos hp,Q,max_eq_left h]⟩
    · exact ⟨-qm a b l,by simp,by rw [abs_of_neg (neg_neg_of_pos hm),neg_neg,Q,max_eq_right h.le]⟩
  obtain ⟨z,hz,hq⟩ := hh
  obtain ⟨hE,hN⟩ := he z hz
  let p : (ι→ℂ)×(ι→ℂ) := ((fun i=>(z*u i:ℝ)),fun i=>(u i:ℂ))
  refine ⟨rankOne a b u,hs,hi,(z:ℂ),p,?_,?_,?_⟩
  · intro hz
    have h := congrArg Prod.snd hz
    have hu' : u=0 := by
      funext i
      have he := congrFun h i
      change (u i:ℂ)=0 at he
      exact_mod_cast he
    rw [hu'] at hu
    simp at hu
  · have h := companionC_real B (rankOne a b u) ((fun i=>z*u i),u)
    rw [hE] at h
    simpa [p] using h
  · simpa [Complex.norm_real,Real.norm_eq_abs] using hq

theorem exact_single_delay_maximum (a b : ℝ) (ha : -1<a) (hab : a<b) (hb : b<1)
    (B : ι→β) (hB : Function.Surjective B) (hcard : 2≤Fintype.card β) :
    IsGreatest {r : ℝ | ∃ M : Matrix ι ι ℝ, (∀ i j,M i j=M j i) ∧
      (∀ v : ι→ℝ,a*(∑ i,v i^2) ≤ ∑ i,v i*(M.mulVec v i) ∧
        ∑ i,v i*(M.mulVec v i) ≤ b*(∑ i,v i^2)) ∧
      ∃ z : ℂ, ∃ p : (ι→ℂ)×(ι→ℂ), p≠(0,0) ∧
        companionC B M p=((fun i=>z*p.1 i),fun i=>z*p.2 i) ∧ ‖z‖=r}
      (Q a b (Fintype.card β)) := by
  refine ⟨companionC_attains_Q a b hab B hB hcard,?_⟩
  rintro r ⟨M,hs,hi,z,p,hp,he,rfl⟩
  exact all_companion_eigenvalues_bounded a b ha hab hb B hcard M hs hi z p hp he


theorem exact_robust_stability (a b : ℝ) (ha : -1<a) (hab : a<b) (hb : b<1)
    (B : ι→β) (hB : Function.Surjective B) (hcard : 2≤Fintype.card β) :
    (∀ M : Matrix ι ι ℝ, (∀ i j,M i j=M j i) →
      (∀ v : ι→ℝ,a*(∑ i,v i^2) ≤ ∑ i,v i*(M.mulVec v i) ∧
        ∑ i,v i*(M.mulVec v i) ≤ b*(∑ i,v i^2)) →
      ∀ z : ℂ, ∀ p : (ι→ℂ)×(ι→ℂ), p≠(0,0) →
        companionC B M p=((fun i=>z*p.1 i),fun i=>z*p.2 i) → ‖z‖<1) ↔
      center a b (Fintype.card β) > (b-1)/2 := by
  have hc : (2:ℝ)≤Fintype.card β := by exact_mod_cast hcard
  rw [←root_threshold hab hb hc]
  constructor
  · intro h
    obtain ⟨M,hs,hi,z,p,hp,he,hq⟩ := companionC_attains_Q a b hab B hB hcard
    rw [←hq]
    exact h M hs hi z p hp he
  · intro h M hs hi z p hp he
    exact lt_of_le_of_lt (all_companion_eigenvalues_bounded a b ha hab hb B hcard M hs hi z p hp he) h
end Ortiz

#print axioms Ortiz.Q_formula
#print axioms Ortiz.complex_act_real
#print axioms Ortiz.companionC_real
#print axioms Ortiz.companionC_attains_Q
#print axioms Ortiz.exact_single_delay_maximum
#print axioms Ortiz.exact_robust_stability
