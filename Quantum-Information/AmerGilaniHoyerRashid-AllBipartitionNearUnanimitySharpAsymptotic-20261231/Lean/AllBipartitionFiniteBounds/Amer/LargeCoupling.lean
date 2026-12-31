import Amer.Coupling

namespace Amer
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
variable {V : Type*} [Fintype V] [DecidableEq V]

def GoodD (S : Finset V) (d : ℕ) (mu : ℝ) :=
  {D : Finset V // D.card=d ∧ ((D∩S).card:ℝ) ≤ 2*mu}

noncomputable instance goodDFintype (S : Finset V) (d : ℕ) (mu : ℝ) : Fintype (GoodD S d mu) :=
  by haveI : Finite (GoodD S d mu) := inferInstanceAs (Finite {D : Finset V // D.card=d ∧ ((D∩S).card:ℝ)≤2*mu}); exact Fintype.ofFinite _

def LeftPick (S : Finset V) (d : ℕ) (mu : ℝ) (D : GoodD S d mu) := ↥(S\D.val)
def RightPick (S : Finset V) (d : ℕ) (mu : ℝ) (D : GoodD S d mu) := ↥(Sᶜ\D.val)

instance leftFintype (S : Finset V) (d : ℕ) (mu : ℝ) (D : GoodD S d mu) :
    Fintype (LeftPick S d mu D) := inferInstanceAs (Fintype ↥(S\D.val))
instance rightFintype (S : Finset V) (d : ℕ) (mu : ℝ) (D : GoodD S d mu) :
    Fintype (RightPick S d mu D) := inferInstanceAs (Fintype ↥(Sᶜ\D.val))

def LargeSample (S : Finset V) (d : ℕ) (mu : ℝ) :=
  Σ D : GoodD S d mu, LeftPick S d mu D × RightPick S d mu D

noncomputable instance sampleFintype (S : Finset V) (d : ℕ) (mu : ℝ) :
    Fintype (LargeSample S d mu) := inferInstanceAs (Fintype (Σ D : GoodD S d mu, LeftPick S d mu D × RightPick S d mu D))

def sampleRect {S : Finset V} {d : ℕ} {mu : ℝ} (s : LargeSample S d mu) : Rectangle S d where
  D := s.1.val
  i := s.2.1.val
  B := {s.2.2.val}
  cardD := s.1.property.1
  memS := (Finset.mem_sdiff.mp s.2.1.property).1
  notD := (Finset.mem_sdiff.mp s.2.1.property).2
  Bnonempty := Finset.singleton_nonempty _
  Bsubset := by simp [(Finset.mem_sdiff.mp s.2.2.property).1]
  Bdisjoint := by
    rw [Finset.disjoint_left]
    intro v hv hb
    have he := Finset.mem_singleton.mp hb
    exact (Finset.mem_sdiff.mp s.2.2.property).2 (he ▸ hv)

noncomputable def baseMass (S : Finset V) (d : ℕ) (mu : ℝ) (D : GoodD S d mu) : ℝ :=
  conditionMass d (fun D => ((D∩S).card:ℝ) ≤ 2*mu) D.val

theorem baseMass_total (S : Finset V) (d : ℕ) (mu : ℝ)
    (h : 0 < event d (fun D : Finset V => ((D∩S).card:ℝ) ≤ 2*mu)) :
    ∑ D : GoodD S d mu,baseMass S d mu D = 1 := by
  classical
  have hh := condition_total d (fun D : Finset V => ((D∩S).card:ℝ) ≤ 2*mu) h
  -- identify the subtype sum with a filtered universal sum
  let T := Finset.univ.filter (fun D : Finset V => D.card=d ∧ ((D∩S).card:ℝ) ≤ 2*mu)
  have hsub : (∑ D : GoodD S d mu,baseMass S d mu D) =
      ∑ D∈T,conditionMass d (fun D => ((D∩S).card:ℝ) ≤ 2*mu) D := by
    apply Finset.sum_bij (fun D _ => D.val)
    · intro D _; simp [T,D.property]
    · intro a _ b _ h; exact Subtype.ext h
    · intro D hD
      have hh' : D.card=d ∧ ((D∩S).card:ℝ) ≤ 2*mu := by simpa [T] using hD
      exact ⟨⟨D,hh'⟩,Finset.mem_univ _,rfl⟩
    · intro D _; rfl
  rw [hsub]
  have he : ∑ D∈T,conditionMass d (fun D => ((D∩S).card:ℝ) ≤ 2*mu) D =
      ∑ D : Finset V, conditionMass d (fun D => ((D∩S).card:ℝ) ≤ 2*mu) D := by
    dsimp [T]
    rw [Finset.sum_filter]
    apply Finset.sum_congr rfl
    intro D _
    by_cases hD : D.card=d
    · by_cases hG : ((D∩S).card:ℝ) ≤ 2*mu <;> simp [hD,hG,conditionMass]
    · simp [hD,conditionMass,U_off d D hD]
  rw [he,hh]

theorem large_pick_sizes (S : Finset V) (d : ℕ) (mu : ℝ) (D : GoodD S d mu)
    (hl : Fintype.card V ≤ 2*Sᶜ.card)
    (hd : (d:ℝ) < Fintype.card V/32) (hmu : mu ≤ S.card/32) :
    (S.card:ℝ)/2 ≤ Fintype.card (LeftPick S d mu D) ∧
      (Sᶜ.card:ℝ)/2 ≤ Fintype.card (RightPick S d mu D) := by
  have h1 : (S\D.val).card+(D.val∩S).card=S.card := by
    rw [Finset.inter_comm]; exact Finset.card_sdiff_add_card_inter S D.val
  have h2 : (Sᶜ\D.val).card+(D.val∩Sᶜ).card=Sᶜ.card := by
    rw [Finset.inter_comm]; exact Finset.card_sdiff_add_card_inter Sᶜ D.val
  have h3 : (D.val∩Sᶜ).card ≤ d := by
    exact (Finset.card_le_card Finset.inter_subset_left).trans_eq D.property.1
  have h1' : ((S\D.val).card:ℝ)+(D.val∩S).card=S.card := by exact_mod_cast h1
  have h2' : ((Sᶜ\D.val).card:ℝ)+(D.val∩Sᶜ).card=Sᶜ.card := by exact_mod_cast h2
  have h3' : ((D.val∩Sᶜ).card:ℝ) ≤ d := by exact_mod_cast h3
  have hl' : (Fintype.card V:ℝ) ≤ 2*Sᶜ.card := by exact_mod_cast hl
  have ha := D.property.2
  change (S.card:ℝ)/2 ≤ Fintype.card ↥(S\D.val) ∧ (Sᶜ.card:ℝ)/2 ≤ Fintype.card ↥(Sᶜ\D.val)
  rw [Fintype.card_coe,Fintype.card_coe]
  constructor <;> linarith

noncomputable def sampleMass (S : Finset V) (d : ℕ) (mu : ℝ) (s : LargeSample S d mu) : ℝ :=
  baseMass S d mu s.1 *
    (Fintype.card (LeftPick S d mu s.1):ℝ)⁻¹ *
    (Fintype.card (RightPick S d mu s.1):ℝ)⁻¹

noncomputable def largeLaw (S : Finset V) (d : ℕ) (mu : ℝ)
    (h : 0 < event d (fun D : Finset V => ((D∩S).card:ℝ) ≤ 2*mu))
    (hL : ∀ D : GoodD S d mu, 0 < Fintype.card (LeftPick S d mu D))
    (hR : ∀ D : GoodD S d mu, 0 < Fintype.card (RightPick S d mu D)) : Law (LargeSample S d mu) where
  mass := sampleMass S d mu
  nonneg s := by
    unfold sampleMass baseMass conditionMass
    apply mul_nonneg (mul_nonneg _ (by positivity)) (by positivity)
    apply div_nonneg _ h.le
    split <;> simp [U_nonneg]
  total := by
    rw [show (∑ s : LargeSample S d mu,sampleMass S d mu s) =
      ∑ s : Σ D : GoodD S d mu, LeftPick S d mu D × RightPick S d mu D,sampleMass S d mu s from rfl,
      Fintype.sum_sigma]
    have he : ∑ D : GoodD S d mu,∑ p : LeftPick S d mu D × RightPick S d mu D,
        sampleMass S d mu ⟨D,p⟩ = ∑ D : GoodD S d mu,baseMass S d mu D := by
      apply Finset.sum_congr rfl
      intro D _
      have hl : (Fintype.card (LeftPick S d mu D):ℝ) ≠ 0 := by exact_mod_cast (hL D).ne'
      have hr : (Fintype.card (RightPick S d mu D):ℝ) ≠ 0 := by exact_mod_cast (hR D).ne'
      change (∑ _p : LeftPick S d mu D × RightPick S d mu D,baseMass S d mu D * (Fintype.card (LeftPick S d mu D):ℝ)⁻¹ * (Fintype.card (RightPick S d mu D):ℝ)⁻¹) = _
      simp only [Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Fintype.card_prod,Nat.cast_mul]
      field_simp [hl,hr]
    rw [he,baseMass_total S d mu h]


theorem sum_sample_right (S : Finset V) (d : ℕ) (mu : ℝ) (D : GoodD S d mu)
    (hR : 0 < Fintype.card (RightPick S d mu D)) (i : LeftPick S d mu D) :
    ∑ j : RightPick S d mu D,sampleMass S d mu ⟨D,(i,j)⟩ =
      baseMass S d mu D * (Fintype.card (LeftPick S d mu D):ℝ)⁻¹ := by
  have hr : (Fintype.card (RightPick S d mu D):ℝ) ≠ 0 := by exact_mod_cast hR.ne'
  change (∑ _j : RightPick S d mu D,baseMass S d mu D *
    (Fintype.card (LeftPick S d mu D):ℝ)⁻¹*(Fintype.card (RightPick S d mu D):ℝ)⁻¹) = _
  simp only [Finset.sum_const,nsmul_eq_mul,Finset.card_univ]
  field_simp [hr]

theorem sum_sample_left (S : Finset V) (d : ℕ) (mu : ℝ) (D : GoodD S d mu)
    (hL : 0 < Fintype.card (LeftPick S d mu D)) (j : RightPick S d mu D) :
    ∑ i : LeftPick S d mu D,sampleMass S d mu ⟨D,(i,j)⟩ =
      baseMass S d mu D * (Fintype.card (RightPick S d mu D):ℝ)⁻¹ := by
  have hl : (Fintype.card (LeftPick S d mu D):ℝ) ≠ 0 := by exact_mod_cast hL.ne'
  change (∑ _i : LeftPick S d mu D,baseMass S d mu D *
    (Fintype.card (LeftPick S d mu D):ℝ)⁻¹*(Fintype.card (RightPick S d mu D):ℝ)⁻¹) = _
  simp only [Finset.sum_const,nsmul_eq_mul,Finset.card_univ]
  field_simp [hl]

def LeftSample (S : Finset V) (d : ℕ) (mu : ℝ) := Σ D : GoodD S d mu, LeftPick S d mu D
def RightSample (S : Finset V) (d : ℕ) (mu : ℝ) := Σ D : GoodD S d mu, RightPick S d mu D

noncomputable instance leftSampleFintype (S : Finset V) (d : ℕ) (mu : ℝ) : Fintype (LeftSample S d mu) :=
  inferInstanceAs (Fintype (Σ D : GoodD S d mu, LeftPick S d mu D))
noncomputable instance rightSampleFintype (S : Finset V) (d : ℕ) (mu : ℝ) : Fintype (RightSample S d mu) :=
  inferInstanceAs (Fintype (Σ D : GoodD S d mu, RightPick S d mu D))

noncomputable def leftMass (S : Finset V) (d : ℕ) (mu : ℝ) (s : LeftSample S d mu) : ℝ :=
  baseMass S d mu s.1 * (Fintype.card (LeftPick S d mu s.1):ℝ)⁻¹
noncomputable def rightMass (S : Finset V) (d : ℕ) (mu : ℝ) (s : RightSample S d mu) : ℝ :=
  baseMass S d mu s.1 * (Fintype.card (RightPick S d mu s.1):ℝ)⁻¹

theorem sum_largeSample (S : Finset V) (d : ℕ) (mu : ℝ) (f : LargeSample S d mu → ℝ) :
    (∑ s : LargeSample S d mu,f s) =
      ∑ D : GoodD S d mu,∑ p : LeftPick S d mu D × RightPick S d mu D,f ⟨D,p⟩ :=
  Fintype.sum_sigma f

theorem sum_leftSample (S : Finset V) (d : ℕ) (mu : ℝ) (f : LeftSample S d mu → ℝ) :
    (∑ s : LeftSample S d mu,f s) =
      ∑ D : GoodD S d mu,∑ p : LeftPick S d mu D,f ⟨D,p⟩ :=
  Fintype.sum_sigma f

theorem sum_rightSample (S : Finset V) (d : ℕ) (mu : ℝ) (f : RightSample S d mu → ℝ) :
    (∑ s : RightSample S d mu,f s) =
      ∑ D : GoodD S d mu,∑ p : RightPick S d mu D,f ⟨D,p⟩ :=
  Fintype.sum_sigma f

theorem push_X_reduced (S : Finset V) (d : ℕ) (mu : ℝ)
    (hR : ∀ D : GoodD S d mu, 0 < Fintype.card (RightPick S d mu D)) (E : Finset V) :
    pushMass (sampleMass S d mu) (fun s => (sampleRect s).X) E =
      pushMass (leftMass S d mu) (fun s => insert s.2.val s.1.val) E := by
  classical
  unfold pushMass
  rw [sum_largeSample,sum_leftSample]
  apply Finset.sum_congr rfl
  intro D _
  rw [Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro i _
  by_cases h : insert i.val D.val = E
  · simp only [sampleRect,Rectangle.X,h,if_true,leftMass]
    exact sum_sample_right S d mu D (hR D) i
  · simp [sampleRect,Rectangle.X,h]

theorem push_Y_reduced (S : Finset V) (d : ℕ) (mu : ℝ)
    (hL : ∀ D : GoodD S d mu, 0 < Fintype.card (LeftPick S d mu D)) (E : Finset V) :
    pushMass (sampleMass S d mu) (fun s => (sampleRect s).Y) E =
      pushMass (rightMass S d mu) (fun s => insert s.2.val s.1.val) E := by
  classical
  unfold pushMass
  rw [sum_largeSample,sum_rightSample]
  apply Finset.sum_congr rfl
  intro D _
  rw [Fintype.sum_prod_type,Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  have hj : D.val ∪ {j.val} = insert j.val D.val := by ext v; simp
  by_cases h : insert j.val D.val = E
  · simp only [sampleRect,Rectangle.Y,hj,h,if_true,rightMass]
    exact sum_sample_left S d mu D (hL D) j
  · simp [sampleRect,Rectangle.Y,hj,h]

theorem push_D_reduced (S : Finset V) (d : ℕ) (mu : ℝ)
    (hL : ∀ D : GoodD S d mu, 0 < Fintype.card (LeftPick S d mu D))
    (hR : ∀ D : GoodD S d mu, 0 < Fintype.card (RightPick S d mu D)) (E : Finset V) :
    pushMass (sampleMass S d mu) (fun s => (sampleRect s).D) E =
      conditionMass d (fun D => ((D∩S).card:ℝ) ≤ 2*mu) E := by
  classical
  unfold pushMass
  rw [sum_largeSample]
  have he : (∑ D : GoodD S d mu, ∑ p : LeftPick S d mu D × RightPick S d mu D,
      if (sampleRect (⟨D,p⟩ : LargeSample S d mu)).D = E then sampleMass S d mu ⟨D,p⟩ else 0) =
      ∑ D : GoodD S d mu, if D.val=E then baseMass S d mu D else 0 := by
    apply Finset.sum_congr rfl
    intro D _
    by_cases h : D.val=E
    · simp only [sampleRect,h,if_true]
      rw [Fintype.sum_prod_type]
      simp_rw [sum_sample_right S d mu D (hR D)]
      have hl : (Fintype.card (LeftPick S d mu D):ℝ) ≠ 0 := by exact_mod_cast (hL D).ne'
      simp only [Finset.sum_const,nsmul_eq_mul,Finset.card_univ]
      field_simp [hl]
    · simp [sampleRect,h]
  have he' : (∑ D : GoodD S d mu, ∑ p : LeftPick S d mu D × RightPick S d mu D,
      if (fun s : LargeSample S d mu => (sampleRect s).D) ⟨D,p⟩ = E then sampleMass S d mu ⟨D,p⟩ else 0) =
      ∑ D : GoodD S d mu, if D.val=E then baseMass S d mu D else 0 := by
    convert he using 1
  trans (∑ D : GoodD S d mu, if D.val = E then baseMass S d mu D else 0)
  · refine Eq.trans ?_ he'
    apply Finset.sum_congr rfl
    intro D _
    apply Finset.sum_congr rfl
    intro p _
    by_cases h : D.val=E <;> simp [sampleRect,h]
  by_cases h : E.card=d ∧ ((E∩S).card:ℝ) ≤ 2*mu
  · let D : GoodD S d mu := ⟨E,h⟩
    rw [Finset.sum_eq_single D]
    · simp [D,baseMass]
    · intro i _ hi
      have hn : i.val≠E := fun he => hi (Subtype.ext he)
      simp [hn]
    · simp
  · have hzero : conditionMass d (fun D => ((D∩S).card:ℝ) ≤ 2*mu) E = 0 := by
      by_cases hD : E.card=d
      · exact condition_off _ _ _ (fun hh => h ⟨hD,hh⟩)
      · simp [conditionMass,U_off d E hD]
    rw [hzero]
    apply Finset.sum_eq_zero
    intro D _
    have hn : D.val≠E := fun he => h (he ▸ D.property)
    simp [hn]


noncomputable def fiberCount {X Y : Type*} [Fintype X] (f : X → Y) (y : Y) : ℕ := by
  classical
  exact (Finset.univ.filter (fun x => f x=y)).card

theorem pushMass_bound {X Y : Type*} [Fintype X] (p : X → ℝ) (f : X → Y) (y : Y)
    (c : ℝ) (h : ∀ x,f x=y → p x≤c) :
    pushMass p f y ≤ (fiberCount f y:ℝ)*c := by
  classical
  unfold pushMass fiberCount
  calc
    _ = ∑ x ∈ Finset.univ.filter (fun x => f x=y),p x := by
      rw [Finset.sum_filter]
    _ ≤ ∑ _x ∈ Finset.univ.filter (fun x => f x=y),c :=
      Finset.sum_le_sum (fun x hx => h x (Finset.mem_filter.mp hx).2)
    _ = _ := by simp

theorem fiberCount_le {X Y Z : Type*} [Fintype X] [Fintype Z] (f : X → Y) (y : Y)
    (g : {x : X // f x=y} → Z) (hg : Function.Injective g) :
    fiberCount f y ≤ Fintype.card Z := by
  classical
  let T := Finset.univ.filter (fun x : X => f x=y)
  let g' : T → Z := fun x => g ⟨x.val,(Finset.mem_filter.mp x.property).2⟩
  have hh : Function.Injective g' := fun a b hab => Subtype.ext
    (congrArg (fun z : {x : X // f x=y} => z.val) (hg hab))
  have h := Fintype.card_le_of_injective g' hh
  rw [Fintype.card_coe] at h
  exact h

theorem left_fiber_count (S : Finset V) (d : ℕ) (mu : ℝ) (E : Finset V) :
    fiberCount (fun s : LeftSample S d mu => insert s.2.val s.1.val) E ≤ (E∩S).card := by
  let f := fun s : LeftSample S d mu => insert s.2.val s.1.val
  let g : {x : LeftSample S d mu // f x=E} → ↥(E∩S) := fun x =>
    ⟨x.val.2.val,Finset.mem_inter.mpr ⟨by
      have hh : x.val.2.val∈f x.val := by simp [f]
      exact (congrArg (fun T : Finset V => x.val.2.val ∈ T) x.property).mp hh,(Finset.mem_sdiff.mp x.val.2.property).1⟩⟩
  have hg : Function.Injective g := by
    rintro ⟨⟨D,i⟩,hD⟩ ⟨⟨D',i'⟩,hD'⟩ he
    have hi : i.val=i'.val := congrArg Subtype.val he
    have h1 : insert i.val D.val=E := hD
    have h2 : insert i'.val D'.val=E := hD'
    have hn : i.val∉D.val := (Finset.mem_sdiff.mp i.property).2
    have hn' : i'.val∉D'.val := (Finset.mem_sdiff.mp i'.property).2
    have hDD : D.val=D'.val := by
      have hh := congrArg (fun T : Finset V => T.erase i.val) (h1.trans h2.symm)
      change (insert i.val D.val).erase i.val = (insert i'.val D'.val).erase i.val at hh
      rw [Finset.erase_insert hn,hi,Finset.erase_insert hn'] at hh
      exact hh
    have hD'' : D=D' := Subtype.ext hDD
    subst D'
    have hi' : i=i' := Subtype.ext hi
    subst i'
    rfl
  have hh := fiberCount_le f E g hg
  rw [Fintype.card_coe] at hh
  exact hh

theorem right_fiber_count (S : Finset V) (d : ℕ) (mu : ℝ) (E : Finset V) :
    fiberCount (fun s : RightSample S d mu => insert s.2.val s.1.val) E ≤ E.card := by
  let f := fun s : RightSample S d mu => insert s.2.val s.1.val
  let g : {x : RightSample S d mu // f x=E} → ↥E := fun x =>
    ⟨x.val.2.val,by
      have hh : x.val.2.val∈f x.val := by simp [f]
      exact (congrArg (fun T : Finset V => x.val.2.val ∈ T) x.property).mp hh⟩
  have hg : Function.Injective g := by
    rintro ⟨⟨D,i⟩,hD⟩ ⟨⟨D',i'⟩,hD'⟩ he
    have hi : i.val=i'.val := congrArg Subtype.val he
    have h1 : insert i.val D.val=E := hD
    have h2 : insert i'.val D'.val=E := hD'
    have hn : i.val∉D.val := (Finset.mem_sdiff.mp i.property).2
    have hn' : i'.val∉D'.val := (Finset.mem_sdiff.mp i'.property).2
    have hDD : D.val=D'.val := by
      have hh := congrArg (fun T : Finset V => T.erase i.val) (h1.trans h2.symm)
      change (insert i.val D.val).erase i.val = (insert i'.val D'.val).erase i.val at hh
      rw [Finset.erase_insert hn,hi,Finset.erase_insert hn'] at hh
      exact hh
    have hD'' : D=D' := Subtype.ext hDD
    subst D'
    have hi' : i=i' := Subtype.ext hi
    subst i'
    rfl
  have hh := fiberCount_le f E g hg
  rw [Fintype.card_coe] at hh
  exact hh

theorem Z_fiber_count (S : Finset V) (d : ℕ) (mu : ℝ) (E : Finset V) :
    fiberCount (fun s : LargeSample S d mu => (sampleRect s).Z) E ≤ (E∩S).card*E.card := by
  let f := fun s : LargeSample S d mu => (sampleRect s).Z
  let g : {x : LargeSample S d mu // f x=E} → ↥(E∩S) × ↥E :=
    fun x => (⟨x.val.2.1.val,Finset.mem_inter.mpr ⟨by
        have hh : x.val.2.1.val∈f x.val := by simp [f,sampleRect,Rectangle.Z]
        exact (congrArg (fun T : Finset V => x.val.2.1.val ∈ T) x.property).mp hh,
      (Finset.mem_sdiff.mp x.val.2.1.property).1⟩⟩,
      ⟨x.val.2.2.val,by
        have hh : x.val.2.2.val∈f x.val := by simp [f,sampleRect,Rectangle.Z]
        exact (congrArg (fun T : Finset V => x.val.2.2.val ∈ T) x.property).mp hh⟩)
  have hg : Function.Injective g := by
    rintro ⟨⟨D,i,j⟩,hD⟩ ⟨⟨D',i',j'⟩,hD'⟩ he
    have hi : i.val=i'.val := congrArg (fun p : ↥(E∩S) × ↥E => p.1.val) he
    have hj : j.val=j'.val := congrArg (fun p : ↥(E∩S) × ↥E => p.2.val) he
    have h1 : insert i.val (D.val∪{j.val})=E := hD
    have h2 : insert i'.val (D'.val∪{j'.val})=E := hD'
    have hni : i.val∉D.val := (Finset.mem_sdiff.mp i.property).2
    have hnj : j.val∉D.val := (Finset.mem_sdiff.mp j.property).2
    have hni' : i'.val∉D'.val := (Finset.mem_sdiff.mp i'.property).2
    have hnj' : j'.val∉D'.val := (Finset.mem_sdiff.mp j'.property).2
    have hneq : i.val≠j.val := fun h =>
      (Finset.mem_compl.mp (Finset.mem_sdiff.mp j.property).1) (h ▸ (Finset.mem_sdiff.mp i.property).1)
    have hneq' : i'.val≠j'.val := fun h =>
      (Finset.mem_compl.mp (Finset.mem_sdiff.mp j'.property).1) (h ▸ (Finset.mem_sdiff.mp i'.property).1)
    have hDD : D.val=D'.val := by
      have hh := congrArg (fun T : Finset V => (T.erase i.val).erase j.val) (h1.trans h2.symm)
      have hleft : (insert i.val (D.val∪{j.val})).erase i.val = D.val∪{j.val} :=
        Finset.erase_insert (by simp [hni,hneq])
      have hright : (insert i'.val (D'.val∪{j'.val})).erase i'.val = D'.val∪{j'.val} :=
        Finset.erase_insert (by simp [hni',hneq'])
      change ((insert i.val (D.val∪{j.val})).erase i.val).erase j.val = ((insert i'.val (D'.val∪{j'.val})).erase i.val).erase j.val at hh
      rw [hleft,hi,hj,hright] at hh
      have hL : (D.val∪{j.val}).erase j.val=D.val := by
        rw [Finset.union_singleton,Finset.erase_insert hnj]
      have hR : (D'.val∪{j'.val}).erase j'.val=D'.val := by
        rw [Finset.union_singleton,Finset.erase_insert hnj']
      -- the left erase index was rewritten, but j.val=j'.val
      rw [← hj,hL,hj,hR] at hh
      exact hh
    have hD'' : D=D' := Subtype.ext hDD
    subst D'
    have hi' : i=i' := Subtype.ext hi
    have hj' : j=j' := Subtype.ext hj
    subst i'; subst j'; rfl
  have hh := fiberCount_le f E g hg
  rw [Fintype.card_prod,Fintype.card_coe,Fintype.card_coe] at hh
  exact hh


theorem choose_ratio_one (n d : ℕ) (hd : d+1 ≤ n) :
    (n.choose (d+1):ℝ)/(n.choose d) = ((n:ℝ)-d)/(d+1) := by
  have hc : (n.choose d:ℝ) ≠ 0 := by exact_mod_cast (Nat.choose_pos (show d≤n by omega)).ne'
  have hp : (d:ℝ)+1 ≠ 0 := by positivity
  have hh : (n.choose (d+1):ℝ)*((d:ℝ)+1) = (n.choose d:ℝ)*((n:ℝ)-d) := by
    have hc' : (n.choose (d+1):ℝ)*((d:ℝ)+1) = (n.choose d:ℝ)*((n-d:ℕ):ℝ) := by exact_mod_cast Nat.choose_succ_right_eq n d
    rwa [Nat.cast_sub (by omega)] at hc'
  field_simp [hc,hp]
  exact hh

theorem choose_ratio_two (n d : ℕ) (hd : d+2 ≤ n) :
    (n.choose (d+2):ℝ)/(n.choose d) = (((n:ℝ)-d)*((n:ℝ)-d-1))/((d+1)*(d+2)) := by
  have h1 := choose_ratio_one n d (by omega)
  have h2 := choose_ratio_one n (d+1) (by omega)
  have hc : (n.choose (d+1):ℝ) ≠ 0 := by exact_mod_cast (Nat.choose_pos (show d+1≤n by omega)).ne'
  calc
    _ = (n.choose (d+2):ℝ)/(n.choose (d+1)) * ((n.choose (d+1):ℝ)/(n.choose d)) := by field_simp [hc]
    _ = _ := by rw [show d+2=d+1+1 by omega,h2,h1]; push_cast; rw [div_mul_div_comm]; congr 1 <;> ring

theorem large_sample_bounds (S : Finset V) (d : ℕ) (mu : ℝ)
    (hmean : (S.card:ℝ)*d/Fintype.card V ≤ mu) (hm : d ≤ Fintype.card V) (hmu0 : 0 < mu)
    (hk : 0 < S.card) (hl : Fintype.card V ≤ 2*Sᶜ.card)
    (hd : (d:ℝ) < Fintype.card V/32) (hmu : mu ≤ S.card/32)
    (D : GoodD S d mu) :
    baseMass S d mu D ≤ 2/(Fintype.card V).choose d ∧
    (Fintype.card (LeftPick S d mu D):ℝ)⁻¹ ≤ 2/S.card ∧
    (Fintype.card (RightPick S d mu D):ℝ)⁻¹ ≤ 2/Sᶜ.card := by
  have hh := large_D_density d hm S mu hmu0 hmean D.val
  have hc := large_pick_sizes S d mu D hl hd hmu
  have hk' : 0 < (S.card:ℝ)/2 := by positivity
  have hl' : 0 < (Sᶜ.card:ℝ)/2 := by
    have hn : 0 < Fintype.card V := hk.trans_le (Finset.card_le_univ S)
    have hn' : 0 < (Fintype.card V:ℝ) := by exact_mod_cast hn
    have hl'' : (Fintype.card V:ℝ) ≤ 2*Sᶜ.card := by exact_mod_cast hl
    linarith
  refine ⟨?_,?_,?_⟩
  · change baseMass S d mu D ≤ _
    simpa [baseMass,U,D.property.1,div_eq_mul_inv] using hh
  · calc
      _ ≤ ((S.card:ℝ)/2)⁻¹ := (inv_le_inv₀ (hk'.trans_le hc.1) hk').mpr hc.1
      _ = _ := by ring
  · calc
      _ ≤ ((Sᶜ.card:ℝ)/2)⁻¹ := (inv_le_inv₀ (hl'.trans_le hc.2) hl').mpr hc.2
      _ = _ := by ring

theorem large_X_support (S : Finset V) (d : ℕ) (mu : ℝ)
    (s : LeftSample S d mu) :
    (insert s.2.val s.1.val).card=d+1 ∧
    (((insert s.2.val s.1.val)∩S).card:ℝ) ≤ 2*mu+1 := by
  have hn := (Finset.mem_sdiff.mp s.2.property).2
  have hi := (Finset.mem_sdiff.mp s.2.property).1
  have he : (insert s.2.val s.1.val)∩S = insert s.2.val (s.1.val∩S) := by
    ext v; simp [hi]
  have hn' : s.2.val∉s.1.val∩S := by simp [hn]
  rw [Finset.card_insert_of_notMem hn,he,Finset.card_insert_of_notMem hn',s.1.property.1]
  have hh := s.1.property.2
  push_cast
  exact ⟨rfl,by linarith⟩

theorem large_Y_support (S : Finset V) (d : ℕ) (mu : ℝ)
    (s : RightSample S d mu) : (insert s.2.val s.1.val).card=d+1 := by
  rw [Finset.card_insert_of_notMem (Finset.mem_sdiff.mp s.2.property).2,s.1.property.1]

theorem large_Z_support (S : Finset V) (d : ℕ) (mu : ℝ)
    (s : LargeSample S d mu) :
    (sampleRect s).Z.card=d+2 ∧ (((sampleRect s).Z∩S).card:ℝ) ≤ 2*mu+1 := by
  have h := (sampleRect s).cards.2.2
  change (sampleRect s).Z.card=d+({s.2.2.val}:Finset V).card+1 at h
  have hh := (sampleRect s).restrictions.2.2.1
  rw [hh]
  exact ⟨by simpa [Nat.add_assoc] using h,(large_X_support S d mu ⟨s.1,s.2.1⟩).2⟩


theorem fiber_pos_exists {X Y : Type*} [Fintype X] (f : X → Y) (y : Y)
    (h : 0 < fiberCount f y) : ∃ x,f x=y := by
  classical
  obtain ⟨x,hx⟩ := Finset.card_pos.mp h
  exact ⟨x,(Finset.mem_filter.mp hx).2⟩

theorem large_X_density_actual (S : Finset V) (d : ℕ) (mu : ℝ)
    (hmuEq : mu = (S.card:ℝ)*(d+1:ℕ)/Fintype.card V) (hmu0 : 1/4<mu)
    (hk : 0 < S.card) (hl : Fintype.card V ≤ 2*Sᶜ.card)
    (hd : (d:ℝ) < Fintype.card V/32) (hmu : mu ≤ S.card/32)
    (hdn : d+2 ≤ Fintype.card V)
    (hR : ∀ D : GoodD S d mu, 0 < Fintype.card (RightPick S d mu D)) :
    density (pushMass (sampleMass S d mu) (fun s => (sampleRect s).X)) (d+1) 24 := by
  intro E
  rw [push_X_reduced S d mu hR]
  let f := fun s : LeftSample S d mu => insert s.2.val s.1.val
  let c : ℝ := 4/(((Fintype.card V).choose d:ℝ)*S.card)
  have hcn : 0 ≤ c := by positivity
  have hn : 0 < (Fintype.card V:ℝ) := by exact_mod_cast hk.trans_le (Finset.card_le_univ S)
  have hmean : (S.card:ℝ)*d/Fintype.card V ≤ mu := by
    rw [hmuEq]
    apply div_le_div_of_nonneg_right _ hn.le
    push_cast; nlinarith [show 0 ≤ (S.card:ℝ) by positivity]
  have hmass (s : LeftSample S d mu) : leftMass S d mu s ≤ c := by
    obtain ⟨h1,h2,_⟩ := large_sample_bounds S d mu hmean (by omega) (by linarith)
      hk hl hd hmu s.1
    have h := mul_le_mul h1 h2 (by positivity) (by positivity : 0 ≤ (2:ℝ)/(Fintype.card V).choose d)
    dsimp [leftMass,c]
    calc
      _ ≤ (2:ℝ)/(Fintype.card V).choose d * ((2:ℝ)/S.card) := h
      _ = _ := by rw [div_mul_div_comm]; norm_num
  have hf := pushMass_bound (leftMass S d mu) f E c (fun x _ => hmass x)
  by_cases hzero : fiberCount f E=0
  · rw [hzero,Nat.cast_zero,zero_mul] at hf
    simpa using hf.trans (show 0 ≤ 24*U (d+1) E by positivity [U_nonneg (d+1) E])
  have hcount := left_fiber_count S d mu E
  have hc := hf.trans (mul_le_mul_of_nonneg_right (show (fiberCount f E:ℝ) ≤ (E∩S).card by exact_mod_cast hcount) hcn)
  obtain ⟨s,hs⟩ := fiber_pos_exists f E (by omega)
  have hsupport := large_X_support S d mu s
  change f s = E at hs
  have hcard : E.card=d+1 := hs ▸ hsupport.1
  have ha : ((E∩S).card:ℝ) ≤ 2*mu+1 := hs ▸ hsupport.2
  have hratio := choose_ratio_one (Fintype.card V) d (by omega)
  have hchoose : 0 < ((Fintype.card V).choose (d+1):ℝ) := by exact_mod_cast Nat.choose_pos (show d+1≤Fintype.card V by omega)
  have hb := large_preimage_X (Fintype.card V) S.card (d+1) (E∩S).card d hn
    (by exact_mod_cast hk) (by positivity) (by positivity) (by simpa [hmuEq] using hmu0)
    (by positivity) (by simpa [hmuEq] using ha)
  have he : ((E∩S).card:ℝ)*c*((Fintype.card V).choose (d+1):ℝ) =
      (4*(E∩S).card/S.card)*(((Fintype.card V).choose (d+1):ℝ)/(Fintype.card V).choose d) := by
    dsimp [c]; ring
  have hfin : ((E∩S).card:ℝ)*c ≤ 24*U (d+1) E := by
    rw [U,if_pos hcard,← div_eq_mul_inv]
    apply (le_div_iff₀ hchoose).mpr
    rw [he,hratio]
    exact hb
  exact hc.trans hfin

theorem large_Y_density_actual (S : Finset V) (d : ℕ) (mu : ℝ)
    (hmuEq : mu = (S.card:ℝ)*(d+1:ℕ)/Fintype.card V) (hmu0 : 1/4<mu)
    (hk : 0 < S.card) (hl : Fintype.card V ≤ 2*Sᶜ.card)
    (hd : (d:ℝ) < Fintype.card V/32) (hmu : mu ≤ S.card/32)
    (hdn : d+2 ≤ Fintype.card V)
    (hL : ∀ D : GoodD S d mu, 0 < Fintype.card (LeftPick S d mu D)) :
    density (pushMass (sampleMass S d mu) (fun s => (sampleRect s).Y)) (d+1) 8 := by
  intro E
  rw [push_Y_reduced S d mu hL]
  let f := fun s : RightSample S d mu => insert s.2.val s.1.val
  let c : ℝ := 4/(((Fintype.card V).choose d:ℝ)*Sᶜ.card)
  have hcn : 0 ≤ c := by positivity
  have hn : 0 < (Fintype.card V:ℝ) := by exact_mod_cast hk.trans_le (Finset.card_le_univ S)
  have hl' : (Fintype.card V:ℝ)/2 ≤ Sᶜ.card := by
    have h : (Fintype.card V:ℝ) ≤ 2*Sᶜ.card := by exact_mod_cast hl
    linarith
  have hmean : (S.card:ℝ)*d/Fintype.card V ≤ mu := by
    rw [hmuEq]
    apply div_le_div_of_nonneg_right _ hn.le
    push_cast; nlinarith [show 0 ≤ (S.card:ℝ) by positivity]
  have hmass (s : RightSample S d mu) : rightMass S d mu s ≤ c := by
    obtain ⟨h1,_,h2⟩ := large_sample_bounds S d mu hmean (by omega) (by linarith)
      hk hl hd hmu s.1
    have h := mul_le_mul h1 h2 (by positivity) (by positivity : 0 ≤ (2:ℝ)/(Fintype.card V).choose d)
    dsimp [rightMass,c]
    calc
      _ ≤ (2:ℝ)/(Fintype.card V).choose d * ((2:ℝ)/Sᶜ.card) := h
      _ = _ := by rw [div_mul_div_comm]; norm_num
  have hf := pushMass_bound (rightMass S d mu) f E c (fun x _ => hmass x)
  by_cases hzero : fiberCount f E=0
  · rw [hzero,Nat.cast_zero,zero_mul] at hf
    simpa using hf.trans (show 0 ≤ 8*U (d+1) E by positivity [U_nonneg (d+1) E])
  have hcount := right_fiber_count S d mu E
  have hc := hf.trans (mul_le_mul_of_nonneg_right (show (fiberCount f E:ℝ) ≤ E.card by exact_mod_cast hcount) hcn)
  obtain ⟨s,hs⟩ := fiber_pos_exists f E (by omega)
  have hcard : E.card=d+1 := hs ▸ large_Y_support S d mu s
  have hratio := choose_ratio_one (Fintype.card V) d (by omega)
  have hchoose : 0 < ((Fintype.card V).choose (d+1):ℝ) := by exact_mod_cast Nat.choose_pos (show d+1≤Fintype.card V by omega)
  have hb := large_preimage_Y (Fintype.card V) Sᶜ.card (d+1) d hn hl' (by positivity) (by positivity)
  have he : (E.card:ℝ)*c*((Fintype.card V).choose (d+1):ℝ) =
      (4*E.card/Sᶜ.card)*(((Fintype.card V).choose (d+1):ℝ)/(Fintype.card V).choose d) := by
    dsimp [c]; ring
  have hfin : (E.card:ℝ)*c ≤ 8*U (d+1) E := by
    rw [U,if_pos hcard,← div_eq_mul_inv]
    apply (le_div_iff₀ hchoose).mpr
    rw [he,hratio,hcard]
    push_cast
    exact hb
  exact hc.trans hfin


theorem large_Z_density_actual (S : Finset V) (d : ℕ) (mu : ℝ)
    (hmuEq : mu = (S.card:ℝ)*(d+1:ℕ)/Fintype.card V) (hmu0 : 1/4<mu)
    (hk : 0 < S.card) (hl : Fintype.card V ≤ 2*Sᶜ.card)
    (hd : (d:ℝ) < Fintype.card V/32) (hmu : mu ≤ S.card/32)
    (hdn : d+2 ≤ Fintype.card V) :
    density (pushMass (sampleMass S d mu) (fun s => (sampleRect s).Z)) (d+2) 96 := by
  intro E
  let f := fun s : LargeSample S d mu => (sampleRect s).Z
  let c : ℝ := 8/(((Fintype.card V).choose d:ℝ)*S.card*Sᶜ.card)
  have hcn : 0 ≤ c := by positivity
  have hn : 0 < (Fintype.card V:ℝ) := by exact_mod_cast hk.trans_le (Finset.card_le_univ S)
  have hl' : (Fintype.card V:ℝ)/2 ≤ Sᶜ.card := by
    have h : (Fintype.card V:ℝ) ≤ 2*Sᶜ.card := by exact_mod_cast hl
    linarith
  have hmean : (S.card:ℝ)*d/Fintype.card V ≤ mu := by
    rw [hmuEq]
    apply div_le_div_of_nonneg_right _ hn.le
    push_cast; nlinarith [show 0 ≤ (S.card:ℝ) by positivity]
  have hmass (s : LargeSample S d mu) : sampleMass S d mu s ≤ c := by
    obtain ⟨h1,h2,h3⟩ := large_sample_bounds S d mu hmean (by omega) (by linarith)
      hk hl hd hmu s.1
    have hh := mul_le_mul h1 h2 (by positivity) (by positivity : 0 ≤ (2:ℝ)/(Fintype.card V).choose d)
    have hhh := mul_le_mul hh h3 (by positivity)
      (by positivity : 0 ≤ (2:ℝ)/(Fintype.card V).choose d * ((2:ℝ)/S.card))
    dsimp [sampleMass,c]
    calc
      _ ≤ (2:ℝ)/(Fintype.card V).choose d * ((2:ℝ)/S.card) * ((2:ℝ)/Sᶜ.card) := hhh
      _ = _ := by simp only [div_mul_div_comm]; norm_num
  have hf := pushMass_bound (sampleMass S d mu) f E c (fun x _ => hmass x)
  by_cases hzero : fiberCount f E=0
  · rw [hzero,Nat.cast_zero,zero_mul] at hf
    exact hf.trans (show 0 ≤ 96*U (d+2) E by positivity [U_nonneg (d+2) E])
  have hcount := Z_fiber_count S d mu E
  have hc := hf.trans (mul_le_mul_of_nonneg_right (show (fiberCount f E:ℝ) ≤ ((E∩S).card:ℝ)*E.card by exact_mod_cast hcount) hcn)
  obtain ⟨s,hs⟩ := fiber_pos_exists f E (by omega)
  have hsupport := large_Z_support S d mu s
  have hcard : E.card=d+2 := hs ▸ hsupport.1
  have ha : ((E∩S).card:ℝ) ≤ 2*mu+1 := hs ▸ hsupport.2
  have hratio := choose_ratio_two (Fintype.card V) d hdn
  have hchoose : 0 < ((Fintype.card V).choose (d+2):ℝ) := by exact_mod_cast Nat.choose_pos hdn
  have hdn' : (d:ℝ)+1 ≤ Fintype.card V := by exact_mod_cast (show d+1≤Fintype.card V by omega)
  have hb := large_preimage_Z (Fintype.card V) S.card Sᶜ.card (d+1) (E∩S).card d hn
    (by exact_mod_cast hk) hl' (by positivity) (by positivity) hdn'
    (by simpa [hmuEq] using hmu0) (by positivity) (by simpa [hmuEq] using ha)
  have he : (((E∩S).card:ℝ)*E.card)*c*((Fintype.card V).choose (d+2):ℝ) =
      (8*(E∩S).card*E.card/(S.card*Sᶜ.card))*(((Fintype.card V).choose (d+2):ℝ)/(Fintype.card V).choose d) := by
    dsimp [c]; ring
  have hfin : (((E∩S).card:ℝ)*E.card)*c ≤ 96*U (d+2) E := by
    rw [U,if_pos hcard,← div_eq_mul_inv]
    apply (le_div_iff₀ hchoose).mpr
    rw [he,hratio,hcard]
    push_cast
    convert hb using 1 <;> ring
  exact hc.trans hfin


theorem source_large_hard_lower (S : Finset V) (H : Finset ℕ) (d : ℕ) (eta : ℝ)
    (hk : 0 < S.card) (hl : Fintype.card V ≤ 2*Sᶜ.card)
    (he : eta = ((d+1:ℕ):ℝ)/Fintype.card V) (heta : eta ≤ 1/32)
    (hmu0 : 1/4 < S.card*eta) (hw : 0 ≤ wz H eta)
    (hz : d+1 ∉ H) (hdH : d ∈ H) (hZH : d+2 ∈ H)
    (hbound : ∀ m ∈ insert (d+1) H,m ≤ Fintype.card V)
    (a b : Finset V → Bool) :
    wz H eta*eta ≤ ∑ D,hardMass H (d+1) eta D * err d S a b D := by
  let mu : ℝ := S.card*eta
  have hn : 0 < (Fintype.card V:ℝ) := by exact_mod_cast hk.trans_le (Finset.card_le_univ S)
  have hepos : 0 < eta := by rw [he]; positivity
  have hmuEq : mu = (S.card:ℝ)*(d+1:ℕ)/Fintype.card V := by simp [mu,he,mul_div_assoc]
  have hmu' : mu ≤ S.card/32 := by
    dsimp [mu]
    have hh := mul_le_mul_of_nonneg_left heta (show 0 ≤ (S.card:ℝ) by positivity)
    linarith
  have hd : (d:ℝ) < Fintype.card V/32 := by
    have hh := (div_le_iff₀ hn).mp (he ▸ heta)
    push_cast at hh
    linarith
  have hdn : d+2 ≤ Fintype.card V := hbound _ (Finset.mem_insert_of_mem hZH)
  have hmean : (S.card:ℝ)*d/Fintype.card V ≤ mu := by
    rw [hmuEq]
    apply div_le_div_of_nonneg_right _ hn.le
    push_cast; nlinarith [show 0 ≤ (S.card:ℝ) by positivity]
  have hL (D : GoodD S d mu) : 0 < Fintype.card (LeftPick S d mu D) := by
    have hh := (large_pick_sizes S d mu D hl hd hmu').1
    have hk' : 0 < (S.card:ℝ) := by exact_mod_cast hk
    exact_mod_cast (show 0 < (Fintype.card (LeftPick S d mu D):ℝ) by linarith)
  have hR (D : GoodD S d mu) : 0 < Fintype.card (RightPick S d mu D) := by
    have hh := (large_pick_sizes S d mu D hl hd hmu').2
    have hl' : (Fintype.card V:ℝ) ≤ 2*Sᶜ.card := by exact_mod_cast hl
    exact_mod_cast (show 0 < (Fintype.card (RightPick S d mu D):ℝ) by linarith)
  have hg := large_good_mass d (by omega) S mu (by dsimp [mu]; linarith) hmean
  let law := largeLaw S d mu (by linarith) hL hR
  let hard := hardLaw H (d+1) eta hz hbound hepos.le hw
  have hD : density (pushMass law.mass (fun s => (sampleRect s).D)) d 2 := by
    intro E
    change pushMass (sampleMass S d mu) _ E ≤ _
    rw [push_D_reduced S d mu hL hR]
    exact large_D_density d (by omega) S mu (by dsimp [mu]; linarith) hmean E
  have hX := large_X_density_actual S d mu hmuEq hmu0 hk hl hd hmu' hdn hR
  have hY := large_Y_density_actual S d mu hmuEq hmu0 hk hl hd hmu' hdn hL
  have hZ := large_Z_density_actual S d mu hmuEq hmu0 hk hl hd hmu' hdn
  apply source_domination law sampleRect hard _ (mul_nonneg hw hepos.le) _ a b
  intro E
  change (wz H eta*eta)*cornerMass law sampleRect E ≤ hardMass H (d+1) eta E
  unfold cornerMass
  exact large_domination H d eta hepos heta hw hz hdH hZH _ _ _ _
    (fun E => push_nonneg law.mass _ law.nonneg E)
    (fun E => push_nonneg law.mass _ law.nonneg E)
    (fun E => push_nonneg law.mass _ law.nonneg E)
    (fun E => push_nonneg law.mass _ law.nonneg E) hD hX hY hZ E

end Amer
#print axioms Amer.baseMass_total
#print axioms Amer.large_pick_sizes
#print axioms Amer.sum_sample_right
#print axioms Amer.sum_sample_left
#print axioms Amer.sum_largeSample
#print axioms Amer.sum_leftSample
#print axioms Amer.sum_rightSample
#print axioms Amer.push_X_reduced
#print axioms Amer.push_Y_reduced
#print axioms Amer.push_D_reduced
#print axioms Amer.pushMass_bound
#print axioms Amer.fiberCount_le
#print axioms Amer.left_fiber_count
#print axioms Amer.right_fiber_count
#print axioms Amer.Z_fiber_count
#print axioms Amer.choose_ratio_one
#print axioms Amer.choose_ratio_two
#print axioms Amer.large_sample_bounds
#print axioms Amer.large_X_support
#print axioms Amer.large_Y_support
#print axioms Amer.large_Z_support
#print axioms Amer.fiber_pos_exists
#print axioms Amer.large_X_density_actual
#print axioms Amer.large_Y_density_actual
#print axioms Amer.large_Z_density_actual
#print axioms Amer.source_large_hard_lower
