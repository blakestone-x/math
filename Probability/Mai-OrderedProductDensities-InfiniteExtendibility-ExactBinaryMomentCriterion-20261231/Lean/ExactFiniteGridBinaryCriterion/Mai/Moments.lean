import Mai.Prefix
open scoped BigOperators
namespace Mai
variable {d N : ℕ}

def orderProduct (g : Fin d→Fin (N+1)→ℝ) (f : Fin d→Fin (N+1)) : ℝ :=
  ∏ r,g r (f r)

def twoTuple (x y : Fin (N+1)) (k : ℕ) (r : Fin d) : Fin (N+1) :=
  if r.val<k then x else y

theorem twoTuple_mono {x y : Fin (N+1)} (hxy : x≤y) (k : ℕ) :
    Monotone (twoTuple (d:=d) x y k) := by
  intro a b hab
  by_cases ha : a.val<k
  · by_cases hb : b.val<k <;> simp [twoTuple,ha,hb,hxy]
  · by_cases hb : b.val<k
    · exact False.elim (ha (lt_of_le_of_lt hab hb))
    · simp [twoTuple,ha,hb]

def rawMoment (g : Fin d→Fin (N+1)→ℝ) (x y : Fin (N+1)) (k : ℕ) : ℝ :=
  orderProduct g (twoTuple x y k)

def FiniteCP (g : Fin d→Fin (N+1)→ℝ) : Prop :=
  ∃ (T : Type) (_ : Fintype T) (w : T→ℝ) (z : T→Fin (N+1)→ℝ),
    (∀ s,0≤w s) ∧ (∀ s i,0≤z s i) ∧
    ∀ f : Fin d→Fin (N+1),Monotone f →
      ∑ s,w s*(∏ r,z s (f r))=orderProduct g f

def BinaryMoment (d : ℕ) (m : ℕ→ℝ) : Prop :=
  ∃ (T : Type) (_ : Fintype T) (w a b : T→ℝ),
    (∀ s,0≤w s) ∧ (∀ s,0≤a s) ∧ (∀ s,0≤b s) ∧
    ∀ k≤d,∑ s,w s*(a s^k*b s^(d-k))=m k

theorem CP_binary (g : Fin d→Fin (N+1)→ℝ) (h : FiniteCP g)
    (x y : Fin (N+1)) (hxy : x≤y) : BinaryMoment d (rawMoment g x y) := by
  obtain ⟨T,inst,w,z,hw,hz,he⟩:=h
  refine ⟨T,inst,w,(fun s=>z s x),(fun s=>z s y),hw,(fun s=>hz s x),(fun s=>hz s y),?_⟩
  intro k hk
  have hh := he (twoTuple x y k) (twoTuple_mono hxy k)
  change _ = orderProduct g (twoTuple x y k)
  rw [←hh]
  apply Finset.sum_congr rfl
  intro s hs
  congr 1
  rw [←cutProduct_eq (d:=d) (z s x) (z s y) k hk]
  apply Finset.prod_congr rfl
  intro r hr
  by_cases h : r.val<k <;> simp [h,twoTuple]

noncomputable def ratioMoment (g : Fin d→Fin (N+1)→ℝ) (j : Fin N) (k : ℕ) : ℝ :=
    ∏ r : Fin d, if r.val<k then g r j.castSucc / g r j.succ else 1

def baseProduct (g : Fin d→Fin (N+1)→ℝ) (i : Fin (N+1)) : ℝ :=
  ∏ r,g r i

theorem base_positive (g : Fin d→Fin (N+1)→ℝ) (hg : ∀ r i,0<g r i) (i : Fin (N+1)) :
    0<baseProduct g i := Finset.prod_pos (fun r _=>hg r i)

theorem ratio_eq (g : Fin d→Fin (N+1)→ℝ) (hg : ∀ r i,0<g r i) (j : Fin N) (k : ℕ) :
    ratioMoment g j k=rawMoment g j.castSucc j.succ k / baseProduct g j.succ := by
  unfold ratioMoment rawMoment orderProduct baseProduct
  rw [←Finset.prod_div_distrib]
  apply Finset.prod_congr rfl
  intro r hr
  by_cases h : r.val<k
  · simp [twoTuple,h]
  · simp [twoTuple,h,ne_of_gt (hg r j.succ)]

theorem normalized_binary (g : Fin d→Fin (N+1)→ℝ) (hg : ∀ r i,0<g r i) (j : Fin N)
    (h : BinaryMoment d (rawMoment g j.castSucc j.succ)) :
    BinaryMoment d (ratioMoment g j) := by
  obtain ⟨T,inst,w,a,b,hw,ha,hb,he⟩:=h
  let G := baseProduct g j.succ
  have hG : 0<G := base_positive g hg _
  refine ⟨T,inst,(fun s=>w s/G),a,b,(fun s=>div_nonneg (hw s) hG.le),ha,hb,?_⟩
  intro k hk
  rw [ratio_eq g hg j k,←he k hk,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro s hs
  ring

end Mai

#print axioms Mai.orderProduct
#print axioms Mai.twoTuple
#print axioms Mai.twoTuple_mono
#print axioms Mai.rawMoment
#print axioms Mai.FiniteCP
#print axioms Mai.BinaryMoment
#print axioms Mai.CP_binary
#print axioms Mai.ratioMoment
#print axioms Mai.baseProduct
#print axioms Mai.base_positive
#print axioms Mai.ratio_eq
#print axioms Mai.normalized_binary
