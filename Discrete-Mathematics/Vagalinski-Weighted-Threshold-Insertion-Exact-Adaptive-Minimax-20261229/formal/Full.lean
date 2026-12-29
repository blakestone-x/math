import Mathlib.Tactic
namespace ThresholdSix
abbrev Cap := Option ℕ
def cmin : Cap → Cap → Cap
| none,b => b
| a,none => a
| some a,some b => some (min a b)
def cmax : Cap → Cap → Cap
| none,_ => none
| _,none => none
| some a,some b => some (max a b)
def cadd : Cap → Cap → Cap
| some a,some b => some (a+b)
| _,_ => none
def base (mix : Bool) (m : ℕ) : Cap :=
 if m=0 then none else if mix then some (240/m) else
 some (60*(m+1)/((m+1)^2/4))
def adaptive (mix : Bool) : ℕ → ℕ → ℕ → Cap
| 0,_,_ => none
| f+1,m,k =>
 if m ≤ k then none else if k=0 then base mix m else
 (List.range m).foldl (fun best l =>
  let r := m-1-l
  let child := cmin (adaptive mix f l (k-1)) (adaptive mix f r (k-1))
  let inner := (List.range (k-1)).foldl (fun c a =>
    cmin c (cadd (adaptive mix f l a) (adaptive mix f r (k-2-a)))) child
  cmax best inner) (some 0)
def oneRound (mix : Bool) (m k : ℕ) : Cap :=
  if m ≤ k then none else base mix ((m-k+k)/(k+1))
def parts : ℕ → ℕ → List (List ℕ)
| 0,total => if total=0 then [[]] else []
| len+1,total => (List.range (total+1)).flatMap (fun m => (parts len (total-m)).map (fun tail=>m::tail))
def legal (ms qs : List ℕ) : Bool :=
  (ms.zip qs).all (fun p => p.2 ≤ p.1)
def budgetCost (mix : Bool) (ms qs : List ℕ) : Cap :=
  (ms.zip qs).foldl (fun c p => if p.2=0 then c else cadd c (oneRound mix p.1 (p.2-1))) (some 0)
def twoBatch (mix : Bool) (ms : List ℕ) (b : ℕ) : Cap :=
  ((parts ms.length (b+1)).filter (legal ms)).foldl (fun c qs=>cmin c (budgetCost mix ms qs)) none
def twoRound (mix : Bool) (m k : ℕ) : Cap :=
  (List.range (k+1)).foldl (fun c r =>
    (parts (r+1) (m-r)).foldl (fun d ms => cmax d (twoBatch mix ms (k-r))) c) (some 0)
theorem six_det : adaptive false 7 6 3 = some 180 := by decide
theorem six_mix : adaptive true 7 6 3 = some 320 := by decide
theorem two_det : twoRound false 6 3 = some 120 := by decide
theorem two_mix : twoRound true 6 3 = some 240 := by decide
theorem parts_complete (len total : ℕ) (xs : List ℕ) :
  xs ∈ parts len total ↔ xs.length=len ∧ xs.sum=total := by
  induction len generalizing total xs with
  | zero =>
    cases xs <;> simp [parts,eq_comm]
  | succ len ih =>
    cases xs with
    | nil => simp [parts]
    | cons x xs =>
      simp only [parts,List.mem_flatMap,List.mem_range,List.mem_map,List.cons.injEq,
        List.length_cons,Nat.succ.injEq,List.sum_cons]
      constructor
      · rintro ⟨m,hm,ys,hy,hyx,hys⟩
        subst m
        subst ys
        obtain ⟨hl,hs⟩ := (ih _ _).mp hy
        exact ⟨hl,by omega⟩
      · rintro ⟨hl,hs⟩
        exact ⟨x,by omega,xs,(ih _ _).mpr ⟨hl,by omega⟩,rfl,rfl⟩
theorem base_scaled_det (m : ℕ) (hm : 0<m) (hm6 : m≤6) :
  ∃ c : ℕ, base false m=some c ∧ (c:ℚ)/60 = (m+1:ℕ)/(((m+1)^2/4:ℕ):ℚ) := by
  interval_cases m <;> norm_num [base]
theorem base_scaled_mix (m : ℕ) (hm : 0<m) (hm6 : m≤6) :
  ∃ c : ℕ, base true m=some c ∧ (c:ℚ)/60 = 4/(m:ℚ) := by
  interval_cases m <;> norm_num [base]
theorem adaptive_rows_det :
  ((List.range 7).map fun m => (List.range 4).map fun k => adaptive false 7 m k) =
  [[none,none,none,none],
   [some 120,none,none,none],
   [some 90,some 120,none,none],
   [some 60,some 120,some 240,none],
   [some 50,some 90,some 120,some 240],
   [some 40,some 90,some 120,some 240],
   [some 35,some 60,some 120,some 180]] := by decide
theorem adaptive_rows_mix :
  ((List.range 7).map fun m => (List.range 4).map fun k => adaptive true 7 m k) =
  [[none,none,none,none],
   [some 240,none,none,none],
   [some 120,some 240,none,none],
   [some 80,some 240,some 480,none],
   [some 60,some 120,some 240,some 480],
   [some 48,some 120,some 240,some 480],
   [some 40,some 80,some 200,some 320]] := by decide
theorem two_round_rows_det :
  ((List.range 4).map fun r => ((parts (r+1) (6-r)).map fun ms => twoBatch false ms (3-r)).foldl cmax (some 0)) =
  [some 120,some 120,some 120,some 120] := by decide
theorem two_round_rows_mix :
  ((List.range 4).map fun r => ((parts (r+1) (6-r)).map fun ms => twoBatch true ms (3-r)).foldl cmax (some 0)) =
  [some 240,some 240,some 240,some 240] := by decide
theorem det_regret_gap : (60:ℚ)/180=1/3 ∧ (60:ℚ)/120=1/2 ∧ (60:ℚ)/180 < (60:ℚ)/120 := by norm_num
theorem mix_regret_gap : (60:ℚ)/320=3/16 ∧ (60:ℚ)/240=1/4 ∧ (60:ℚ)/320 < (60:ℚ)/240 := by norm_num
theorem cover_criterion (A B : ℕ → ℝ) (k : ℕ) (w : ℝ)
  (hA : Monotone A) (hB : Monotone B) (hAn : ∀ i, 0≤A i) (hBn : ∀ i, 0≤B i) (hw : 0≤w) :
  (∀ x : ℝ, 0≤x → x≤w → ∃ i : ℕ, i≤k ∧ x≤A i ∧ w-x≤B (k-i)) ↔
  (w≤A k ∧ w≤B k ∧ ∀ i<k, w≤A i+B (k-i-1)) := by
  constructor
  · intro h
    obtain ⟨i,hi,hwi,_⟩ := h w hw le_rfl
    obtain ⟨j,hj,_,hwj⟩ := h 0 le_rfl hw
    refine ⟨hwi.trans (hA hi), ?_, ?_⟩
    · have hb := hB (show k-j≤k by omega)
      linarith
    · intro i hik
      by_contra! hgap
      let x := (A i+w-B (k-i-1))/2
      have hx0 : 0≤x := by dsimp [x]; linarith [hAn i]
      have hxw : x≤w := by dsimp [x]; linarith [hBn (k-i-1)]
      obtain ⟨l,hl,hal,hbl⟩ := h x hx0 hxw
      by_cases hli : l ≤ i
      · have h := hA hli
        dsimp [x] at hal
        linarith
      · have h := hB (show k-l≤k-i-1 by omega)
        dsimp [x] at hbl
        linarith
  · rintro ⟨hwa,hwb,hgap⟩ x hx0 hxw
    let P : ℕ → Prop := fun i => x≤A i
    have ex : ∃ i, P i := ⟨k,hxw.trans hwa⟩
    classical
    let i := Nat.find ex
    have hi : i≤k := Nat.find_min' ex (hxw.trans hwa)
    have hxi : x≤A i := Nat.find_spec ex
    refine ⟨i,hi,hxi,?_⟩
    by_cases hz : i=0
    · rw [hz,Nat.sub_zero]
      linarith
    · have hip : i-1<k := by omega
      have hn : ¬ P (i-1) := Nat.find_min ex (by omega)
      have hprev : A (i-1)<x := lt_of_not_ge hn
      have hg := hgap (i-1) hip
      have he : k-(i-1)-1=k-i := by omega
      rw [he] at hg
      linarith
theorem strict_width_allocation {I : Type*} (s : Finset I) (hs : s.Nonempty)
    (C : I → ℝ) (hC : ∀ i ∈ s, 0≤C i) (W : ℝ) :
    (∃ x : I → ℝ, (∀ i ∈ s, 0≤x i ∧ C i<x i) ∧ (∑ i ∈ s, x i)=W) ↔
    (∑ i ∈ s, C i)<W := by
  constructor
  · rintro ⟨x,hx,hSum⟩
    rw [← hSum]
    exact Finset.sum_lt_sum_of_nonempty hs (fun i hi => (hx i hi).2)
  · intro h
    have hc : (0:ℝ)<s.card := by exact_mod_cast hs.card_pos
    let e := (W-(∑ i ∈ s, C i))/(s.card:ℝ)
    have he : 0<e := div_pos (sub_pos.mpr h) hc
    refine ⟨fun i => C i+e, ?_, ?_⟩
    · intro i hi
      exact ⟨by linarith [hC i hi], by linarith⟩
    · rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul]
      dsimp [e]
      field_simp
      ring
end ThresholdSix

#print axioms ThresholdSix.six_det
#print axioms ThresholdSix.six_mix
#print axioms ThresholdSix.two_det
#print axioms ThresholdSix.two_mix
#print axioms ThresholdSix.parts_complete
#print axioms ThresholdSix.base_scaled_det
#print axioms ThresholdSix.base_scaled_mix
#print axioms ThresholdSix.adaptive_rows_det
#print axioms ThresholdSix.adaptive_rows_mix
#print axioms ThresholdSix.two_round_rows_det
#print axioms ThresholdSix.two_round_rows_mix
#print axioms ThresholdSix.det_regret_gap
#print axioms ThresholdSix.mix_regret_gap
#print axioms ThresholdSix.cover_criterion
#print axioms ThresholdSix.strict_width_allocation
