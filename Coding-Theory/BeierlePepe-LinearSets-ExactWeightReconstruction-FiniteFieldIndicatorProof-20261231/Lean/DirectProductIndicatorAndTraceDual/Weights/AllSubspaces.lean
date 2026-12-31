import Weights.Subspace
open scoped BigOperators
namespace Weights
noncomputable section
attribute [local instance] Classical.propDecidable
universe u v
variable (K : Type u) [Field K] [Fintype K] [DecidableEq K]
variable (k : Type v) [Field k] [Fintype k] [Algebra k K]
variable (r : ℕ)
variable (A : Submodule k (Fin r→K)) (S : Submodule K (Fin r→K))
local instance fA : Fintype A := Fintype.ofFinite A
local instance dA : DecidableEq A := Classical.decEq A
local instance fS : Fintype S := Fintype.ofFinite S
local instance dS : DecidableEq S := Classical.decEq S

omit [Fintype K] [DecidableEq K] [Fintype k] in
theorem parallel_symmetric (a b : Fin r→K) (ha : a≠0) (hb : b≠0) :
    parallel K r a b↔parallel K r b a := by
  constructor <;> rintro ⟨c,h⟩
  · have hc : c≠0 := by intro hz;apply hb;rw [h,hz];funext i;simp
    refine ⟨c⁻¹,?_⟩
    funext i
    have hi := congrFun h i
    change a i=c⁻¹*b i
    rw [hi]
    field_simp [hc]
  · have hc : c≠0 := by intro hz;apply ha;rw [h,hz];funext i;simp
    refine ⟨c⁻¹,?_⟩
    funext i
    have hi := congrFun h i
    change b i=c⁻¹*a i
    rw [hi]
    field_simp [hc]

theorem parallel_count_in_S (a : Fin r→K) (ha : a≠0) :
    (∑ p∈(nzA:Finset S), if parallel K r p.val a then (1:ℕ) else 0)=
      if a∈S then Fintype.card K-1 else 0 := by
  classical
  by_cases hs : a∈S
  · rw [if_pos hs]
    let g : K→S := fun c=>⟨c•a,S.smul_mem c hs⟩
    have hg : Function.Injective g := by
      intro c d he
      have h := congrArg Subtype.val he
      obtain ⟨i,hi⟩ : ∃ i,a i≠0 := by by_contra! hn;exact ha (funext hn)
      have hh : c*a i=d*a i := congrFun h i
      exact mul_right_cancel₀ hi hh
    have he : ((nzA:Finset S).filter (fun p=>parallel K r p.val a))=(nonzero K).image g := by
      ext p
      constructor
      · intro hp
        have hp' := Finset.mem_filter.mp hp
        have hpn : p.val≠0 := by intro h;exact Finset.ne_of_mem_erase hp'.1 (Subtype.ext h)
        obtain ⟨c,hc⟩ := (parallel_symmetric K r a p.val ha hpn).mpr hp'.2
        have hcn : c≠0 := by intro hz;apply hpn;rw [hc,hz];funext i;simp
        exact Finset.mem_image.mpr ⟨c,Finset.mem_erase.mpr ⟨hcn,Finset.mem_univ _⟩,Subtype.ext hc.symm⟩
      · intro hp
        obtain ⟨c,hc,rfl⟩ := Finset.mem_image.mp hp
        have hcn := Finset.ne_of_mem_erase hc
        have hpn : (g c).val≠0 := by
          intro he
          change c•a=0 at he
          exact ha ((smul_eq_zero.mp he).resolve_left hcn)
        apply Finset.mem_filter.mpr
        refine ⟨Finset.mem_erase.mpr ⟨fun he=>hpn (congrArg Subtype.val he),Finset.mem_univ _⟩,?_⟩
        apply (parallel_symmetric K r a (g c).val ha hpn).mp
        exact ⟨c,rfl⟩
    rw [Finset.sum_ite]
    simp only [Finset.sum_const,nsmul_eq_mul,mul_one,mul_zero,add_zero]
    rw [he,Finset.card_image_of_injective _ hg]
    simp [nonzero]
  · rw [if_neg hs]
    apply Finset.sum_eq_zero
    intro p hp
    apply if_neg
    rintro ⟨c,he⟩
    apply hs
    rw [he]
    exact S.smul_mem c p.property

omit [Fintype k] in
theorem sum_pointCount (A : Submodule k (Fin r→K)) (S : Submodule K (Fin r→K)) :
    letI : Fintype S := Fintype.ofFinite S
    letI : DecidableEq S := Classical.decEq S
    ∑ p∈(nzA:Finset S),pointCount K r (inclusion K k r A) p.val =
       (Fintype.card K-1)*((intersectionSet K k r A S).card-1) := by
  classical
  letI : Fintype A := Fintype.ofFinite A
  letI : DecidableEq A := Classical.decEq A
  have h (p : S) : pointCount K r (inclusion K k r A) p.val=
      ∑ a∈(nzA:Finset A), if parallel K r p.val a.val then 1 else 0 := by
    unfold pointCount inclusion
    rw [Finset.sum_ite]
    simp only [Finset.sum_const,nsmul_eq_mul,mul_one,mul_zero,add_zero]
    rfl
  simp_rw [h]
  rw [Finset.sum_comm]
  have he (a : A) (ha : a∈(nzA:Finset A)) :
      (∑ p∈(nzA:Finset S), if parallel K r p.val a.val then 1 else 0)=if a.val∈S then Fintype.card K-1 else 0 := by
    exact parallel_count_in_S K r S a.val (fun he=>Finset.ne_of_mem_erase ha (Subtype.ext he))
  rw [Finset.sum_congr rfl he,Finset.sum_ite]
  simp only [Finset.sum_const,nsmul_eq_mul,mul_zero,add_zero]
  have hset : ((nzA:Finset A).filter (fun a=>a.val∈S))=(intersectionSet K k r A S).erase 0 := by
    ext a
    simp [nzA,intersectionSet]
  rw [hset,Finset.card_erase_of_mem (by simp [intersectionSet]),mul_comm]
  simp

theorem all_subspace_weights_equal (A B : Submodule k (Fin r→K))
    (hA : Module.finrank k A=Module.finrank k K) (hB : Module.finrank k B=Module.finrank k K)
    (hinc : ∀ v : Fin r→K,0<subWeight K k r A (hyperplane K r v) ↔ 0<subWeight K k r B (hyperplane K r v)) :
    ∀ S : Submodule K (Fin r→K), subWeight K k r A S=subWeight K k r B S := by
  intro S
  classical
  letI : Fintype S := Fintype.ofFinite S
  letI : DecidableEq S := Classical.decEq S
  have hinc' (v : Fin r→K) : incidence K r (inclusion K k r A) v↔incidence K r (inclusion K k r B) v := by
    rw [incidence_iff_positive K k r A v,incidence_iff_positive K k r B v];exact hinc v
  have he := point_reconstruction_equal K r (inclusion K k r A) (inclusion K k r B)
    (inclusion_injective K k r A) (inclusion_injective K k r B) (subspace_card_eq K k r A hA) (subspace_card_eq K k r B hB) hinc'
  have hsum : (∑ p∈(nzA:Finset S),pointCount K r (inclusion K k r A) p.val)=
      ∑ p∈(nzA:Finset S),pointCount K r (inclusion K k r B) p.val := by
    apply Finset.sum_congr rfl
    intro p hp
    exact he p.val (fun h=>Finset.ne_of_mem_erase hp (Subtype.ext h))
  rw [sum_pointCount K k r A S,sum_pointCount K k r B S] at hsum
  have hq : Fintype.card K-1≠0 := by have h : 1<Fintype.card K := Fintype.one_lt_card;omega
  have hcard := (mul_left_cancel₀ hq hsum)
  have ha : 0<(intersectionSet K k r A S).card := Finset.card_pos.mpr ⟨0,by simp [intersectionSet]⟩
  have hb : 0<(intersectionSet K k r B S).card := Finset.card_pos.mpr ⟨0,by simp [intersectionSet]⟩
  have heq : (intersectionSet K k r A S).card=(intersectionSet K k r B S).card := by omega
  rw [intersectionSet_card,intersectionSet_card] at heq
  exact Nat.pow_right_injective (show 1<Fintype.card k from Fintype.one_lt_card) heq

end
end Weights

#print axioms Weights.parallel_symmetric
#print axioms Weights.parallel_count_in_S
#print axioms Weights.sum_pointCount
#print axioms Weights.all_subspace_weights_equal
