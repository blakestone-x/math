import Mathlib.Data.Real.Sqrt
import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Combinatorics.SimpleGraph.Maps
import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.LinearAlgebra.ExteriorPower.Basis
import Mathlib.LinearAlgebra.ExteriorAlgebra.Basis
import Mathlib.LinearAlgebra.Vandermonde
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Data.Fintype.Powerset
open scoped BigOperators
namespace KneserLocal
noncomputable section
open Classical
open Matrix
variable {U : Type*} [Fintype U] [LinearOrder U]
abbrev V (d : ℕ) := Fin d→ℚ
def parameter (u : U) : ℚ := ((Fintype.equivFin U u).val : ℚ)
omit [LinearOrder U] in
theorem parameter_inj : Function.Injective (parameter (U:=U)) := by
  intro u v h
  apply (Fintype.equivFin U).injective
  apply Fin.ext
  unfold parameter at h
  exact_mod_cast h

def moment (d : ℕ) (u : U) : V d := fun j=>parameter u ^ j.val

theorem full_moment_nonzero (d : ℕ) (s : Set.powersetCard U d) :
    ExteriorAlgebra.ιMulti_family ℚ d (moment d) s≠0 := by
  let v : Fin d→V d := moment d ∘ (Set.powersetCard.ofFinEmbEquiv.symm s)
  have he : exteriorPower.ιMulti ℚ d v ≠ 0 := by
    intro hz
    have h := congrArg (exteriorPower.alternatingMapToDual ℚ (V d) d (fun j=>LinearMap.proj j)) hz
    rw [map_zero,exteriorPower.alternatingMapToDual_apply_ιMulti] at h
    have hm : Matrix.of (fun i j=> (LinearMap.proj j : V d→ₗ[ℚ] ℚ) (v i)) =
        Matrix.vandermonde (fun i=>parameter ((Set.powersetCard.ofFinEmbEquiv.symm s) i)) := by rfl
    rw [hm] at h
    exact (Matrix.det_vandermonde_ne_zero_iff.mpr (parameter_inj.comp (Set.powersetCard.ofFinEmbEquiv.symm s).injective)) h
  intro hz
  apply he
  apply Subtype.ext
  exact hz

theorem disjoint_moment_product_nonzero (a b : ℕ) (s : Set.powersetCard U a) (t : Set.powersetCard U b)
    (h : Disjoint s.val t.val) :
    ExteriorAlgebra.ιMulti_family ℚ a (moment (a+b)) s *
      ExteriorAlgebra.ιMulti_family ℚ b (moment (a+b)) t ≠ 0 := by
  rw [ExteriorAlgebra.ιMulti_family_mul_of_disjoint ℚ (moment (a+b)) s t h]
  intro hz
  have hh := congrArg (fun x : ExteriorAlgebra ℚ (V (a+b)) => (Equiv.Perm.sign (Set.powersetCard.permOfDisjoint h))⁻¹ • x) hz
  simp only [smul_smul,inv_mul_cancel,one_smul,smul_zero] at hh
  exact full_moment_nonzero (a+b) _ hh

end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
open scoped BigOperators
variable {U : Type*} [Fintype U] [LinearOrder U]

theorem skew_uniform (a b n : ℕ) (S : Fin n→Set.powersetCard U a) (T : Fin n→Set.powersetCard U b)
    (hd : ∀ i,Disjoint (S i).val (T i).val)
    (ho : ∀ j i,j < i → ¬Disjoint (S j).val (T i).val) :
    n≤(a+b).choose a := by
  let x : Fin n→⋀[ℚ]^a (V (a+b)) := fun i=>exteriorPower.ιMulti_family ℚ a (moment (a+b)) (S i)
  have hli : LinearIndependent ℚ x := by
    rw [linearIndependent_iff']
    intro F g hg i hi
    by_contra hn
    let H := F.filter (fun j=>g j≠0)
    have hH : H.Nonempty := ⟨i,Finset.mem_filter.mpr ⟨hi,hn⟩⟩
    let j := H.max' hH
    have hj : j∈F ∧ g j≠0 := Finset.mem_filter.mp (Finset.max'_mem H hH)
    let t := ExteriorAlgebra.ιMulti_family ℚ b (moment (a+b)) (T j)
    let hlinear : (⋀[ℚ]^a (V (a+b))) →ₗ[ℚ] ExteriorAlgebra ℚ (V (a+b)) :=
      { toFun := fun z=>z.val*t
        map_add' := by intro y z; exact add_mul _ _ _
        map_smul' := by intro c z; exact smul_mul_assoc _ _ _ }
    have hg'' : ∑ p∈F,g p • ((x p).val*t)=0 := by
      have h := congrArg hlinear hg
      simpa [hlinear] using h
    have he := Finset.sum_eq_single j (f:=fun p=>g p • ((x p).val*t))
      (s:=F) (fun p hp hpj=>by
        rcases lt_or_gt_of_ne hpj with hlt|hgt
        · have hz : (x p).val*t=0 := ExteriorAlgebra.ιMulti_family_mul_of_not_disjoint ℚ (moment (a+b)) (S p) (T j) (ho p j hlt)
          simp [hz]
        · have hzero : g p=0 := by
            by_contra h
            exact not_le_of_gt hgt (Finset.le_max' H p (Finset.mem_filter.mpr ⟨hp,h⟩))
          simp [hzero]) (fun h=>False.elim (h hj.1))
    rw [he] at hg''
    exact (smul_ne_zero hj.2 (disjoint_moment_product_nonzero a b (S j) (T j) (hd j))) hg''
  have h := hli.fintype_card_le_finrank
  rw [Fintype.card_fin,exteriorPower.finrank_eq,Module.finrank_fintype_fun_eq_card,Fintype.card_fin] at h
  exact h

end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
open scoped BigOperators
variable {U : Type*} [Fintype U] [DecidableEq U]
abbrev PadUniverse (U : Type*) (n a b : ℕ) := U ⊕ (Fin n×(Fin a⊕Fin b))

def padLeft (a b n : ℕ) (S : Fin n→Finset U) (i : Fin n) : Finset (PadUniverse U n a b) :=
  (S i).image Sum.inl ∪ (Finset.univ : Finset (Fin (a-(S i).card))).image
    (fun j=>Sum.inr (i,Sum.inl (Fin.castLE (Nat.sub_le _ _) j)))

def padRight (a b n : ℕ) (T : Fin n→Finset U) (i : Fin n) : Finset (PadUniverse U n a b) :=
  (T i).image Sum.inl ∪ (Finset.univ : Finset (Fin (b-(T i).card))).image
    (fun j=>Sum.inr (i,Sum.inr (Fin.castLE (Nat.sub_le _ _) j)))

omit [Fintype U] in
theorem padLeft_card (a b n : ℕ) (S : Fin n→Finset U) (i : Fin n) (h : (S i).card≤a) :
    (padLeft a b n S i).card=a := by
  unfold padLeft
  rw [Finset.card_union_of_disjoint,Finset.card_image_of_injective _ Sum.inl_injective,
    Finset.card_image_of_injective,Finset.card_univ,Fintype.card_fin]
  · omega
  · intro x y hxy
    have hh := congrArg (fun p : Fin n×(Fin a⊕Fin b)=>p.2) (Sum.inr.inj hxy)
    have he := Sum.inl.inj hh
    exact Fin.ext (congrArg (fun j : Fin a=>j.val) he)
  · apply Finset.disjoint_left.mpr
    intro u hu hv
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨y,hy,h⟩ := Finset.mem_image.mp hv
    cases h

omit [Fintype U] in
theorem padRight_card (a b n : ℕ) (T : Fin n→Finset U) (i : Fin n) (h : (T i).card≤b) :
    (padRight a b n T i).card=b := by
  unfold padRight
  rw [Finset.card_union_of_disjoint,Finset.card_image_of_injective _ Sum.inl_injective,
    Finset.card_image_of_injective,Finset.card_univ,Fintype.card_fin]
  · omega
  · intro x y hxy
    have hh := congrArg (fun p : Fin n×(Fin a⊕Fin b)=>p.2) (Sum.inr.inj hxy)
    have he := Sum.inr.inj hh
    exact Fin.ext (congrArg (fun j : Fin b=>j.val) he)
  · apply Finset.disjoint_left.mpr
    intro u hu hv
    obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hu
    obtain ⟨y,hy,h⟩ := Finset.mem_image.mp hv
    cases h

omit [Fintype U] in
theorem padded_disjoint_iff (a b n : ℕ) (S T : Fin n→Finset U) (i j : Fin n) :
    Disjoint (padLeft a b n S i) (padRight a b n T j) ↔ Disjoint (S i) (T j) := by
  constructor
  · intro h
    apply Finset.disjoint_left.mpr
    intro u hu hv
    exact Finset.disjoint_left.mp h (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨u,hu,rfl⟩))
      (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨u,hv,rfl⟩))
  · intro h
    apply Finset.disjoint_left.mpr
    intro u hu hv
    rcases Finset.mem_union.mp hu with hu|hu <;> rcases Finset.mem_union.mp hv with hv|hv
    · obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨y,hy,he⟩ := Finset.mem_image.mp hv
      exact Finset.disjoint_left.mp h hx ((Sum.inl.inj he) ▸ hy)
    · obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨y,hy,he⟩ := Finset.mem_image.mp hv
      cases he
    · obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hv
      obtain ⟨y,hy,he⟩ := Finset.mem_image.mp hu
      cases he
    · obtain ⟨x,hx,rfl⟩ := Finset.mem_image.mp hu
      obtain ⟨y,hy,he⟩ := Finset.mem_image.mp hv
      have hh := congrArg Prod.snd (Sum.inr.inj he)
      cases hh

theorem skew_bounded (a b n : ℕ) (S T : Fin n→Finset U)
    (hS : ∀i,(S i).card≤a) (hT : ∀i,(T i).card≤b)
    (hd : ∀i,Disjoint (S i) (T i))
    (ho : ∀j i,j < i → ¬Disjoint (S j) (T i)) : n≤(a+b).choose a := by
  let P := PadUniverse U n a b
  letI : LinearOrder P := LinearOrder.lift' (Fintype.equivFin P) (Fintype.equivFin P).injective
  let S' : Fin n→Set.powersetCard P a := fun i=>Set.powersetCard.ofCard (padLeft_card a b n S i (hS i))
  let T' : Fin n→Set.powersetCard P b := fun i=>Set.powersetCard.ofCard (padRight_card a b n T i (hT i))
  apply skew_uniform a b n S' T'
  · intro i
    exact (padded_disjoint_iff a b n S T i i).mpr (hd i)
  · intro j i hji h
    exact ho j i hji ((padded_disjoint_iff a b n S T j i).mp h)
end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
open scoped BigOperators
variable {I : Type*} [Fintype I] [DecidableEq I]
def wordSupport {r : ℕ} (a : I→Option (Fin r)) : Finset I :=
  Finset.univ.filter (fun i=>a i≠none)
def Word (I : Type*) [Fintype I] [DecidableEq I] (r k : ℕ) :=
  {a : I→Option (Fin r) // (wordSupport a).card≤k}
def conflict {r k : ℕ} (x y : Word I r k) : Prop :=
  ∃i c d,x.val i=some c ∧ y.val i=some d ∧ c≠d

def wordGraph (I : Type*) [Fintype I] [DecidableEq I] (r k : ℕ) : SimpleGraph (Word I r k) where
  Adj := conflict
  symm := by
    intro x y h
    obtain ⟨i,c,d,hc,hd,hne⟩:=h
    exact ⟨i,d,c,hd,hc,hne.symm⟩
  loopless := ⟨by
    intro x h
    obtain ⟨i,c,d,hc,hd,hne⟩:=h
    exact hne (Option.some.inj (hc.symm.trans hd))⟩

def signedSet {r k : ℕ} (x : Word I r k) : Finset (I×Fin r) :=
  Finset.univ.filter (fun p=>x.val p.1=some p.2)
def oppositeSet {r k : ℕ} (y : Word I r k) : Finset (I×Fin r) :=
  Finset.univ.filter (fun p=>∃d,y.val p.1=some d ∧ p.2≠d)

theorem signed_card {r k : ℕ} (x : Word I r k) :
    (signedSet x).card=(wordSupport x.val).card := by
  apply Finset.card_bij (fun p _=>p.1)
  · intro p hp
    have h := (Finset.mem_filter.mp hp).2
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,by rw [h]; simp⟩
  · intro p hp q hq he
    have h1 := (Finset.mem_filter.mp hp).2
    have h2 := (Finset.mem_filter.mp hq).2
    exact Prod.ext he (Option.some.inj (h1.symm.trans (he ▸ h2)))
  · intro i hi
    have hn := (Finset.mem_filter.mp hi).2
    cases he : x.val i with
    | none=>exact False.elim (hn he)
    | some c=> exact ⟨(i,c),Finset.mem_filter.mpr ⟨Finset.mem_univ _,he⟩,rfl⟩

theorem opposite_card {r k : ℕ} (y : Word I r k) :
    (oppositeSet y).card=(r-1)*(wordSupport y.val).card := by
  let F (i : I) : Finset (Fin r) :=
    match y.val i with
    | none=>∅
    | some d=>Finset.univ.erase d
  have he : oppositeSet y=(Finset.univ.sigma F).image (fun p=>(p.1,p.2)) := by
    ext p
    simp only [oppositeSet,Finset.mem_filter,Finset.mem_univ,true_and]
    constructor
    · rintro ⟨d,hd,hn⟩
      exact Finset.mem_image.mpr ⟨⟨p.1,p.2⟩,Finset.mem_sigma.mpr ⟨Finset.mem_univ _,by simp [F,hd,hn]⟩,rfl⟩
    · intro h
      obtain ⟨q,hq,heq⟩ := Finset.mem_image.mp h
      have hF := (Finset.mem_sigma.mp hq).2
      rcases q with ⟨i,c⟩
      obtain rfl : (i,c)=p := heq
      cases hd : y.val i with
      | none=>simp [F,hd] at hF
      | some d=>exact ⟨d,rfl,by simpa [F,hd] using hF⟩
  rw [he,Finset.card_image_of_injective,Finset.card_sigma]
  · have hc : ∀i,(F i).card=if i∈wordSupport y.val then r-1 else 0 := by
      intro i
      cases hd : y.val i <;> simp [F,wordSupport,hd,Finset.card_erase_of_mem]
    simp only [hc]
    rw [←Finset.sum_filter]
    have heq : (Finset.univ.filter (fun i=>i∈wordSupport y.val))=wordSupport y.val := by ext i; simp
    rw [heq,Finset.sum_const,nsmul_eq_mul,Nat.mul_comm]
    rfl
  · intro p q h
    exact Sigma.ext (congrArg Prod.fst h) (heq_of_eq (congrArg Prod.snd h))

theorem conflict_iff_overlap {r k : ℕ} (x y : Word I r k) :
    conflict x y ↔ ¬Disjoint (signedSet x) (oppositeSet y) := by
  rw [Finset.not_disjoint_iff]
  constructor
  · rintro ⟨i,c,d,hc,hd,hne⟩
    exact ⟨(i,c),Finset.mem_filter.mpr ⟨Finset.mem_univ _,hc⟩,Finset.mem_filter.mpr ⟨Finset.mem_univ _,d,hd,hne⟩⟩
  · rintro ⟨p,hp,hq⟩
    have h1 := (Finset.mem_filter.mp hp).2
    obtain ⟨d,hd,hne⟩ := (Finset.mem_filter.mp hq).2
    exact ⟨p.1,p.2,d,h1,hd,hne⟩

theorem word_skew_bound (r k n : ℕ) (hr : 1≤r) (x y : Fin n→Word I r k)
    (hd : ∀i,¬conflict (x i) (y i))
    (ho : ∀j i,j < i → conflict (x j) (y i)) :
    n≤(r*k).choose k := by
  have h := skew_bounded k ((r-1)*k) n (fun i=>signedSet (x i)) (fun i=>oppositeSet (y i))
    (fun i=>by rw [signed_card]; exact (x i).property)
    (fun i=>by rw [opposite_card]; exact Nat.mul_le_mul_left _ (y i).property)
    (fun i=>not_not.mp (fun hh=>hd i ((conflict_iff_overlap _ _).mpr hh)))
    (fun j i hji=>(conflict_iff_overlap _ _).mp (ho j i hji))
  have he : k+(r-1)*k=r*k := by
    calc
      k+(r-1)*k=(1+(r-1))*k := by rw [Nat.add_mul,one_mul]
      _=r*k := by congr 1; omega
  rwa [he] at h
end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
variable {W : Type*} [Fintype W] [DecidableEq W]
def common (G : SimpleGraph W) (A : Finset W) : Finset W :=
  Finset.univ.filter (fun y=>∀ x∈A,G.Adj x y)
theorem mem_common (G : SimpleGraph W) (A : Finset W) (y : W) :
    y∈common G A ↔ ∀ x∈A,G.Adj x y := by simp [common]

theorem common_antitone (G : SimpleGraph W) : Antitone (common G) := by
  intro A B h y hy
  exact (mem_common G A y).mpr (fun x hx=>(mem_common G B y).mp hy x (h hx))

theorem common_extensive (G : SimpleGraph W) (A : Finset W) : A⊆common G (common G A) := by
  intro x hx
  apply (mem_common _ _ _).mpr
  intro y hy
  exact G.symm ((mem_common _ _ _).mp hy x hx)

theorem common_triple (G : SimpleGraph W) (A : Finset W) :
    common G (common G (common G A))=common G A :=
  Finset.Subset.antisymm (common_antitone G (common_extensive G A)) (common_extensive G (common G A))

def closure (G : SimpleGraph W) (A : Finset W) : Finset W := common G (common G A)
def Closed (G : SimpleGraph W) (A : Finset W) : Prop := closure G A=A
theorem closure_mono (G : SimpleGraph W) : Monotone (closure G) :=
  fun _ _ h=>common_antitone G (common_antitone G h)

theorem closure_extensive (G : SimpleGraph W) (A : Finset W) : A⊆closure G A := common_extensive G A
theorem closure_idempotent (G : SimpleGraph W) (A : Finset W) : closure G (closure G A)=closure G A := by
  unfold closure
  rw [common_triple]

theorem common_strict (G : SimpleGraph W) {A B : Finset W} (hA : Closed G A) (hB : Closed G B)
    (hab : A⊂B) : common G B⊂common G A := by
  refine Finset.ssubset_iff_subset_ne.mpr ⟨common_antitone G hab.1,?_⟩
  intro h
  have he := congrArg (common G) h
  change closure G B=closure G A at he
  rw [hB,hA] at he
  exact hab.2 (by rw [he])

theorem common_witness (G : SimpleGraph W) (A B : Finset W) (hA : Closed G A) (hB : Closed G B)
    (hab : A⊂B) :
    ∃x y,x∈B ∧ y∈common G A ∧ ¬G.Adj x y := by
  have h := common_strict G hA hB hab
  have hh : (common G A \ common G B).Nonempty := Finset.sdiff_nonempty.mpr (Finset.not_subset.mpr (Finset.exists_of_ssubset h))
  obtain ⟨y,hy⟩ := hh
  have hy' := Finset.mem_sdiff.mp hy
  have hn : ¬∀x∈B,G.Adj x y := fun he=>hy'.2 ((mem_common _ _ _).mpr he)
  push Not at hn
  obtain ⟨x,hx,hxy⟩ := hn
  exact ⟨x,y,hx,hy'.1,hxy⟩

theorem chain_witness (G : SimpleGraph W) (n : ℕ) (A : Fin (n+1)→Finset W)
    (hA : ∀ i,Closed G (A i)) (hc : StrictMono A) :
    ∃x y : Fin n→W,(∀i,¬G.Adj (x i) (y i)) ∧ ∀j i,j < i → G.Adj (x j) (y i) := by
  have hh : ∀i : Fin n,∃x y,x∈A i.succ ∧ y∈common G (A i.castSucc) ∧ ¬G.Adj x y := by
    intro i
    exact common_witness G _ _ (hA _) (hA _) (hc (by change i.val < i.val+1; omega))
  choose x y hx hy hn using hh
  refine ⟨x,y,hn,?_⟩
  intro j i hji
  have he : j.succ ≤ i.castSucc := by
    change j.val+1 ≤ i.val
    exact Nat.succ_le_of_lt hji
  have hmem : x j∈A i.castSucc := hc.monotone he (hx j)
  exact (mem_common _ _ _).mp (hy i) (x j) hmem

theorem closure_preserves_cross (G : SimpleGraph W) (A B : Finset W)
    (h : ∀x∈A,∀y∈B,G.Adj x y) :
    ∀x∈closure G A,∀y∈closure G B,G.Adj x y := by
  have hsub : B⊆common G A := fun y hy=>(mem_common _ _ _).mpr (fun x hx=>h x hx y hy)
  have hcl := closure_mono G hsub
  have hclosed : closure G (common G A)=common G A := common_triple G A
  rw [hclosed] at hcl
  intro x hx y hy
  exact G.symm ((mem_common _ _ _).mp hx y (hcl hy))

end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I]
local instance wordFintype (r k : ℕ) : Fintype (Word I r k) := by
  unfold Word
  infer_instance
theorem closed_chain_bound (r k n : ℕ) (hr : 1≤r)
    (A : Fin (n+1)→Finset (Word I r k))
    (hA : ∀i,Closed (wordGraph I r k) (A i)) (hc : StrictMono A) :
    n+1≤1+(r*k).choose k := by
  obtain ⟨x,y,hd,ho⟩ := chain_witness (wordGraph I r k) n A hA hc
  have hh := word_skew_bound r k n hr x y hd ho
  omega

theorem closed_chain_bound_any (r k n : ℕ) (hr : 1≤r)
    (A : Fin n→Finset (Word I r k))
    (hA : ∀i,Closed (wordGraph I r k) (A i)) (hc : StrictMono A) :
    n≤1+(r*k).choose k := by
  cases n with
  | zero=>simp
  | succ n=>exact closed_chain_bound r k n hr A hA hc

end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
variable {W : Type*} [Fintype W] [DecidableEq W]
def changes {n : ℕ} (A : Fin (n+1)→Finset W) : Finset (Fin n) :=
  Finset.univ.filter (fun i=>A i.castSucc≠A i.succ)
def changeIndices {n : ℕ} (A : Fin (n+1)→Finset W) : Finset (Fin (n+1)) :=
  insert (Fin.last n) ((changes A).image Fin.castSucc)

omit [Fintype W] in
theorem changeIndices_card {n : ℕ} (A : Fin (n+1)→Finset W) :
    (changeIndices A).card=(changes A).card+1 := by
  unfold changeIndices
  rw [Finset.card_insert_of_notMem,Finset.card_image_of_injective _ (Fin.castSucc_injective n)]
  intro h
  obtain ⟨i,hi,he⟩:=Finset.mem_image.mp h
  exact Fin.castSucc_ne_last i he

omit [Fintype W] in
theorem changes_strict_on_indices {n : ℕ} (A : Fin (n+1)→Finset W) (hm : Monotone A) :
    ∀p∈changeIndices A,∀q∈changeIndices A,p < q → A p < A q := by
  intro p hp q hq hpq
  rcases Finset.mem_insert.mp hp with he|he
  · rw [he] at hpq
    exact (not_lt_of_ge (Fin.le_last q) hpq).elim
  · obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp he
    have hneq : A i.castSucc≠A i.succ := (Finset.mem_filter.mp hi).2
    have hlt : A i.castSucc < A i.succ :=
      lt_of_le_of_ne (hm (by change i.val ≤ i.val+1; omega)) hneq
    have hle : i.succ ≤ q := by
      change i.val+1 ≤ q.val
      exact Nat.succ_le_of_lt hpq
    exact hlt.trans_le (hm hle)

omit [Fintype W] in
theorem change_chain_bound {n b : ℕ} (A : Fin (n+1)→Finset W) (hm : Monotone A)
    (P : Finset W→Prop) (hA : ∀i,P (A i))
    (hb : ∀ (m : ℕ) (C : Fin m→Finset W), (∀i,P (C i)) → StrictMono C → m≤b+1) :
    (changes A).card≤b := by
  let F := changeIndices A
  let e := F.orderEmbOfFin rfl
  have hmono : StrictMono (fun j : Fin F.card=>A (e j)) := by
    intro i j hij
    exact changes_strict_on_indices A hm _ (Finset.orderEmbOfFin_mem F rfl i) _
      (Finset.orderEmbOfFin_mem F rfl j) (e.strictMono hij)
  have h := hb F.card (fun j=>A (e j)) (fun j=>hA _) hmono
  change (changeIndices A).card≤b+1 at h
  rw [changeIndices_card] at h
  omega

omit [Fintype W] in
theorem pair_chain_bound_generic {n b : ℕ} (A B : Fin (n+1)→Finset W)
    (hmono : StrictMono (fun i=>(A i,B i)))
    (P : Finset W→Prop) (hA : ∀i,P (A i)) (hB : ∀i,P (B i))
    (hb : ∀ (m : ℕ) (C : Fin m→Finset W), (∀i,P (C i)) → StrictMono C → m≤b+1) :
    n+1≤2*b+1 := by
  have hmA : Monotone A := fun _ _ h=>(hmono.monotone h).1
  have hmB : Monotone B := fun _ _ h=>(hmono.monotone h).2
  have h1 := change_chain_bound A hmA P hA hb
  have h2 := change_chain_bound B hmB P hB hb
  have h : changes A∪changes B=Finset.univ := by
    ext i
    simp only [Finset.mem_union,Finset.mem_univ,iff_true,changes,Finset.mem_filter,true_and]
    by_contra hn
    push Not at hn
    have he : (A i.castSucc,B i.castSucc)=(A i.succ,B i.succ) := Prod.ext hn.1 hn.2
    exact (hmono (by change i.val < i.val+1; omega)).ne he
  have hh := Finset.card_union_le (changes A) (changes B)
  rw [h,Finset.card_univ,Fintype.card_fin] at hh
  omega
end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I]
local instance wordFintypePair (r k : ℕ) : Fintype (Word I r k) := by
  unfold Word; infer_instance

theorem closed_pair_chain_bound (r k n : ℕ) (hr : 1≤r)
    (A B : Fin (n+1)→Finset (Word I r k))
    (hA : ∀i,Closed (wordGraph I r k) (A i)) (hB : ∀i,Closed (wordGraph I r k) (B i))
    (hc : StrictMono (fun i=>(A i,B i))) :
    n+1≤2*(r*k).choose k+1 := by
  exact pair_chain_bound_generic A B hc (Closed (wordGraph I r k)) hA hB
    (fun m C hC hmono=>by simpa [Nat.add_comm] using closed_chain_bound_any r k m hr C hC hmono)

end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
variable {W : Type*} [Fintype W] [DecidableEq W]
def crossComplete (G : SimpleGraph W) (A B : Finset W) : Prop :=
  ∀x∈A,∀y∈B,G.Adj x y
def ClosedBiclique (G : SimpleGraph W) :=
  {p : Finset W×Finset W // p.1.Nonempty ∧ p.2.Nonempty ∧ Closed G p.1 ∧ Closed G p.2 ∧ crossComplete G p.1 p.2}

instance bicliqueOrder (G : SimpleGraph W) : PartialOrder (ClosedBiclique G) :=
  inferInstanceAs (PartialOrder {p : Finset W×Finset W // p.1.Nonempty ∧ p.2.Nonempty ∧ Closed G p.1 ∧ Closed G p.2 ∧ crossComplete G p.1 p.2})
instance bicliqueFintype (G : SimpleGraph W) : Fintype (ClosedBiclique G) := by unfold ClosedBiclique; infer_instance

def bicliqueSwap (G : SimpleGraph W) : ClosedBiclique G ≃o ClosedBiclique G where
  toFun p := ⟨(p.val.2,p.val.1),p.property.2.1,p.property.1,p.property.2.2.2.1,p.property.2.2.1,
    fun y hy x hx=>G.symm (p.property.2.2.2.2 x hx y hy)⟩
  invFun p := ⟨(p.val.2,p.val.1),p.property.2.1,p.property.1,p.property.2.2.2.1,p.property.2.2.1,
    fun y hy x hx=>G.symm (p.property.2.2.2.2 x hx y hy)⟩
  left_inv p := rfl
  right_inv p := rfl
  map_rel_iff' := by intro p q; exact and_comm

theorem bicliqueSwap_involutive (G : SimpleGraph W) : Function.Involutive (bicliqueSwap G) := fun _=>rfl
theorem bicliqueSwap_ne (G : SimpleGraph W) (p : ClosedBiclique G) : bicliqueSwap G p≠p := by
  intro h
  have he : p.val.2=p.val.1 := congrArg (fun q : ClosedBiclique G=>q.val.1) h
  obtain ⟨x,hx⟩ := p.property.1
  exact G.loopless.irrefl x (p.property.2.2.2.2 x hx x (he.symm ▸ hx))

end
end KneserLocal
namespace KneserLocal
noncomputable section
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I]
local instance wordFintypeBiclique (r k : ℕ) : Fintype (Word I r k) := by unfold Word; infer_instance
theorem biclique_chain_bound (r k n : ℕ) (hr : 1≤r)
    (p : Fin n→ClosedBiclique (wordGraph I r k)) (hp : StrictMono p) :
    n≤2*(r*k).choose k+1 := by
  cases n with
  | zero=>simp
  | succ n=>
    exact closed_pair_chain_bound r k n hr (fun i=>(p i).val.1) (fun i=>(p i).val.2)
      (fun i=>(p i).property.2.2.1) (fun i=>(p i).property.2.2.2.1)
      (fun i j hij=>hp hij)
end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
open scoped BigOperators
variable {P : Type*} [PartialOrder P]

def rankChoices (N : ℕ) (p : P) : Finset ℕ :=
  (Finset.range (N+1)).filter (fun m=>∃C : Fin m→P, StrictMono C ∧ ∀i,C i≤p)

theorem rankChoices_nonempty (N : ℕ) (p : P) : (rankChoices N p).Nonempty := by
  refine ⟨0,Finset.mem_filter.mpr ⟨by simp,?_⟩⟩
  exact ⟨Fin.elim0,fun i=>Fin.elim0 i,fun i=>Fin.elim0 i⟩

def posetRank (N : ℕ) (p : P) : ℕ := (rankChoices N p).max' (rankChoices_nonempty N p)

theorem rank_mem (N : ℕ) (p : P) : posetRank N p∈rankChoices N p :=
  Finset.max'_mem _ _

theorem rank_le (N : ℕ) (p : P) : posetRank N p≤N := by
  have h := (Finset.mem_filter.mp (rank_mem N p)).1
  exact Nat.lt_succ_iff.mp (Finset.mem_range.mp h)

theorem rank_pos (N : ℕ) (hN : 1≤N) (p : P) : 0<posetRank N p := by
  have h : 1∈rankChoices N p := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega),
    ⟨fun _=>p,by intro i j hij; omega,fun _=>le_rfl⟩⟩
  exact Finset.le_max' _ _ h

theorem rank_witness (N : ℕ) (p : P) :
    ∃C : Fin (posetRank N p)→P,StrictMono C ∧ ∀i,C i≤p :=
  (Finset.mem_filter.mp (rank_mem N p)).2

theorem append_chain {n : ℕ} {p q : P} (C : Fin n→P) (hc : StrictMono C)
    (hle : ∀ i,C i≤p) (hpq : p<q) :
    StrictMono (Fin.lastCases q C) ∧ ∀j,Fin.lastCases q C j≤q := by
  constructor
  · intro i j hij
    induction i using Fin.lastCases with
    | last => exact (not_lt_of_ge (Fin.le_last j) hij).elim
    | cast i =>
      induction j using Fin.lastCases with
      | last => simpa using (hle i).trans_lt hpq
      | cast j =>
        have h : i<j := hij
        simpa using hc h
  · intro i
    induction i using Fin.lastCases with
    | last=>simp
    | cast i=>simpa using (hle i).trans hpq.le

theorem rank_strict (N : ℕ) (hN : ∀m (C : Fin m→P),StrictMono C→m≤N) :
    StrictMono (posetRank N : P→ℕ) := by
  intro p q hpq
  obtain ⟨C,hC,hCp⟩ := rank_witness N p
  have hnew := append_chain C hC hCp hpq
  have hmem : posetRank N p+1∈rankChoices N q := Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (Nat.lt_succ_iff.mpr (hN _ _ hnew.1)),⟨Fin.lastCases q C,hnew.1,hnew.2⟩⟩
  exact Finset.le_max' _ _ hmem

theorem rank_orderIso (N : ℕ) (e : P≃o P) (p : P) : posetRank N (e p)=posetRank N p := by
  have he : rankChoices N (e p)=rankChoices N p := by
    ext m
    simp only [rankChoices,Finset.mem_filter]
    constructor
    · rintro ⟨hm,C,hC,hCp⟩
      exact ⟨hm,e.symm ∘ C, e.symm.strictMono.comp hC,fun i=>by simpa using e.symm.monotone (hCp i)⟩
    · rintro ⟨hm,C,hC,hCp⟩
      exact ⟨hm,e ∘ C,e.strictMono.comp hC,fun i=>e.monotone (hCp i)⟩
  apply le_antisymm
  · exact Finset.le_max' _ _ (he ▸ rank_mem N (e p))
  · exact Finset.le_max' _ _ (he.symm ▸ rank_mem N p)

end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
variable {I W : Type*} [Fintype I] [DecidableEq I] [Fintype W] [DecidableEq W]
structure LocalCover (G : SimpleGraph W) (r k : ℕ) (I : Type*) [Fintype I] where
  vertices : I→Finset W
  guest : I→SimpleGraph W
  color : I→W→Fin r
  guest_le : ∀i,guest i≤G
  endpoints : ∀i x y,(guest i).Adj x y→x∈vertices i ∧ y∈vertices i
  proper : ∀i x y,(guest i).Adj x y→color i x≠color i y
  covers : ∀x y,G.Adj x y→∃i,(guest i).Adj x y
  load : ∀x,(Finset.univ.filter (fun i=>x∈vertices i)).card≤k

def coverWord (G : SimpleGraph W) (r k : ℕ) (C : LocalCover G r k I) (x : W) : I→Option (Fin r) :=
  fun i=>if x∈C.vertices i then some (C.color i x) else none

omit [DecidableEq I] [Fintype W] in
theorem coverWord_support (G : SimpleGraph W) (r k : ℕ) (C : LocalCover G r k I) (x : W) :
    wordSupport (coverWord G r k C x)=Finset.univ.filter (fun i=>x∈C.vertices i) := by
  ext i
  by_cases h : x∈C.vertices i <;> simp [coverWord,wordSupport,h]

def coverHom (G : SimpleGraph W) (r k : ℕ) (C : LocalCover G r k I) : SimpleGraph.Hom G (wordGraph I r k) where
  toFun x := ⟨coverWord G r k C x,by rw [coverWord_support]; exact C.load x⟩
  map_rel' := by
    intro x y h
    obtain ⟨i,hi⟩:=C.covers x y h
    have he := C.endpoints i x y hi
    exact ⟨i,C.color i x,C.color i y,by simp [coverWord,he.1],by simp [coverWord,he.2],C.proper i x y hi⟩

def homGuest (G : SimpleGraph W) {r k : ℕ} (f : SimpleGraph.Hom G (wordGraph I r k)) (i : I) : SimpleGraph W where
  Adj x y := G.Adj x y ∧ ∃c d,(f x).val i=some c ∧ (f y).val i=some d ∧ c≠d
  symm := by
    rintro x y ⟨h,c,d,hc,hd,hne⟩
    exact ⟨G.symm h,d,c,hd,hc,hne.symm⟩
  loopless := ⟨fun _ h=>G.loopless.irrefl _ h.1⟩

def homCover (G : SimpleGraph W) {r k : ℕ} (hr : 0<r) (f : SimpleGraph.Hom G (wordGraph I r k)) : LocalCover G r k I where
  vertices i := Finset.univ.filter (fun x=>(f x).val i≠none)
  guest := homGuest G f
  color i x := ((f x).val i).getD ⟨0,hr⟩
  guest_le := fun i x y h=>h.1
  endpoints := by
    intro i x y h
    obtain ⟨_,c,d,hc,hd,hne⟩:=h
    exact ⟨Finset.mem_filter.mpr ⟨Finset.mem_univ _,by rw [hc]; simp⟩,
      Finset.mem_filter.mpr ⟨Finset.mem_univ _,by rw [hd]; simp⟩⟩
  proper := by
    intro i x y h
    obtain ⟨_,c,d,hc,hd,hne⟩:=h
    simpa [hc,hd] using hne
  covers := by
    intro x y h
    obtain ⟨i,c,d,hc,hd,hn⟩:=f.map_rel h
    exact ⟨i,h,c,d,hc,hd,hn⟩
  load := by
    intro x
    have h : (Finset.univ.filter (fun i=>x∈Finset.univ.filter (fun x=>(f x).val i≠none))) =
      wordSupport (f x).val := by ext i; simp [wordSupport]
    rw [h]
    exact (f x).property

theorem cover_hom_iff (G : SimpleGraph W) (r k : ℕ) (hr : 0<r) :
    Nonempty (LocalCover G r k I) ↔ Nonempty (SimpleGraph.Hom G (wordGraph I r k)) :=
  ⟨fun ⟨C⟩=>⟨coverHom G r k C⟩,fun ⟨f⟩=>⟨homCover G hr f⟩⟩

end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
open scoped BigOperators
variable {P : Type*} [Fintype P] [PartialOrder P]
variable {K : Type*} [Field K]
def rankCoordinate (N : ℕ) (hN : 1≤N) (p : P) : Fin N :=
  ⟨posetRank N p-1,by have h1 := rank_pos N hN p; have h2 := rank_le N p; omega⟩

omit [Fintype P] in
theorem rankCoordinate_orderIso (N : ℕ) (hN : 1≤N) (e : P≃o P) (p : P) :
    rankCoordinate N hN (e p)=rankCoordinate N hN p := by
  apply Fin.ext
  exact congrArg (fun n=>n-1) (rank_orderIso N e p)

def orbitSign (e : P≃o P) (p : P) : K :=
  if Fintype.equivFin P p < Fintype.equivFin P (e p) then 1 else -1

theorem orbitSign_nonzero (e : P≃o P) (p : P) : (orbitSign (K:=K) e p)≠0 := by
  unfold orbitSign
  split_ifs <;> simp

theorem orbitSign_swap (e : P≃o P) (he : Function.Involutive e) (hf : ∀p,e p≠p) (p : P) :
    orbitSign (K:=K) e (e p)=-orbitSign e p := by
  unfold orbitSign
  rw [he p]
  by_cases h : Fintype.equivFin P p < Fintype.equivFin P (e p)
  · rw [if_neg (not_lt_of_ge h.le),if_pos h]
  · have h' : Fintype.equivFin P (e p) < Fintype.equivFin P p :=
      lt_of_le_of_ne (le_of_not_gt h) (fun heq=>hf p ((Fintype.equivFin P).injective heq))
    rw [if_pos h',if_neg h,neg_neg]

def rankLabel (N : ℕ) (hN : 1≤N) (e : P≃o P) (p : P) : Fin N→K :=
  Pi.single (rankCoordinate N hN p) (orbitSign e p)

theorem rankLabel_swap (N : ℕ) (hN : 1≤N) (e : P≃o P) (he : Function.Involutive e)
    (hf : ∀p,e p≠p) (p : P) :
    rankLabel (K:=K) N hN e (e p)=-rankLabel N hN e p := by
  unfold rankLabel
  rw [rankCoordinate_orderIso,orbitSign_swap e he hf]
  ext j
  simp [Pi.single_apply]
  split_ifs <;> simp

omit [Fintype P] in
theorem rankCoordinate_chain_injective (N n : ℕ) (hN : 1≤N)
    (hb : ∀m (C : Fin m→P),StrictMono C→m≤N)
    (C : Fin n→P) (hc : StrictMono C) :
    Function.Injective (fun i=>rankCoordinate N hN (C i)) := by
  intro i j h
  have he : posetRank N (C i)-1=posetRank N (C j)-1 := congrArg Fin.val h
  have hpos1 := rank_pos N hN (C i)
  have hpos2 := rank_pos N hN (C j)
  have hh : posetRank N (C i)=posetRank N (C j) := by omega
  exact ((rank_strict N hb).comp hc).injective hh

theorem rankLabel_chain_nonzero (N n : ℕ) (hN : 1≤N)
    (hb : ∀m (C : Fin m→P),StrictMono C→m≤N)
    (e : P≃o P) (C : Fin n→P) (hc : StrictMono C) (w : Fin n→K) (hw : ∑i,w i=1) :
    (∑ i,w i • rankLabel (K:=K) N hN e (C i))≠0 := by
  obtain ⟨i,hi⟩ : ∃i,w i≠0 := by
    by_contra h
    push Not at h
    simp [h] at hw
  intro hz
  have hh := congrFun hz (rankCoordinate N hN (C i))
  simp only [Finset.sum_apply,Pi.smul_apply,rankLabel,Pi.single_apply,Pi.zero_apply] at hh
  have hinj := rankCoordinate_chain_injective N n hN hb C hc
  rw [Finset.sum_eq_single i] at hh
  · rw [if_pos rfl,smul_eq_mul] at hh
    exact mul_ne_zero hi (orbitSign_nonzero e _) hh
  · intro j hj hji
    have hne : rankCoordinate N hN (C i)≠rankCoordinate N hN (C j) :=
      fun h=>hji (hinj h).symm
    simp [hne]
  · simp

end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
open scoped BigOperators
variable {P : Type*} [Fintype P] [PartialOrder P]
abbrev ChainWeights (P : Type*) [Fintype P] [PartialOrder P] :=
  {w : P→ℝ // (∀p,0≤w p) ∧ (∑p,w p=1) ∧
    ∀p q,w p≠0→w q≠0→p≤q∨q≤p}

def swapWeights (e : P≃o P) (w : ChainWeights P) : ChainWeights P :=
  ⟨fun p=>w.val (e p),fun p=>w.property.1 (e p),
    by exact (Equiv.sum_comp e.toEquiv w.val).trans w.property.2.1,
    fun p q hp hq=> (w.property.2.2 (e p) (e q) hp hq).imp (fun h=>e.le_iff_le.mp h) (fun h=>e.le_iff_le.mp h)⟩

def chainVector (N : ℕ) (hN : 1≤N) (e : P≃o P) (w : ChainWeights P) : Fin N→ℝ :=
  ∑p,w.val p • rankLabel (K:=ℝ) N hN e p

omit [Fintype P] in
theorem rankCoordinate_eq_of_comparable (N : ℕ) (hN : 1≤N)
    (hb : ∀m (C : Fin m→P),StrictMono C→m≤N)
    {p q : P} (hc : p≤q∨q≤p) (he : rankCoordinate N hN p=rankCoordinate N hN q) : p=q := by
  have h : posetRank N p-1=posetRank N q-1 := congrArg Fin.val he
  have h1 := rank_pos N hN p
  have h2 := rank_pos N hN q
  have heq : posetRank N p=posetRank N q := by omega
  by_contra hne
  rcases hc with hpq|hqp
  · exact (rank_strict N hb (lt_of_le_of_ne hpq hne)).ne heq
  · exact (rank_strict N hb (lt_of_le_of_ne hqp (Ne.symm hne))).ne heq.symm

theorem chainVector_ne (N : ℕ) (hN : 1≤N)
    (hb : ∀m (C : Fin m→P),StrictMono C→m≤N) (e : P≃o P)
    (w : ChainWeights P) : chainVector N hN e w≠0 := by
  obtain ⟨p,hp⟩ : ∃p,w.val p≠0 := by
    by_contra h
    push Not at h
    have he := w.property.2.1
    simp [h] at he
  intro hz
  have he := congrFun hz (rankCoordinate N hN p)
  simp only [chainVector,Finset.sum_apply,Pi.smul_apply,rankLabel,Pi.single_apply,Pi.zero_apply] at he
  rw [Finset.sum_eq_single p] at he
  · rw [if_pos rfl,smul_eq_mul] at he
    exact mul_ne_zero hp (orbitSign_nonzero e _) he
  · intro q hq hn
    by_cases hzero : w.val q=0
    · simp [hzero]
    · have hneq : rankCoordinate N hN p≠rankCoordinate N hN q := fun h=>
        hn (rankCoordinate_eq_of_comparable N hN hb (w.property.2.2 p q hp hzero) h).symm
      simp [hneq]
  · simp

theorem chainVector_swap (N : ℕ) (hN : 1≤N) (e : P≃o P)
    (he : Function.Involutive e) (hf : ∀p,e p≠p) (w : ChainWeights P) :
    chainVector N hN e (swapWeights e w)=-chainVector N hN e w := by
  unfold chainVector
  change (∑ p,w.val (e p) • rankLabel (K:=ℝ) N hN e p)=_
  calc
    _ = ∑ p,w.val (e (e p)) • rankLabel (K:=ℝ) N hN e (e p) :=
      (Equiv.sum_comp e.toEquiv (fun p=>w.val (e p) • rankLabel (K:=ℝ) N hN e p)).symm
    _ = _ := by
      have he' : ∀p,e (e p)=p := he
      simp only [he',rankLabel_swap N hN e he hf,smul_neg,Finset.sum_neg_distrib]

theorem chainVector_continuous (N : ℕ) (hN : 1≤N) (e : P≃o P) :
    Continuous (chainVector N hN e) := by
  unfold chainVector
  exact continuous_finset_sum _ (fun p _=>(continuous_apply p |>.comp continuous_subtype_val).smul continuous_const)

def chainSphere (N : ℕ) (hN : 1≤N)
    (hb : ∀m (C : Fin m→P),StrictMono C→m≤N) (e : P≃o P)
    (w : ChainWeights P) : Metric.sphere (0 : Fin N→ℝ) 1 :=
  ⟨‖chainVector N hN e w‖⁻¹ • chainVector N hN e w,by
    rw [Metric.mem_sphere,dist_zero_right,norm_smul,Real.norm_eq_abs,abs_of_nonneg (inv_nonneg.mpr (norm_nonneg _))]
    exact inv_mul_cancel₀ (norm_ne_zero_iff.mpr (chainVector_ne N hN hb e w))⟩

theorem chainSphere_continuous (N : ℕ) (hN : 1≤N)
    (hb : ∀m (C : Fin m→P),StrictMono C→m≤N) (e : P≃o P) :
    Continuous (chainSphere N hN hb e) := by
  apply Continuous.subtype_mk
  have hc := chainVector_continuous N hN e
  exact (hc.norm.inv₀ (fun w=>norm_ne_zero_iff.mpr (chainVector_ne N hN hb e w))).smul hc

theorem chainSphere_antipodal (N : ℕ) (hN : 1≤N)
    (hb : ∀m (C : Fin m→P),StrictMono C→m≤N) (e : P≃o P)
    (he : Function.Involutive e) (hf : ∀p,e p≠p) (w : ChainWeights P) :
    (chainSphere N hN hb e (swapWeights e w)).val=-(chainSphere N hN hb e w).val := by
  change ‖chainVector N hN e (swapWeights e w)‖⁻¹ • chainVector N hN e (swapWeights e w)=_
  rw [chainVector_swap N hN e he hf,norm_neg,smul_neg]
  rfl

end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
open scoped BigOperators
variable {P Q : Type*} [Fintype P] [Fintype Q] [PartialOrder P] [PartialOrder Q]

def pushWeights (f : P→o Q) (w : ChainWeights P) : ChainWeights Q := by
  let v : Q→ℝ := fun q=>∑ p,if f p=q then w.val p else 0
  refine ⟨v,?_,?_,?_⟩
  · intro q
    apply Finset.sum_nonneg
    intro p hp
    split_ifs
    · exact w.property.1 _
    · exact le_rfl
  · unfold v
    rw [Finset.sum_comm]
    simp
    exact w.property.2.1
  · intro q q' hq hq'
    have h : ∀t,v t≠0→∃p,f p=t ∧ w.val p≠0 := by
      intro t ht
      by_contra hn
      apply ht
      apply Finset.sum_eq_zero
      intro p _
      by_cases hp : f p=t
      · have hzero : w.val p=0 := by
          by_contra hh
          exact hn ⟨p,hp,hh⟩
        simp [hp,hzero]
      · simp [hp]
    obtain ⟨p,hp,hw⟩:=h q hq
    obtain ⟨p',hp',hw'⟩:=h q' hq'
    rw [←hp,←hp']
    exact (w.property.2.2 p p' hw hw').imp (fun h=>f.monotone h) (fun h=>f.monotone h)

theorem pushWeights_continuous (f : P→o Q) : Continuous (pushWeights f) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro q
  apply continuous_finset_sum
  intro p hp
  by_cases h : f p=q
  · simpa [h] using (continuous_apply p |>.comp continuous_subtype_val : Continuous (fun w : ChainWeights P=>w.val p))
  · simpa [h] using (continuous_const : Continuous (fun _ : ChainWeights P=>(0:ℝ)))

theorem pushWeights_swap (f : P→o Q) (e : P≃o P) (d : Q≃o Q)
    (he : Function.Involutive e) (hd : Function.Involutive d)
    (hfd : ∀p,f (e p)=d (f p)) (w : ChainWeights P) :
    pushWeights f (swapWeights e w)=swapWeights d (pushWeights f w) := by
  apply Subtype.ext
  funext q
  change (∑ p,if f p=q then w.val (e p) else 0)=∑ p,if f p=d q then w.val p else 0
  calc
    _ = ∑ p,if f (e p)=q then w.val (e (e p)) else 0 :=
      (Equiv.sum_comp e.toEquiv (fun p=>if f p=q then w.val (e p) else 0)).symm
    _ = _ := by
      apply Finset.sum_congr rfl
      intro p hp
      rw [hfd,he]
      by_cases h : f p=d q
      · simp [h,hd q]
      · have hn : d (f p)≠q := fun h'=>h (by rw [←h',hd])
        simp [h,hn]

end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
variable {W : Type*} [Fintype W] [DecidableEq W]
def RawBiclique (G : SimpleGraph W) :=
  {p : Finset W×Finset W // p.1.Nonempty ∧ p.2.Nonempty ∧ crossComplete G p.1 p.2}
instance rawOrder (G : SimpleGraph W) : PartialOrder (RawBiclique G) :=
  inferInstanceAs (PartialOrder {p : Finset W×Finset W // p.1.Nonempty ∧ p.2.Nonempty ∧ crossComplete G p.1 p.2})
instance rawFintype (G : SimpleGraph W) : Fintype (RawBiclique G) := by unfold RawBiclique; infer_instance

def rawSwap (G : SimpleGraph W) : RawBiclique G ≃o RawBiclique G where
  toFun p := ⟨(p.val.2,p.val.1),p.property.2.1,p.property.1,fun y hy x hx=>G.symm (p.property.2.2 x hx y hy)⟩
  invFun p := ⟨(p.val.2,p.val.1),p.property.2.1,p.property.1,fun y hy x hx=>G.symm (p.property.2.2 x hx y hy)⟩
  left_inv p := rfl
  right_inv p := rfl
  map_rel_iff' := by intro p q; exact and_comm
omit [Fintype W] [DecidableEq W] in
theorem rawSwap_involutive (G : SimpleGraph W) : Function.Involutive (rawSwap G) := fun _=>rfl

def closePair (G : SimpleGraph W) : RawBiclique G→o ClosedBiclique G where
  toFun p := ⟨(closure G p.val.1,closure G p.val.2),
    p.property.1.mono (closure_extensive G _),p.property.2.1.mono (closure_extensive G _),
    closure_idempotent G _,closure_idempotent G _,closure_preserves_cross G _ _ p.property.2.2⟩
  monotone' := by intro p q h; exact ⟨closure_mono G h.1,closure_mono G h.2⟩
theorem closePair_swap (G : SimpleGraph W) (p : RawBiclique G) :
    closePair G (rawSwap G p)=bicliqueSwap G (closePair G p) := rfl

end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
local instance wordFintypeSphere {I : Type*} [Fintype I] [DecidableEq I] (r k : ℕ) : Fintype (Word I r k) := by
  unfold Word
  infer_instance
variable {I : Type*} [Fintype I] [DecidableEq I]
def wordSphereMap (r k : ℕ) (hr : 1≤r) :
    ChainWeights (RawBiclique (wordGraph I r k))→Metric.sphere (0 : Fin (2*(r*k).choose k+1)→ℝ) 1 :=
  fun w=>chainSphere (2*(r*k).choose k+1) (by omega)
    (fun m C hC=>biclique_chain_bound r k m hr C hC) (bicliqueSwap (wordGraph I r k))
      (pushWeights (closePair (wordGraph I r k)) w)

theorem wordSphereMap_continuous (r k : ℕ) (hr : 1≤r) :
    Continuous (wordSphereMap (I:=I) r k hr) :=
  (chainSphere_continuous _ _ _ _).comp (pushWeights_continuous _)

theorem wordSphereMap_antipodal (r k : ℕ) (hr : 1≤r)
    (w : ChainWeights (RawBiclique (wordGraph I r k))) :
    (wordSphereMap r k hr (swapWeights (rawSwap (wordGraph I r k)) w)).val=-(wordSphereMap r k hr w).val := by
  unfold wordSphereMap
  rw [pushWeights_swap _ _ _ (rawSwap_involutive _) (bicliqueSwap_involutive _) (closePair_swap _)]
  exact chainSphere_antipodal _ _ _ _ (bicliqueSwap_involutive _) (bicliqueSwap_ne _) _

end
end KneserLocal

namespace KneserLocal
noncomputable section
open Classical
open scoped BigOperators

def squareSum {N : ℕ} (v : Fin N→ℝ) : ℝ := ∑i,(v i)^2
theorem squareSum_positive {N : ℕ} (v : Fin N→ℝ) (h : v≠0) : 0<squareSum v := by
  obtain ⟨i,hi⟩ : ∃i,v i≠0 := by
    by_contra hn
    push Not at hn
    exact h (funext hn)
  have hle : (v i)^2≤squareSum v := Finset.single_le_sum (fun j _=>sq_nonneg (v j)) (Finset.mem_univ i)
  exact (sq_pos_of_ne_zero hi).trans_le hle

theorem squareSum_continuous (N : ℕ) : Continuous (squareSum (N:=N)) :=
  continuous_finset_sum _ (fun i _=>(continuous_apply i).pow 2)

abbrev EuclideanSphere (N : ℕ) := {v : Fin N→ℝ // squareSum v=1}

def radialEuclidean {N : ℕ} (v : Metric.sphere (0 : Fin N→ℝ) 1) : EuclideanSphere N := by
  have hv : v.val≠0 := by
    intro h
    have he := v.property
    rw [Metric.mem_sphere,h,dist_self] at he
    exact zero_ne_one he
  have hpos := squareSum_positive v.val hv
  refine ⟨fun i=>v.val i/Real.sqrt (squareSum v.val),?_⟩
  unfold squareSum
  simp_rw [div_pow]
  simp only [div_eq_mul_inv]
  rw [←Finset.sum_mul,←div_eq_mul_inv]
  change squareSum v.val / (Real.sqrt (squareSum v.val))^2=1
  rw [Real.sq_sqrt hpos.le]
  exact div_self (ne_of_gt hpos)

theorem radialEuclidean_continuous (N : ℕ) : Continuous (radialEuclidean (N:=N)) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  apply Continuous.div ((continuous_apply i).comp continuous_subtype_val)
    (Real.continuous_sqrt.comp ((squareSum_continuous N).comp continuous_subtype_val))
  intro v
  apply ne_of_gt
  apply Real.sqrt_pos.2
  apply squareSum_positive
  intro h
  have he:=v.property
  rw [Metric.mem_sphere,h,dist_self] at he
  exact zero_ne_one he

theorem radialEuclidean_antipodal {N : ℕ} (v u : Metric.sphere (0 : Fin N→ℝ) 1)
    (h : u.val=-v.val) : (radialEuclidean u).val=-(radialEuclidean v).val := by
  ext i
  simp only [radialEuclidean, Pi.neg_apply]
  rw [h]
  have he : squareSum (-v.val)=squareSum v.val := by unfold squareSum; simp
  rw [he]
  exact neg_div _ _

end
end KneserLocal
namespace KneserLocal
noncomputable section
open Classical
variable {I : Type*} [Fintype I] [DecidableEq I]
local instance wordFintypeSphere2 (r k : ℕ) : Fintype (Word I r k) := by unfold Word; infer_instance
def wordEuclideanMap (r k : ℕ) (hr : 1≤r) :
    ChainWeights (RawBiclique (wordGraph I r k))→EuclideanSphere (2*(r*k).choose k+1) :=
  radialEuclidean ∘ wordSphereMap r k hr

theorem wordEuclideanMap_continuous (r k : ℕ) (hr : 1≤r) :
    Continuous (wordEuclideanMap (I:=I) r k hr) :=
  (radialEuclidean_continuous _).comp (wordSphereMap_continuous _ _ _)

theorem wordEuclideanMap_antipodal (r k : ℕ) (hr : 1≤r) (w : ChainWeights (RawBiclique (wordGraph I r k))) :
    (wordEuclideanMap r k hr (swapWeights (rawSwap (wordGraph I r k)) w)).val =
      -(wordEuclideanMap r k hr w).val :=
  radialEuclidean_antipodal _ _ (wordSphereMap_antipodal r k hr w)

end
end KneserLocal

#print axioms KneserLocal.parameter_inj
#print axioms KneserLocal.full_moment_nonzero
#print axioms KneserLocal.disjoint_moment_product_nonzero
#print axioms KneserLocal.skew_uniform
#print axioms KneserLocal.padLeft_card
#print axioms KneserLocal.padRight_card
#print axioms KneserLocal.padded_disjoint_iff
#print axioms KneserLocal.skew_bounded
#print axioms KneserLocal.signed_card
#print axioms KneserLocal.opposite_card
#print axioms KneserLocal.conflict_iff_overlap
#print axioms KneserLocal.word_skew_bound
#print axioms KneserLocal.mem_common
#print axioms KneserLocal.common_antitone
#print axioms KneserLocal.common_extensive
#print axioms KneserLocal.common_triple
#print axioms KneserLocal.closure_mono
#print axioms KneserLocal.closure_extensive
#print axioms KneserLocal.closure_idempotent
#print axioms KneserLocal.common_strict
#print axioms KneserLocal.common_witness
#print axioms KneserLocal.chain_witness
#print axioms KneserLocal.closure_preserves_cross
#print axioms KneserLocal.closed_chain_bound
#print axioms KneserLocal.closed_chain_bound_any
#print axioms KneserLocal.changeIndices_card
#print axioms KneserLocal.changes_strict_on_indices
#print axioms KneserLocal.change_chain_bound
#print axioms KneserLocal.pair_chain_bound_generic
#print axioms KneserLocal.closed_pair_chain_bound
#print axioms KneserLocal.bicliqueSwap_involutive
#print axioms KneserLocal.bicliqueSwap_ne
#print axioms KneserLocal.biclique_chain_bound
#print axioms KneserLocal.rankChoices_nonempty
#print axioms KneserLocal.rank_mem
#print axioms KneserLocal.rank_le
#print axioms KneserLocal.rank_pos
#print axioms KneserLocal.rank_witness
#print axioms KneserLocal.append_chain
#print axioms KneserLocal.rank_strict
#print axioms KneserLocal.rank_orderIso
#print axioms KneserLocal.coverWord_support
#print axioms KneserLocal.cover_hom_iff
#print axioms KneserLocal.rankCoordinate_orderIso
#print axioms KneserLocal.orbitSign_nonzero
#print axioms KneserLocal.orbitSign_swap
#print axioms KneserLocal.rankLabel_swap
#print axioms KneserLocal.rankCoordinate_chain_injective
#print axioms KneserLocal.rankLabel_chain_nonzero
#print axioms KneserLocal.rankCoordinate_eq_of_comparable
#print axioms KneserLocal.chainVector_ne
#print axioms KneserLocal.chainVector_swap
#print axioms KneserLocal.chainVector_continuous
#print axioms KneserLocal.chainSphere_continuous
#print axioms KneserLocal.chainSphere_antipodal
#print axioms KneserLocal.pushWeights_continuous
#print axioms KneserLocal.pushWeights_swap
#print axioms KneserLocal.rawSwap_involutive
#print axioms KneserLocal.closePair_swap
#print axioms KneserLocal.wordSphereMap_continuous
#print axioms KneserLocal.wordSphereMap_antipodal
#print axioms KneserLocal.squareSum_positive
#print axioms KneserLocal.squareSum_continuous
#print axioms KneserLocal.radialEuclidean_continuous
#print axioms KneserLocal.radialEuclidean_antipodal
#print axioms KneserLocal.wordEuclideanMap_continuous
#print axioms KneserLocal.wordEuclideanMap_antipodal
