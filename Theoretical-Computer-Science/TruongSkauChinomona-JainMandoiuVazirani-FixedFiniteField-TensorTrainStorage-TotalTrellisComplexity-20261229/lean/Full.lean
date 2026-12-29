import Mathlib.Tactic
namespace HalfBlock

variable {I : Type*}
def times (h : ℕ) (pos : I × Fin (2*h) → ℕ) (i : I) : Finset ℕ :=
  Finset.univ.image (fun j : Fin (2*h) => pos (i,j))

theorem times_card (h : ℕ) (pos : I × Fin (2*h) → ℕ) (hinj : Function.Injective pos) (i : I) :
    (times h pos i).card=2*h := by
  unfold times
  rw [Finset.card_image_of_injective _ (fun a b hab => (Prod.mk.inj (hinj hab)).2),Finset.card_fin]

def sortedTime (h : ℕ) (pos : I × Fin (2*h) → ℕ) (hinj : Function.Injective pos) (i : I) :=
  (times h pos i).orderEmbOfFin (times_card h pos hinj i)

def threshold (h : ℕ) (hh : 0<h) (pos : I × Fin (2*h) → ℕ)
    (hinj : Function.Injective pos) (i : I) : ℕ :=
  sortedTime h pos hinj i ⟨h-1,by omega⟩

theorem threshold_mem (h : ℕ) (hh : 0<h) (pos : I × Fin (2*h) → ℕ)
    (hinj : Function.Injective pos) (i : I) :
    threshold h hh pos hinj i ∈ times h pos i :=
  Finset.orderEmbOfFin_mem _ _ _

theorem threshold_injective (h : ℕ) (hh : 0<h) (pos : I × Fin (2*h) → ℕ)
    (hinj : Function.Injective pos) :
    Function.Injective (threshold h hh pos hinj) := by
  intro i j hij
  obtain ⟨a,_,ha⟩ := Finset.mem_image.mp (threshold_mem h hh pos hinj i)
  obtain ⟨b,_,hb⟩ := Finset.mem_image.mp (threshold_mem h hh pos hinj j)
  exact (Prod.mk.inj (hinj (ha.trans (hij.trans hb.symm)))).1

theorem earlier_half (h : ℕ) (hh : 0<h) (pos : I × Fin (2*h) → ℕ)
    (hinj : Function.Injective pos) (i : I) (T : ℕ)
    (hT : threshold h hh pos hinj i≤T) :
    h ≤ ((times h pos i).filter (fun t => t≤T)).card := by
  let f : Fin h → ℕ := fun j => sortedTime h pos hinj i ⟨j.val,by omega⟩
  have hf : Function.Injective f := fun x y he => Fin.ext (congrArg (fun j : Fin (2*h) => j.val)
      ((sortedTime h pos hinj i).injective he))
  have hc : (Finset.univ.image f).card=h := by rw [Finset.card_image_of_injective _ hf,Finset.card_fin]
  apply hc.ge.trans
  apply Finset.card_le_card
  intro t ht
  obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp ht
  apply Finset.mem_filter.mpr
  refine ⟨Finset.orderEmbOfFin_mem _ _ _,?_⟩
  have hle : (⟨j.val,by omega⟩ : Fin (2*h)) ≤ ⟨h-1,by omega⟩ := by
    change j.val≤h-1
    omega
  exact ((sortedTime h pos hinj i).monotone hle).trans hT

theorem later_half (h : ℕ) (hh : 0<h) (pos : I × Fin (2*h) → ℕ)
    (hinj : Function.Injective pos) (i : I) (T : ℕ)
    (hT : T≤threshold h hh pos hinj i) :
    h ≤ ((times h pos i).filter (fun t => T<t)).card := by
  let f : Fin h → ℕ := fun j => sortedTime h pos hinj i ⟨h+j.val,by omega⟩
  have hf : Function.Injective f := by
    intro x y he
    have he' := congrArg Fin.val ((sortedTime h pos hinj i).injective he)
    change h+x.val=h+y.val at he'
    exact Fin.ext (by omega)
  have hc : (Finset.univ.image f).card=h := by rw [Finset.card_image_of_injective _ hf,Finset.card_fin]
  apply hc.ge.trans
  apply Finset.card_le_card
  intro t ht
  obtain ⟨j,_,rfl⟩ := Finset.mem_image.mp ht
  apply Finset.mem_filter.mpr
  refine ⟨Finset.orderEmbOfFin_mem _ _ _,?_  ⟩
  have hlt : (⟨h-1,by omega⟩ : Fin (2*h)) < ⟨h+j.val,by omega⟩ := by
    change h-1<h+j.val
    omega
  exact hT.trans_lt ((sortedTime h pos hinj i).strictMono hlt)

section RankLoss
variable {F V : Type*} [Field F] [AddCommGroup V] [Module F V] [FiniteDimensional F V]

theorem codim_one_completion (P Q : Submodule F V) (hPQ : P≤Q)
    (hcodim : Module.finrank F Q≤Module.finrank F P+1) :
    ∃ v : V, Q=P⊔Submodule.span F {v} := by
  classical
  by_cases he : P=Q
  · exact ⟨0,by simp [he]⟩
  have hstrict : P<Q := lt_of_le_of_ne hPQ he
  have hn : ¬ Q≤P := not_le_of_gt hstrict
  obtain ⟨v,hv,hnv⟩ := SetLike.not_le_iff_exists.mp hn
  let S := P⊔Submodule.span F {v}
  have hS : S≤Q := sup_le hPQ ((Submodule.span_singleton_le_iff_mem _ _).mpr hv)
  have hvS : v∈S := (show Submodule.span F {v} ≤ S from le_sup_right) (Submodule.subset_span (Set.mem_singleton v))
  have hs : P<S := lt_of_le_of_ne le_sup_left (fun e => hnv (e.symm ▸ hvS))
  have hdim := Submodule.finrank_strictMono (K:=F) hs
  change Module.finrank F P < Module.finrank F S at hdim
  exact ⟨v,(Submodule.eq_of_le_of_finrank_le hS (by omega)).symm⟩

theorem union_rank_loss (s : Finset I) (P Q : I → Submodule F V)
    (hPQ : ∀ i∈s,P i≤Q i)
    (hcodim : ∀ i∈s,Module.finrank F (Q i)≤Module.finrank F (P i)+1) :
    Module.finrank F ↥(s.sup Q)≤Module.finrank F ↥(s.sup P)+s.card := by
  classical
  have hex : ∀ i, i∈s → ∃ v, Q i=P i⊔Submodule.span F {v} :=
    fun i hi => codim_one_completion (P i) (Q i) (hPQ i hi) (hcodim i hi)
  let g : I → V := fun i => if hi : i∈s then Classical.choose (hex i hi) else 0
  have hg : ∀ i∈s,Q i=P i⊔Submodule.span F {g i} := by
    intro i hi
    simp only [g,dif_pos hi]
    exact Classical.choose_spec (hex i hi)
  let W := Submodule.span F (↑(s.image g) : Set V)
  have hle : s.sup Q≤(s.sup P)⊔W := by
    apply Finset.sup_le
    intro i hi
    rw [hg i hi]
    apply sup_le_sup (Finset.le_sup hi)
    exact (Submodule.span_singleton_le_iff_mem _ _).mpr
      (Submodule.subset_span (Finset.mem_image_of_mem g hi))
  have hW : Module.finrank F W≤s.card := by
    have h := finrank_span_le_card (R:=F) (↑(s.image g) : Set V)
    simp only [Finset.toFinset_coe] at h
    exact h.trans Finset.card_image_le
  have hr := Submodule.finrank_mono hle
  have hdim := Submodule.finrank_sup_add_finrank_inf_eq (s.sup P) W
  omega

def before (h : ℕ) (pos : I × Fin (2*h) → ℕ) (i : I) (T : ℕ) : Finset (Fin (2*h)) :=
  Finset.univ.filter (fun j => pos (i,j)≤T)
def after (h : ℕ) (pos : I × Fin (2*h) → ℕ) (i : I) (T : ℕ) : Finset (Fin (2*h)) :=
  Finset.univ.filter (fun j => T<pos (i,j))

theorem before_count (h : ℕ) (hh : 0<h) (pos : I × Fin (2*h) → ℕ)
    (hinj : Function.Injective pos) (i : I) (T : ℕ) (hT : threshold h hh pos hinj i≤T) :
    h≤(before h pos i T).card := by
  have he : (before h pos i T).image (fun j => pos (i,j)) =
      (times h pos i).filter (fun t => t≤T) := by
    ext t
    simp only [before,times,Finset.mem_image,Finset.mem_filter,Finset.mem_univ,true_and]
    exact ⟨fun ⟨j,hj,he⟩ => ⟨⟨j,he⟩,he ▸ hj⟩,
      fun ⟨⟨j,he⟩,ht⟩ => ⟨j,he.symm ▸ ht,he⟩⟩
  have h1 := earlier_half h hh pos hinj i T hT
  rw [← he,Finset.card_image_of_injective _ (fun a b hab => (Prod.mk.inj (hinj hab)).2)] at h1
  exact h1

theorem after_count (h : ℕ) (hh : 0<h) (pos : I × Fin (2*h) → ℕ)
    (hinj : Function.Injective pos) (i : I) (T : ℕ) (hT : T≤threshold h hh pos hinj i) :
    h≤(after h pos i T).card := by
  have he : (after h pos i T).image (fun j => pos (i,j)) =
      (times h pos i).filter (fun t => T<t) := by
    ext t
    simp only [after,times,Finset.mem_image,Finset.mem_filter,Finset.mem_univ,true_and]
    exact ⟨fun ⟨j,hj,he⟩ => ⟨⟨j,he⟩,he ▸ hj⟩,
      fun ⟨⟨j,he⟩,ht⟩ => ⟨j,he.symm ▸ ht,he⟩⟩
  have h1 := later_half h hh pos hinj i T hT
  rw [← he,Finset.card_image_of_injective _ (fun a b hab => (Prod.mk.inj (hinj hab)).2)] at h1
  exact h1

theorem threshold_rank_bound [Fintype I] [DecidableEq I]
    (h : ℕ) (hh : 0<h) (pos : I × Fin (2*h) → ℕ)
    (hinj : Function.Injective pos)
    (spanPart : I → Finset (Fin (2*h)) → Submodule F V)
    (Q : I → Submodule F V)
    (hle : ∀ i S, spanPart i S≤Q i)
    (hhalf : ∀ i S, h≤S.card → Module.finrank F (Q i)≤Module.finrank F (spanPart i S)+1)
    (i : I) :
    let T := threshold h hh pos hinj i
    let E := Finset.univ.filter (fun j => threshold h hh pos hinj j≤T)
    let L := Finset.univ.filter (fun j => T≤threshold h hh pos hinj j)
    Module.finrank F ↥(E.sup Q)+Module.finrank F ↥(L.sup Q) ≤
      Module.finrank F ↥(Finset.univ.sup (fun j => spanPart j (before h pos j T)))+
      Module.finrank F ↥(Finset.univ.sup (fun j => spanPart j (after h pos j T)))+
      Fintype.card I+1 := by
  dsimp
  let T := threshold h hh pos hinj i
  let E := Finset.univ.filter (fun j => threshold h hh pos hinj j≤T)
  let L := Finset.univ.filter (fun j => T≤threshold h hh pos hinj j)
  let P := fun j => spanPart j (before h pos j T)
  let S := fun j => spanPart j (after h pos j T)
  change Module.finrank F ↥(E.sup Q)+Module.finrank F ↥(L.sup Q) ≤
    Module.finrank F ↥(Finset.univ.sup P)+Module.finrank F ↥(Finset.univ.sup S)+Fintype.card I+1
  have hr1 := union_rank_loss E P Q (fun j hj => hle j _)
    (fun j hj => hhalf j _ (before_count h hh pos hinj j T (Finset.mem_filter.mp hj).2))
  have hr2 := union_rank_loss L S Q (fun j hj => hle j _)
    (fun j hj => hhalf j _ (after_count h hh pos hinj j T (Finset.mem_filter.mp hj).2))
  have hm1 : E.sup P≤Finset.univ.sup P := Finset.sup_le (fun j hj => Finset.le_sup (Finset.mem_univ j))
  have hm2 : L.sup S≤Finset.univ.sup S := Finset.sup_le (fun j hj => Finset.le_sup (Finset.mem_univ j))
  have hf1 := Submodule.finrank_mono hm1
  have hf2 := Submodule.finrank_mono hm2
  have hunion : E∪L=Finset.univ := by
    ext j
    simp [E,L,le_total]
  have hinter : E∩L={i} := by
    ext j
    simp only [E,L,Finset.mem_inter,Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_singleton]
    exact ⟨fun he => threshold_injective h hh pos hinj (le_antisymm he.1 he.2),
      fun he => by subst j; exact ⟨le_rfl,le_rfl⟩⟩
  have hcard := Finset.card_union_add_card_inter E L
  rw [hunion,hinter,Finset.card_singleton,Finset.card_univ] at hcard
  omega

end RankLoss
section Binary
variable {J : Type*} [Fintype J]

def weight (a : J → ZMod 2) : ℕ := (Finset.univ.filter (fun j => a j≠0)).card

theorem binary_triple_identity (a b : J → ZMod 2) :
    weight a+weight b+weight (fun j => a j+b j)=
      2*(Finset.univ.filter (fun j => a j≠0 ∨ b j≠0)).card := by
  classical
  unfold weight
  simp only [Finset.card_filter]
  rw [← Finset.sum_add_distrib,← Finset.sum_add_distrib,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  have H : ∀ x y : ZMod 2,
      (if x≠0 then 1 else 0)+(if y≠0 then 1 else 0)+(if x+y≠0 then 1 else 0)=
        2*(if x≠0 ∨ y≠0 then 1 else 0 : ℕ) := by decide
  exact H (a j) (b j)

theorem binary_half_obstruction (a b : J → ZMod 2)
    (ha : Fintype.card J < 3*weight a) (hb : Fintype.card J<3*weight b)
    (hab : Fintype.card J<3*weight (fun j => a j+b j)) :
    2*(Finset.univ.filter (fun j => a j=0 ∧ b j=0)).card<Fintype.card J := by
  classical
  have h := binary_triple_identity a b
  have hc := Finset.card_filter_add_card_filter_not
    (s:=(Finset.univ : Finset J)) (fun j => a j≠0 ∨ b j≠0)
  simp only [not_or,ne_eq,not_not,Finset.card_univ] at hc
  simp only [ne_eq] at h
  omega

end Binary
end HalfBlock
#print axioms HalfBlock.times_card
#print axioms HalfBlock.threshold_mem
#print axioms HalfBlock.threshold_injective
#print axioms HalfBlock.earlier_half
#print axioms HalfBlock.later_half
#print axioms HalfBlock.codim_one_completion
#print axioms HalfBlock.union_rank_loss
#print axioms HalfBlock.before_count
#print axioms HalfBlock.after_count
#print axioms HalfBlock.threshold_rank_bound
#print axioms HalfBlock.binary_triple_identity
#print axioms HalfBlock.binary_half_obstruction
