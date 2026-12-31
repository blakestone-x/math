import Toric.SideTwoSpectrum

namespace Toric
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false

def columnSupport (s : S2) : Prop :=
  s (0,0)=s (0,1) ∧ s (1,0)=s (1,1)

instance (s : S2) : Decidable (columnSupport s) := inferInstanceAs (Decidable (_ ∧ _))

theorem columnSupport_column (u v : Bool) : columnSupport (column u v) := by simp [columnSupport,column]

theorem columnSupport_repr (s : S2) (h : columnSupport s) :
    s=column (s (0,0)) (s (1,0)) := by
  funext ⟨a,b⟩
  fin_cases a <;> fin_cases b <;> simp [column,h.1,h.2]

theorem vertical_support_iff (s : S2) (x y : Fin 2) :
    columnSupport (toggle2 s ((x,y),false)) ↔ columnSupport s := by
  fin_cases x <;> fin_cases y <;> simp [columnSupport,toggle2,tail2,head2]

def liftLump (g : Fin 3 → ℝ) (s : S2) : ℝ :=
  if columnSupport s then g (occupied (s (0,0)) (s (1,0))) else 0

theorem liftLump_column (g : Fin 3 → ℝ) (u v : Bool) :
    liftLump g (column u v) = g (occupied u v) := by simp [liftLump,columnSupport_column,column]

theorem Q2_outside (A H B : ℝ) (g : Fin 3 → ℝ) (s : S2) (hs : ¬columnSupport s) :
    Q2 A H B (liftLump g) s=0 := by
  have hH0 : toggle2 s ((1,0),true) = toggle2 s ((0,0),true) := horizontal_pair 1 0 _
  have hH1 : toggle2 s ((1,1),true) = toggle2 s ((0,1),true) := horizontal_pair 1 1 _
  have hv (i j : Fin 2) : liftLump g (toggle2 s ((i,j),false))=0 := by
    simp [liftLump,vertical_support_iff,hs]
  have h0 : liftLump g s=0 := by simp [liftLump,hs]
  unfold Q2
  simp only [Fintype.sum_prod_type,Fintype.sum_bool,Fin.sum_univ_two,hH0,hH1,hv,h0]
  simp [rate2,sign2,tail2,head2]
  cases h00 : s (0,0) <;> cases h01 : s (0,1) <;>
    cases h10 : s (1,0) <;> cases h11 : s (1,1) <;> simp <;> ring

theorem source_lifted_side2_eigen (A H B lam : ℝ) (hA : 0<A) (hB : 0<B)
    (x : Fin 3 → ℝ) (hx : Side2Eigen A H B lam x) (h0 : x 0≠0) :
    ∃ f : S2 → ℝ, (∀ s,-Q2 A H B f s=lam*f s) ∧ f (column false false)≠0 := by
  let g : Fin 3 → ℝ := fun i => x i/diagWeight A B i
  have hd (i : Fin 3) : diagWeight A B i≠0 := by
    fin_cases i <;> norm_num [diagWeight] <;> positivity
  have hg (i : Fin 3) : lumpNeg A H B g i = lam*g i := by
    have hh := congrFun (source_side2_conjugate A H B hA hB x) i
    change diagWeight A B i*lumpNeg A H B g i = _ at hh
    rw [hx i] at hh
    apply mul_left_cancel₀ (hd i)
    rw [hh]
    dsimp [g]
    field_simp [hd i]
  refine ⟨liftLump g,?_,?_⟩
  · intro s
    by_cases hs : columnSupport s
    · rw [columnSupport_repr s hs,source_side2_lump A H B _ g (liftLump_column g),hg,liftLump_column]
    · simp [Q2_outside A H B g s hs,liftLump,hs]
  · rw [liftLump_column]
    change x 0/B≠0
    exact div_ne_zero h0 hB.ne'


def colRate (A B : ℝ) (u : Bool) : ℝ := if u then 2*B else 2*A
def killRate (A H B : ℝ) (u v : Bool) : ℝ :=
  match u,v with
  | false,false => 4*A
  | true,true => 4*B
  | _,_ => 4*H

theorem columnAction (A H B : ℝ) (f : S2 → ℝ) (u v : Bool) :
    -Q2 A H B f (column u v) =
      (colRate A B u+colRate A B v+killRate A H B u v)*f (column u v) -
      colRate A B u*f (column (!u) v) - colRate A B v*f (column u (!v)) := by
  have hH0 : toggle2 (column u v) ((1,0),true) = toggle2 (column u v) ((0,0),true) :=
    horizontal_pair 1 0 _
  have hH1 : toggle2 (column u v) ((1,1),true) = toggle2 (column u v) ((0,1),true) :=
    horizontal_pair 1 1 _
  rw [Q2]
  simp only [Fintype.sum_prod_type,Fintype.sum_bool,Fin.sum_univ_two]
  rw [hH0,hH1]
  simp only [toggle_column_vertical]
  cases u <;> cases v <;>
    norm_num [rate2,sign2,tail2,head2,column,colRate,killRate] <;> ring

noncomputable def avgLump (f : S2 → ℝ) : Fin 3 → ℝ :=
  ![f (column false false), (f (column false true)+f (column true false))/2,
    f (column true true)]

theorem average_eigen (A H B lam : ℝ) (f : S2 → ℝ)
    (hf : ∀ s,-Q2 A H B f s=lam*f s) :
    ∀ i,lumpNeg A H B (avgLump f) i=lam*avgLump f i := by
  have h00 := hf (column false false)
  have h01 := hf (column false true)
  have h10 := hf (column true false)
  have h11 := hf (column true true)
  rw [columnAction] at h00 h01 h10 h11
  simp [colRate,killRate] at h00 h01 h10 h11
  intro i
  fin_cases i <;> norm_num [lumpNeg,avgLump] <;> linarith

theorem source_side2_visible_cubic (A H B lam : ℝ) (hA : 0<A) (hB : 0<B) :
    (∃ f : S2 → ℝ, (∀ s,-Q2 A H B f s=lam*f s) ∧ f (column false false)≠0) ↔
      cubic A H B lam=0 := by
  constructor
  · rintro ⟨f,hf,hf0⟩
    let g := avgLump f
    let x : Fin 3 → ℝ := fun i => diagWeight A B i*g i
    have hd (i : Fin 3) : diagWeight A B i≠0 := by
      fin_cases i <;> norm_num [diagWeight] <;> positivity
    have hx : Side2Eigen A H B lam x := by
      intro i
      rw [← congrFun (source_side2_conjugate A H B hA hB x) i]
      have hg : (fun j => x j/diagWeight A B j) = g := by
        funext j
        dsimp [x]
        field_simp [hd j]
      rw [hg,average_eigen A H B lam f hf i]
      dsimp [x,g]
      ring
    have hx0 : x 0≠0 := mul_ne_zero hB.ne' hf0
    exact (cubic_visible_iff A H B lam hA hB).mpr ⟨x,hx,hx0⟩
  · intro hc
    obtain ⟨x,hx,hx0⟩ := eigen_of_cubic A H B lam hA hB hc
    exact source_lifted_side2_eigen A H B lam hA hB x hx hx0

theorem source_side2_actual_least_visible (A H B : ℝ) (hA : 0<A) (hAH : A≤H) (hHB : H≤B) :
    ∃ lam : ℝ, lam<8*A ∧
      (∃ f : S2 → ℝ,(∀ s,-Q2 A H B f s=lam*f s) ∧ f (column false false)≠0) ∧
      ∀ lam' f,(∀ s,-Q2 A H B f s=lam'*f s) → f (column false false)≠0 → lam≤lam' := by
  have hB : 0<B := hA.trans_le (hAH.trans hHB)
  obtain ⟨lam,hlt,⟨x,hx,hx0⟩,hmin⟩ := source_side2_least_visible A H B hA hAH hHB
  refine ⟨lam,hlt,source_lifted_side2_eigen A H B lam hA hB x hx hx0,?_⟩
  intro lam' f hf hf0
  have hc := (source_side2_visible_cubic A H B lam' hA hB).mp ⟨f,hf,hf0⟩
  obtain ⟨x',hx',hx0'⟩ := eigen_of_cubic A H B lam' hA hB hc
  exact hmin _ x' (fun h => hx0' (by rw [h]; rfl)) hx'


def even2 (s : S2) : Bool :=
  !Bool.xor (Bool.xor (s (0,0)) (s (0,1))) (Bool.xor (s (1,0)) (s (1,1)))

theorem toggle_even2 (s : S2) (e : E2) : even2 (toggle2 s e) = even2 s := by
  obtain ⟨⟨x,y⟩,b⟩ := e
  fin_cases x <;> fin_cases y <;> cases b <;>
    simp [even2,toggle2,tail2,head2]

def Even2 := {s : S2 // even2 s=true}

def evenToggle2 (s : Even2) (e : E2) : Even2 := ⟨toggle2 s.val e,by rw [toggle_even2,s.property]⟩

def evenQ2 (A H B : ℝ) (f : Even2 → ℝ) (s : Even2) : ℝ :=
  ∑ e : E2,rate2 A H B s.val e*(sign2 e*f (evenToggle2 s e)-f s)

def empty2 : Even2 := ⟨column false false,by decide⟩

def extend2 (f : Even2 → ℝ) (s : S2) : ℝ :=
  if h : even2 s=true then f ⟨s,h⟩ else 0

theorem extend2_Q (A H B : ℝ) (f : Even2 → ℝ) (s : Even2) :
    Q2 A H B (extend2 f) s.val = evenQ2 A H B f s := by
  simp [Q2,evenQ2,extend2,toggle_even2,s.property,evenToggle2]

theorem extend2_Q_odd (A H B : ℝ) (f : Even2 → ℝ) (s : S2) (hs : even2 s≠true) :
    Q2 A H B (extend2 f) s=0 := by
  simp [Q2,extend2,toggle_even2,hs]

theorem source_side2_even_visible_cubic (A H B lam : ℝ) (hA : 0<A) (hB : 0<B) :
    (∃ f : Even2 → ℝ, (∀ s,-evenQ2 A H B f s=lam*f s) ∧ f empty2≠0) ↔
      cubic A H B lam=0 := by
  constructor
  · rintro ⟨f,hf,hf0⟩
    apply (source_side2_visible_cubic A H B lam hA hB).mp
    refine ⟨extend2 f,?_,?_⟩
    · intro s
      by_cases hs : even2 s=true
      · exact (show -Q2 A H B (extend2 f) (⟨s,hs⟩ : Even2).val = lam*extend2 f s from by
          rw [extend2_Q, hf]; simp [extend2,hs])
      · simp [extend2_Q_odd A H B f s hs,extend2,hs]
    · exact hf0
  · intro hc
    obtain ⟨f,hf,hf0⟩ := (source_side2_visible_cubic A H B lam hA hB).mpr hc
    refine ⟨fun s => f s.val,?_,hf0⟩
    intro s
    exact hf s.val


theorem source_side2_even_least_visible (A H B : ℝ) (hA : 0<A) (hAH : A≤H) (hHB : H≤B) :
    ∃ lam : ℝ, lam<8*A ∧
      (∃ f : Even2 → ℝ,(∀ s,-evenQ2 A H B f s=lam*f s) ∧ f empty2≠0) ∧
      ∀ lam' f,(∀ s,-evenQ2 A H B f s=lam'*f s) → f empty2≠0 → lam≤lam' := by
  have hB : 0<B := hA.trans_le (hAH.trans hHB)
  obtain ⟨lam,hlt,⟨x,hx,hx0⟩,hmin⟩ := source_side2_least_visible A H B hA hAH hHB
  have hc := (cubic_visible_iff A H B lam hA hB).mpr ⟨x,hx,hx0⟩
  refine ⟨lam,hlt,(source_side2_even_visible_cubic A H B lam hA hB).mpr hc,?_⟩
  intro lam' f hf hf0
  have hroot := (source_side2_even_visible_cubic A H B lam' hA hB).mp ⟨f,hf,hf0⟩
  obtain ⟨x',hx',hx0'⟩ := eigen_of_cubic A H B lam' hA hB hroot
  exact hmin _ x' (fun h => hx0' (by rw [h]; rfl)) hx'


def sign2Both (e : E2) : ℝ :=
  if (if e.2 then e.1.1 else e.1.2)=1 then -1 else 1

def Q2Both (A H B : ℝ) (f : S2 → ℝ) (s : S2) : ℝ :=
  ∑ e : E2,rate2 A H B s e*(sign2Both e*f (toggle2 s e)-f s)

theorem source_double_twist_diagonal (A H B : ℝ) (f : S2 → ℝ) (s : S2) :
    -Q2Both A H B f s = (∑ e : E2,rate2 A H B s e)*f s := by
  have hh0 : toggle2 s ((1,0),true) = toggle2 s ((0,0),true) := horizontal_pair 1 0 _
  have hh1 : toggle2 s ((1,1),true) = toggle2 s ((0,1),true) := horizontal_pair 1 1 _
  have hv0 : toggle2 s ((0,1),false) = toggle2 s ((0,0),false) := vertical_pair 0 1 _
  have hv1 : toggle2 s ((1,1),false) = toggle2 s ((1,0),false) := vertical_pair 1 1 _
  simp only [Q2Both,Fintype.sum_prod_type,Fintype.sum_bool,Fin.sum_univ_two,hh0,hh1,hv0,hv1]
  simp [rate2,sign2Both,tail2,head2]
  cases s (0,0) <;> cases s (0,1) <;> cases s (1,0) <;> cases s (1,1) <;> simp <;> ring

theorem source_double_twist_visible (A H B lam : ℝ) :
    (∃ f : S2 → ℝ,(∀ s,-Q2Both A H B f s=lam*f s) ∧ f (column false false)≠0) ↔ lam=8*A := by
  have he : (∑ e : E2,rate2 A H B (column false false) e)=8*A := by
    simp [rate2,column]
  constructor
  · rintro ⟨f,hf,hf0⟩
    have hh := hf (column false false)
    rw [source_double_twist_diagonal,he] at hh
    exact (mul_right_cancel₀ hf0 hh).symm
  · rintro rfl
    classical
    refine ⟨fun s => if s=column false false then 1 else 0,?_,by simp⟩
    intro s
    rw [source_double_twist_diagonal]
    by_cases h : s=column false false
    · subst s; simp [he]
    · simp [h]


#print axioms Toric.columnSupport_column
#print axioms Toric.columnSupport_repr
#print axioms Toric.vertical_support_iff
#print axioms Toric.liftLump_column
#print axioms Toric.Q2_outside
#print axioms Toric.source_lifted_side2_eigen
#print axioms Toric.columnAction
#print axioms Toric.average_eigen
#print axioms Toric.source_side2_visible_cubic
#print axioms Toric.source_side2_actual_least_visible
#print axioms Toric.toggle_even2
#print axioms Toric.extend2_Q
#print axioms Toric.extend2_Q_odd
#print axioms Toric.source_side2_even_visible_cubic
#print axioms Toric.source_side2_even_least_visible
#print axioms Toric.source_double_twist_diagonal
#print axioms Toric.source_double_twist_visible

end Toric
