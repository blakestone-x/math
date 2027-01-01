import PairMass
open scoped BigOperators
open Finset
namespace Erdos783
noncomputable section
theorem anchor_overlap (A : Finset ℕ) (N a : ℕ) (ha : a∈A) :
    (a:ℝ)⁻¹ * mass ((A.erase a).filter (fun b => a*b≤N)) ≤ pairMass A N := by
  unfold mass pairMass
  rw [mul_sum]
  let T := (A.erase a).filter (fun b => a*b≤N)
  have hf : (T.image fun b => ({a,b}:Finset ℕ)) ⊆
      (A.powersetCard 2).filter (fun S => (∏ c ∈ S,c)≤N) := by
    intro S hs
    obtain ⟨b,hb,rfl⟩ := mem_image.1 hs
    have hb' := mem_filter.1 hb
    have hbA := mem_erase.1 hb'.1
    have hab : a≠b := Ne.symm hbA.1
    apply mem_filter.2
    refine ⟨mem_powersetCard.2 ⟨insert_subset ha (singleton_subset_iff.2 hbA.2),by simp [hab]⟩,?_⟩
    rw [prod_insert (by simp [hab]),prod_singleton]
    exact hb'.2
  calc
    _ = ∑ S ∈ T.image (fun b => ({a,b}:Finset ℕ)), ((∏ c ∈ S,c:ℕ):ℝ)⁻¹ := by
      rw [sum_image]
      · apply sum_congr rfl
        intro b hb
        have hne := Ne.symm (mem_erase.1 (mem_filter.1 hb).1).1
        rw [prod_insert (by simp [hne]),prod_singleton,Nat.cast_mul,mul_inv_rev,mul_comm]
      · intro b hb c hc H
        have H' : b ∈ ({a,c}:Finset ℕ) := by
          change ({a,b}:Finset ℕ)={a,c} at H
          rw [←H]
          simp
        exact (mem_insert.1 H').resolve_left (mem_erase.1 (mem_filter.1 hb).1).1 |> mem_singleton.1
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg hf (fun _ _ _ => by positivity)
def small (A : Finset ℕ) (N : ℕ) : Finset ℕ := A.filter (fun a => a*a≤N)
def primeTail (A : Finset ℕ) (N : ℕ) : Finset ℕ := A.filter (fun a => Nat.Prime a ∧ N<a*a)
def largeComposite (A : Finset ℕ) (N : ℕ) : Finset ℕ :=
  A.filter (fun a => ¬Nat.Prime a ∧ N<a*a)
theorem small_pair (A : Finset ℕ) (N : ℕ) :
    ∀ a∈small A N, ∀ b∈small A N, a*b≤N := by
  intro a ha b hb
  have h1 := (mem_filter.1 ha).2
  have h2 := (mem_filter.1 hb).2
  rcases le_total a b with h|h
  · exact (Nat.mul_le_mul_right b h).trans h2
  · exact (Nat.mul_le_mul_left a h).trans h1
theorem mass_nonneg (A : Finset ℕ) : 0≤mass A := by unfold mass; positivity
theorem mass_mono (A B : Finset ℕ) (h : A⊆B) : mass A≤mass B := by
  unfold mass
  exact sum_le_sum_of_subset_of_nonneg h (fun _ _ _ => by positivity)
theorem mass_partition (A : Finset ℕ) (N : ℕ) :
    mass (A \ primeTail A N) = mass (small A N)+mass (largeComposite A N) := by
  have he : A \ primeTail A N = small A N ∪ largeComposite A N := by
    ext a
    simp only [small,primeTail,largeComposite,mem_sdiff,mem_filter,mem_union]
    by_cases h : a*a≤N
    · simp [h,not_lt_of_ge h]
    · simp [h,lt_of_not_ge h]
      tauto
  rw [he]
  unfold mass
  rw [sum_union]
  apply disjoint_left.2
  intro a h1 h2
  have h1' := (mem_filter.1 h1).2
  have h2' := (mem_filter.1 h2).2.2
  omega
theorem anchor_tail_mass (A : Finset ℕ) (N a : ℕ) (ha : a∈A) (hp:0<a) :
    mass A - (a:ℝ)⁻¹ ≤
      (a:ℝ)*pairMass A N + mass (A.filter (fun b => N<a*b)) := by
  have H := anchor_overlap A N a ha
  have h1 : mass ((A.erase a).filter (fun b => a*b≤N)) ≤ (a:ℝ)*pairMass A N := by
    apply (inv_mul_le_iff₀ (by exact_mod_cast hp)).1
    exact H
  have he : mass (A.erase a) = mass ((A.erase a).filter (fun b => a*b≤N))+
      mass ((A.erase a).filter (fun b => N<a*b)) := by
    unfold mass
    rw [← sum_filter_add_sum_filter_not (s:=A.erase a) (p:=fun b => a*b≤N)]
    simp only [not_le]
  have hf : mass (A.erase a) + (a:ℝ)⁻¹ = mass A := sum_erase_add _ _ ha
  have h2 := mass_mono ((A.erase a).filter (fun b => N<a*b)) (A.filter (fun b => N<a*b)) (by intro b hb; exact mem_filter.2 ⟨(mem_erase.1 (mem_filter.1 hb).1).2,(mem_filter.1 hb).2⟩)
  linarith
theorem finite_separation (A : Finset ℕ) (N : ℕ) (C B : ℝ)
    (h : ∀ a ∈ A, ∀ b ∈ A, a ≠ b → a.Coprime b)
    (hp : ∀ a∈A, 0<a) (hN : 0<N) (hC : mass A≤C) (hC3:C<3)
    (hB : mass (largeComposite A N)≤B) :
    let D := deficit A N C
    let E := 2*D/(1-C/3)
    (mass (A \ primeTail A N)≤2*Real.sqrt E+B ∧
      C-mass (primeTail A N)≤D+2*Real.sqrt E+B) ∨
    ∃ a∈small A N, Real.sqrt E < (a:ℝ)⁻¹ ∧
      mass A - (a:ℝ)⁻¹ ≤ (a:ℝ)*E + mass (A.filter (fun b => N<a*b)) ∧
      C-(a:ℝ)⁻¹ ≤ D+(a:ℝ)*E+mass (A.filter (fun b => N<a*b)) := by
  dsimp only
  let D := deficit A N C
  let E := 2*D/(1-C/3)
  change (mass (A \ primeTail A N)≤2*Real.sqrt E+B ∧
      C-mass (primeTail A N)≤D+2*Real.sqrt E+B) ∨
    ∃ a∈small A N, Real.sqrt E < (a:ℝ)⁻¹ ∧
      mass A - (a:ℝ)⁻¹ ≤ (a:ℝ)*E + mass (A.filter (fun b => N<a*b)) ∧
      C-(a:ℝ)⁻¹ ≤ D+(a:ℝ)*E+mass (A.filter (fun b => N<a*b))
  have hd := main_pair_deficit A N C h hp hN hC hC3
  have hE : 0≤E := div_nonneg (by linarith [hd.1]) (by linarith)
  have hpair : pairMass A N≤E := pairMass_bound A N C h hp hN hC hC3
  have hh := mass_partition A N
  by_cases H : mass (small A N)≤2*Real.sqrt E
  · left
    have hsplit : mass (A \ primeTail A N)+mass (primeTail A N)=mass A := by
      unfold mass
      exact sum_sdiff (filter_subset _ _)
    refine ⟨by linarith,by linarith [hd.2.1]⟩
  · right
    by_contra! hc
    have ha' : ∀ a∈small A N, (a:ℝ)⁻¹≤Real.sqrt E := by
      intro a ha
      by_contra! hlarge
      have haA : a∈A := (mem_filter.1 ha).1
      have hp' := hp a haA
      have hh := anchor_tail_mass A N a haA hp'
      have hg := mul_le_mul_of_nonneg_left hpair (show 0≤(a:ℝ) by positivity)
      have hlast := hc a ha hlarge
      have H1 : mass A - (a:ℝ)⁻¹ ≤ (a:ℝ)*E + mass (A.filter (fun b => N<a*b)) := by linarith
      have H2 := hlast H1
      linarith [hd.2.1]
    have hS := small_mass_concentration A (small A N) N (Real.sqrt E)
      (filter_subset _ _) (small_pair A N) ha'
    have hsq := Real.sq_sqrt hE
    have hn := Real.sqrt_nonneg E
    nlinarith [mul_pos (show 0<mass (small A N)-2*Real.sqrt E by linarith)
      (show 0<mass (small A N)+Real.sqrt E by linarith)]
end
end Erdos783

#print axioms Erdos783.anchor_overlap
#print axioms Erdos783.small
#print axioms Erdos783.primeTail
#print axioms Erdos783.largeComposite
#print axioms Erdos783.small_pair
#print axioms Erdos783.mass_nonneg
#print axioms Erdos783.mass_mono
#print axioms Erdos783.mass_partition
#print axioms Erdos783.anchor_tail_mass
#print axioms Erdos783.finite_separation
