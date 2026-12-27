import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic

set_option maxHeartbeats 400000

namespace CyclicNine
noncomputable section
open Finset

abbrev Nine := ZMod 9
abbrev Three := ZMod 3
abbrev Cell := Three×Three

def rho : Nine→+*Three := ZMod.castHom (by decide : 3∣9) Three

def exponent (u : Nine) : Three :=
  if u=1 ∨ u=8 then 0 else if u=2 ∨ u=7 then 1 else 2

def cost (u : Nine) : ℕ :=
  if u=1 ∨ u=8 then 1 else if u=2 ∨ u=7 then 2 else 0

theorem cost_sign : ∀ u : Nine, cost (-u)=cost u := by decide +kernel

theorem exponent_mul : ∀ u v : Nine, rho u≠0 → rho v≠0 →
    exponent (u*v)=exponent u+exponent v := by decide +kernel

theorem cost_exponent : ∀ u : Nine, rho u≠0 → (cost u:Three)=exponent u+1 := by decide +kernel

theorem triple_exponent : ∀ a b c : Nine, rho a≠rho b → rho b≠rho c → rho c≠rho a →
    exponent (a-b)+exponent (b-c)+exponent (c-a)=1 := by decide +kernel

theorem triangle_cost (a b c x y z : Nine)
    (h₁ : rho a≠rho b) (h₂ : rho b≠rho c) (h₃ : rho c≠rho a)
    (h₄ : rho x≠rho y) (h₅ : rho y≠rho z) (h₆ : rho z≠rho x) :
    2≤cost ((a-b)*(x-y))+cost ((b-c)*(y-z))+cost ((c-a)*(z-x)) := by
  have h₁' : rho (a-b)≠0 := by rw [map_sub]; exact sub_ne_zero.mpr h₁
  have h₂' : rho (b-c)≠0 := by rw [map_sub]; exact sub_ne_zero.mpr h₂
  have h₃' : rho (c-a)≠0 := by rw [map_sub]; exact sub_ne_zero.mpr h₃
  have h₄' : rho (x-y)≠0 := by rw [map_sub]; exact sub_ne_zero.mpr h₄
  have h₅' : rho (y-z)≠0 := by rw [map_sub]; exact sub_ne_zero.mpr h₅
  have h₆' : rho (z-x)≠0 := by rw [map_sub]; exact sub_ne_zero.mpr h₆
  have hu : ∀ u v : Nine, rho u≠0 → rho v≠0 → rho (u*v)≠0 := by
    intro u v hu hv
    rw [map_mul]
    exact mul_ne_zero hu hv
  have hc₁ := cost_exponent ((a-b)*(x-y)) (hu _ _ h₁' h₄')
  have hc₂ := cost_exponent ((b-c)*(y-z)) (hu _ _ h₂' h₅')
  have hc₃ := cost_exponent ((c-a)*(z-x)) (hu _ _ h₃' h₆')
  rw [exponent_mul _ _ h₁' h₄'] at hc₁
  rw [exponent_mul _ _ h₂' h₅'] at hc₂
  rw [exponent_mul _ _ h₃' h₆'] at hc₃
  have hsum : ((cost ((a-b)*(x-y))+cost ((b-c)*(y-z))+cost ((c-a)*(z-x)):ℕ):Three)=2 := by
    push_cast
    rw [hc₁,hc₂,hc₃]
    calc _ = (exponent (a-b)+exponent (b-c)+exponent (c-a))+
          (exponent (x-y)+exponent (y-z)+exponent (z-x))+(1+1+1) := by abel
      _ = 2 := by rw [triple_exponent a b c h₁ h₂ h₃,triple_exponent x y z h₄ h₅ h₆]; decide
  by_contra! hh
  let n := cost ((a-b)*(x-y))+cost ((b-c)*(y-z))+cost ((c-a)*(z-x))
  change n<2 at hh
  change (n:Three)=2 at hsum
  interval_cases n
  · exact (by decide : (0:Three)≠2) hsum
  · exact (by decide : (1:Three)≠2) hsum

def gridOK (ι ο : Cell→Nine) : Prop :=
  (∀ c, rho (ι c)=c.1) ∧ (∀ c, rho (ο c)=c.2)

def edgeCost (ι ο : Cell→Nine) (a b : Cell) : ℕ :=
  cost ((ι a-ι b)*(ο a-ο b))

def triCost (ι ο : Cell→Nine) (e : Equiv.Perm Three) : ℕ :=
  ∑ r : Three, edgeCost ι ο (r,e r) (r+1,e (r+1))

theorem triCost_lower (ι ο : Cell→Nine) (h : gridOK ι ο) (e : Equiv.Perm Three) :
    2≤triCost ι ο e := by
  have hrows : (0:Three)≠1 ∧ (1:Three)≠2 ∧ (2:Three)≠0 := by decide
  have hcols : e 0≠e 1 ∧ e 1≠e 2 ∧ e 2≠e 0 :=
    ⟨fun h=>hrows.1 (e.injective h),fun h=>hrows.2.1 (e.injective h),fun h=>hrows.2.2 (e.injective h)⟩
  have hsum := triangle_cost (ι (0,e 0)) (ι (1,e 1)) (ι (2,e 2))
    (ο (0,e 0)) (ο (1,e 1)) (ο (2,e 2))
    (by rw [h.1,h.1]; exact hrows.1)
    (by rw [h.1,h.1]; exact hrows.2.1)
    (by rw [h.1,h.1]; exact hrows.2.2)
    (by rw [h.2,h.2]; exact hcols.1)
    (by rw [h.2,h.2]; exact hcols.2.1)
    (by rw [h.2,h.2]; exact hcols.2.2)
  have hu : (univ : Finset Three)={0,1,2} := by decide
  unfold triCost
  rw [hu]
  have h0 : (0:Three)∉({1,2}:Finset Three) := by decide
  have h1 : (1:Three)∉({2}:Finset Three) := by decide
  rw [sum_insert h0,sum_insert h1,sum_singleton]
  have hh : (2:Three)+1=0 := by decide
  have hh1 : (1:Three)+1=2 := by decide
  rw [zero_add,hh,hh1]
  simpa [edgeCost,add_assoc] using hsum

def gridScore (ι ο : Cell→Nine) : ℕ :=
  ∑ r : Three, ∑ c : Three, ∑ d : Three,
    if c≠d then edgeCost ι ο (r,c) (r+1,d) else 0

theorem pair_fiber_card : ∀ (r c d : Three), c≠d →
    (univ.filter (fun e : Equiv.Perm Three=>e r=c ∧ e (r+1)=d)).card=1 := by
  decide +kernel

theorem tri_partition_row (ι ο : Cell→Nine) (r : Three) :
    (∑ e : Equiv.Perm Three,edgeCost ι ο (r,e r) (r+1,e (r+1))) =
      ∑ c : Three, ∑ d : Three, if c≠d then edgeCost ι ο (r,c) (r+1,d) else 0 := by
  classical
  have hr : r+1≠r := by
    intro h
    exact (by decide : (1:Three)≠0) (add_left_cancel (h.trans (add_zero r).symm))
  let f : Equiv.Perm Three → Three×Three := fun e=>(e r,e (r+1))
  have hsum : (∑ e : Equiv.Perm Three,edgeCost ι ο (r,e r) (r+1,e (r+1))) =
      ∑ p : Three×Three, ∑ e ∈ univ.filter (fun e : Equiv.Perm Three=>f e=p),
        edgeCost ι ο (r,e r) (r+1,e (r+1)) := by
    symm
    exact sum_fiberwise_of_maps_to (fun e he=>mem_univ (f e)) _
  rw [hsum,Fintype.sum_prod_type]
  apply sum_congr rfl
  intro c hc
  apply sum_congr rfl
  intro d hd
  by_cases h : c=d
  · subst d
    have hz : (univ.filter (fun e : Equiv.Perm Three=>f e=(c,c)))=∅ := by
      ext e
      simp [f]
      intro h₁ h₂
      exact hr (e.injective (h₂.trans h₁.symm))
    simp [hz]
  · have hcard : (univ.filter (fun e : Equiv.Perm Three=>f e=(c,d))).card=1 := by
      simpa [f,Prod.mk.injEq] using pair_fiber_card r c d h
    have hconst : ∀ e∈univ.filter (fun e : Equiv.Perm Three=>f e=(c,d)),
        edgeCost ι ο (r,e r) (r+1,e (r+1))=edgeCost ι ο (r,c) (r+1,d) := by
      intro e he
      have hh : e r=c ∧ e (r+1)=d := by simpa [f] using he
      rw [hh.1,hh.2]
    rw [sum_congr rfl hconst]
    simp [h,hcard]

theorem grid_lower (ι ο : Cell→Nine) (h : gridOK ι ο) :
    12≤gridScore ι ο := by
  have he : gridScore ι ο=∑ e : Equiv.Perm Three,triCost ι ο e := by
    unfold triCost gridScore
    conv_rhs => rw [sum_comm]
    apply sum_congr rfl
    intro r hr
    exact (tri_partition_row ι ο r).symm
  rw [he]
  calc 12=∑ _e : Equiv.Perm Three,2 := by norm_num [Fintype.card_perm]
    _≤_ := sum_le_sum (fun e he=>triCost_lower ι ο h e)


def admissible (p : Equiv.Perm Nine) : Prop :=
  ∀ i j : Nine, i≠j → rho i=rho j → rho (p i)≠rho (p j)

def cellMap (p : Equiv.Perm Nine) (i : Nine) : Cell := (rho i,rho (p i))

theorem cellMap_injective (p : Equiv.Perm Nine) (h : admissible p) :
    Function.Injective (cellMap p) := by
  intro i j he
  by_contra hn
  have hh : rho i=rho j ∧ rho (p i)=rho (p j) := Prod.mk.inj he
  exact h i j hn hh.1 hh.2

def cellEquiv (p : Equiv.Perm Nine) (h : admissible p) : Nine≃Cell :=
  Equiv.ofBijective (cellMap p) ((Fintype.bijective_iff_injective_and_card _).mpr
    ⟨cellMap_injective p h,by norm_num⟩)

theorem cell_labels (p : Equiv.Perm Nine) (h : admissible p) :
    gridOK (cellEquiv p h).symm (fun c=>p ((cellEquiv p h).symm c)) := by
  constructor <;> intro c
  · exact congrArg Prod.fst ((cellEquiv p h).apply_symm_apply c)
  · exact congrArg Prod.snd ((cellEquiv p h).apply_symm_apply c)

abbrev oriented (i j : Nine) : Prop := rho j=rho i+1

def score (p : Equiv.Perm Nine) : ℕ :=
  ∑ i : Nine, ∑ j : Nine,
    if oriented i j ∧ rho (p i)≠rho (p j) then cost ((i-j)*(p i-p j)) else 0

theorem gridScore_eq_pairs (ι ο : Cell→Nine) :
    gridScore ι ο=∑ a : Cell, ∑ b : Cell, if b.1=a.1+1 ∧ a.2≠b.2 then edgeCost ι ο a b else 0 := by
  unfold gridScore
  simp only [Fintype.sum_prod_type]
  apply sum_congr rfl
  intro r hr
  apply sum_congr rfl
  intro c hc
  symm
  rw [sum_comm]
  apply sum_congr rfl
  intro d hd
  by_cases h : c=d
  · simp [h]
  · simp [h,Finset.sum_ite_eq']

theorem perm_score_grid (p : Equiv.Perm Nine) (h : admissible p) :
    score p=gridScore (cellEquiv p h).symm (fun c=>p ((cellEquiv p h).symm c)) := by
  rw [gridScore_eq_pairs]
  unfold score oriented
  let e := cellEquiv p h
  let g : Nine→Nine→ℕ := fun i j=> if
      rho j=rho i+1 ∧ rho (p i)≠rho (p j) then cost ((i-j)*(p i-p j)) else 0
  change (∑ i, ∑ j, g i j)=_
  calc
    _=∑ a : Cell, ∑ j : Nine, g (e.symm a) j := (Equiv.sum_comp e.symm (fun i=>∑ j, g i j)).symm
    _=∑ a : Cell, ∑ b : Cell, g (e.symm a) (e.symm b) := by
      apply sum_congr rfl
      intro a ha
      exact (Equiv.sum_comp e.symm (g (e.symm a))).symm
    _ = _ := by
      apply sum_congr rfl
      intro a ha
      apply sum_congr rfl
      intro b hb
      have hh := cell_labels p h
      change _ = _
      dsimp only [g,e]
      rw [hh.1 a,hh.1 b,hh.2 a,hh.2 b]
      rfl

theorem admissible_score (p : Equiv.Perm Nine) (h : admissible p) : 12≤score p := by
  rw [perm_score_grid p h]
  exact grid_lower _ _ (cell_labels p h)

theorem residue_pair_orient : ∀ i j : Nine, rho i≠rho j →
    (oriented i j ∧ ¬oriented j i) ∨ (oriented j i ∧ ¬oriented i j) := by
  decide +kernel

theorem oriented_ne (i j : Nine) (h : oriented i j) : i≠j := by
  intro he
  subst j
  unfold oriented at h
  exact (by decide : (0:Three)≠1) (add_left_cancel (by simpa only [add_zero] using h))

theorem pair_cost_swap (i j x y : Nine) :
    cost ((i-j)*(y-x))=cost ((i-j)*(x-y)) := by
  rw [show y-x= -(x-y) by ring,mul_neg,cost_sign]

abbrev pairEvent (p : Equiv.Perm Nine) (i j x y : Nine) : Prop :=
  (p i=x ∧ p j=y) ∨ (p i=y ∧ p j=x)

variable {Ω : Type*} [Fintype Ω]

def pairMass (P : Ω→Equiv.Perm Nine) (μ : Ω→ℝ) (i j x y : Nine) : ℝ :=
  ∑ p : Ω, if pairEvent (P p) i j x y then μ p else 0

def cosine (u : Nine) : ℝ := Real.cos (2*Real.pi*(u.val:ℝ)/9)

def target (i j x y : Nine) : ℝ := 2/81*(1-cosine ((i-j)*(x-y)))

def PairLaw (P : Ω→Equiv.Perm Nine) (μ : Ω→ℝ) : Prop :=
  (∀ p, 0≤μ p) ∧ (∑ p,μ p=1) ∧
    ∀ i j x y, i≠j → x≠y → pairMass P μ i j x y=target i j x y

theorem nonunit_product_zero : ∀ a b : Nine, rho a=0 → rho b=0 → a*b=0 := by decide +kernel

theorem forbidden_target (i j x y : Nine) (hi : rho i=rho j) (hx : rho x=rho y) :
    target i j x y=0 := by
  have h₁ : rho (i-j)=0 := by rw [map_sub,hi,sub_self]
  have h₂ : rho (x-y)=0 := by rw [map_sub,hx,sub_self]
  rw [target,nonunit_product_zero _ _ h₁ h₂]
  simp [cosine]

theorem support_admissible (P : Ω→Equiv.Perm Nine) (μ : Ω→ℝ) (h : PairLaw P μ)
    (p : Ω) (hp : 0<μ p) : admissible (P p) := by
  intro i j hij hi he
  have htarget := h.2.2 i j (P p i) (P p j) hij (fun hh=>hij ((P p).injective hh))
  rw [forbidden_target _ _ _ _ hi he] at htarget
  have hh : μ p≤pairMass P μ i j (P p i) (P p j) := by
    unfold pairMass
    have hle := single_le_sum (f:=fun q : Ω =>
      if pairEvent (P q) i j (P p i) (P p j) then μ q else 0)
      (fun q _ => by change 0≤(if pairEvent (P q) i j (P p i) (P p j) then μ q else 0); split <;> simp [h.1]) (mem_univ p)
    have he : pairEvent (P p) i j (P p i) (P p j) := Or.inl ⟨rfl,rfl⟩
    simpa [he] using hle
  linarith

theorem expected_score_lower (P : Ω→Equiv.Perm Nine) (μ : Ω→ℝ) (h : PairLaw P μ) :
    12≤∑ p : Ω, μ p*(score (P p):ℝ) := by
  calc
    12 = ∑ p : Ω, μ p*12 := by rw [←sum_mul,h.2.1,one_mul]
    _≤_ := by
      apply sum_le_sum
      intro p hp
      by_cases hz : μ p=0
      · rw [hz,zero_mul,zero_mul]
      · apply mul_le_mul_of_nonneg_left _ (h.1 p)
        exact_mod_cast (admissible_score (P p) (support_admissible P μ h p (lt_of_le_of_ne (h.1 p) (Ne.symm hz))))


abbrev Pair := Nine×Nine

def pairCost (q r : Pair) : ℕ := cost ((q.1-q.2)*(r.1-r.2))
abbrev opair (q : Pair) : Prop := oriented q.1 q.2
abbrev pevent (p : Equiv.Perm Nine) (q r : Pair) : Prop :=
  pairEvent p q.1 q.2 r.1 r.2

theorem oriented_res_ne (i j : Nine) (h : oriented i j) : rho i≠rho j := by
  intro he
  unfold oriented at h
  rw [←he] at h
  exact (by decide : (0:Three)≠1) (add_left_cancel ((add_zero (rho i)).trans h))

theorem output_sum (p : Equiv.Perm Nine) (q : Pair) :
    (∑ r : Pair, if opair r ∧ pevent p q r then pairCost q r else 0) =
      if rho (p q.1)≠rho (p q.2) then cost ((q.1-q.2)*(p q.1-p q.2)) else 0 := by
  by_cases h : rho (p q.1)=rho (p q.2)
  · rw [if_neg (not_not.mpr h)]
    apply sum_eq_zero
    intro r hr
    apply if_neg
    rintro ⟨ho,he⟩
    have hn := oriented_res_ne r.1 r.2 ho
    rcases he with ⟨h₁,h₂⟩|⟨h₁,h₂⟩
    · exact hn (by rw [←h₁,←h₂,h])
    · exact hn (by rw [←h₁,←h₂,h])
  · rw [if_pos h]
    rcases residue_pair_orient (p q.1) (p q.2) h with ⟨h₁,h₂⟩|⟨h₁,h₂⟩
    · rw [sum_eq_single (p q.1,p q.2)]
      · simp [pairCost,h₁]
      · intro r hr hne
        apply if_neg
        rintro ⟨ho,he⟩
        rcases he with ⟨he₁,he₂⟩|⟨he₁,he₂⟩
        · exact hne (Prod.ext he₁.symm he₂.symm)
        · exact h₂ (by change oriented r.1 r.2 at ho; rwa [←he₁,←he₂] at ho)
      · simp
    · rw [sum_eq_single (p q.2,p q.1)]
      · simp [pairCost,h₁,pair_cost_swap]
      · intro r hr hne
        apply if_neg
        rintro ⟨ho,he⟩
        rcases he with ⟨he₁,he₂⟩|⟨he₁,he₂⟩
        · exact h₂ (by change oriented r.1 r.2 at ho; rwa [←he₁,←he₂] at ho)
        · exact hne (Prod.ext he₂.symm he₁.symm)
      · simp

def scoreByPairs (p : Equiv.Perm Nine) : ℕ :=
  ∑ q : Pair, ∑ r : Pair, if opair q ∧ opair r ∧ pevent p q r then pairCost q r else 0

theorem score_pair_eq (p : Equiv.Perm Nine) : score p=scoreByPairs p := by
  unfold score scoreByPairs
  rw [Fintype.sum_prod_type]
  apply sum_congr rfl
  intro i hi
  apply sum_congr rfl
  intro j hj
  change (if oriented i j ∧ rho (p i)≠rho (p j) then cost ((i-j)*(p i-p j)) else 0) =
    ∑ r : Pair, if oriented i j ∧ opair r ∧ pevent p (i,j) r then pairCost (i,j) r else 0
  have hh := output_sum p (i,j)
  change (∑ r : Pair, if opair r ∧ pevent p (i,j) r then pairCost (i,j) r else 0)=
    (if rho (p i)≠rho (p j) then cost ((i-j)*(p i-p j)) else 0) at hh
  by_cases ho : oriented i j
  · have he : (if oriented i j ∧ rho (p i)≠rho (p j) then cost ((i-j)*(p i-p j)) else 0) =
        (if rho (p i)≠rho (p j) then cost ((i-j)*(p i-p j)) else 0) := by
      by_cases hd : rho (p i)≠rho (p j)
      · rw [if_pos ⟨ho,hd⟩,if_pos hd]
      · rw [if_neg (fun hh=>hd hh.2),if_neg hd]
    rw [he,←hh]
    apply sum_congr rfl
    intro r hr
    by_cases h : opair r ∧ pevent p (i,j) r
    · rw [if_pos h,if_pos ⟨ho,h⟩]
    · rw [if_neg h,if_neg (fun hh=>h hh.2)]
  · rw [if_neg (fun hh=>ho hh.1)]
    symm
    apply sum_eq_zero
    intro r hr
    exact if_neg (fun hh=>ho hh.1)

theorem expected_score_target (P : Ω→Equiv.Perm Nine) (μ : Ω→ℝ) (h : PairLaw P μ) :
    (∑ p : Ω, μ p*(score (P p):ℝ)) =
      ∑ q : Pair, ∑ r : Pair,
        if opair q ∧ opair r then (pairCost q r:ℝ)*target q.1 q.2 r.1 r.2 else 0 := by
  let g := fun (p : Ω) (q r : Pair) =>
      if opair q ∧ opair r ∧ pevent (P p) q r then μ p*(pairCost q r:ℝ) else 0
  calc
    _ = ∑ p : Ω,∑ q : Pair,∑ r : Pair,g p q r := by
      apply sum_congr rfl
      intro p hp
      rw [score_pair_eq,scoreByPairs,Nat.cast_sum,mul_sum]
      apply sum_congr rfl
      intro q hq
      rw [Nat.cast_sum,mul_sum]
      apply sum_congr rfl
      intro r hr
      by_cases hh : opair q ∧ opair r ∧ pevent (P p) q r <;> simp [g,hh]
    _ = ∑ q : Pair,∑ r : Pair,∑ p : Ω,g p q r := by
      rw [sum_comm]
      apply sum_congr rfl
      intro q hq
      rw [sum_comm]
    _ = _ := by
      apply sum_congr rfl
      intro q hq
      apply sum_congr rfl
      intro r hr
      by_cases hh : opair q ∧ opair r
      · rw [if_pos hh,←h.2.2 q.1 q.2 r.1 r.2 (oriented_ne _ _ hh.1) (oriented_ne _ _ hh.2)]
        unfold pairMass
        rw [mul_sum]
        apply sum_congr rfl
        intro p hp
        by_cases he : pevent (P p) q r <;> simp [g,hh.1,hh.2,he,mul_comm]
      · rw [if_neg hh]
        apply sum_eq_zero
        intro p hp
        exact if_neg (fun h'=>hh ⟨h'.1,h'.2.1⟩)

def C1 : ℝ := Real.cos (2*Real.pi/9)
def C2 : ℝ := Real.cos (4*Real.pi/9)

theorem cosine_class1 (u : Nine) (h : u=1 ∨ u=8) : cosine u=C1 := by
  rcases h with rfl|rfl
  · unfold cosine C1
    have h : (1:Nine).val=1 := by decide
    rw [h]
    ring_nf
  · unfold cosine C1
    have h : (8:Nine).val=8 := by decide
    rw [h]
    push_cast
    calc Real.cos (2*Real.pi*8/9)=Real.cos (2*Real.pi-2*Real.pi/9) := by congr 1; ring
      _ = _ := Real.cos_two_pi_sub _

theorem cosine_class2 (u : Nine) (h : u=2 ∨ u=7) : cosine u=C2 := by
  rcases h with rfl|rfl
  · unfold cosine C2
    have h : (2:Nine).val=2 := by decide
    rw [h]
    ring_nf
  · unfold cosine C2
    have h : (7:Nine).val=7 := by decide
    rw [h]
    push_cast
    calc Real.cos (2*Real.pi*7/9)=Real.cos (2*Real.pi-4*Real.pi/9) := by congr 1; ring
      _ = _ := Real.cos_two_pi_sub _

def prodDiff (q r : Pair) : Nine := (q.1-q.2)*(r.1-r.2)
abbrev unitClass1 (u : Nine) : Prop := u=1∨u=8
abbrev unitClass2 (u : Nine) : Prop := u=2∨u=7

theorem expected_term (q r : Pair) :
    (if opair q ∧ opair r then (pairCost q r:ℝ)*target q.1 q.2 r.1 r.2 else 0) =
    (if opair q ∧ opair r ∧ unitClass1 (prodDiff q r) then (2/81:ℝ)*(1-C1) else 0)+
    (if opair q ∧ opair r ∧ unitClass2 (prodDiff q r) then (4/81:ℝ)*(1-C2) else 0) := by
  by_cases ho : opair q ∧ opair r
  · by_cases h1 : unitClass1 (prodDiff q r)
    · have h2 : ¬unitClass2 (prodDiff q r) := by
        rcases h1 with h|h <;> rw [h] <;> decide
      have hC : cosine (prodDiff q r)=C1 := cosine_class1 _ h1
      unfold pairCost target
      change (if opair q ∧ opair r then (cost (prodDiff q r):ℝ)*(2/81*(1-cosine (prodDiff q r))) else 0)=_
      simp [cost,h1,h2,hC]
    · by_cases h2 : unitClass2 (prodDiff q r)
      · have hC : cosine (prodDiff q r)=C2 := cosine_class2 _ h2
        unfold pairCost target
        change (if opair q ∧ opair r then (cost (prodDiff q r):ℝ)*(2/81*(1-cosine (prodDiff q r))) else 0)=_
        simp [cost,h1,h2,hC]
        ring
      · unfold pairCost
        change (if opair q ∧ opair r then (cost (prodDiff q r):ℝ)*target q.1 q.2 r.1 r.2 else 0)=_
        simp [cost,h1,h2]
  · have hh₁ : ¬(opair q ∧ opair r ∧ unitClass1 (prodDiff q r)) := fun h=>ho ⟨h.1,h.2.1⟩
    have hh₂ : ¬(opair q ∧ opair r ∧ unitClass2 (prodDiff q r)) := fun h=>ho ⟨h.1,h.2.1⟩
    simp [ho,hh₁,hh₂]


theorem oriented_count : (univ.filter (fun q : Pair=>opair q)).card=27 := by decide +kernel

theorem class1_inner : ∀ u : Nine, rho u≠0 →
    (univ.filter (fun r : Pair=>opair r ∧ unitClass1 (u*(r.1-r.2)))).card=9 := by decide +kernel

theorem class2_inner : ∀ u : Nine, rho u≠0 →
    (univ.filter (fun r : Pair=>opair r ∧ unitClass2 (u*(r.1-r.2)))).card=9 := by decide +kernel

theorem unit_class_count (Q : Nine→Prop) [DecidablePred Q]
    (h : ∀ u : Nine, rho u≠0 →
      (univ.filter (fun r : Pair=>opair r ∧ Q (u*(r.1-r.2)))).card=9) :
    (univ.filter (fun qr : Pair×Pair=>opair qr.1 ∧ opair qr.2 ∧ Q (prodDiff qr.1 qr.2))).card=243 := by
  rw [card_eq_sum_ones,sum_filter,Fintype.sum_prod_type]
  calc
    _ = ∑ q : Pair, if opair q then 9 else 0 := by
      apply sum_congr rfl
      intro q hq
      by_cases hq' : opair q
      · rw [if_pos hq']
        calc
          _= ∑ r : Pair, if opair r ∧ Q (prodDiff q r) then 1 else 0 := by
            apply sum_congr rfl
            intro r hr
            by_cases he : opair r ∧ Q (prodDiff q r)
            · rw [if_pos ⟨hq',he⟩,if_pos he]
            · rw [if_neg (fun hh=>he hh.2),if_neg he]
          _=9 := by
            rw [←sum_filter,←card_eq_sum_ones]
            apply h
            rw [map_sub]
            exact sub_ne_zero.mpr (oriented_res_ne _ _ hq')
      · simp [hq']
    _ = 243 := by rw [←sum_filter,sum_const,oriented_count]; decide

theorem class1_count :
    (univ.filter (fun qr : Pair×Pair=>opair qr.1 ∧ opair qr.2 ∧ unitClass1 (prodDiff qr.1 qr.2))).card=243 :=
  unit_class_count unitClass1 class1_inner

theorem class2_count :
    (univ.filter (fun qr : Pair×Pair=>opair qr.1 ∧ opair qr.2 ∧ unitClass2 (prodDiff qr.1 qr.2))).card=243 :=
  unit_class_count unitClass2 class2_inner

theorem expected_score_exact (P : Ω→Equiv.Perm Nine) (μ : Ω→ℝ) (h : PairLaw P μ) :
    (∑ p : Ω, μ p*(score (P p):ℝ))=18-6*(C1+2*C2) := by
  rw [expected_score_target P μ h]
  simp_rw [expected_term]
  simp only [sum_add_distrib]
  have h₁ : (∑ q : Pair, ∑ r : Pair, if opair q ∧ opair r ∧ unitClass1 (prodDiff q r)
        then (2/81:ℝ)*(1-C1) else 0)=243*((2/81:ℝ)*(1-C1)) := by
    rw [←Fintype.sum_prod_type (f:=fun qr : Pair×Pair=>
      if opair qr.1 ∧ opair qr.2 ∧ unitClass1 (prodDiff qr.1 qr.2) then (2/81:ℝ)*(1-C1) else 0)]
    rw [←sum_filter,sum_const,class1_count]
    norm_num [nsmul_eq_mul]
  have h₂ : (∑ q : Pair, ∑ r : Pair, if opair q ∧ opair r ∧ unitClass2 (prodDiff q r)
        then (4/81:ℝ)*(1-C2) else 0)=243*((4/81:ℝ)*(1-C2)) := by
    rw [←Fintype.sum_prod_type (f:=fun qr : Pair×Pair=>
      if opair qr.1 ∧ opair qr.2 ∧ unitClass2 (prodDiff qr.1 qr.2) then (4/81:ℝ)*(1-C2) else 0)]
    rw [←sum_filter,sum_const,class2_count]
    norm_num [nsmul_eq_mul]
  rw [h₁,h₂]
  norm_num [nsmul_eq_mul]
  ring


theorem C1_half : (1/2:ℝ)<C1 := by
  unfold C1
  rw [←Real.cos_pi_div_three]
  exact Real.cos_lt_cos_of_nonneg_of_le_pi (by positivity) (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])

theorem C1_cubic : 4*C1^3-3*C1= -1/2 := by
  unfold C1
  have hh := Real.cos_three_mul (2*Real.pi/9)
  rw [show 3*(2*Real.pi/9)=Real.pi-Real.pi/3 by ring,Real.cos_pi_sub,Real.cos_pi_div_three] at hh
  linarith

theorem C1_gt_three_quarter : (3/4:ℝ)<C1 := by
  by_contra! h
  have hhalf := C1_half
  have hh := C1_cubic
  have hfactor : 0≤4*(C1^2+(3/4)*C1+9/16)-3 := by nlinarith [sq_nonneg (C1-1/2)]
  have hmul := mul_nonneg (sub_nonneg.mpr h) hfactor
  nlinarith

theorem C2_double : C2=2*C1^2-1 := by
  unfold C2 C1
  rw [show 4*Real.pi/9=2*(2*Real.pi/9) by ring,Real.cos_two_mul]

theorem cosine_strict : 1<C1+2*C2 := by
  have hh := C1_gt_three_quarter
  have hC2 : 1/8<C2 := by
    rw [C2_double]
    nlinarith
  linarith

theorem no_pair_law (P : Ω→Equiv.Perm Nine) (μ : Ω→ℝ) : ¬PairLaw P μ := by
  intro h
  have hlow := expected_score_lower P μ h
  have heq := expected_score_exact P μ h
  have hs := cosine_strict
  linarith

end
end CyclicNine

#print axioms CyclicNine.cost_sign
#print axioms CyclicNine.exponent_mul
#print axioms CyclicNine.cost_exponent
#print axioms CyclicNine.triple_exponent
#print axioms CyclicNine.triangle_cost
#print axioms CyclicNine.triCost_lower
#print axioms CyclicNine.pair_fiber_card
#print axioms CyclicNine.tri_partition_row
#print axioms CyclicNine.grid_lower
#print axioms CyclicNine.cellMap_injective
#print axioms CyclicNine.cell_labels
#print axioms CyclicNine.gridScore_eq_pairs
#print axioms CyclicNine.perm_score_grid
#print axioms CyclicNine.admissible_score
#print axioms CyclicNine.residue_pair_orient
#print axioms CyclicNine.oriented_ne
#print axioms CyclicNine.pair_cost_swap
#print axioms CyclicNine.nonunit_product_zero
#print axioms CyclicNine.forbidden_target
#print axioms CyclicNine.support_admissible
#print axioms CyclicNine.expected_score_lower
#print axioms CyclicNine.oriented_res_ne
#print axioms CyclicNine.output_sum
#print axioms CyclicNine.score_pair_eq
#print axioms CyclicNine.expected_score_target
#print axioms CyclicNine.cosine_class1
#print axioms CyclicNine.cosine_class2
#print axioms CyclicNine.expected_term
#print axioms CyclicNine.oriented_count
#print axioms CyclicNine.class1_inner
#print axioms CyclicNine.class2_inner
#print axioms CyclicNine.unit_class_count
#print axioms CyclicNine.class1_count
#print axioms CyclicNine.class2_count
#print axioms CyclicNine.expected_score_exact
#print axioms CyclicNine.C1_half
#print axioms CyclicNine.C1_cubic
#print axioms CyclicNine.C1_gt_three_quarter
#print axioms CyclicNine.C2_double
#print axioms CyclicNine.cosine_strict
#print axioms CyclicNine.no_pair_law
