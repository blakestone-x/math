import Mathlib.Tactic

open scoped BigOperators
namespace TwoChannelBinary

def signed (a b : ℕ) : ℤ := (a:ℤ)-(b:ℤ)

def posCut (k : ℕ) (x : ℤ) : ℤ := if (k:ℤ)≤x then 1 else 0
def negCut (k : ℕ) (x : ℤ) : ℤ := if x≤-(k:ℤ) then -1 else 0

theorem posCut_mono (k : ℕ) : Monotone (posCut k) := by
  intro x y hxy
  unfold posCut
  split <;> split <;> omega

theorem negCut_mono (k : ℕ) : Monotone (negCut k) := by
  intro x y hxy
  unfold negCut
  split <;> split <;> omega

/-- Positive and negative threshold residuals lifted to the two source arcs.
    For sink arcs the order is reversed, as in the source paper. -/
def posA (k : ℕ) (x : ℤ) : ℕ := if (k:ℤ)≤x then 1 else 0
def negA (k : ℕ) (x : ℤ) : ℕ := if x≤-(k:ℤ) then 1 else 0

theorem posA_binary (k : ℕ) (x : ℤ) : posA k x≤1 := by unfold posA; split <;> omega
theorem negA_binary (k : ℕ) (x : ℤ) : negA k x≤1 := by unfold negA; split <;> omega

theorem posA_signed (k : ℕ) (x : ℤ) : signed (posA k x) 0=posCut k x := by
  unfold signed posA posCut
  split <;> simp_all

theorem negA_signed (k : ℕ) (x : ℤ) : signed 0 (negA k x)=negCut k x := by
  unfold signed negA negCut
  split <;> simp_all

theorem route_signed (a b c d : ℕ) :
    a+c≤b+d ↔ signed a b≤signed d c := by
  unfold signed; omega

theorem reverse_route_signed (a b c d : ℕ) :
    b+d≤a+c ↔ signed d c≤signed a b := by
  unfold signed; omega

theorem pos_route (k : ℕ) (x y : ℤ) (h : x≤y) :
    posA k x+0≤0+posA k y := by
  have hh := posCut_mono k h
  have ha := (route_signed (posA k x) 0 0 (posA k y)).2 (by rwa [posA_signed,posA_signed])
  exact ha

theorem neg_route (k : ℕ) (x y : ℤ) (h : x≤y) :
    0+negA k y≤negA k x+0 := by
  have hh := negCut_mono k h
  exact (route_signed 0 (negA k x) (negA k y) 0).2 (by rwa [negA_signed,negA_signed])

theorem pos_route_reverse (k : ℕ) (x y : ℤ) (h : y≤x) :
    0+posA k y≤posA k x+0 := by
  simpa using pos_route k y x h

theorem neg_route_reverse (k : ℕ) (x y : ℤ) (h : y≤x) :
    negA k x+0≤0+negA k y := by
  simpa using neg_route k y x h

theorem positive_threshold_count (N t : ℕ) (ht : t≤N) :
    (∑ k ∈ Finset.range N, (if k+1≤t then 1 else 0 : ℕ))=t := by
  induction N with
  | zero => simp_all
  | succ N ih =>
    rw [Finset.sum_range_succ]
    by_cases h : t≤N
    · rw [ih h,if_neg (by omega),add_zero]
    · have hh : t=N+1 := by omega
      subst t
      have hsum : (∑ k ∈ Finset.range N, (if k+1≤N+1 then 1 else 0 : ℕ))=N := by
        calc
          _ = ∑ k ∈ Finset.range N, (1:ℕ) := by
            apply Finset.sum_congr rfl
            intro k hk
            rw [if_pos (by have := Finset.mem_range.mp hk; omega)]
          _ = N := by simp
      rw [hsum,if_pos le_rfl]

theorem posA_diff (N a b : ℕ) (hN : a≤N) :
    (∑ k ∈ Finset.range N, posA (k+1) (signed a b))=a-b := by
  unfold posA signed
  have hx : ∀ k, ((k+1:ℕ):ℤ)≤(a:ℤ)-(b:ℤ) ↔ k+1≤a-b := by intro k; omega
  have hsum : (∑ k ∈ Finset.range N, (if ((k+1:ℕ):ℤ)≤(a:ℤ)-(b:ℤ) then 1 else 0 : ℕ))=
      ∑ k ∈ Finset.range N, (if k+1≤a-b then 1 else 0 : ℕ) := by
    apply Finset.sum_congr rfl
    intro k _
    simp only [hx k]
  rw [hsum,positive_threshold_count N (a-b) (by omega)]

theorem negA_diff (N a b : ℕ) (hN : b≤N) :
    (∑ k ∈ Finset.range N, negA (k+1) (signed a b))=b-a := by
  unfold negA signed
  have hx : ∀ k, (a:ℤ)-(b:ℤ)≤-((k+1:ℕ):ℤ) ↔ k+1≤b-a := by intro k; omega
  have hsum : (∑ k ∈ Finset.range N, (if (a:ℤ)-(b:ℤ)≤-((k+1:ℕ):ℤ) then 1 else 0 : ℕ))=
      ∑ k ∈ Finset.range N, (if k+1≤b-a then 1 else 0 : ℕ) := by
    apply Finset.sum_congr rfl
    intro k _
    simp only [hx k]
  rw [hsum,positive_threshold_count N (b-a) (by omega)]

theorem reconstruct_A (N a b : ℕ) (hN : a≤N) :
    a=min a b+∑ k ∈ Finset.range N, posA (k+1) (signed a b) := by
  rw [posA_diff N a b hN]
  omega

theorem reconstruct_B (N a b : ℕ) (hN : b≤N) :
    b=min a b+∑ k ∈ Finset.range N, negA (k+1) (signed a b) := by
  rw [negA_diff N a b hN]
  omega

/-- Literal double-source and double-sink connector pairs. -/
structure Lengths (S U : Type*) where
  a : S → ℕ
  b : S → ℕ
  c : U → ℕ
  d : U → ℕ

variable {S U : Type*}

def Admissible (P Q : S → U → Prop) (w : Lengths S U) : Prop :=
  (∀ s t, P s t → w.a s+w.c t≤w.b s+w.d t) ∧
  (∀ s t, Q s t → w.b s+w.d t≤w.a s+w.c t)

def Binary (w : Lengths S U) : Prop :=
  (∀ s, w.a s≤1 ∧ w.b s≤1) ∧ (∀ t, w.c t≤1 ∧ w.d t≤1)

def posLayer (k : ℕ) (w : Lengths S U) : Lengths S U :=
  ⟨fun s => posA k (signed (w.a s) (w.b s)),fun _ => 0,
   fun _ => 0,fun t => posA k (signed (w.d t) (w.c t))⟩

def negLayer (k : ℕ) (w : Lengths S U) : Lengths S U :=
  ⟨fun _ => 0,fun s => negA k (signed (w.a s) (w.b s)),
   fun t => negA k (signed (w.d t) (w.c t)),fun _ => 0⟩

theorem posLayer_binary (k : ℕ) (w : Lengths S U) : Binary (posLayer k w) := by
  exact ⟨fun s => ⟨posA_binary _ _,by simp [posLayer]⟩,fun t => ⟨by simp [posLayer],posA_binary _ _⟩⟩

theorem negLayer_binary (k : ℕ) (w : Lengths S U) : Binary (negLayer k w) := by
  exact ⟨fun s => ⟨by simp [negLayer],negA_binary _ _⟩,fun t => ⟨negA_binary _ _,by simp [negLayer]⟩⟩

theorem posLayer_admissible (P Q : S → U → Prop) (k : ℕ) (w : Lengths S U)
    (h : Admissible P Q w) : Admissible P Q (posLayer k w) := by
  refine ⟨fun s t hp => ?_,fun s t hq => ?_⟩
  · exact pos_route k _ _ ((route_signed _ _ _ _).1 (h.1 s t hp))
  · exact pos_route_reverse k _ _ ((reverse_route_signed _ _ _ _).1 (h.2 s t hq))

theorem negLayer_admissible (P Q : S → U → Prop) (k : ℕ) (w : Lengths S U)
    (h : Admissible P Q w) : Admissible P Q (negLayer k w) := by
  refine ⟨fun s t hp => ?_,fun s t hq => ?_⟩
  · exact neg_route k _ _ ((route_signed _ _ _ _).1 (h.1 s t hp))
  · exact neg_route_reverse k _ _ ((reverse_route_signed _ _ _ _).1 (h.2 s t hq))

noncomputable def sourceShift [DecidableEq S] (s0 : S) : Lengths S U :=
  ⟨fun s => if s=s0 then 1 else 0,fun s => if s=s0 then 1 else 0,fun _ => 0,fun _ => 0⟩
noncomputable def sinkShift [DecidableEq U] (t0 : U) : Lengths S U :=
  ⟨fun _ => 0,fun _ => 0,fun t => if t=t0 then 1 else 0,fun t => if t=t0 then 1 else 0⟩

theorem sourceShift_ok [DecidableEq S] (P Q : S → U → Prop) (s0 : S) :
    Binary (sourceShift (U:=U) s0) ∧ Admissible P Q (sourceShift s0) := by
  refine ⟨⟨fun s => ?_,fun t => by simp [sourceShift]⟩,⟨fun s t _ => by simp [sourceShift],fun s t _ => by simp [sourceShift]⟩⟩
  by_cases h : s=s0 <;> simp [sourceShift,h]

theorem sinkShift_ok [DecidableEq U] (P Q : S → U → Prop) (t0 : U) :
    Binary (sinkShift (S:=S) t0) ∧ Admissible P Q (sinkShift t0) := by
  refine ⟨⟨fun s => by simp [sinkShift],fun t => ?_⟩,⟨fun s t _ => by simp [sinkShift],fun s t _ => by simp [sinkShift]⟩⟩
  by_cases h : t=t0 <;> simp [sinkShift,h]

/-- Each of the four coordinate arrays is recovered exactly from paired shifts
    and the two threshold families. -/
theorem connectors_reconstruct [Fintype S] [Fintype U] [DecidableEq S] [DecidableEq U]
    (w : Lengths S U) (N : ℕ)
    (hS : ∀ s, w.a s≤N ∧ w.b s≤N) (hU : ∀ t, w.c t≤N ∧ w.d t≤N) :
    (∀ s, w.a s=(∑ s0, min (w.a s0) (w.b s0)*(sourceShift (U:=U) s0).a s)+
      (∑ k ∈ Finset.range N, (posLayer (k+1) w).a s)) ∧
    (∀ s, w.b s=(∑ s0, min (w.a s0) (w.b s0)*(sourceShift (U:=U) s0).b s)+
      (∑ k ∈ Finset.range N, (negLayer (k+1) w).b s)) ∧
    (∀ t, w.c t=(∑ t0, min (w.c t0) (w.d t0)*(sinkShift (S:=S) t0).c t)+
      (∑ k ∈ Finset.range N, (negLayer (k+1) w).c t)) ∧
    (∀ t, w.d t=(∑ t0, min (w.c t0) (w.d t0)*(sinkShift (S:=S) t0).d t)+
      (∑ k ∈ Finset.range N, (posLayer (k+1) w).d t)) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro s
    simp [sourceShift,posLayer,mul_ite,Finset.sum_ite_eq]
    exact reconstruct_A N _ _ (hS s).1
  · intro s
    simp [sourceShift,negLayer,mul_ite,Finset.sum_ite_eq]
    exact reconstruct_B N _ _ (hS s).2
  · intro t
    simp [sinkShift,negLayer,mul_ite,Finset.sum_ite_eq,min_comm (w.c t) (w.d t)]
    exact reconstruct_B N _ _ (hU t).1
  · intro t
    simp [sinkShift,posLayer,mul_ite,Finset.sum_ite_eq,min_comm (w.c t) (w.d t)]
    exact reconstruct_A N _ _ (hU t).2

noncomputable def score [Fintype S] [Fintype U]
    (α β : S → ℝ) (γ δ : U → ℝ) (w : Lengths S U) : ℝ :=
  (∑ s, (α s*(w.a s:ℝ)+β s*(w.b s:ℝ)))+
    ∑ t, (γ t*(w.c t:ℝ)+δ t*(w.d t:ℝ))

theorem sourceShift_score [Fintype S] [Fintype U] [DecidableEq S]
    (α β : S → ℝ) (γ δ : U → ℝ) (s0 : S) :
    score α β γ δ (sourceShift s0)=α s0+β s0 := by
  simp [score,sourceShift,Finset.sum_add_distrib,mul_ite]

theorem sinkShift_score [Fintype S] [Fintype U] [DecidableEq U]
    (α β : S → ℝ) (γ δ : U → ℝ) (t0 : U) :
    score α β γ δ (sinkShift t0)=γ t0+δ t0 := by
  simp [score,sinkShift,Finset.sum_add_distrib,mul_ite]

theorem source_score_decomp [Fintype S] (α β : S → ℝ) (w : Lengths S U) (N : ℕ)
    (hS : ∀ s, w.a s≤N ∧ w.b s≤N) :
    (∑ s, (α s*(w.a s:ℝ)+β s*(w.b s:ℝ))) =
      (∑ s, (min (w.a s) (w.b s):ℝ)*(α s+β s))+
      (∑ k ∈ Finset.range N, ∑ s,
        (α s*(posA (k+1) (signed (w.a s) (w.b s)):ℝ)+
        β s*(negA (k+1) (signed (w.a s) (w.b s)):ℝ))) := by
  calc
    _ = ∑ s, ((min (w.a s) (w.b s):ℝ)*(α s+β s)+
        ∑ k ∈ Finset.range N,
          (α s*(posA (k+1) (signed (w.a s) (w.b s)):ℝ)+
          β s*(negA (k+1) (signed (w.a s) (w.b s)):ℝ))) := by
      apply Finset.sum_congr rfl
      intro s _
      have ha := congrArg (fun n : ℕ => (n:ℝ)) (reconstruct_A N (w.a s) (w.b s) (hS s).1)
      have hb := congrArg (fun n : ℕ => (n:ℝ)) (reconstruct_B N (w.a s) (w.b s) (hS s).2)
      push_cast at ha hb
      rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum]
      linear_combination α s * ha + β s * hb
    _ = _ := by
      rw [Finset.sum_add_distrib,Finset.sum_comm (s:=Finset.univ) (t:=Finset.range N)]

theorem sink_score_decomp [Fintype U] (γ δ : U → ℝ) (w : Lengths S U) (N : ℕ)
    (hU : ∀ t, w.c t≤N ∧ w.d t≤N) :
    (∑ t, (γ t*(w.c t:ℝ)+δ t*(w.d t:ℝ))) =
      (∑ t, (min (w.c t) (w.d t):ℝ)*(γ t+δ t))+
      (∑ k ∈ Finset.range N, ∑ t,
        (γ t*(negA (k+1) (signed (w.d t) (w.c t)):ℝ)+
        δ t*(posA (k+1) (signed (w.d t) (w.c t)):ℝ))) := by
  let w' : Lengths U S := ⟨w.d,w.c,w.b,w.a⟩
  have h := source_score_decomp δ γ w' N (fun t => ⟨(hU t).2,(hU t).1⟩)
  simpa [w',add_comm,min_comm] using h

theorem score_decomp [Fintype S] [Fintype U] (α β : S → ℝ) (γ δ : U → ℝ)
    (w : Lengths S U) (N : ℕ)
    (hS : ∀ s, w.a s≤N ∧ w.b s≤N) (hU : ∀ t, w.c t≤N ∧ w.d t≤N) :
    score α β γ δ w =
      (∑ s, (min (w.a s) (w.b s):ℝ)*(α s+β s))+
      (∑ t, (min (w.c t) (w.d t):ℝ)*(γ t+δ t))+
      ∑ k ∈ Finset.range N, (score α β γ δ (posLayer (k+1) w)+score α β γ δ (negLayer (k+1) w)) := by
  unfold score
  rw [source_score_decomp α β w N hS,sink_score_decomp γ δ w N hU]
  simp only [posLayer,negLayer,Nat.cast_zero,mul_zero,add_zero,zero_add,Finset.sum_add_distrib]
  ring

theorem exists_common_bound [Fintype S] [Fintype U] (w : Lengths S U) :
    ∃ N, (∀ s, w.a s≤N ∧ w.b s≤N) ∧ (∀ t, w.c t≤N ∧ w.d t≤N) := by
  classical
  let N := (∑ s, (w.a s+w.b s))+(∑ t, (w.c t+w.d t))
  refine ⟨N,fun s => ?_,fun t => ?_⟩
  · have h : w.a s+w.b s≤∑ s, (w.a s+w.b s) :=
      Finset.single_le_sum (f:=fun s => w.a s+w.b s) (fun s _ => Nat.zero_le _) (Finset.mem_univ s)
    dsimp [N]; omega
  · have h : w.c t+w.d t≤∑ t, (w.c t+w.d t) :=
      Finset.single_le_sum (f:=fun t => w.c t+w.d t) (fun t _ => Nat.zero_le _) (Finset.mem_univ t)
    dsimp [N]; omega

/-- Binary sufficiency for arbitrary real linear scores in the actual two-channel
    shortest-route chamber, including all weak ties. -/
theorem binary_sufficiency [Fintype S] [Fintype U]
    (P Q : S → U → Prop) (α β : S → ℝ) (γ δ : U → ℝ)
    (hbin : ∀ v : Lengths S U, Binary v → Admissible P Q v → 0≤score α β γ δ v)
    (w : Lengths S U) (hw : Admissible P Q w) :
    0≤score α β γ δ w := by
  classical
  obtain ⟨N,hS,hU⟩ := exists_common_bound w
  have hs (s : S) : 0≤α s+β s := by
    have h := hbin (sourceShift s) (sourceShift_ok P Q s).1 (sourceShift_ok P Q s).2
    rwa [sourceShift_score] at h
  have ht (t : U) : 0≤γ t+δ t := by
    have h := hbin (sinkShift t) (sinkShift_ok P Q t).1 (sinkShift_ok P Q t).2
    rwa [sinkShift_score] at h
  rw [score_decomp α β γ δ w N hS hU]
  apply add_nonneg (add_nonneg
    (Finset.sum_nonneg fun s _ => mul_nonneg (by positivity) (hs s))
    (Finset.sum_nonneg fun t _ => mul_nonneg (by positivity) (ht t)))
  apply Finset.sum_nonneg
  intro k _
  exact add_nonneg (hbin _ (posLayer_binary _ _) (posLayer_admissible P Q _ _ hw))
    (hbin _ (negLayer_binary _ _) (negLayer_admissible P Q _ _ hw))

theorem binary_violation [Fintype S] [Fintype U]
    (P Q : S → U → Prop) (α β : S → ℝ) (γ δ : U → ℝ)
    (w : Lengths S U) (hw : Admissible P Q w) (hneg : score α β γ δ w<0) :
    ∃ v : Lengths S U, Binary v ∧ Admissible P Q v ∧ score α β γ δ v<0 := by
  by_contra h
  push Not at h
  exact (not_lt_of_ge (binary_sufficiency P Q α β γ δ h w hw)) hneg

#print axioms posCut_mono
#print axioms negCut_mono
#print axioms posA_binary
#print axioms negA_binary
#print axioms posA_signed
#print axioms negA_signed
#print axioms route_signed
#print axioms reverse_route_signed
#print axioms pos_route
#print axioms neg_route
#print axioms pos_route_reverse
#print axioms neg_route_reverse
#print axioms positive_threshold_count
#print axioms posA_diff
#print axioms negA_diff
#print axioms reconstruct_A
#print axioms reconstruct_B
#print axioms posLayer_binary
#print axioms negLayer_binary
#print axioms posLayer_admissible
#print axioms negLayer_admissible
#print axioms sourceShift_ok
#print axioms sinkShift_ok
#print axioms connectors_reconstruct
#print axioms sourceShift_score
#print axioms sinkShift_score
#print axioms source_score_decomp
#print axioms sink_score_decomp
#print axioms score_decomp
#print axioms exists_common_bound
#print axioms binary_sufficiency
#print axioms binary_violation
end TwoChannelBinary
