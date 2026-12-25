import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace SquishyGrid
noncomputable section

inductive Step where
  | east
  | north
  deriving DecidableEq, Repr

abbrev Point := ℕ × ℕ
abbrev Edge := Point × Step

def advance (p : Point) (s : Step) : Point :=
  match s with
  | .east => (p.1+1,p.2)
  | .north => (p.1,p.2+1)

def endpoint (p : Point) (ss : List Step) : Point :=
  match ss with
  | [] => p
  | s::ss => endpoint (advance p s) ss

def edges (p : Point) (ss : List Step) : List Edge :=
  match ss with
  | [] => []
  | s::ss => (p,s)::edges (advance p s) ss

def cost (w : Edge → ℝ) (p : Point) (ss : List Step) : ℝ :=
  ((edges p ss).map w).sum

theorem endpoint_append (p : Point) (a b : List Step) :
    endpoint p (a++b) = endpoint (endpoint p a) b := by
  induction a generalizing p with
  | nil => rfl
  | cons s ss ih => exact ih (advance p s)

theorem edges_append (p : Point) (a b : List Step) :
    edges p (a++b) = edges p a ++ edges (endpoint p a) b := by
  induction a generalizing p with
  | nil => rfl
  | cons s ss ih => simp [edges,endpoint,ih]

theorem cost_append (w : Edge → ℝ) (p : Point) (a b : List Step) :
    cost w p (a++b) = cost w p a + cost w (endpoint p a) b := by
  simp [cost,edges_append,List.sum_append]

theorem endpoint_east (p : Point) (L : ℕ) :
    endpoint p (List.replicate L Step.east) = (p.1+L,p.2) := by
  induction L generalizing p with
  | zero => simp [endpoint]
  | succ L ih =>
    rw [List.replicate_succ,endpoint,ih]
    simp [advance]
    omega

theorem east_edges (p : Point) (L : ℕ) :
    edges p (List.replicate L Step.east) =
    (List.range L).map (fun i => ((p.1+i,p.2),Step.east)) := by
  induction L generalizing p with
  | zero => rfl
  | succ L ih =>
    rw [List.replicate_succ,edges,ih,List.range_succ_eq_map,List.map_cons,List.map_map]
    simp only [advance,Nat.add_zero,Function.comp_apply]
    congr 1
    apply List.map_congr_left
    intro j hj
    simp
    omega

def pathA (L : ℕ) : List Step := List.replicate L Step.east ++ [Step.north]
def pathB (L : ℕ) : List Step := Step.north :: List.replicate L Step.east

theorem blockA_endpoint (p : Point) (L : ℕ) :
    endpoint p (pathA L)=(p.1+L,p.2+1) := by
  rw [pathA,endpoint_append,endpoint_east]
  rfl

theorem blockB_endpoint (p : Point) (L : ℕ) :
    endpoint p (pathB L)=(p.1+L,p.2+1) := by
  rw [pathB,endpoint,endpoint_east]
  rfl

theorem blockA_length (L : ℕ) : (pathA L).length=L+1 := by simp [pathA]
theorem blockB_length (L : ℕ) : (pathB L).length=L+1 := by simp [pathB]

theorem blockA_edges (p : Point) (L : ℕ) :
    edges p (pathA L) =
      (List.range L).map (fun i => ((p.1+i,p.2),Step.east)) ++ [((p.1+L,p.2),Step.north)] := by
  rw [pathA,edges_append,east_edges,endpoint_east]
  rfl

theorem blockB_edges (p : Point) (L : ℕ) :
    edges p (pathB L) =
      (p,Step.north)::(List.range L).map (fun i => ((p.1+i,p.2+1),Step.east)) := by
  rw [pathB,edges,east_edges]
  rfl

theorem block_disjoint (p : Point) (L : ℕ) (hL : 0<L) :
    List.Disjoint (edges p (pathA L)) (edges p (pathB L)) := by
  intro e ha hb
  rw [blockA_edges,List.mem_append] at ha
  rw [blockB_edges,List.mem_cons] at hb
  rcases ha with ha|ha
  · obtain ⟨i,hi,rfl⟩ := List.mem_map.mp ha
    rcases hb with hb|hb
    · have h := congrArg Prod.snd hb
      contradiction
    · obtain ⟨j,hj,hh⟩ := List.mem_map.mp hb
      have h := congrArg (fun a : Edge => a.1.2) hh
      simp at h
  · simp only [List.mem_singleton] at ha
    subst e
    rcases hb with hb|hb
    · have h := congrArg (fun a : Edge => a.1.1) hb
      simp at h
      omega
    · obtain ⟨j,hj,hh⟩ := List.mem_map.mp hb
      have h := congrArg Prod.snd hh
      contradiction

def chosen (w : Edge → ℝ) (p : Point) (L : ℕ) : List Step :=
  if cost w p (pathA L) ≤ cost w p (pathB L) then pathA L else pathB L

theorem chosen_endpoint (w : Edge → ℝ) (p : Point) (L : ℕ) :
    endpoint p (chosen w p L)=(p.1+L,p.2+1) := by
  unfold chosen; split
  · exact blockA_endpoint p L
  · exact blockB_endpoint p L

theorem chosen_length (w : Edge → ℝ) (p : Point) (L : ℕ) :
    (chosen w p L).length=L+1 := by
  unfold chosen; split
  · exact blockA_length L
  · exact blockB_length L

theorem chosen_cost (w : Edge → ℝ) (p : Point) (L : ℕ) :
    cost w p (chosen w p L)=min (cost w p (pathA L)) (cost w p (pathB L)) := by
  unfold chosen
  split
  · rw [min_eq_left ‹_›]
  · rw [min_eq_right (le_of_not_ge ‹_›)]

def blocks (w : Edge → ℝ) (p : Point) (L : ℕ) : ℕ → List Step
  | 0 => []
  | k+1 => chosen w p L ++ blocks w (p.1+L,p.2+1) L k

def blockSum (w : Edge → ℝ) (p : Point) (L : ℕ) : ℕ → ℝ
  | 0 => 0
  | k+1 => min (cost w p (pathA L)) (cost w p (pathB L)) +
    blockSum w (p.1+L,p.2+1) L k

theorem blocks_endpoint (w : Edge → ℝ) (p : Point) (L k : ℕ) :
    endpoint p (blocks w p L k) = (p.1+k*L,p.2+k) := by
  induction k generalizing p with
  | zero => simp [blocks,endpoint]
  | succ k ih =>
    rw [blocks,endpoint_append,chosen_endpoint,ih]
    simp [Nat.succ_mul]
    omega

theorem blocks_length (w : Edge → ℝ) (p : Point) (L k : ℕ) :
    (blocks w p L k).length=k*(L+1) := by
  induction k generalizing p with
  | zero => simp [blocks]
  | succ k ih =>
    rw [blocks,List.length_append,chosen_length,ih,Nat.succ_mul]
    omega

theorem blocks_cost (w : Edge → ℝ) (p : Point) (L k : ℕ) :
    cost w p (blocks w p L k)=blockSum w p L k := by
  induction k generalizing p with
  | zero => rfl
  | succ k ih =>
    rw [blocks,cost_append,chosen_endpoint,chosen_cost,ih,blockSum]

/-- Explicit Manhattan-length path achieving the sum of the cheaper costs of
the two edge-disjoint candidates in each block. -/
theorem two_path_construction (w : Edge → ℝ) (p : Point) (L k : ℕ) :
    ∃ ss : List Step, endpoint p ss=(p.1+k*L,p.2+k) ∧
      ss.length=k*L+k ∧ cost w p ss=blockSum w p L k :=
  ⟨blocks w p L k, blocks_endpoint w p L k, by rw [blocks_length,Nat.mul_add,Nat.mul_one],
    blocks_cost w p L k⟩


theorem east_nodup (p : Point) (L : ℕ) :
    ((List.range L).map (fun i => ((p.1+i,p.2),Step.east))).Nodup := by
  apply List.Nodup.map _ List.nodup_range
  intro i j h
  have h1 := congrArg (fun a : Edge => a.1.1) h
  simp at h1
  exact h1

theorem blockA_nodup (p : Point) (L : ℕ) : (edges p (pathA L)).Nodup := by
  rw [blockA_edges,List.nodup_append]
  refine ⟨east_nodup p L, by simp,?_⟩
  intro a ha hb
  obtain ⟨i,hi,rfl⟩ := List.mem_map.mp ha
  simp at hb

theorem blockB_nodup (p : Point) (L : ℕ) : (edges p (pathB L)).Nodup := by
  rw [blockB_edges,List.nodup_cons]
  refine ⟨?_,east_nodup (p.1,p.2+1) L⟩
  intro h
  obtain ⟨i,hi,hh⟩ := List.mem_map.mp h
  have h := congrArg Prod.snd hh
  contradiction

open scoped BigOperators

def expect {Ω : Type*} (s : Finset Ω) (p : Ω → ℝ) (X : Ω → ℝ) : ℝ :=
  ∑ ω ∈ s, p ω * X ω

theorem expect_add {Ω : Type*} (s : Finset Ω) (p X Y : Ω → ℝ) :
    expect s p (fun ω => X ω+Y ω)=expect s p X+expect s p Y := by
  simp [expect,mul_add,Finset.sum_add_distrib]

theorem expect_smul {Ω : Type*} (s : Finset Ω) (p X : Ω → ℝ) (c : ℝ) :
    expect s p (fun ω => c*X ω)=c*expect s p X := by
  unfold expect
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro ω hω
  ring

theorem expect_sub {Ω : Type*} (s : Finset Ω) (p X Y : Ω → ℝ) :
    expect s p (fun ω => X ω-Y ω)=expect s p X-expect s p Y := by
  simp [expect,mul_sub,Finset.sum_sub_distrib]

theorem expect_mono {Ω : Type*} (s : Finset Ω) {p X Y : Ω → ℝ}
    (hp : ∀ ω ∈ s, 0≤p ω) (hXY : ∀ ω ∈ s, X ω≤Y ω) :
    expect s p X ≤ expect s p Y := by
  apply Finset.sum_le_sum
  intro ω hω
  exact mul_le_mul_of_nonneg_left (hXY ω hω) (hp ω hω)

theorem expect_nonneg {Ω : Type*} (s : Finset Ω) {p X : Ω → ℝ}
    (hp : ∀ ω ∈ s, 0≤p ω) (hx : ∀ ω ∈ s, 0≤X ω) :
    0≤expect s p X := by
  apply Finset.sum_nonneg
  intro ω hω
  exact mul_nonneg (hp ω hω) (hx ω hω)

theorem expect_abs_triangle {Ω : Type*} (s : Finset Ω) (p X : Ω → ℝ)
    (hp : ∀ ω ∈ s, 0≤p ω) :
    |expect s p X|≤expect s p (fun ω => |X ω|) := by
  unfold expect
  calc
    _ ≤ ∑ ω ∈ s, |p ω*X ω| := Finset.abs_sum_le_sum_abs _ _
    _ = _ := by
      apply Finset.sum_congr rfl
      intro ω hω
      rw [abs_mul,abs_of_nonneg (hp ω hω)]

theorem expect_min_identity {Ω : Type*} (s : Finset Ω) (p X Y : Ω → ℝ) :
    expect s p (fun ω => min (X ω) (Y ω)) =
      (expect s p X+expect s p Y-expect s p (fun ω => |X ω-Y ω|))/2 := by
  have h : (fun ω => min (X ω) (Y ω)) =
      (fun ω => (1/2:ℝ)*(X ω+Y ω-|X ω-Y ω|)) := by
    funext ω
    by_cases h : X ω≤Y ω
    · rw [min_eq_left h,abs_of_nonpos (sub_nonpos.mpr h)]; ring
    · rw [min_eq_right (le_of_not_ge h),abs_of_nonneg (sub_nonneg.mpr (le_of_not_ge h))]; ring
  rw [h,expect_smul,expect_sub,expect_add]
  ring

theorem expect_cauchy {Ω : Type*} (s : Finset Ω) (p X Y : Ω → ℝ)
    (hp : ∀ ω ∈ s, 0≤p ω) :
    (expect s p (fun ω => X ω*Y ω))^2 ≤
      expect s p (fun ω => (X ω)^2)*expect s p (fun ω => (Y ω)^2) := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq s (fun ω => √(p ω)*X ω) (fun ω => √(p ω)*Y ω)
  have he1 : (∑ ω ∈ s, (√(p ω)*X ω)*(√(p ω)*Y ω)) =
      expect s p (fun ω => X ω*Y ω) := by
    apply Finset.sum_congr rfl
    intro ω hω
    have hh := Real.sq_sqrt (hp ω hω)
    calc
      _ = (√(p ω))^2*(X ω*Y ω) := by ring
      _ = _ := by rw [hh]
  have he2 : (∑ ω ∈ s, (√(p ω)*X ω)^2) = expect s p (fun ω => (X ω)^2) := by
    apply Finset.sum_congr rfl
    intro ω hω
    rw [mul_pow,Real.sq_sqrt (hp ω hω)]
  have he3 : (∑ ω ∈ s, (√(p ω)*Y ω)^2) = expect s p (fun ω => (Y ω)^2) := by
    apply Finset.sum_congr rfl
    intro ω hω
    rw [mul_pow,Real.sq_sqrt (hp ω hω)]
  rw [he1,he2,he3] at h
  exact h

/-- For every finite weighted law, E|X|² E|X|⁴ ≥ (E|X|²)^3,
where the first factor is the square of E|X|. -/
theorem moment_lower {Ω : Type*} (s : Finset Ω) (p X : Ω → ℝ)
    (hp : ∀ ω ∈ s, 0≤p ω) :
    (expect s p (fun ω => |X ω| ^ 2))^3 ≤
      (expect s p (fun ω => |X ω|))^2 * expect s p (fun ω => |X ω| ^ 4) := by
  let E1 := expect s p (fun ω => |X ω|)
  let E2 := expect s p (fun ω => |X ω| ^ 2)
  let E3 := expect s p (fun ω => |X ω| ^ 3)
  let E4 := expect s p (fun ω => |X ω| ^ 4)
  have he1 : 0≤E1 := expect_nonneg s hp (fun ω _ => abs_nonneg _)
  have he2 : 0≤E2 := expect_nonneg s hp (fun ω _ => sq_nonneg _)
  have he4 : 0≤E4 := expect_nonneg s hp (fun ω _ => by positivity)
  have hA := expect_cauchy s p (fun ω => Real.sqrt (|X ω|)) (fun ω => Real.sqrt (|X ω|)* |X ω|) hp
  have hB := expect_cauchy s p (fun ω => |X ω|) (fun ω => |X ω| ^ 2) hp
  have heA : (fun ω => Real.sqrt (|X ω|)*(Real.sqrt (|X ω|)* |X ω|)) = (fun ω => |X ω| ^ 2) := by
    funext ω
    calc
      _ = (Real.sqrt (|X ω|))^2* |X ω| := by ring
      _ = _ := by rw [Real.sq_sqrt (abs_nonneg _)]; ring
  have heB : (fun ω => (Real.sqrt (|X ω|))^2) = (fun ω => |X ω|) := by
    funext ω; exact Real.sq_sqrt (abs_nonneg _)
  have heC : (fun ω => (Real.sqrt (|X ω|)* |X ω|)^2) = (fun ω => |X ω| ^ 3) := by
    funext ω; rw [mul_pow,Real.sq_sqrt (abs_nonneg _)]; ring
  rw [heA,heB,heC] at hA
  have heD : (fun ω => |X ω| * |X ω| ^ 2) = (fun ω => |X ω| ^ 3) := by funext ω; ring
  have heE : (fun ω => (|X ω| ^ 2)^2) = (fun ω => |X ω| ^ 4) := by funext ω; ring
  rw [heD,heE] at hB
  change E2^2≤E1*E3 at hA
  change E3^2≤E2*E4 at hB
  have h3 : 0≤E3 := expect_nonneg s hp (fun ω _ => by positivity)
  have hh : E2^4≤E1^2*E3^2 := by
    nlinarith [mul_nonneg (sub_nonneg.mpr hA) (add_nonneg (sq_nonneg E2) (mul_nonneg he1 h3))]
  have hh2 : E1^2*E3^2≤E1^2*(E2*E4) := mul_le_mul_of_nonneg_left hB (sq_nonneg E1)
  change E2^3≤E1^2*E4
  by_cases h0 : E2=0
  · rw [h0]; norm_num; exact mul_nonneg (sq_nonneg E1) he4
  · have hpos : 0<E2 := lt_of_le_of_ne he2 (Ne.symm h0)
    apply le_of_mul_le_mul_left _ hpos
    calc
      E2*E2^3 = E2^4 := by ring
      _ ≤ E1^2*(E2*E4) := hh.trans hh2
      _ = E2*(E1^2*E4) := by ring


/-- Finite conditional Jensen: the cell variable only has to satisfy the
exact weighted conditional mean equality on each cell; zero-mass cells
cause no problem. -/
theorem conditional_jensen {Ω C : Type*} [DecidableEq C] [Fintype C]
    (s : Finset Ω) (p X : Ω → ℝ) (cell : Ω → C) (Y : C → ℝ)
    (hp : ∀ ω ∈ s, 0≤p ω)
    (hc : ∀ c, expect (s.filter (fun ω => cell ω=c)) p X =
      (∑ ω ∈ s.filter (fun ω => cell ω=c), p ω)*Y c) :
    expect s p (fun ω => |Y (cell ω)|) ≤ expect s p (fun ω => |X ω|) := by
  unfold expect
  rw [← Finset.sum_fiberwise s cell (fun ω => p ω* |Y (cell ω)|),
    ← Finset.sum_fiberwise s cell (fun ω => p ω* |X ω|)]
  apply Finset.sum_le_sum
  intro c hc'
  calc
    _ = (∑ ω ∈ s.filter (fun ω => cell ω=c), p ω)* |Y c| := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro ω hω
      rw [(Finset.mem_filter.mp hω).2]
    _ = |expect (s.filter (fun ω => cell ω=c)) p X| := by
      have hm : 0≤∑ ω ∈ s.filter (fun ω => cell ω=c), p ω :=
        Finset.sum_nonneg (s:=s.filter (fun ω => cell ω=c)) (f:=p) (fun ω hω => hp ω (Finset.mem_filter.mp hω).1)
      rw [hc c,abs_mul,abs_of_nonneg hm]
    _ ≤ _ := expect_abs_triangle (s.filter (fun ω => cell ω=c)) p X (fun ω hω => hp ω (Finset.mem_filter.mp hω).1)

/-- Consequence of finite second and fourth moment bounds, with explicit
sqrt(N) constant. No normal convergence hypothesis. -/
theorem sqrt_moment_saving {Ω : Type*} (s : Finset Ω) (p X : Ω → ℝ)
    (hp : ∀ ω ∈ s, 0≤p ω) {a B N : ℝ} (ha : 0<a) (hB : 0<B) (hN : 0<N)
    (h2 : a*N≤expect s p (fun ω => |X ω| ^ 2))
    (h4 : expect s p (fun ω => |X ω| ^ 4)≤B*N^2) :
    Real.sqrt (a^3/B)*Real.sqrt N ≤ expect s p (fun ω => |X ω|) := by
  let E1 := expect s p (fun ω => |X ω|)
  let E2 := expect s p (fun ω => |X ω| ^ 2)
  let E4 := expect s p (fun ω => |X ω| ^ 4)
  have he1 : 0≤E1 := expect_nonneg s hp (fun ω _ => abs_nonneg _)
  have he2 : 0≤E2 := expect_nonneg s hp (fun ω _ => sq_nonneg _)
  have h1 : (a*N)^3≤E2^3 := pow_le_pow_left₀ (mul_nonneg ha.le hN.le) h2 3
  have h := moment_lower s p X hp
  change E2^3≤E1^2*E4 at h
  have hprod : E1^2*E4≤E1^2*(B*N^2) := mul_le_mul_of_nonneg_left h4 (sq_nonneg E1)
  have hh := h1.trans (h.trans hprod)
  have hh' : (B*N^2)*(a^3/B*N)≤(B*N^2)*E1^2 := by
    calc
      _ = (a*N)^3 := by field_simp <;> ring
      _ ≤ E1^2*(B*N^2) := hh
      _ = _ := by ring
  have hs : a^3/B*N≤E1^2 := le_of_mul_le_mul_left hh' (by positivity)
  have hsq : (Real.sqrt (a^3/B)*Real.sqrt N)^2=a^3/B*N := by
    rw [mul_pow,Real.sq_sqrt (by positivity),Real.sq_sqrt hN.le]
  have hp' : 0≤Real.sqrt (a^3/B)*Real.sqrt N := by positivity
  change Real.sqrt (a^3/B)*Real.sqrt N≤E1
  nlinarith

/-- For a finite distribution of edge-weight fields, expected concatenated
cost bound from the two block marginals. No independence across blocks. -/
theorem expected_block_bound {Ω : Type*} (s : Finset Ω) (p : Ω→ℝ)
    (w : Ω→Edge→ℝ) (L k : ℕ) (r : Point) (μ δ : ℝ)
    (hA : ∀ q : Point, expect s p (fun ω => cost (w ω) q (pathA L)) = ((L:ℝ)+1)*μ)
    (hB : ∀ q : Point, expect s p (fun ω => cost (w ω) q (pathB L)) = ((L:ℝ)+1)*μ)
    (hD : ∀ q : Point, δ ≤ expect s p (fun ω => |cost (w ω) q (pathA L)-cost (w ω) q (pathB L)|)) :
    expect s p (fun ω => cost (w ω) r (blocks (w ω) r L k)) ≤
      (k:ℝ)*(((L:ℝ)+1)*μ-δ/2) := by
  have he : (fun ω => cost (w ω) r (blocks (w ω) r L k)) =
      (fun ω => blockSum (w ω) r L k) := by funext ω; exact blocks_cost (w ω) r L k
  rw [he]
  induction k generalizing r with
  | zero => simp [blockSum, expect]
  | succ k ih =>
    have hsplit : (fun ω => blockSum (w ω) r L (k+1)) =
      (fun ω => min (cost (w ω) r (pathA L)) (cost (w ω) r (pathB L)) +
        blockSum (w ω) (r.1+L,r.2+1) L k) := rfl
    rw [hsplit,expect_add,expect_min_identity,hA r,hB r,Nat.cast_succ]
    have h := ih (r.1+L,r.2+1) (by funext ω; exact blocks_cost (w ω) (r.1+L,r.2+1) L k)
    linarith [hD r]

/-- Exact finite-expectation version of the source saving inequality. -/
theorem expected_square_root_saving {Ω : Type*} (s : Finset Ω) (p : Ω→ℝ)
    (w : Ω→Edge→ℝ) (L k : ℕ) (r : Point) (μ b : ℝ)
    (hb : 0≤b) (hlarge : μ≤b/4*Real.sqrt (L:ℝ))
    (hA : ∀ q : Point, expect s p (fun ω => cost (w ω) q (pathA L)) = ((L:ℝ)+1)*μ)
    (hB : ∀ q : Point, expect s p (fun ω => cost (w ω) q (pathB L)) = ((L:ℝ)+1)*μ)
    (hD : ∀ q : Point, b*Real.sqrt ((L:ℝ)+1) ≤
       expect s p (fun ω => |cost (w ω) q (pathA L)-cost (w ω) q (pathB L)|)) :
    expect s p (fun ω => cost (w ω) r (blocks (w ω) r L k)) ≤
      (k:ℝ)*((L:ℝ)*μ-b/4*Real.sqrt (L:ℝ)) := by
  have h := expected_block_bound s p w L k r μ (b*Real.sqrt ((L:ℝ)+1)) hA hB hD
  have hs : Real.sqrt (L:ℝ)≤Real.sqrt ((L:ℝ)+1) := Real.sqrt_le_sqrt (by linarith)
  have hs' := mul_le_mul_of_nonneg_left hs hb
  have hh : ((L:ℝ)+1)*μ-(b*Real.sqrt ((L:ℝ)+1))/2 ≤
      (L:ℝ)*μ-b/4*Real.sqrt (L:ℝ) := by nlinarith
  exact h.trans (mul_le_mul_of_nonneg_left hh (by positivity))


/-- Exact finite product law of independent symmetric ternary steps,
P(+1)=P(-1)=r/2, P(0)=1-r. Repeated atoms are retained, representing
the separate elementary outcomes, not coalesced. -/
def lawStep (r : ℝ) (xs : List (ℝ×ℝ)) : List (ℝ×ℝ) :=
  xs.map (fun a => (a.1+1,a.2*r/2)) ++
  xs.map (fun a => (a.1-1,a.2*r/2)) ++
  xs.map (fun a => (a.1,a.2*(1-r)))

def ternaryLaw (r : ℝ) : ℕ → List (ℝ×ℝ)
  | 0 => [(0,1)]
  | n+1 => lawStep r (ternaryLaw r n)

def moment (xs : List (ℝ×ℝ)) (j : ℕ) : ℝ :=
  (xs.map (fun a => a.2*a.1^j)).sum

theorem moment0_step (r : ℝ) (xs : List (ℝ×ℝ)) :
    moment (lawStep r xs) 0=moment xs 0 := by
  induction xs with
  | nil => simp [moment,lawStep]
  | cons a xs ih =>
    simp only [moment,lawStep,List.map_cons,List.map_append,List.sum_append,List.sum_cons,Prod.snd] at *
    simp only [pow_zero,mul_one] at *
    linarith

theorem moment2_step (r : ℝ) (xs : List (ℝ×ℝ)) :
    moment (lawStep r xs) 2=moment xs 2+r*moment xs 0 := by
  induction xs with
  | nil => simp [moment,lawStep]
  | cons a xs ih =>
    simp only [moment,lawStep,List.map_cons,List.map_append,List.sum_append,List.sum_cons,Prod.snd,Prod.fst] at *
    simp only [pow_zero,mul_one] at *
    linarith [show a.2*r/2*(a.1+1)^2+a.2*r/2*(a.1-1)^2+a.2*(1-r)*a.1^2 =
      a.2*a.1^2+r*a.2 by ring]

theorem moment4_step (r : ℝ) (xs : List (ℝ×ℝ)) :
    moment (lawStep r xs) 4=moment xs 4+6*r*moment xs 2+r*moment xs 0 := by
  induction xs with
  | nil => simp [moment,lawStep]
  | cons a xs ih =>
    simp only [moment,lawStep,List.map_cons,List.map_append,List.sum_append,List.sum_cons,Prod.snd,Prod.fst] at *
    simp only [pow_zero,mul_one] at *
    linarith [show a.2*r/2*(a.1+1)^4+a.2*r/2*(a.1-1)^4+a.2*(1-r)*a.1^4 =
      a.2*a.1^4+6*r*(a.2*a.1^2)+r*a.2 by ring]

theorem ternary_nonneg (r : ℝ) (hr : 0≤r) (hr1 : r≤1) (n : ℕ) :
    ∀ a ∈ ternaryLaw r n, 0≤a.2 := by
  induction n with
  | zero => intro a ha; simp [ternaryLaw] at ha; subst a; norm_num
  | succ n ih =>
    intro a ha
    rw [ternaryLaw,lawStep,List.mem_append,List.mem_append] at ha
    rcases ha with (ha|ha)|ha
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
      exact div_nonneg (mul_nonneg (ih x hx) hr) (by norm_num)
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
      exact div_nonneg (mul_nonneg (ih x hx) hr) (by norm_num)
    · obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
      exact mul_nonneg (ih x hx) (sub_nonneg.mpr hr1)

theorem ternary_mass (r : ℝ) (n : ℕ) : moment (ternaryLaw r n) 0=1 := by
  induction n with
  | zero => simp [moment,ternaryLaw]
  | succ n ih => rw [ternaryLaw,moment0_step,ih]

theorem ternary_second (r : ℝ) (n : ℕ) : moment (ternaryLaw r n) 2=(n:ℝ)*r := by
  induction n with
  | zero => simp [moment,ternaryLaw]
  | succ n ih =>
    rw [ternaryLaw,moment2_step,ternary_mass,ih,Nat.cast_succ]
    ring

theorem ternary_fourth (r : ℝ) (n : ℕ) :
    moment (ternaryLaw r n) 4=(n:ℝ)*r+3*(n:ℝ)*((n:ℝ)-1)*r^2 := by
  induction n with
  | zero => simp [moment,ternaryLaw]
  | succ n ih =>
    rw [ternaryLaw,moment4_step,ternary_mass,ternary_second,ih,Nat.cast_succ]
    ring

theorem list_expect_eq (xs : List (ℝ×ℝ)) (g : ℝ→ℝ) :
    expect (Finset.univ : Finset (Fin xs.length)) (fun i => (xs.get i).2)
      (fun i => g (xs.get i).1) = (xs.map (fun a => a.2*g a.1)).sum := by
  unfold expect
  rw [← List.sum_ofFn]
  have h := congrArg (List.map (fun a : ℝ×ℝ => a.2*g a.1)) (List.ofFn_get xs)
  rw [List.map_ofFn] at h
  exact congrArg List.sum h

theorem ternary_abs_lower {r : ℝ} (hr : 0<r) (hr1 : r≤1) {n : ℕ} (hn : 0<n) :
    Real.sqrt (r^3/(r+3*r^2))*Real.sqrt (n:ℝ) ≤
      ((ternaryLaw r n).map (fun a => a.2* |a.1|)).sum := by
  let xs := ternaryLaw r n
  let p : Fin xs.length → ℝ := fun i => (xs.get i).2
  let X : Fin xs.length → ℝ := fun i => (xs.get i).1
  have hp : ∀ i ∈ (Finset.univ : Finset (Fin xs.length)), 0≤p i :=
    fun i _ => ternary_nonneg r hr.le hr1 n (xs.get i) (xs.get_mem i)
  have hN : 0<(n:ℝ) := by exact_mod_cast hn
  have hB : 0<r+3*r^2 := by positivity
  have hE2 : expect (Finset.univ : Finset (Fin xs.length)) p (fun i => |X i| ^ 2) = (n:ℝ)*r := by
    unfold p X
    rw [list_expect_eq xs (fun x => |x|^2)]
    have h : (fun a : ℝ×ℝ => a.2* |a.1| ^ 2) = (fun a => a.2*a.1^2) := by funext a; rw [sq_abs]
    rw [h]
    exact ternary_second r n
  have hE4 : expect (Finset.univ : Finset (Fin xs.length)) p (fun i => |X i| ^ 4) = (n:ℝ)*r+3*(n:ℝ)*((n:ℝ)-1)*r^2 := by
    unfold p X
    rw [list_expect_eq xs (fun x => |x|^4)]
    have h : (fun a : ℝ×ℝ => a.2* |a.1| ^ 4) = (fun a => a.2*a.1^4) := by
      funext a
      have hh : |a.1| ^ 4=a.1^4 := by rw [show (4:ℕ)=2*2 by norm_num,pow_mul,pow_mul,sq_abs]
      rw [hh]
    rw [h]
    exact ternary_fourth r n
  have h4 : expect (Finset.univ : Finset (Fin xs.length)) p (fun i => |X i| ^ 4) ≤ (r+3*r^2)*(n:ℝ)^2 := by
    rw [hE4]
    have hn1 : (1:ℝ)≤n := by exact_mod_cast hn
    nlinarith [mul_nonneg hr.le (mul_nonneg hN.le (sub_nonneg.mpr hn1)), mul_nonneg (sq_nonneg r) hN.le]
  have h := sqrt_moment_saving _ p X hp hr hB hN (by rw [hE2]; ring_nf; exact le_rfl) h4
  unfold p X at h
  rw [list_expect_eq xs (fun x => |x|)] at h
  exact h

/-- Uncoalesced product of two independent Bernoulli(p) variables,
retaining the four ordered outcomes (1,0),(0,1),(1,1),(0,0). -/
def bernoulliDiffStep (p : ℝ) (xs : List (ℝ×ℝ)) : List (ℝ×ℝ) :=
  xs.map (fun a => (a.1+1,a.2*p*(1-p))) ++
  xs.map (fun a => (a.1-1,a.2*(1-p)*p)) ++
  xs.map (fun a => (a.1,a.2*p*p)) ++
  xs.map (fun a => (a.1,a.2*(1-p)*(1-p)))

def bernoulliDiffLaw (p : ℝ) : ℕ → List (ℝ×ℝ)
  | 0 => [(0,1)]
  | n+1 => bernoulliDiffStep p (bernoulliDiffLaw p n)

def weighted (xs : List (ℝ×ℝ)) (g : ℝ→ℝ) : ℝ := (xs.map (fun a => a.2*g a.1)).sum

theorem bernoulli_step_eq (p : ℝ) (xs : List (ℝ×ℝ)) (g : ℝ→ℝ) :
    weighted (bernoulliDiffStep p xs) g = weighted (lawStep (2*p*(1-p)) xs) g := by
  induction xs with
  | nil => simp [weighted,bernoulliDiffStep,lawStep]
  | cons a xs ih =>
    simp only [weighted,bernoulliDiffStep,lawStep,List.map_cons,List.map_append,List.sum_append,List.sum_cons,Prod.snd,Prod.fst] at *
    linarith [show a.2*p*(1-p)*g (a.1+1)+a.2*(1-p)*p*g (a.1-1)+
      a.2*p*p*g a.1+a.2*(1-p)*(1-p)*g a.1 =
      a.2*(2*p*(1-p))/2*g (a.1+1)+a.2*(2*p*(1-p))/2*g (a.1-1)+
      a.2*(1-2*p*(1-p))*g a.1 by ring]

theorem weighted_step (r : ℝ) (xs : List (ℝ×ℝ)) (g : ℝ→ℝ) :
    weighted (lawStep r xs) g =
    (r/2)*weighted xs (fun x => g (x+1)) +
    (r/2)*weighted xs (fun x => g (x-1)) +
    (1-r)*weighted xs g := by
  induction xs with
  | nil => simp [weighted,lawStep]
  | cons a xs ih =>
    simp only [weighted,lawStep,List.map_cons,List.map_append,List.sum_append,List.sum_cons,Prod.snd,Prod.fst] at *
    linarith [show a.2*r/2*g (a.1+1)+a.2*r/2*g (a.1-1)+a.2*(1-r)*g a.1 =
      r/2*(a.2*g (a.1+1))+r/2*(a.2*g (a.1-1))+(1-r)*(a.2*g a.1) by ring]

/-- For every observable, the explicit independent Bernoulli-pair product
law agrees with the ternary coalesced law of its sum. -/
theorem bernoulli_law_eq (p : ℝ) (n : ℕ) (g : ℝ→ℝ) :
    weighted (bernoulliDiffLaw p n) g = weighted (ternaryLaw (2*p*(1-p)) n) g := by
  induction n generalizing g with
  | zero => rfl
  | succ n ih =>
    rw [bernoulliDiffLaw,bernoulli_step_eq,ternaryLaw,weighted_step,weighted_step,ih,ih,ih]

theorem bernoulli_difference_abs_lower {p : ℝ} (hp : 0<p) (hp1 : p<1) {n : ℕ} (hn : 0<n) :
    let r := 2*p*(1-p)
    Real.sqrt (r^3/(r+3*r^2))*Real.sqrt (n:ℝ) ≤ weighted (bernoulliDiffLaw p n) abs := by
  intro r
  have hr : 0<r := by dsimp [r]; exact mul_pos (mul_pos (by norm_num) hp) (sub_pos.mpr hp1)
  have hr1 : r≤1 := by dsimp [r]; nlinarith [sq_nonneg (p-1/2)]
  rw [bernoulli_law_eq]
  exact ternary_abs_lower hr hr1 hn

#print axioms bernoulli_difference_abs_lower
#print axioms bernoulli_law_eq
#print axioms ternary_abs_lower
#print axioms ternary_mass
#print axioms ternary_second
#print axioms ternary_fourth
#print axioms two_path_construction
#print axioms block_disjoint
#print axioms blockA_nodup
#print axioms blockB_nodup
#print axioms moment_lower
#print axioms conditional_jensen
#print axioms sqrt_moment_saving
#print axioms expected_square_root_saving
end
end SquishyGrid
