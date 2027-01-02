import MomentEnergy
noncomputable section
open scoped BigOperators
namespace TreeHit
open SimpleGraph
variable {V : Type*} [Fintype V] [DecidableEq V]

def divFlow (F : V→V→ℝ) (a : V) := ∑ b,F a b

omit [DecidableEq V] in
theorem flow_total_zero (F : V→V→ℝ) (hF : ∀ a b,F a b= -F b a) :
    (∑ a,divFlow F a)=0 := by
  unfold divFlow
  have h : (∑ a : V,∑ b : V,F a b)= -(∑ a : V,∑ b : V,F a b) := by
    calc
      _ = ∑ a : V,∑ b : V,F b a := Finset.sum_comm
      _ = _ := by
        simp only [← Finset.sum_neg_distrib]
        exact Finset.sum_congr rfl (fun a _=>Finset.sum_congr rfl (fun b _=>hF b a))
  linarith

theorem divFlow_cut (F : V→V→ℝ) (hF : ∀ a b,F a b= -F b a) (A : Finset V) :
    (∑ a∈A,divFlow F a)=∑ a∈A,∑ b∈Aᶜ,F a b := by
  have hzero : (∑ a∈A,∑ b∈A,F a b)=0 := by
    have h : (∑ a∈A,∑ b∈A,F a b)= -(∑ a∈A,∑ b∈A,F a b) := by
      calc
        _ = ∑ a∈A,∑ b∈A,F b a := Finset.sum_comm
        _ = _ := by
          simp only [← Finset.sum_neg_distrib]
          exact Finset.sum_congr rfl (fun a _=>Finset.sum_congr rfl (fun b _=>hF b a))
    linarith
  simp only [divFlow,← Finset.sum_add_sum_compl A]
  rw [Finset.sum_add_distrib,hzero,zero_add]

theorem flow_unique_on_tree (G : SimpleGraph V) (hG : G.IsAcyclic)
    (F : V→V→ℝ) (hF : ∀ a b,F a b= -F b a)
    (hs : ∀ a b,¬G.Adj a b→F a b=0) (hd : ∀ a,divFlow F a=0) :
    ∀ a b,F a b=0 := by
  classical
  intro a b
  by_cases hab:G.Adj a b
  · let H := G.deleteEdges {s(a,b)}
    let A := Finset.univ.filter (fun v=>H.Reachable a v)
    have ha : a∈A := by simp [A]
    have hb : b∉A := by
      have he := isBridge_iff.mp (isAcyclic_iff_forall_adj_isBridge.mp hG hab)
      simpa [A,H] using he.2
    have hc (u : V) (hu:u∈A) (v : V) (hv:v∈Aᶜ) :
        F u v=if u=a ∧ v=b then F a b else 0 := by
      by_cases hh:u=a ∧ v=b
      · obtain ⟨rfl,rfl⟩:=hh; simp
      · rw [if_neg hh]
        apply hs
        intro huv
        have he : s(u,v)=s(a,b) := by
          by_contra hne
          have hH : H.Adj u v := deleteEdges_adj.mpr ⟨huv,by simpa using hne⟩
          have hreach : H.Reachable a u := by simpa [A] using hu
          exact (Finset.mem_compl.mp hv) (by simpa [A] using hreach.trans hH.reachable)
        rw [Sym2.eq_iff] at he
        rcases he with he|⟨rfl,rfl⟩
        · exact hh he
        · exact hb hu
    have h := divFlow_cut F hF A
    simp_rw [hd,Finset.sum_const_zero] at h
    have he : (∑ u∈A,∑ v∈Aᶜ,F u v)=F a b := by
      calc
        _ = ∑ u∈A,∑ v∈Aᶜ,if u=a ∧ v=b then F a b else 0 :=
          Finset.sum_congr rfl (fun u hu=>Finset.sum_congr rfl (fun v hv=>hc u hu v hv))
        _ = _ := by
          have hh (u : V) : (∑ v∈Aᶜ,if u=a ∧ v=b then F a b else 0)=if u=a then F a b else 0 := by
            by_cases hu:u=a
            · simp [hu,Finset.mem_compl.mpr hb]
            · simp [hu]
          simp_rw [hh]
          simp [ha]
    linarith
  · exact hs a b hab

def graphWeight (G : SimpleGraph V) [DecidableRel G.Adj] (a b : V) : ℝ :=
  if G.Adj a b then 1 else 0

omit [Fintype V] [DecidableEq V] in
theorem graphWeight_symm (G : SimpleGraph V) [DecidableRel G.Adj] (a b : V) :
    graphWeight G a b=graphWeight G b a := by simp [graphWeight,G.adj_comm]

omit [Fintype V] [DecidableEq V] in
theorem graphWeight_nonneg (G : SimpleGraph V) [DecidableRel G.Adj] (a b : V) :
    0≤graphWeight G a b := by unfold graphWeight; split <;> norm_num

def gradFlow (G : SimpleGraph V) [DecidableRel G.Adj] (g : V→ℝ) (a b : V) :=
  graphWeight G a b*(g a-g b)

omit [Fintype V] [DecidableEq V] in
theorem gradFlow_anti (G : SimpleGraph V) [DecidableRel G.Adj] (g : V→ℝ) (a b : V) :
    gradFlow G g a b= -gradFlow G g b a := by unfold gradFlow; rw [graphWeight_symm G b a]; ring

omit [DecidableEq V] in
theorem div_gradFlow (G : SimpleGraph V) [DecidableRel G.Adj] (g : V→ℝ) (a : V) :
    divFlow (gradFlow G g) a=lap (graphWeight G) g a := rfl

def edgeFlow (a b u v : V) : ℝ :=
  (if u=a ∧ v=b then 1 else 0)-(if u=b ∧ v=a then 1 else 0)

omit [Fintype V] in
theorem edgeFlow_anti (a b u v : V) : edgeFlow a b u v= -edgeFlow a b v u := by
  by_cases hua:u=a <;> by_cases hub:u=b <;> by_cases hva:v=a <;> by_cases hvb:v=b <;>
    simp [edgeFlow,hua,hub,hva,hvb,and_comm]

theorem div_edgeFlow (a b u : V) :
    divFlow (edgeFlow a b) u=(if u=a then 1 else 0)-(if u=b then 1 else 0) := by
  unfold divFlow edgeFlow
  rw [Finset.sum_sub_distrib]
  simp only [ite_and]
  split <;> split <;> simp_all

def walkFlow {G : SimpleGraph V} : {a b : V}→G.Walk a b→V→V→ℝ
  | _,_,.nil=>fun _ _=>0
  | _,_,Walk.cons' a b _ _ p=>fun u v=>edgeFlow a b u v+walkFlow p u v

omit [Fintype V] in
theorem walkFlow_anti {G : SimpleGraph V} {a b : V} (p : G.Walk a b) (u v : V) :
    walkFlow p u v= -walkFlow p v u := by
  induction p with
  | nil=>simp [walkFlow]
  | cons h p ih=>simp only [walkFlow,edgeFlow_anti _ _ u v,ih]; ring

omit [Fintype V] in
theorem walkFlow_supported {G : SimpleGraph V} {a b : V} (p : G.Walk a b) (u v : V)
    (h:¬G.Adj u v) : walkFlow p u v=0 := by
  induction p with
  | nil=>rfl
  | @cons a b c hadj p ih=>
      have h1 : ¬(u=a∧v=b) := by rintro ⟨rfl,rfl⟩; exact h hadj
      have h2 : ¬(u=b∧v=a) := by rintro ⟨rfl,rfl⟩; exact h hadj.symm
      simp [walkFlow,edgeFlow,h1,h2,ih]

theorem div_walkFlow {G : SimpleGraph V} {a b : V} (p : G.Walk a b) (u : V) :
    divFlow (walkFlow p) u=(if u=a then 1 else 0)-(if u=b then 1 else 0) := by
  induction p with
  | nil=>simp [divFlow,walkFlow]
  | @cons a b c hadj p ih=>
      have he : divFlow (walkFlow (SimpleGraph.Walk.cons hadj p)) u =
          divFlow (edgeFlow a b) u+divFlow (walkFlow p) u := by
        simp [divFlow,walkFlow,Finset.sum_add_distrib]
      rw [he,div_edgeFlow,ih]
      ring

theorem grad_eq_walkFlow (G : SimpleGraph V) [DecidableRel G.Adj] (hG:G.IsAcyclic)
    (g : V→ℝ) (x y : V) (hxy:x≠y) (p : G.Walk x y)
    (hg:∀ a≠y,lap (graphWeight G) g a=if a=x then 1 else 0) :
    ∀ a b,gradFlow G g a b=walkFlow p a b := by
  have hd (a : V) : divFlow (gradFlow G g) a=(if a=x then 1 else 0)-(if a=y then 1 else 0) := by
    by_cases ha:a=y
    · subst a
      have htot := flow_total_zero (gradFlow G g) (gradFlow_anti G g)
      rw [← Finset.sum_erase_add Finset.univ _ (Finset.mem_univ y)] at htot
      have he : (∑ a∈Finset.univ.erase y,divFlow (gradFlow G g) a)=1 := by
        have hh (a : V) (ha:a∈Finset.univ.erase y) :
            divFlow (gradFlow G g) a=if a=x then 1 else 0 := by
          rw [div_gradFlow,hg a (Finset.ne_of_mem_erase ha)]
        rw [Finset.sum_congr rfl hh]
        simp [hxy]
      rw [he] at htot
      simp [hxy.symm]
      linarith
    · rw [div_gradFlow,hg a ha]
      simp [ha]
  let F : V→V→ℝ := fun a b=>gradFlow G g a b-walkFlow p a b
  have hanti : ∀ a b,F a b= -F b a := by
    intro a b; dsimp [F]; rw [gradFlow_anti G g a b,walkFlow_anti p a b]; ring
  have hs : ∀ a b,¬G.Adj a b→F a b=0 := by
    intro a b hab
    simp [F,gradFlow,graphWeight,hab,walkFlow_supported p a b hab]
  have hdiv : ∀ a,divFlow F a=0 := by
    intro a
    simp only [divFlow,F,Finset.sum_sub_distrib]
    change divFlow (gradFlow G g) a-divFlow (walkFlow p) a=0
    rw [hd,div_walkFlow,sub_self]
  intro a b
  exact sub_eq_zero.mp (flow_unique_on_tree G hG F hanti hs hdiv a b)

end TreeHit

#print axioms TreeHit.divFlow
#print axioms TreeHit.flow_total_zero
#print axioms TreeHit.divFlow_cut
#print axioms TreeHit.flow_unique_on_tree
#print axioms TreeHit.graphWeight
#print axioms TreeHit.graphWeight_symm
#print axioms TreeHit.graphWeight_nonneg
#print axioms TreeHit.gradFlow
#print axioms TreeHit.gradFlow_anti
#print axioms TreeHit.div_gradFlow
#print axioms TreeHit.edgeFlow
#print axioms TreeHit.edgeFlow_anti
#print axioms TreeHit.div_edgeFlow
#print axioms TreeHit.walkFlow
#print axioms TreeHit.walkFlow_anti
#print axioms TreeHit.walkFlow_supported
#print axioms TreeHit.div_walkFlow
#print axioms TreeHit.grad_eq_walkFlow
