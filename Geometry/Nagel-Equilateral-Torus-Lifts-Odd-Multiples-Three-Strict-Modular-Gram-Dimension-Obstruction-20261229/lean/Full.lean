import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Rank
open Matrix
namespace ModularGram

def simpleGram {F : Type*} [Ring F] (m : ℕ) : Matrix (Fin m) (Fin m) F :=
  fun i j => if i = j then 2 else 1

theorem mulVec_simplify {F : Type*} [CommRing F] (m : ℕ) (v : Fin m → F) (i : Fin m) :
    (simpleGram (F:=F) m).mulVec v i = v i + ∑ j, v j := by
  simp only [Matrix.mulVec, dotProduct, simpleGram]
  have h : ∀ j : Fin m, (if i = j then (2:F) else 1)*v j =
      (if i = j then v j else 0)+v j := by
    intro j
    split_ifs <;> ring
  simp_rw [h, Finset.sum_add_distrib]
  simp

theorem kernel_exact {F : Type*} [Field F] (m : ℕ) (hm : (m:F)+1=0) :
    (simpleGram (F:=F) m).mulVecLin.ker =
      Submodule.span F ({fun _ : Fin m => (1:F)} : Set (Fin m → F)) := by
  ext v
  rw [LinearMap.mem_ker, Submodule.mem_span_singleton]
  constructor
  · intro hv
    refine ⟨-∑ j, v j, ?_⟩
    ext i
    have hi := congrFun hv i
    change (simpleGram m).mulVec v i = 0 at hi
    rw [mulVec_simplify] at hi
    simp
    linear_combination -hi
  · rintro ⟨a,rfl⟩
    ext i
    change (simpleGram m).mulVec (a • fun _ => (1:F)) i = 0
    rw [mulVec_simplify]
    simp
    linear_combination a*hm

theorem exact_rank {F : Type*} [Field F] (m : ℕ) (hm : (m:F)+1=0) (hpos : 0<m) :
    (simpleGram (F:=F) m).rank = m-1 := by
  have hones : (fun _ : Fin m => (1:F)) ≠ 0 := by
    intro h
    have hz := congrFun h ⟨0,hpos⟩
    simp at hz
  have hdim := (simpleGram (F:=F) m).mulVecLin.finrank_range_add_finrank_ker
  rw [kernel_exact m hm, finrank_span_singleton hones, Module.finrank_pi, Fintype.card_fin] at hdim
  unfold Matrix.rank
  omega

theorem gram_from_distances {R : Type*} [CommRing R] (m d : ℕ)
    (V : Matrix (Fin m) (Fin d) R) (c : R)
    (h2 : IsUnit (2:R))
    (hn : ∀ i, ∑ j, V i j ^ 2 = 2*c)
    (hp : ∀ i k, i ≠ k → ∑ j, (V i j - V k j)^2 = 2*c) :
    V * V.transpose = c • simpleGram m := by
  ext i k
  simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.smul_apply, simpleGram, smul_eq_mul]
  by_cases e : i=k
  · subst k
    simp [← pow_two, hn]
    ring
  · rw [if_neg e, mul_one]
    have h := hp i k e
    have he : ∀ j : Fin d, (V i j - V k j)^2 =
        V i j^2 + V k j^2 - 2*(V i j * V k j) := by intro j; ring
    simp_rw [he, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, hn] at h
    have hx : (2:R)*(∑ j, V i j * V k j - c) = 0 := by linear_combination -h
    obtain ⟨u,hu⟩ := h2
    rw [← hu] at hx
    exact sub_eq_zero.mp ((Units.mul_right_eq_zero u).mp hx)

theorem factor_lower {F : Type*} [Field F] (m d : ℕ)
    (hm : (m:F)+1=0) (hpos : 0<m)
    (A : Matrix (Fin m) (Fin d) F) (B : Matrix (Fin d) (Fin m) F)
    (h : A*B = simpleGram m) : m-1 ≤ d := by
  rw [← exact_rank m hm hpos, ← h]
  exact (Matrix.rank_mul_le_left A B).trans (Matrix.rank_le_width A)

theorem principal_generators {R : Type*} [CommRing R] [IsPrincipalIdealRing R]
    (n : ℕ) (W : Submodule R (Fin n → R)) :
    ∃ g : Fin n → (Fin n → R), Submodule.span R (Set.range g) = W := by
  induction n with
  | zero =>
    refine ⟨fun i => Fin.elim0 i, ?_⟩
    ext v
    have hv : v = 0 := by ext i; exact Fin.elim0 i
    rw [hv]
    exact ⟨fun _ => W.zero_mem, fun _ => Submodule.zero_mem _⟩
  | succ n ih =>
    let P : (Fin (n+1) → R) →ₗ[R] R := LinearMap.proj 0
    let E : (Fin n → R) →ₗ[R] (Fin (n+1) → R) :=
      LinearMap.pi (Fin.cons (0 : (Fin n → R) →ₗ[R] R) (fun j => LinearMap.proj j))
    let U := W.comap E
    let J : Ideal R := W.map P
    obtain ⟨a,ha⟩ := (IsPrincipalIdealRing.principal J).principal
    have haJ : a ∈ J := by rw [ha]; exact Submodule.subset_span (Set.mem_singleton a)
    obtain ⟨x,hx,hxa⟩ := Submodule.mem_map.mp haJ
    obtain ⟨g,hg⟩ := ih U
    let G : Fin (n+1) → (Fin (n+1) → R) := Fin.cons x (fun j => E (g j))
    refine ⟨G,le_antisymm (Submodule.span_le.mpr ?_) ?_⟩
    · rintro v ⟨i,rfl⟩
      refine Fin.cases ?_ (fun j => ?_) i
      · exact hx
      · have hj : g j ∈ U := hg ▸ Submodule.subset_span (Set.mem_range_self j)
        exact hj
    · intro v hv
      have hvJ : P v ∈ J := Submodule.mem_map.mpr ⟨v,hv,rfl⟩
      rw [ha] at hvJ
      obtain ⟨b,hb⟩ := Submodule.mem_span_singleton.mp hvJ
      let w := v-b • x
      have hw : w ∈ W := W.sub_mem hv (W.smul_mem b hx)
      have hw0 : w 0 = 0 := by
        change v 0 - b*x 0 = 0
        change x 0 = a at hxa
        change b*a = v 0 at hb
        rw [hxa,hb,sub_self]
      let t : Fin n → R := fun j => w j.succ
      have he : E t = w := by
        ext j
        refine Fin.cases ?_ (fun i => ?_) j
        · simpa [E] using hw0.symm
        · simp [E,t]
      have ht : t ∈ U := by change E t ∈ W; rwa [he]
      have hEt : E t ∈ Submodule.span R (Set.range G) := by
        have hle : Submodule.span R (Set.range g) ≤ (Submodule.span R (Set.range G)).comap E := by
          apply Submodule.span_le.mpr
          rintro y ⟨j,rfl⟩
          exact Submodule.subset_span ⟨j.succ,rfl⟩
        exact hle (hg.symm ▸ ht)
      have hxs : x ∈ Submodule.span R (Set.range G) := Submodule.subset_span ⟨0,rfl⟩
      have hws : w ∈ Submodule.span R (Set.range G) := he ▸ hEt
      have hh := (Submodule.span R (Set.range G)).add_mem hws
        ((Submodule.span R (Set.range G)).smul_mem b hxs)
      simpa [w] using hh

-- A factorization through an arbitrary principal-ideal ring has an image
-- generated by at most the intermediate coordinate count.
theorem factor_image_generators {R : Type*} [CommRing R] [IsPrincipalIdealRing R]
    {m d : ℕ} (A : Matrix (Fin m) (Fin d) R) (B : Matrix (Fin d) (Fin m) R) :
    ∃ g : Fin d → (Fin m → R),
      Submodule.span R (Set.range g) = LinearMap.range (A*B).mulVecLin := by
  obtain ⟨g,hg⟩ := principal_generators d B.mulVecLin.range
  refine ⟨fun i => A.mulVecLin (g i), ?_⟩
  rw [Matrix.mulVecLin_mul, LinearMap.range_comp, ← hg, Submodule.map_span]
  congr 1
  ext v
  simp [Set.mem_range]

theorem transfer_rank_lower {R F : Type*} [CommRing R] [IsPrincipalIdealRing R]
    [Field F] {m d : ℕ} (φ : R →+* F) (hm : (m:F)+1=0) (hpos : 0<m)
    (A : Matrix (Fin m) (Fin d) R) (B : Matrix (Fin d) (Fin m) R)
    (T : LinearMap.range (A*B).mulVecLin →ₛₗ[φ] (Fin m → F))
    (hT : Set.range T = ↑(LinearMap.range (simpleGram (F:=F) m).mulVecLin)) :
    m-1 ≤ d := by
  let W := LinearMap.range (A*B).mulVecLin
  obtain ⟨g,hg⟩ := factor_image_generators A B
  change Submodule.span R (Set.range g) = W at hg
  let f : Fin d → W := fun i => ⟨g i, hg ▸ Submodule.subset_span (Set.mem_range_self i)⟩
  have hf : Submodule.span R (Set.range f) = ⊤ := by
    apply Submodule.map_injective_of_injective W.subtype_injective
    rw [Submodule.map_span, Submodule.map_top, Submodule.range_subtype]
    calc
      _ = Submodule.span R (Set.range g) := by
        congr 1
        ext v
        simp [f, Set.mem_range]
      _ = W := hg
  have hspan : (simpleGram (F:=F) m).mulVecLin.range ≤
      Submodule.span F (Set.range (fun i => T (f i))) := by
    intro v hv
    obtain ⟨w,rfl⟩ := show v ∈ Set.range T from hT.symm ▸ hv
    clear hv
    have hw : w ∈ Submodule.span R (Set.range f) := by rw [hf]; trivial
    induction hw using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨i,rfl⟩ := hy
      exact Submodule.subset_span (Set.mem_range_self i)
    | zero => rw [map_zero]; exact Submodule.zero_mem _
    | add x y hx hy ihx ihy =>
      rw [map_add]; exact Submodule.add_mem _ ihx ihy
    | smul r x hx ih =>
      rw [map_smulₛₗ]; exact Submodule.smul_mem _ _ ih
  rw [← exact_rank m hm hpos, Matrix.rank]
  classical
  exact (Submodule.finrank_mono hspan).trans ((finrank_span_le_card _).trans (by
    rw [Set.toFinset_card]
    exact (Fintype.card_range_le (fun i => T (f i))).trans (by simp)))

end ModularGram
#print axioms ModularGram.mulVec_simplify
#print axioms ModularGram.kernel_exact
#print axioms ModularGram.exact_rank
#print axioms ModularGram.gram_from_distances
#print axioms ModularGram.factor_lower
#print axioms ModularGram.principal_generators
#print axioms ModularGram.factor_image_generators
#print axioms ModularGram.transfer_rank_lower
