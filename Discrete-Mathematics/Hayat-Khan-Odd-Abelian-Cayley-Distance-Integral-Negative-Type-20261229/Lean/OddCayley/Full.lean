import Mathlib.Tactic

open Finset
namespace OddCayley

variable {A B O : Type*} [AddCommGroup A] [AddCommGroup B] [Fintype O]

def Shares (χ : O → A →+ B) (g h : A) : Prop := ∃ i, χ i g ≠ 0 ∧ χ i h ≠ 0

def Sep (χ : O → A →+ B) (g h : A) : Prop := ¬ Shares χ g h

omit [Fintype O] in
theorem shares_symm (χ : O → A →+ B) (g h : A) :
    Shares χ g h ↔ Shares χ h g := by
  constructor <;> rintro ⟨i,h1,h2⟩ <;> exact ⟨i,h2,h1⟩

omit [Fintype O] in
theorem shares_neg (χ : O → A →+ B) (g h : A) :
    Shares χ g (-h) ↔ Shares χ g h := by
  simp [Shares,map_neg]

omit [Fintype O] in
theorem shares_add (χ : O → A →+ B) (g h t : A) :
    Shares χ (g+h) t → Shares χ g t ∨ Shares χ h t := by
  rintro ⟨i,hi,ht⟩
  by_cases hg : χ i g=0
  · right
    exact ⟨i,by simpa [map_add,hg] using hi,ht⟩
  · exact Or.inl ⟨i,hg,ht⟩

theorem orbit_strict (χ : A →+ B) (H : A → ℝ) (s : ℝ)
    (hs : 0 < s) (hzero : ∀ g, χ g=0 ↔ H g=0)
    (hker : ∀ g h, χ g=0 → H (g+h)=H h)
    (hlo : ∀ g, χ g≠0 → 7/8*s ≤ H g)
    (hhi : ∀ g, H g ≤ 3/2*s)
    (g h : A) :
    H (g+h) ≤ H g+H h ∧ (χ g≠0 → χ h≠0 → H (g+h)<H g+H h) := by
  have hh : ∀ hg : χ g≠0, ∀ hh : χ h≠0, H (g+h)<H g+H h := by
    intro hg hh
    linarith [hlo g hg,hlo h hh,hhi (g+h)]
  refine ⟨?_,hh⟩
  by_cases hg : χ g=0
  · rw [hker g h hg,(hzero g).mp hg,zero_add]
  · by_cases hh' : χ h=0
    · rw [add_comm g h,hker h g hh',(hzero h).mp hh',add_zero]
    · exact (hh hg hh').le

theorem loss_sum_strict (χ : O → A →+ B) (H : O → A → ℝ) (w s : O → ℝ)
    (hw : ∀ i, 0 < w i) (hs : ∀ i, 0 < s i)
    (hzero : ∀ i g, χ i g=0 ↔ H i g=0)
    (hker : ∀ i g h, χ i g=0 → H i (g+h)=H i h)
    (hlo : ∀ i g, χ i g≠0 → 7/8*s i ≤ H i g)
    (hhi : ∀ i g, H i g ≤ 3/2*s i)
    (g h : A) :
    (Shares χ g h → ∑ i,w i*H i (g+h) < (∑ i,w i*H i g)+(∑ i,w i*H i h)) ∧
    (Sep χ g h → ∑ i,w i*H i (g+h) = (∑ i,w i*H i g)+(∑ i,w i*H i h)) := by
  classical
  rw [← sum_add_distrib]
  constructor
  · rintro ⟨i,hg,hh⟩
    apply sum_lt_sum
    · intro j _
      rw [← mul_add]
      exact mul_le_mul_of_nonneg_left (orbit_strict (χ j) (H j) (s j) (hs j) (hzero j) (hker j) (hlo j) (hhi j) g h).1 (hw j).le
    · refine ⟨i,mem_univ _,?_⟩
      rw [← mul_add]
      exact mul_lt_mul_of_pos_left ((orbit_strict (χ i) (H i) (s i) (hs i) (hzero i) (hker i) (hlo i) (hhi i) g h).2 hg hh) (hw i)
  · intro hn
    apply sum_congr rfl
    intro i _
    by_cases hg : χ i g=0
    · rw [hker i g h hg,(hzero i g).mp hg,mul_zero,zero_add]
    · have hh : χ i h=0 := by
        by_contra hc
        exact hn ⟨i,hg,hc⟩
      rw [add_comm g h,hker i h g hh,(hzero i h).mp hh,mul_zero,add_zero]

variable (χ : O → A →+ B) (ell : A → ℕ)

structure MetricSupport : Prop where
  zero : ∀ g, ell g=0 ↔ g=0
  symm : ∀ g, ell (-g)=ell g
  active : ∀ g ≠ 0, Shares χ g g
  torsion : ∀ i g, χ i g≠0 → χ i g+χ i g≠0
  strict : ∀ g h, Shares χ g h → ell (g+h)<ell g+ell h
  sep : ∀ g h, Sep χ g h → ell (g+h)=ell g+ell h

omit [Fintype O] in
theorem shared_gens_sum (M : MetricSupport χ ell) (g h : A)
    (hg : ell g=1) (hh : ell h=1) (hs : Shares χ g h) :
    g+h=0 ∨ ell (g+h)=1 := by
  have hl := M.strict g h hs
  by_cases hz : ell (g+h)=0
  · exact Or.inl ((M.zero _).mp hz)
  · right; omega

omit [Fintype O] in
theorem transitive (M : MetricSupport χ ell) (g t h : A)
    (hg : ell g=1) (ht : ell t=1) (hh : ell h=1)
    (hgt : Shares χ g t) (hth : Shares χ t h) :
    Shares χ g h := by
  by_contra hsep
  have Hsep : Sep χ g h := hsep
  have hsum : ell (g+h)=2 := by rw [M.sep g h Hsep,hg,hh]
  obtain ⟨i,hi,hit⟩ := hgt
  have hih : χ i h=0 := by by_contra hz; exact hsep ⟨i,hi,hz⟩
  have ht' : ell (-t)=1 := by rw [M.symm,ht]
  have hgt' : Shares χ g (-t) := (shares_neg χ g t).2 ⟨i,hi,hit⟩
  have hht : Shares χ h t := (shares_symm χ t h).1 hth
  have hht' : Shares χ h (-t) := (shares_neg χ h t).2 hht
  have nz1 : g+t≠0 := by
    intro hz
    have hg' : g = -t := eq_neg_of_add_eq_zero_left hz
    exact hsep (by rw [hg']; exact (shares_symm χ h (-t)).1 hht')
  have nz2 : h-t≠0 := by
    intro hz
    have hh' : h=t := sub_eq_zero.mp hz
    exact hsep (by rw [hh']; exact ⟨i,hi,hit⟩)
  have nz3 : g-t≠0 := by
    intro hz
    have hg' : g=t := sub_eq_zero.mp hz
    exact hsep (by rwa [hg'])
  have nz4 : h+t≠0 := by
    intro hz
    have hh' : h = -t := eq_neg_of_add_eq_zero_left hz
    exact hsep (by rw [hh']; exact hgt')
  have e1 : ell (g+t)=1 := (shared_gens_sum χ ell M g t hg ht ⟨i,hi,hit⟩).resolve_left nz1
  have e2 : ell (h-t)=1 := by
    simpa [sub_eq_add_neg] using (shared_gens_sum χ ell M h (-t) hh ht' hht').resolve_left (by simpa [sub_eq_add_neg] using nz2)
  have e3 : ell (g-t)=1 := by
    simpa [sub_eq_add_neg] using (shared_gens_sum χ ell M g (-t) hg ht' hgt').resolve_left (by simpa [sub_eq_add_neg] using nz3)
  have e4 : ell (h+t)=1 := (shared_gens_sum χ ell M h t hh ht hht).resolve_left nz4
  by_cases hc : χ i (g+t)=0
  · have hn : χ i (g-t)≠0 := by
      intro hh0
      rw [map_add] at hc
      rw [map_sub] at hh0
      exact M.torsion i t hit (by
        have he : χ i g=χ i t := sub_eq_zero.mp hh0
        rwa [he] at hc)
    have hp : χ i (h+t)≠0 := by simpa [map_add,hih] using hit
    have hs := M.strict (g-t) (h+t) ⟨i,hn,hp⟩
    rw [e3,e4,show (g-t)+(h+t)=g+h by abel] at hs
    omega
  · have hp : χ i (h-t)≠0 := by simpa [map_sub,hih] using hit
    have hs := M.strict (g+t) (h-t) ⟨i,hc,hp⟩
    rw [e1,e2,show (g+t)+(h-t)=g+h by abel] at hs
    omega

omit [Fintype O] in
theorem generator_active (M : MetricSupport χ ell) (g : A) (hg : ell g=1) : Shares χ g g := by
  apply M.active
  intro hz
  have h := (M.zero g).2 hz
  omega

omit [Fintype O] in
def classSubgroup (M : MetricSupport χ ell) (g : A) (hg : ell g=1) : AddSubgroup A where
  carrier := {h | h=0 ∨ (ell h=1 ∧ Shares χ g h)}
  zero_mem' := Or.inl rfl
  add_mem' := by
    intro a b ha hb
    change a=0 ∨ (ell a=1 ∧ Shares χ g a) at ha
    change b=0 ∨ (ell b=1 ∧ Shares χ g b) at hb
    change a+b=0 ∨ (ell (a+b)=1 ∧ Shares χ g (a+b))
    rcases ha with rfl|⟨ha,hga⟩
    · simpa using hb
    rcases hb with rfl|⟨hb,hgb⟩
    · simpa using Or.inr ⟨ha,hga⟩
    have hab := transitive χ ell M a g b ha hg hb ((shares_symm χ g a).1 hga) hgb
    rcases shared_gens_sum χ ell M a b ha hb hab with hz|hs
    · exact Or.inl hz
    · right
      refine ⟨hs,?_⟩
      have hh := generator_active χ ell M (a+b) hs
      rcases shares_add χ a b (a+b) hh with h|h
      · exact transitive χ ell M g a (a+b) hg ha hs hga h
      · exact transitive χ ell M g b (a+b) hg hb hs hgb h
  neg_mem' := by
    intro a ha
    change a=0 ∨ (ell a=1 ∧ Shares χ g a) at ha
    change -a=0 ∨ (ell (-a)=1 ∧ Shares χ g (-a))
    rcases ha with rfl|⟨ha,hs⟩
    · simp
    · right
      exact ⟨(M.symm a).trans ha,(shares_neg χ g a).2 hs⟩

omit [Fintype O] in
theorem classes_disjoint_support (M : MetricSupport χ ell) (g h : A) (hg : ell g=1) (hh : ell h=1)
    (hsep : Sep χ g h) (a b : A)
    (ha : a ∈ classSubgroup χ ell M g hg) (hb : b ∈ classSubgroup χ ell M h hh) :
    Sep χ a b := by
  change a=0 ∨ (ell a=1 ∧ Shares χ g a) at ha
  change b=0 ∨ (ell b=1 ∧ Shares χ h b) at hb
  intro hab
  rcases ha with rfl|⟨ha,hga⟩
  · simp [Shares] at hab
  rcases hb with rfl|⟨hb,hhb⟩
  · simp [Shares] at hab
  have hgb := transitive χ ell M g a b hg ha hb hga hab
  exact hsep (transitive χ ell M g b h hg hb hh hgb ((shares_symm χ h b).1 hhb))

omit [Fintype O] in
theorem classes_same (M : MetricSupport χ ell) (g h : A) (hg : ell g=1) (hh : ell h=1)
    (hgh : Shares χ g h) :
    classSubgroup χ ell M g hg=classSubgroup χ ell M h hh := by
  ext a
  change (a=0 ∨ (ell a=1 ∧ Shares χ g a)) ↔ (a=0 ∨ (ell a=1 ∧ Shares χ h a))
  constructor
  · rintro (rfl|⟨ha,hga⟩)
    · exact Or.inl rfl
    · exact Or.inr ⟨ha,transitive χ ell M h g a hh hg ha ((shares_symm χ g h).1 hgh) hga⟩
  · rintro (rfl|⟨ha,hha⟩)
    · exact Or.inl rfl
    · exact Or.inr ⟨ha,transitive χ ell M g h a hg hh ha hgh hha⟩

omit [Fintype O] in
theorem disjoint_sum_injective {K : Type*} [Fintype K] (M : MetricSupport χ ell)
    (a : K → A) (hsep : ∀ i j, i ≠ j → Sep χ (a i) (a j))
    (hsum : ∑ i, a i=0) :
    ∀ i, a i=0 := by
  classical
  intro i
  by_contra hi
  obtain ⟨o,ho,_⟩ := M.active (a i) hi
  have hzero : ∀ j ≠ i, χ o (a j)=0 := by
    intro j hj
    by_contra hn
    exact hsep i j (Ne.symm hj) ⟨o,ho,hn⟩
  have hχ : ∑ j, χ o (a j)=0 := by rw [← map_sum,hsum,map_zero]
  have hh : ∑ j, χ o (a j)=χ o (a i) := by
    rw [← sum_erase_add univ (fun j => χ o (a j)) (mem_univ i)]
    have hz : ∑ j ∈ univ.erase i, χ o (a j)=0 :=
      sum_eq_zero (fun j hj => hzero j (mem_erase.mp hj).1)
    rw [hz,zero_add]
  exact ho (hh.symm.trans hχ)

omit [Fintype O] in
theorem odd_image_no_two_torsion [Fintype A] (hodd : Odd (Fintype.card A))
    (f : A →+ B) (g : A) (hg : f g≠0) :
    f g+f g≠0 := by
  intro hh
  obtain ⟨k,hk⟩ := hodd
  have hz : (Fintype.card A) • g = 0 := card_nsmul_eq_zero
  have hz' : (Fintype.card A) • f g=0 := by rw [← map_nsmul,hz,map_zero]
  rw [hk,add_nsmul,mul_nsmul,two_nsmul,hh,nsmul_zero,one_nsmul,zero_add] at hz'
  exact hg hz'

theorem from_orbit_losses [Fintype A] (hodd : Odd (Fintype.card A))
    (H : O → A → ℝ) (w s : O → ℝ)
    (hw : ∀ i, 0 < w i) (hs : ∀ i, 0 < s i)
    (hzero : ∀ i g, χ i g=0 ↔ H i g=0)
    (hker : ∀ i g h, χ i g=0 → H i (g+h)=H i h)
    (hlo : ∀ i g, χ i g≠0 → 7/8*s i ≤ H i g)
    (hhi : ∀ i g, H i g ≤ 3/2*s i)
    (hmetric : ∀ g, (ell g : ℝ)=∑ i,w i*H i g)
    (hz : ∀ g, ell g=0 ↔ g=0)
    (hsymm : ∀ g, ell (-g)=ell g) :
    MetricSupport χ ell := by
  refine ⟨hz,hsymm,?_,?_,?_,?_⟩
  · intro g hg
    by_contra hn
    have hh : ∀ i, H i g=0 := by
      intro i
      apply (hzero i g).mp
      by_contra hz'
      exact hn ⟨i,hz',hz'⟩
    have h := hmetric g
    simp [hh] at h
    exact hg ((hz g).mp h)
  · intro i g
    exact odd_image_no_two_torsion hodd (χ i) g
  · intro g h hgh
    have h := (loss_sum_strict χ H w s hw hs hzero hker hlo hhi g h).1 hgh
    rw [← hmetric,← hmetric,← hmetric] at h
    exact_mod_cast h
  · intro g h hgh
    have h := (loss_sum_strict χ H w s hw hs hzero hker hlo hhi g h).2 hgh
    rw [← hmetric,← hmetric,← hmetric] at h
    exact_mod_cast h

omit [Fintype O] in
theorem direct_product_of_classes {K : Type*} [Fintype K] (M : MetricSupport χ ell)
    (r : K → A) (hr : ∀ k, ell (r k)=1)
    (hsep : ∀ i j, i≠j → Sep χ (r i) (r j))
    (hcover : ∀ a, ell a=1 → ∃ k, Shares χ (r k) a)
    (hgen : AddSubgroup.closure {a | ell a=1}=⊤) :
    ∃ f : (∀ k, classSubgroup χ ell M (r k) (hr k)) →+ A,
      Function.Bijective f ∧ ∀ a, f a=∑ k, (a k : A) := by
  classical
  let f : (∀ k, classSubgroup χ ell M (r k) (hr k)) →+ A :=
    { toFun := fun a => ∑ k, (a k : A)
      map_zero' := by simp
      map_add' := by intro a b; simp [sum_add_distrib] }
  refine ⟨f,⟨?_,?_⟩,fun _ => rfl⟩
  · intro a b hab
    have hsum : (∑ k, ((a k : A)-(b k : A)))=0 := by
      rw [sum_sub_distrib]
      exact sub_eq_zero.mpr hab
    have hsep' : ∀ i j, i≠j → Sep χ ((a i : A)-(b i : A)) ((a j : A)-(b j : A)) := by
      intro i j hij
      exact classes_disjoint_support χ ell M (r i) (r j) (hr i) (hr j) (hsep i j hij) _ _
        ((classSubgroup χ ell M (r i) (hr i)).sub_mem (a i).2 (b i).2)
        ((classSubgroup χ ell M (r j) (hr j)).sub_mem (a j).2 (b j).2)
    have hz := disjoint_sum_injective χ ell M (fun k => (a k : A)-(b k : A)) hsep' hsum
    funext k
    exact Subtype.ext (sub_eq_zero.mp (hz k))
  · have hmem : {a | ell a=1} ⊆ f.range := by
      intro a ha
      obtain ⟨k,hk⟩ := hcover a ha
      have hsub : a ∈ classSubgroup χ ell M (r k) (hr k) := Or.inr ⟨ha,hk⟩
      let v : ∀ j, classSubgroup χ ell M (r j) (hr j) :=
        fun j => if h : j=k then h ▸ ⟨a,hsub⟩ else 0
      refine ⟨v,?_⟩
      change (∑ j, (v j : A))=a
      have hv : ∀ j, (v j : A) = if j=k then a else 0 := by
        intro j
        by_cases hj : j=k
        · subst j; simp [v]
        · simp [v,hj]
      simp_rw [hv]
      simp
    have htop : (⊤ : AddSubgroup A) ≤ f.range := by
      rw [← hgen]
      exact (AddSubgroup.closure_le _).mpr hmem
    intro a
    exact htop (AddSubgroup.mem_top a)

omit [Fintype O] in
def generatorSetoid (M : MetricSupport χ ell) : Setoid {a : A // ell a=1} where
  r := fun a b => Shares χ a.1 b.1
  iseqv := ⟨fun a => generator_active χ ell M a.1 a.2,
    fun h => (shares_symm χ _ _).1 h,
    fun {a b c} h1 h2 => transitive χ ell M a.1 b.1 c.1 a.2 b.2 c.2 h1 h2⟩

omit [Fintype O] in
noncomputable def representative (M : MetricSupport χ ell)
    (k : Quotient (generatorSetoid χ ell M)) : {a : A // ell a=1} :=
  k.out

omit [Fintype O] in
theorem exact_product_classification [Fintype A] (M : MetricSupport χ ell)
    (hgen : AddSubgroup.closure {a | ell a=1}=⊤) :
    letI : Fintype (Quotient (generatorSetoid χ ell M)) := Fintype.ofFinite _
    ∃ f : (∀ k : Quotient (generatorSetoid χ ell M),
      classSubgroup χ ell M (representative χ ell M k).1 (representative χ ell M k).2) →+ A,
      Function.Bijective f ∧ ∀ a, f a=∑ k, (a k : A) := by
  classical
  let K := Quotient (generatorSetoid χ ell M)
  letI : Fintype K := Fintype.ofFinite K
  let r : K → A := fun k => (representative χ ell M k).1
  have hr : ∀ k, ell (r k)=1 := fun k => (representative χ ell M k).2
  have hsep : ∀ i j, i≠j → Sep χ (r i) (r j) := by
    intro i j hij h
    have he : (Quotient.mk (generatorSetoid χ ell M) (representative χ ell M i)) =
        Quotient.mk (generatorSetoid χ ell M) (representative χ ell M j) := Quotient.sound h
    change (Quotient.mk _ i.out) = Quotient.mk _ j.out at he
    rw [Quotient.out_eq,Quotient.out_eq] at he
    exact hij he
  have hcover : ∀ a, ell a=1 → ∃ k, Shares χ (r k) a := by
    intro a ha
    refine ⟨Quotient.mk (generatorSetoid χ ell M) ⟨a,ha⟩,?_⟩
    exact @Quotient.mk_out _ (generatorSetoid χ ell M) ⟨a,ha⟩
  exact direct_product_of_classes χ ell M r hr hsep hcover hgen

omit [Fintype O] in
theorem product_adjacency {K : Type*} [Fintype K]
    (M : MetricSupport χ ell) (r : K → A) (hr : ∀ k, ell (r k)=1)
    (hcover : ∀ a, ell a=1 → ∃ k, Shares χ (r k) a)
    (f : (∀ k, classSubgroup χ ell M (r k) (hr k)) →+ A)
    (hinj : Function.Injective f) (hf : ∀ a, f a=∑ k, (a k : A))
    (a b : ∀ k, classSubgroup χ ell M (r k) (hr k)) :
    ell (f a-f b)=1 ↔ ∃ k, a k≠b k ∧ ∀ j ≠ k, a j=b j := by
  classical
  have hdiff : f (a-b)=f a-f b := map_sub f a b
  constructor
  · intro h
    obtain ⟨k,hk⟩ := hcover (f a-f b) h
    have hsub : f a-f b ∈ classSubgroup χ ell M (r k) (hr k) := Or.inr ⟨h,hk⟩
    let v : ∀ j, classSubgroup χ ell M (r j) (hr j) :=
      fun j => if h : j=k then h ▸ ⟨f a-f b,hsub⟩ else 0
    have hv : ∀ j, (v j : A)= if j=k then f a-f b else 0 := by
      intro j
      by_cases hj : j=k
      · subst j; simp [v]
      · simp [v,hj]
    have hs : f v=f a-f b := by rw [hf]; simp_rw [hv]; simp
    have hEq : a-b=v := hinj (hdiff.trans hs.symm)
    refine ⟨k,?_,?_⟩
    · intro hab
      have hzero : (v k : A)=0 := by rw [← hEq]; simp [hab]
      have hh := hv k
      rw [if_pos rfl,hzero] at hh
      have := (M.zero (f a-f b)).2 hh.symm
      omega
    · intro j hj
      have hvj := hv j
      rw [if_neg hj,← hEq] at hvj
      exact Subtype.ext (sub_eq_zero.mp hvj)
  · rintro ⟨k,hk,hrest⟩
    have hh : f a-f b = (a k : A)-(b k : A) := by
      rw [← hdiff,hf]
      have he : ∀ j, ((a-b) j : A)= if j=k then (a k : A)-(b k : A) else 0 := by
        intro j
        by_cases hj : j=k
        · subst j; simp
        · simp [hj,hrest j hj]
      simp_rw [he]
      simp
    rw [hh]
    have hm : (a k : A)-(b k : A) ∈ classSubgroup χ ell M (r k) (hr k) :=
      (classSubgroup χ ell M (r k) (hr k)).sub_mem (a k).2 (b k).2
    change (a k : A)-(b k : A)=0 ∨ (ell ((a k : A)-(b k : A))=1 ∧ _) at hm
    rcases hm with hz|⟨hl,_⟩
    · exact False.elim (hk (Subtype.ext (sub_eq_zero.mp hz)))
    · exact hl

end OddCayley

#print axioms OddCayley.shares_symm
#print axioms OddCayley.shares_neg
#print axioms OddCayley.shares_add
#print axioms OddCayley.orbit_strict
#print axioms OddCayley.loss_sum_strict
#print axioms OddCayley.shared_gens_sum
#print axioms OddCayley.transitive
#print axioms OddCayley.generator_active
#print axioms OddCayley.classes_disjoint_support
#print axioms OddCayley.classes_same
#print axioms OddCayley.disjoint_sum_injective
#print axioms OddCayley.odd_image_no_two_torsion
#print axioms OddCayley.from_orbit_losses
#print axioms OddCayley.direct_product_of_classes
#print axioms OddCayley.exact_product_classification
#print axioms OddCayley.product_adjacency
