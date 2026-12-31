import Lee.Antichain
import Mathlib.Data.Finset.Powerset
namespace Lee
open scoped BigOperators
noncomputable section
open Classical
variable {R : Type*} [CommRing R]

def anti (A : Finset Cell) : Prop :=
  ∀ a ∈ A, ∀ b ∈ A, a≠b → ¬coordLE a b

def antis (S : Finset Cell) : Finset (Finset Cell) :=
  S.powerset.filter anti

theorem mem_antis (S A : Finset Cell) : A ∈ antis S ↔ A⊆S ∧ anti A := by
  simp [antis]

def globalPoly (S : Finset Cell) (q : R) : R :=
  ∑ A ∈ antis S, q^A.card

def incomparableSet (S : Finset Cell) (c : Cell) : Finset Cell :=
  S.filter (fun a => ¬coordLE a c ∧ ¬coordLE c a)

theorem coord_refl (a : Cell) : coordLE a a := ⟨le_rfl,le_rfl⟩

theorem anti_subset {A B : Finset Cell} (h : A⊆B) (ha : anti B) : anti A :=
  fun a hea b heb hne => ha a (h hea) b (h heb) hne

theorem incomparable_not_mem (S : Finset Cell) (c : Cell) : c ∉ incomparableSet S c := by
  simp [incomparableSet,coord_refl]

theorem antis_insert {S B : Finset Cell} {c : Cell} (hc : c∈S)
    (hB : B∈antis (incomparableSet S c)) : insert c B ∈ antis S := by
  rw [mem_antis] at hB ⊢
  constructor
  · intro a ha
    rcases Finset.mem_insert.mp ha with rfl | ha
    · exact hc
    · exact (Finset.mem_filter.mp (hB.1 ha)).1
  · intro a ha b hb hn
    rcases Finset.mem_insert.mp ha with hae | haB
    · subst a
      rcases Finset.mem_insert.mp hb with hbe | hbB
      · subst b; contradiction
      · exact (Finset.mem_filter.mp (hB.1 hbB)).2.2
    · rcases Finset.mem_insert.mp hb with hbe | hbB
      · subst b
        exact (Finset.mem_filter.mp (hB.1 haB)).2.1
      · exact hB.2 a haB b hbB hn

theorem antis_erase {S A : Finset Cell} {c : Cell} (hA : A∈antis S) (hc : c∈A) :
    A.erase c ∈ antis (incomparableSet S c) := by
  rw [mem_antis] at hA ⊢
  constructor
  · intro a ha
    obtain ⟨hne,hm⟩ := Finset.mem_erase.mp ha
    exact Finset.mem_filter.mpr ⟨hA.1 hm,hA.2 a hm c hc hne,hA.2 c hc a hm hne.symm⟩
  · exact anti_subset (Finset.erase_subset _ _) hA.2

theorem global_delete (S : Finset Cell) (c : Cell) (hc : c∈S) (q : R) :
    globalPoly S q = globalPoly (S.erase c) q + q*globalPoly (incomparableSet S c) q := by
  unfold globalPoly
  have he1 : (antis S).filter (fun A => c∉A) = antis (S.erase c) := by
    ext A
    simp only [Finset.mem_filter,mem_antis]
    constructor
    · rintro ⟨⟨hA,hanti⟩,hne⟩
      exact ⟨fun a ha => Finset.mem_erase.mpr ⟨by intro he; exact hne (he ▸ ha),hA ha⟩,hanti⟩
    · rintro ⟨hA,hanti⟩
      exact ⟨⟨fun a ha => (Finset.mem_erase.mp (hA ha)).2,hanti⟩,
        fun hc' => (Finset.mem_erase.mp (hA hc')).1 rfl⟩
  have he2 : (∑ B ∈ antis (incomparableSet S c), q*q^B.card) =
      ∑ A ∈ (antis S).filter (fun A => c∈A), q^A.card := by
    apply Finset.sum_bij (fun B _ => insert c B)
    · intro B hB
      exact Finset.mem_filter.mpr ⟨antis_insert hc hB,Finset.mem_insert_self _ _⟩
    · intro B hB D hD he
      have hB' : c∉B := fun hh => incomparable_not_mem S c ((mem_antis _ _).mp hB |>.1 hh)
      have hD' : c∉D := fun hh => incomparable_not_mem S c ((mem_antis _ _).mp hD |>.1 hh)
      have he' := congrArg (fun A => A.erase c) he
      simpa [Finset.erase_insert,hB',hD'] using he'
    · intro A hA
      obtain ⟨hA,hcA⟩ := Finset.mem_filter.mp hA
      exact ⟨A.erase c,antis_erase hA hcA,Finset.insert_erase hcA⟩
    · intro B hB
      have hB' : c∉B := fun hh => incomparable_not_mem S c ((mem_antis _ _).mp hB |>.1 hh)
      rw [Finset.card_insert_of_notMem hB',pow_succ,mul_comm]
  rw [Finset.mul_sum,he2,← he1]
  exact (Finset.sum_filter_add_sum_filter_not (s := antis S) (p := fun A => c∈A)
    (f := fun A => q^A.card)).symm.trans (add_comm _ _)

theorem map_antis {S T : Finset Cell} (f : Cell→Cell)
    (hf : ∀ a∈S, f a∈T)
    (horder : ∀ a∈S, ∀ b∈S, coordLE (f a) (f b) ↔ coordLE a b)
    {A : Finset Cell} (hA : A∈antis S) : A.image f ∈ antis T := by
  rw [mem_antis] at hA ⊢
  constructor
  · rintro a ha
    obtain ⟨b,hb,rfl⟩ := Finset.mem_image.mp ha
    exact hf b (hA.1 hb)
  · intro a ha b hb hne
    obtain ⟨a',ha',rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨b',hb',rfl⟩ := Finset.mem_image.mp hb
    rw [horder a' (hA.1 ha') b' (hA.1 hb')]
    exact hA.2 a' ha' b' hb' (fun he => hne (congrArg f he))

theorem globalPoly_transport (S T : Finset Cell) (f g : Cell→Cell)
    (hf : ∀ a∈S, f a∈T) (hg : ∀ a∈T, g a∈S)
    (hgf : ∀ a∈S, g (f a)=a) (hfg : ∀ a∈T, f (g a)=a)
    (horder : ∀ a∈S, ∀ b∈S, coordLE (f a) (f b) ↔ coordLE a b)
    (q : R) : globalPoly S q = globalPoly T q := by
  have horder' : ∀ a∈T, ∀ b∈T, coordLE (g a) (g b) ↔ coordLE a b := by
    intro a ha b hb
    rw [← horder _ (hg a ha) _ (hg b hb),hfg a ha,hfg b hb]
  have hback : ∀ A∈antis S, (A.image f).image g = A := by
    intro A hA
    have hs := ((mem_antis _ _).mp hA).1
    rw [Finset.image_image]
    ext a
    simp only [Finset.mem_image,Function.comp_apply]
    constructor
    · rintro ⟨b,hb,rfl⟩
      rwa [hgf b (hs hb)]
    · intro ha
      exact ⟨a,ha,hgf a (hs ha)⟩
  unfold globalPoly
  apply Finset.sum_bij (fun A _ => A.image f)
  · intro A hA
    exact map_antis f hf horder hA
  · intro A hA B hB he
    rw [← hback A hA,← hback B hB,he]
  · intro B hB
    refine ⟨B.image g,map_antis g hg horder' hB,?_⟩
    have hs := ((mem_antis _ _).mp hB).1
    rw [Finset.image_image]
    ext a
    simp only [Finset.mem_image,Function.comp_apply]
    constructor
    · rintro ⟨b,hb,rfl⟩
      rwa [hfg b (hs hb)]
    · intro ha
      exact ⟨a,ha,hfg a (hs ha)⟩
  · intro A hA
    congr 1
    symm
    apply Finset.card_image_of_injOn
    intro a ha b hb hab
    have hs := ((mem_antis _ _).mp hA).1
    rw [← hgf a (hs ha),← hgf b (hs hb),hab]

end
#print axioms Lee.mem_antis
#print axioms Lee.coord_refl
#print axioms Lee.anti_subset
#print axioms Lee.incomparable_not_mem
#print axioms Lee.antis_insert
#print axioms Lee.antis_erase
#print axioms Lee.global_delete
#print axioms Lee.map_antis
#print axioms Lee.globalPoly_transport

end Lee
