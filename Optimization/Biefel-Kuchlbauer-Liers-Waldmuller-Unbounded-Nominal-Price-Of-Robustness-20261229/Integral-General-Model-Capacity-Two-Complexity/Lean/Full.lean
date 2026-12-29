import Mathlib.Tactic
open Finset BigOperators
namespace IntegralGM
variable {G C E : Type} [Fintype G] [DecidableEq G] [Fintype C] [DecidableEq C]
 [Fintype E] [DecidableEq E]
def active (o : Sum G C → ℕ) : Finset (Sum G C) :=
  univ.filter fun v => 0 < o v
def selected (o : Sum G C → ℕ) : Finset G :=
  univ.filter fun g => 0 < o (.inl g)

omit [DecidableEq G] [DecidableEq C] in
theorem sum_active (o : Sum G C → ℕ) :
    ∑ v ∈ active o, o v = ∑ v, o v := by
  rw [active, sum_filter]
  apply sum_congr rfl
  intro v _
  split_ifs with h
  · rfl
  · omega

omit [DecidableEq G] [DecidableEq C] in
theorem active_card_bound (γ K : ℕ) (hγ : 0 < γ)
    (i o : Sum G C → ℕ)
    (hlocal : ∀ v, o v ≤ i v)
    (hgap : ∀ v, 0 < o v → γ + o v ≤ i v)
    (htotal : (∑ v, i v) + 2*K ≤ (γ+2)*K + ∑ v, o v) :
    (active o).card ≤ K := by
  have hpoint : ∀ v, (if 0 < o v then γ else 0) + o v ≤ i v := by
    intro v; split_ifs with h
    · exact hgap v h
    · simpa using hlocal v
  have hh := sum_le_sum (s := (univ : Finset (Sum G C))) (fun v _ => hpoint v)
  rw [sum_add_distrib] at hh
  have he : (∑ v : Sum G C, if 0 < o v then γ else 0) = (active o).card * γ := by
    rw [active, card_eq_sum_ones, sum_mul, sum_filter]
    simp
  rw [he] at hh
  by_contra hn
  have : K < (active o).card := by omega
  have hlt := Nat.mul_lt_mul_of_pos_right this hγ
  nlinarith

omit [DecidableEq G] [DecidableEq C] in
theorem saturation (K : ℕ) (o term : Sum G C → ℕ)
    (hterm : ∀ v, term v ≤ o v)
    (hgate : ∀ g, o (.inl g) ≤ 2)
    (hcollect : ∀ c, o (.inr c) ≤ 1)
    (hcount : ∑ v, term v = 2*K)
    (hactive : (active o).card ≤ K) :
    (active o).card = K ∧
      (∀ v ∈ active o, term v = 2 ∧ o v = 2) ∧
      (∀ c, o (.inr c) = 0) := by
  have hcap : ∀ v, o v ≤ 2 := by
    intro v; cases v with
    | inl g => exact hgate g
    | inr c => have := hcollect c; omega
  have htact : ∑ v ∈ active o, term v = ∑ v, term v := by
    rw [active, sum_filter]
    apply sum_congr rfl
    intro v _
    split_ifs with h
    · rfl
    · have := hterm v; omega
  have hpt : ∀ v ∈ active o, term v ≤ 2 := fun v _ => (hterm v).trans (hcap v)
  have hsum := sum_le_sum hpt
  rw [htact, hcount, sum_const, nsmul_eq_mul] at hsum
  change 2*K ≤ (active o).card * 2 at hsum
  have hc : (active o).card = K := by omega
  have hall : ∀ v ∈ active o, term v = 2 := by
    intro v hv
    by_contra hn
    have hlt : term v < 2 := by have := hpt v hv; omega
    have hs : (∑ w ∈ active o, term w) < ∑ _w ∈ active o, 2 := by
      exact sum_lt_sum hpt ⟨v,hv,hlt⟩
    rw [htact,hcount,sum_const,nsmul_eq_mul,hc] at hs
    change 2*K < K*2 at hs
    omega
  refine ⟨hc, ?_, ?_⟩
  · intro v hv
    have a := hall v hv
    have b := hterm v
    have c := hcap v
    omega
  · intro c
    by_contra h
    have hv : Sum.inr c ∈ active o := by simp [active]; omega
    have h2 := hall (.inr c) hv
    have h3 := hterm (.inr c)
    have h4 := hcollect c
    omega

omit [DecidableEq G] [DecidableEq C] in
theorem active_gates_card (o : Sum G C → ℕ) (hc : ∀ c, o (.inr c) = 0) :
    (selected o).card = (active o).card := by
  have hh : (selected o).map ⟨Sum.inl, Sum.inl_injective⟩ = active o := by
    ext v
    cases v with
    | inl g => simp [selected, active]
    | inr c => simp [selected, active, hc]
  rw [← hh, card_map]

omit [Fintype E] [DecidableEq G] [DecidableEq C] in
theorem perfect_matching (γ K : ℕ) (hγ : 0 < γ)
    (tuple : G → Fin (γ+2) → E)
    (hinj : ∀ g, Function.Injective (tuple g))
    (i o term : Sum G C → ℕ)
    (hin : G → Finset E)
    (hlocal : ∀ v, o v ≤ i v)
    (hgap : ∀ v, 0 < o v → γ + o v ≤ i v)
    (htotal : (∑ v, i v) + 2*K ≤ (γ+2)*K + ∑ v, o v)
    (hterm : ∀ v, term v ≤ o v)
    (hgate : ∀ g, o (.inl g) ≤ 2)
    (hcollect : ∀ c, o (.inr c) ≤ 1)
    (hcount : ∑ v, term v = 2*K)
    (hin_card : ∀ g, i (.inl g) = (hin g).card)
    (hin_sub : ∀ g, hin g ⊆ univ.image (tuple g))
    (htoken : ∀ g h, g ≠ h → Disjoint (hin g) (hin h)) :
    ∃ M : Finset G, M.card = K ∧
      ∀ g ∈ M, ∀ h ∈ M, g ≠ h →
        Disjoint (univ.image (tuple g)) (univ.image (tuple h)) := by
  have haa := active_card_bound γ K hγ i o hlocal hgap htotal
  obtain ⟨hc, hsat, hcol⟩ := saturation K o term hterm hgate hcollect hcount haa
  have hfull : ∀ g ∈ selected o, hin g = univ.image (tuple g) := by
    intro g hg
    have hv : Sum.inl g ∈ active o := by simpa [selected,active] using hg
    have h2 := (hsat _ hv).2
    have hp : 0 < o (.inl g) := by omega
    have h3 := hgap _ hp
    have hsize : (univ.image (tuple g)).card = γ+2 := by
      rw [card_image_of_injective _ (hinj g)]
      simp
    apply eq_of_subset_of_card_le (hin_sub g)
    rw [hsize, ← hin_card]
    omega
  refine ⟨selected o, (active_gates_card o hcol).trans hc, ?_⟩
  intro g hg h hh hne
  rw [← hfull g hg, ← hfull h hh]
  exact htoken g h hne

section Units
variable {U A : Type} [DecidableEq U] [DecidableEq A]
theorem local_integral_loss (incoming : Finset U) (arcs : U → Finset A)
    (hpath : ∀ u ∈ incoming, (arcs u).Nonempty) (Γ out : ℕ)
    (hrobust : ∀ F : Finset A, F.card ≤ Γ →
      out ≤ (incoming.filter fun u => Disjoint (arcs u) F).card) :
    out ≤ incoming.card ∧ (0 < out → Γ + out ≤ incoming.card) := by
  classical
  have hnom : out ≤ incoming.card := by simpa using hrobust ∅ (by simp)
  obtain ⟨chosen,hsub,hcard⟩ := exists_subset_card_eq (s := incoming)
    (n := min Γ incoming.card) (min_le_right _ _)
  let arc : {u // u ∈ chosen} → A := fun u =>
    (hpath u.1 (hsub u.2)).choose
  let F := chosen.attach.image arc
  have hF : F.card ≤ Γ := by
    have h := card_image_le (s := chosen.attach) (f := arc)
    rw [card_attach,hcard] at h
    exact h.trans (min_le_left _ _)
  have hsur : incoming.filter (fun u => Disjoint (arcs u) F) ⊆ incoming \ chosen := by
    intro u hu
    obtain ⟨huin,hdis⟩ := mem_filter.mp hu
    refine mem_sdiff.mpr ⟨huin, ?_⟩
    intro huch
    have ha : arc ⟨u,huch⟩ ∈ arcs u := (hpath u (hsub huch)).choose_spec
    have hb : arc ⟨u,huch⟩ ∈ F := mem_image.mpr ⟨⟨u,huch⟩, by simp, rfl⟩
    exact (disjoint_left.mp hdis ha hb)
  have h := (hrobust F hF).trans (card_le_card hsur)
  rw [card_sdiff_of_subset hsub,hcard] at h
  refine ⟨hnom, ?_⟩
  intro hp
  by_cases hh : Γ ≤ incoming.card
  · rw [min_eq_left hh] at h; omega
  · rw [min_eq_right (by omega)] at h; omega

theorem terminal_saturated (terminal : Finset U) (arcs : U → Finset A)
    (hpath : ∀ u ∈ terminal, (arcs u).Nonempty) (Γ M : ℕ)
    (hM : Γ < M) (hsize : terminal.card ≤ M)
    (hrobust : ∀ F : Finset A, F.card ≤ Γ →
      M-Γ ≤ (terminal.filter fun u => Disjoint (arcs u) F).card) :
    terminal.card = M := by
  have h := (local_integral_loss terminal arcs hpath Γ (M-Γ) hrobust).2 (by omega)
  omega

theorem terminal_disjoint (terminal : Finset U) (arcs : U → Finset A)
    (hpath : ∀ u ∈ terminal, (arcs u).Nonempty) (Γ M : ℕ)
    (hΓ : 0 < Γ) (hM : Γ < M) (hsize : terminal.card = M)
    (hrobust : ∀ F : Finset A, F.card ≤ Γ →
      M-Γ ≤ (terminal.filter fun u => Disjoint (arcs u) F).card) :
    ∀ u ∈ terminal, ∀ v ∈ terminal, u ≠ v → Disjoint (arcs u) (arcs v) := by
  classical
  intro u hu v hv hne
  by_contra hbad
  rw [not_disjoint_iff] at hbad
  obtain ⟨a,ha,hb⟩ := hbad
  let pair : Finset U := {u,v}
  have hp : pair ⊆ terminal := by
    intro x hx
    have hh : x = u ∨ x = v := by simpa [pair] using hx
    rcases hh with rfl | rfl
    · exact hu
    · exact hv
  have hpc : pair.card = 2 := by simp [pair,hne]
  have hrem : (terminal \ pair).card = M-2 := by
    rw [card_sdiff_of_subset hp,hsize,hpc]
  obtain ⟨chosen,hsub,hcard⟩ := exists_subset_card_eq (s := terminal \ pair)
      (n := Γ-1) (by omega)
  have hct : chosen ⊆ terminal := fun x hx => (mem_sdiff.mp (hsub hx)).1
  let witness : {x // x ∈ chosen} → A := fun x =>
    (hpath x.1 (hct x.2)).choose
  let F := insert a (chosen.attach.image witness)
  have hF : F.card ≤ Γ := by
    have h := card_image_le (s := chosen.attach) (f := witness)
    rw [card_attach,hcard] at h
    have hh := card_insert_le (s := chosen.attach.image witness) (a := a)
    change (insert a (chosen.attach.image witness)).card ≤ Γ
    omega
  have hd : Disjoint pair chosen := by
    apply disjoint_left.mpr
    intro x hx hxc
    exact (mem_sdiff.mp (hsub hxc)).2 hx
  have hkill : pair ∪ chosen ⊆ terminal := union_subset hp hct
  have hkc : (pair ∪ chosen).card = Γ+1 := by
    rw [card_union_of_disjoint hd,hpc,hcard]; omega
  have hsur : terminal.filter (fun x => Disjoint (arcs x) F) ⊆ terminal \ (pair ∪ chosen) := by
    intro x hx
    obtain ⟨hxt,hdis⟩ := mem_filter.mp hx
    refine mem_sdiff.mpr ⟨hxt, ?_⟩
    intro hkill
    rcases mem_union.mp hkill with hxp | hxc
    · have hxuv : x = u ∨ x = v := by simpa [pair] using hxp
      rcases hxuv with rfl | rfl
      · exact disjoint_left.mp hdis ha (mem_insert_self _ _)
      · exact disjoint_left.mp hdis hb (mem_insert_self _ _)
    · have ha' : witness ⟨x,hxc⟩ ∈ arcs x := (hpath x (hct hxc)).choose_spec
      have hb' : witness ⟨x,hxc⟩ ∈ F := mem_insert_of_mem (mem_image.mpr ⟨⟨x,hxc⟩,by simp,rfl⟩)
      exact disjoint_left.mp hdis ha' hb'
  have h := (hrobust F hF).trans (card_le_card hsur)
  rw [card_sdiff_of_subset hkill,hkc,hsize] at h
  omega

omit [DecidableEq U] in
theorem no_start_small_in (incoming : Finset U) (arcs : U → Finset A)
    (inc : Finset A) (Γ out : ℕ) (hinc : inc.card ≤ Γ)
    (hcover : ∀ u ∈ incoming, ¬ Disjoint (arcs u) inc)
    (hrobust : ∀ F : Finset A, F.card ≤ Γ →
      out ≤ (incoming.filter fun u => Disjoint (arcs u) F).card) :
    out = 0 := by
  have hempty : incoming.filter (fun u => Disjoint (arcs u) inc) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro u hu
    exact hcover u (mem_filter.mp hu).1 (mem_filter.mp hu).2
  have h := hrobust inc hinc
  rw [hempty,card_empty] at h
  omega

variable {V : Type} [Fintype V] [DecidableEq V]
omit [DecidableEq U] in
theorem endpoint_partition (units : Finset U) (endpoint : U → Option V) :
    (∑ v : V, (units.filter fun u => endpoint u = some v).card) +
      (units.filter fun u => endpoint u = none).card = units.card := by
  classical
  have h := sum_fiberwise (s := units) endpoint (fun _ => (1 : ℕ))
  rw [Fintype.sum_option] at h
  simp only [sum_const,nsmul_eq_mul,Nat.cast_id,mul_one] at h
  omega

omit [DecidableEq U] in
theorem endpoint_balance (units : Finset U) (start finish : U → Option V)
    (Γ K : ℕ)
    (hsource : (units.filter fun u => start u = none).card ≤ (Γ+2)*K+(Γ+2)*K)
    (hsink : (units.filter fun u => finish u = none).card = (Γ+2)*K+2*K) :
    (∑ v : V, (units.filter fun u => finish u = some v).card) + 2*K ≤
      (Γ+2)*K + ∑ v : V, (units.filter fun u => start u = some v).card := by
  have h1 := endpoint_partition units start
  have h2 := endpoint_partition units finish
  omega

omit [Fintype E] in
theorem integral_gm_recovery (units : Finset U) (arcs : U → Finset A)
    (start finish : U → Option (Sum G C))
    (Γ K : ℕ) (hΓ : 0 < Γ) (hK : 0 < K)
    (tuple : G → Fin (Γ+2) → E)
    (hinj : ∀ g, Function.Injective (tuple g))
    (hin : G → Finset E)
    (hpath : ∀ u ∈ units, (arcs u).Nonempty)
    (hrobust : ∀ v : Sum G C, ∀ F : Finset A, F.card ≤ Γ →
       (units.filter fun u => start u = some v).card ≤
       (units.filter fun u => finish u = some v ∧ Disjoint (arcs u) F).card)
    (htermrobust : ∀ F : Finset A, F.card ≤ Γ →
      (Γ+4)*K-Γ ≤ (units.filter fun u => finish u = none ∧ Disjoint (arcs u) F).card)
    (hsinkcap : (units.filter fun u => finish u = none).card ≤ (Γ+4)*K)
    (hsource : (units.filter fun u => start u = none).card ≤ (Γ+2)*K+(Γ+2)*K)
    (hdedicated : (units.filter fun u => finish u = none ∧ start u = none).card = (Γ+2)*K)
    (hgate : ∀ g, (units.filter fun u => start u = some (.inl g)).card ≤ 2)
    (hcollect : ∀ c, (units.filter fun u => start u = some (.inr c)).card ≤ 1)
    (hinc : ∀ g, (units.filter fun u => finish u = some (.inl g)).card = (hin g).card)
    (hsub : ∀ g, hin g ⊆ univ.image (tuple g))
    (htoken : ∀ g h, g ≠ h → Disjoint (hin g) (hin h)) :
    ∃ M : Finset G, M.card = K ∧
      ∀ g ∈ M, ∀ h ∈ M, g ≠ h →
        Disjoint (univ.image (tuple g)) (univ.image (tuple h)) := by
  classical
  let terminal := units.filter fun u => finish u = none
  have hpathT : ∀ u ∈ terminal, (arcs u).Nonempty :=
    fun u hu => hpath u (mem_filter.mp hu).1
  have hrobT : ∀ F : Finset A, F.card ≤ Γ →
      (Γ+4)*K-Γ ≤ (terminal.filter fun u => Disjoint (arcs u) F).card := by
    intro F hF
    simpa only [terminal, filter_filter] using htermrobust F hF
  have hM : Γ < (Γ+4)*K := by
    have hk := Nat.mul_le_mul_left (Γ+4) (show 1 ≤ K by omega)
    rw [Nat.mul_one] at hk
    exact (show Γ < Γ+4 by omega).trans_le hk
  have hsink := terminal_saturated terminal arcs hpathT Γ ((Γ+4)*K) hM hsinkcap hrobT
  let i : Sum G C → ℕ := fun v => (units.filter fun u => finish u = some v).card
  let o : Sum G C → ℕ := fun v => (units.filter fun u => start u = some v).card
  let term : Sum G C → ℕ := fun v => (terminal.filter fun u => start u = some v).card
  have hlocal : ∀ v, o v ≤ i v ∧ (0 < o v → Γ+o v ≤ i v) := by
    intro v
    apply local_integral_loss (units.filter fun u => finish u = some v) arcs
    · intro u hu; exact hpath u (mem_filter.mp hu).1
    · intro F hF
      simpa only [filter_filter, o] using hrobust v F hF
  have hsink' : (units.filter fun u => finish u = none).card = (Γ+2)*K+2*K := by
    dsimp [terminal] at hsink
    rw [hsink]; ring
  have hbalance := endpoint_balance units start finish Γ K hsource hsink'
  have hterm : ∀ v, term v ≤ o v := by
    intro v
    apply card_le_card
    intro u hu
    exact mem_filter.mpr ⟨(mem_filter.mp (mem_filter.mp hu).1).1, (mem_filter.mp hu).2⟩
  have hsplit := endpoint_partition terminal start
  have hd : (terminal.filter fun u => start u = none).card = (Γ+2)*K := by
    simpa only [terminal,filter_filter] using hdedicated
  rw [hsink,hd] at hsplit
  have hcount : ∑ v, term v = 2*K := by
    dsimp [term]
    nlinarith
  exact perfect_matching Γ K hΓ tuple hinj i o term hin
    (fun v => (hlocal v).1) (fun v => (hlocal v).2) hbalance hterm hgate hcollect hcount hinc hsub htoken

theorem disjoint_survival (units : Finset U) (arcs : U → Finset A)
    (hdis : ∀ u ∈ units, ∀ v ∈ units, u ≠ v → Disjoint (arcs u) (arcs v))
    (F : Finset A) :
    units.card - F.card ≤ (units.filter fun u => Disjoint (arcs u) F).card := by
  classical
  let lost := units.filter fun u => ¬ Disjoint (arcs u) F
  have hchoose : ∀ u : {u // u ∈ lost}, ∃ a, a ∈ arcs u.1 ∧ a ∈ F := by
    intro u
    exact not_disjoint_iff.mp (mem_filter.mp u.2).2
  let pick : {u // u ∈ lost} → A := fun u => (hchoose u).choose
  have hpick : ∀ u, pick u ∈ F := fun u => (hchoose u).choose_spec.2
  have hinj : Function.Injective pick := by
    intro u v h
    apply Subtype.ext
    by_contra hne
    have h1 := (hchoose u).choose_spec.1
    have h2 := (hchoose v).choose_spec.1
    have hdis' := hdis u.1 (mem_filter.mp u.2).1 v.1 (mem_filter.mp v.2).1 hne
    change pick u ∈ arcs u.1 at h1
    change pick v ∈ arcs v.1 at h2
    rw [← h] at h2
    exact disjoint_left.mp hdis' h1 h2
  have hcard : lost.card ≤ F.card := by
    have h : lost.attach.image pick ⊆ F := by
      intro a ha
      obtain ⟨u,_,rfl⟩ := mem_image.mp ha
      exact hpick u
    have hc := card_le_card h
    rwa [card_image_of_injective _ hinj,card_attach] at hc
  have hh := card_filter_add_card_filter_not (s := units) (fun u => Disjoint (arcs u) F)
  change (units.filter fun u => Disjoint (arcs u) F).card + lost.card = units.card at hh
  omega

omit [Fintype E] [DecidableEq E] [DecidableEq U] [Fintype V] [DecidableEq V] in
theorem token_budget (units : Finset U) (start finish : U → Option V)
    (d K : ℕ) (tokens : Finset E) (htokens : tokens.card = d*K)
    (hded : (units.filter fun u => start u = none ∧ finish u = none).card = d*K)
    (token : U → E)
    (htok : ∀ u ∈ units, start u = none → finish u ≠ none → token u ∈ tokens)
    (hinj : ∀ u ∈ units, ∀ v ∈ units, start u = none → start v = none →
      finish u ≠ none → finish v ≠ none → token u = token v → u = v) :
    (units.filter fun u => start u = none).card ≤ d*K+d*K := by
  classical
  let sources := units.filter fun u => start u = none
  let nonded := sources.filter fun u => finish u ≠ none
  have hmaps : nonded.image token ⊆ tokens := by
    intro e he
    obtain ⟨u,hu,rfl⟩ := mem_image.mp he
    obtain ⟨hs,hf⟩ := mem_filter.mp hu
    exact htok u (mem_filter.mp hs).1 (mem_filter.mp hs).2 hf
  have hInj : Set.InjOn token nonded := by
    intro u hu v hv h
    obtain ⟨hu',huf⟩ := mem_filter.mp hu
    obtain ⟨hv',hvf⟩ := mem_filter.mp hv
    exact hinj u (mem_filter.mp hu').1 v (mem_filter.mp hv').1
      (mem_filter.mp hu').2 (mem_filter.mp hv').2 huf hvf h
  have hcard := card_le_card hmaps
  rw [card_image_of_injOn hInj,htokens] at hcard
  have hsplit := card_filter_add_card_filter_not (s := sources) (fun u => finish u = none)
  have hded' : (sources.filter fun u => finish u = none).card = d*K := by
    simpa only [sources,filter_filter] using hded
  change (sources.filter fun u => finish u = none).card + nonded.card = sources.card at hsplit
  rw [hded'] at hsplit
  change sources.card ≤ d*K+d*K
  omega
end Units
end IntegralGM
#print axioms IntegralGM.sum_active
#print axioms IntegralGM.active_card_bound
#print axioms IntegralGM.saturation
#print axioms IntegralGM.active_gates_card
#print axioms IntegralGM.perfect_matching
#print axioms IntegralGM.local_integral_loss
#print axioms IntegralGM.terminal_saturated
#print axioms IntegralGM.terminal_disjoint
#print axioms IntegralGM.no_start_small_in
#print axioms IntegralGM.endpoint_partition
#print axioms IntegralGM.endpoint_balance
#print axioms IntegralGM.integral_gm_recovery
#print axioms IntegralGM.disjoint_survival
#print axioms IntegralGM.token_budget
