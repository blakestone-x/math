import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sum
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.WLOG
import Lean.Elab.Tactic.Omega

set_option autoImplicit false
namespace ZhaoZhaoUndir

variable {V W I : Type*}

def Hom (A : V → V → Prop) (f : V → V) : Prop :=
  ∀ ⦃x y : V⦄, A x y → A (f x) (f y)

def HomBetween (A : V → V → Prop) (B : W → W → Prop) (f : V → W) : Prop :=
  ∀ ⦃x y : V⦄, A x y → B (f x) (f y)

def Rigid (A : V → V → Prop) : Prop :=
  ∀ f, Hom A f → ∀ x, f x = x

theorem hom_iterate {A : V → V → Prop} {f : V → V} (hf : Hom A f) (n : ℕ) :
    Hom A f^[n] := by
  induction n with
  | zero => intro x y h; exact h
  | succ n ih =>
    intro x y h
    simpa only [Function.iterate_succ_apply'] using hf (ih h)

theorem finite_idempotent_power [Fintype V] (f : V → V) :
    ∃ n : ℕ, 0 < n ∧ ∀ x, (f^[n]) ((f^[n]) x) = (f^[n]) x := by
  classical
  obtain ⟨a, b, hab, he⟩ := Finite.exists_ne_map_eq_of_infinite (fun n : ℕ => f^[n])
  wlog hlt : a < b generalizing a b
  · exact this b a hab.symm he.symm (by omega)
  let m := b - a
  have hm : 0 < m := by omega
  have hperiod : f^[a+m] = f^[a] := by
    have hh : a+m=b := by omega
    rw [hh]
    exact he.symm
  have extend : ∀ c : ℕ, f^[a+c+m] = f^[a+c] := by
    intro c
    rw [show a+c+m = c+(a+m) by omega, Function.iterate_add, hperiod,
      Nat.add_comm a c, Function.iterate_add]
  have periodic : ∀ c k : ℕ, f^[a+c+m*k] = f^[a+c] := by
    intro c k
    induction k with
    | zero => simp
    | succ k ih =>
      calc
        f^[a+c+m*(k+1)] = f^[a+(c+m*k)+m] := by congr 1; rw [Nat.mul_succ]; omega
        _ = f^[a+(c+m*k)] := extend _
        _ = f^[a+c] := by rw [← Nat.add_assoc]; exact ih
  let n := m*(a+1)
  have hn : a ≤ n := by
    have h1 := Nat.mul_le_mul_right (a+1) hm
    simpa [n] using (show a ≤ m*(a+1) by omega)
  have hnp : 0 < n := Nat.mul_pos hm (by omega)
  have hnn : f^[n+n]=f^[n] := by
    have hp := periodic (n-a) (a+1)
    have h1 : a+(n-a)=n := by omega
    rw [h1] at hp
    exact hp
  exact ⟨n, hnp, fun x => by rw [← Function.iterate_add_apply, hnn]⟩

def Join (A : W → W → Prop) : Sum W I → Sum W I → Prop
  | .inl w, .inl z => A w z
  | .inr i, .inr j => i ≠ j
  | _, _ => True

theorem join_loopless (A : W → W → Prop) (ha : ∀ w, ¬A w w) :
    ∀ v : Sum W I, ¬ Join A v v := by
  intro v
  cases v with
  | inl w => exact ha w
  | inr i => simp [Join]

theorem join_retraction_identity (A : W → W → Prop) (ha : ∀ w, ¬A w w)
    (hr : Rigid A) (g : Sum W I → Sum W I) (hg : Hom (Join A) g)
    (hi : ∀ v, g (g v)=g v) : ∀ v, g v=v := by
  classical
  have hleaf : ∀ i, g (.inr i) = .inr i := by
    intro i
    by_contra hn
    have h : Join A (.inr i) (g (.inr i)) := by
      cases he : g (.inr i) with
      | inl w => trivial
      | inr j =>
        exact fun hj => hn (he.trans (congrArg Sum.inr hj.symm))
    have hh := hg h
    rw [hi] at hh
    exact join_loopless A ha _ hh
  have hex : ∀ w, ∃ z, g (.inl w) = .inl z := by
    intro w
    cases he : g (.inl w) with
    | inl z => exact ⟨z, rfl⟩
    | inr i =>
      have hh := hg (show Join A (.inl w) (.inr i) by trivial)
      rw [he, hleaf] at hh
      exact False.elim (join_loopless A ha (.inr i) hh)
  let f : W → W := fun w => Classical.choose (hex w)
  have hfg : ∀ w, g (.inl w) = .inl (f w) := fun w => Classical.choose_spec (hex w)
  have hf : Hom A f := by
    intro w z h
    have hh := hg (show Join A (.inl w) (.inl z) from h)
    rwa [hfg, hfg] at hh
  intro v
  cases v with
  | inl w => rw [hfg, hr f hf w]
  | inr i => exact hleaf i

theorem join_classification [Fintype W] [Fintype I] (A : W → W → Prop)
    (ha : ∀ w, ¬A w w) (hr : Rigid A)
    (hn : ∀ w, ∃ z, z ≠ w ∧ ¬ A w z)
    (g : Sum W I → Sum W I) (hg : Hom (Join A) g) :
    ∃ σ : I ≃ I, (∀ w, g (.inl w)=.inl w) ∧ (∀ i, g (.inr i)=.inr (σ i)) := by
  classical
  obtain ⟨n, hnpos, hpow⟩ := finite_idempotent_power g
  have hid := join_retraction_identity A ha hr (g^[n]) (hom_iterate hg n) hpow
  have hgi : Function.Injective g := by
    intro x y hxy
    have h := congrArg (g^[n-1]) hxy
    have hn1 : (n-1).succ=n := by omega
    rw [← Function.iterate_succ_apply, ← Function.iterate_succ_apply, hn1, hid, hid] at h
    exact h
  have hgs : Function.Surjective g := (Finite.injective_iff_surjective).1 hgi
  have hleaf : ∀ i, ∃ j, g (.inr i) = .inr j := by
    intro i
    cases he : g (.inr i) with
    | inr j => exact ⟨j, rfl⟩
    | inl w =>
      obtain ⟨z, hzw, hwz⟩ := hn w
      obtain ⟨v, hv⟩ := hgs (.inl z)
      have hne : v ≠ .inr i := by
        intro hh
        rw [hh, he] at hv
        exact hzw (Sum.inl.inj hv.symm)
      have h : Join A (.inr i) v := by
        cases v with
        | inl u => trivial
        | inr j => exact fun hj => hne (congrArg Sum.inr hj.symm)
      have hh := hg h
      rw [he, hv] at hh
      exact False.elim (hwz hh)
  let s : I → I := fun i => Classical.choose (hleaf i)
  have hs : ∀ i, g (.inr i)=.inr (s i) := fun i => Classical.choose_spec (hleaf i)
  have hsi : Function.Injective s := by
    intro i j h
    exact Sum.inr.inj (hgi ((hs i).trans ((congrArg Sum.inr h).trans (hs j).symm)))
  let σ : I ≃ I := Equiv.ofBijective s ⟨hsi, (Finite.injective_iff_surjective).1 hsi⟩
  have hw : ∀ w, ∃ z, g (.inl w)=.inl z := by
    intro w
    cases he : g (.inl w) with
    | inl z => exact ⟨z,rfl⟩
    | inr j =>
      obtain ⟨i, hi⟩ := σ.surjective j
      have hh : g (.inl w)=g (.inr i) := he.trans ((hs i).trans (congrArg Sum.inr hi)).symm
      exact False.elim (Sum.inl_ne_inr (hgi hh))
  let f : W → W := fun w => Classical.choose (hw w)
  have hf : ∀ w, g (.inl w)=.inl (f w) := fun w => Classical.choose_spec (hw w)
  refine ⟨σ, ?_, hs⟩
  have hfh : Hom A f := by
    intro w z h
    have hh := hg (show Join A (.inl w) (.inl z) from h)
    rwa [hf,hf] at hh
  intro w
  rw [hf, hr f hfh]
inductive Vertex (W I : Type*) where
  | base : W → Vertex W I
  | leaf : I → Vertex W I
  | parent : I → Vertex W I

def Dense (A : W → W → Prop) (B : I → W → Prop) :
    Vertex W I → Vertex W I → Prop
  | .base w, .base z => A w z
  | .base _, .leaf _ => True
  | .leaf _, .base _ => True
  | .base w, .parent i => ¬ B i w
  | .parent i, .base w => ¬ B i w
  | .leaf i, .leaf j => i ≠ j
  | .parent i, .parent j => i ≠ j
  | .parent i, .leaf j => i ≠ j
  | .leaf j, .parent i => i ≠ j

def collapse : Vertex W I → Sum W I
  | .base w => .inl w
  | .leaf i => .inr i
  | .parent i => .inr i

def embed : Sum W I → Vertex W I
  | .inl w => .base w
  | .inr i => .leaf i

theorem collapse_hom (A : W → W → Prop) (B : I → W → Prop) :
    HomBetween (Dense A B) (Join A) collapse := by
  intro x y h
  cases x <;> cases y <;> first | exact h | exact True.intro | exact Ne.symm h

theorem embed_hom (A : W → W → Prop) (B : I → W → Prop) :
    HomBetween (Join A) (Dense A B) embed := by
  intro x y h
  cases x <;> cases y <;> exact h

def Form (f : Vertex W I → Vertex W I) (σ : I ≃ I) : Prop :=
  (∀ w, f (.base w)=.base w) ∧ (∀ i, f (.leaf i)=.leaf (σ i)) ∧
  ∀ i, (f (.parent i)=.parent i ∧ σ i=i) ∨ f (.parent i)=.leaf (σ i)

theorem necessary_form [Fintype W] [Fintype I]
    (A : W → W → Prop) (B : I → W → Prop)
    (ha : ∀ w, ¬A w w) (hr : Rigid A)
    (hn : ∀ w, ∃ z, z ≠ w ∧ ¬ A w z)
    (hb : ∀ i, ∃ w, B i w)
    (hbase_sep : ∀ i w, B i w → ∃ z, z ≠ w ∧ ¬ A w z ∧ ¬ B i z)
    (hparent_sep : ∀ i j, i ≠ j → ∃ w, B j w ∧ ¬ B i w)
    (f : Vertex W I → Vertex W I) (hf : Hom (Dense A B) f) :
    ∃ σ : I ≃ I, Form f σ := by
  classical
  let g : Sum W I → Sum W I := fun v => collapse (f (embed v))
  have hg : Hom (Join A) g := by
    intro x y h
    exact collapse_hom A B (hf (embed_hom A B h))
  obtain ⟨σ, hgw, hgi⟩ := join_classification A ha hr hn g hg
  have hw : ∀ w, f (.base w)=.base w := by
    intro w
    have hh := hgw w
    cases he : f (.base w) with
    | base z =>
      simp [g, embed, he, collapse] at hh
      subst z
      rfl
    | leaf i => simp [g, embed, he, collapse] at hh
    | parent i => simp [g, embed, he, collapse] at hh
  have hl : ∀ i, f (.leaf i)=.leaf (σ i) := by
    intro i
    have hh := hgi i
    cases he : f (.leaf i) with
    | base w => simp [g, embed, he, collapse] at hh
    | leaf j =>
      simp [g, embed, he, collapse] at hh
      subst j
      rfl
    | parent j =>
      obtain ⟨w, hwj⟩ := hb j
      have hh' := hf (show Dense A B (.leaf i) (.base w) by trivial)
      rw [he, hw] at hh'
      exact False.elim (hh' hwj)
  refine ⟨σ, hw, hl, ?_⟩
  intro i
  cases he : f (.parent i) with
  | base w =>
    have hBw : B i w := by
      by_contra hn'
      have hh := hf (show Dense A B (.parent i) (.base w) from hn')
      rw [he, hw] at hh
      exact ha w hh
    obtain ⟨z, _, hnA, hnB⟩ := hbase_sep i w hBw
    have hh := hf (show Dense A B (.parent i) (.base z) from hnB)
    rw [he, hw] at hh
    exact False.elim (hnA hh)
  | parent j =>
    have hij : i=j := by
      by_contra hn'
      obtain ⟨w, hBj, hnBi⟩ := hparent_sep i j hn'
      have hh := hf (show Dense A B (.parent i) (.base w) from hnBi)
      rw [he, hw] at hh
      exact hh hBj
    subst j
    left
    refine ⟨rfl, ?_⟩
    by_contra hn'
    let k := σ.symm i
    have hk : σ k = i := σ.apply_symm_apply i
    have hki : i ≠ k := by
      intro h
      rw [← h] at hk
      exact hn' hk
    have hh := hf (show Dense A B (.parent i) (.leaf k) from hki)
    rw [he, hl, hk] at hh
    exact hh rfl
  | leaf j =>
    right
    have hj : σ i=j := by
      by_contra hn'
      let k := σ.symm j
      have hk : σ k=j := σ.apply_symm_apply j
      have hki : i ≠ k := by
        intro h
        rw [← h] at hk
        exact hn' hk
      have hh := hf (show Dense A B (.parent i) (.leaf k) from hki)
      rw [he, hl, hk] at hh
      exact hh rfl
    rw [hj]

theorem sufficient_form (A : W → W → Prop) (B : I → W → Prop)
    (f : Vertex W I → Vertex W I) (σ : I ≃ I) (h : Form f σ) :
    Hom (Dense A B) f := by
  obtain ⟨hw, hl, hp⟩ := h
  intro x y he
  cases x with
  | base w =>
    cases y with
    | base z => rwa [hw, hw]
    | leaf i => rw [hw, hl]; trivial
    | parent i =>
      rcases hp i with ⟨hi, _⟩ | hi
      · rwa [hw, hi]
      · rw [hw, hi]; trivial
  | leaf i =>
    cases y with
    | base w => rw [hl, hw]; trivial
    | leaf j =>
      rw [hl,hl]
      exact fun hh => he (σ.injective hh)
    | parent j =>
      rcases hp j with ⟨hj, hs⟩ | hj
      · rw [hl, hj]
        exact fun hh => he (σ.injective (hs.trans hh))
      · rw [hl,hj]
        exact fun hh => he (σ.injective hh.symm)
  | parent i =>
    cases y with
    | base w =>
      rcases hp i with ⟨hi, _⟩ | hi
      · rwa [hi,hw]
      · rw [hi,hw]; trivial
    | leaf j =>
      rcases hp i with ⟨hi, hs⟩ | hi
      · rw [hi,hl]
        exact fun hh => he (σ.injective (hs.trans hh))
      · rw [hi,hl]
        exact fun hh => he (σ.injective hh)
    | parent j =>
      rcases hp i with ⟨hi, hsi⟩ | hi <;> rcases hp j with ⟨hj, hsj⟩ | hj
      · rwa [hi,hj]
      · rw [hi,hj]
        exact fun hh => he (σ.injective (hsi.trans hh))
      · rw [hi,hj]
        exact fun hh => he (σ.injective (hsj.trans hh).symm)
      · rw [hi,hj]
        exact fun hh => he (σ.injective hh)

theorem full_endomorphism_iff [Fintype W] [Fintype I] (A : W → W → Prop)
    (B : I → W → Prop) (ha : ∀ w, ¬ A w w) (hr : Rigid A)
    (hn : ∀ w, ∃ z, z ≠ w ∧ ¬ A w z)
    (hb : ∀ i, ∃ w, B i w)
    (hbase_sep : ∀ i w, B i w → ∃ z, z ≠ w ∧ ¬ A w z ∧ ¬ B i z)
    (hparent_sep : ∀ i j, i ≠ j → ∃ w, B j w ∧ ¬ B i w)
    (f : Vertex W I → Vertex W I) :
    Hom (Dense A B) f ↔ ∃ σ : I ≃ I, Form f σ := by
  constructor
  · exact necessary_form A B ha hr hn hb hbase_sep hparent_sep f
  · rintro ⟨σ, hs⟩
    exact sufficient_form A B f σ hs

def mapOf [DecidableEq I] (σ : I ≃ I) (K : Finset I) : Vertex W I → Vertex W I
  | .base w => .base w
  | .leaf i => .leaf (σ i)
  | .parent i => if i ∈ K then .parent i else .leaf (σ i)

theorem mapOf_form [DecidableEq I] (σ : I ≃ I) (K : Finset I)
    (hk : ∀ i ∈ K, σ i = i) : Form (mapOf (W := W) σ K) σ := by
  refine ⟨fun _ => rfl, fun _ => rfl, ?_⟩
  intro i
  by_cases hi : i ∈ K
  · exact Or.inl ⟨by simp [mapOf, hi], hk i hi⟩
  · exact Or.inr (by simp [mapOf, hi])

theorem mapOf_hom [DecidableEq I] (A : W → W → Prop) (B : I → W → Prop)
    (σ : I ≃ I) (K : Finset I) (hk : ∀ i ∈ K, σ i=i) :
    Hom (Dense A B) (mapOf σ K) :=
  sufficient_form A B (mapOf σ K) σ (mapOf_form σ K hk)

theorem all_form_mapOf [Fintype I] [DecidableEq I] (σ : I ≃ I) (f : Vertex W I → Vertex W I)
    (h : Form f σ) : ∃ K : Finset I, (∀ i ∈ K, σ i=i) ∧ f = mapOf σ K := by
  classical
  let K : Finset I := Finset.univ.filter (fun i => f (.parent i) = .parent i)
  have hmem : ∀ i, i∈K ↔ f (.parent i)=.parent i := by intro i; simp [K]
  obtain ⟨hw,hl,hp⟩ := h
  refine ⟨K, ?_, ?_⟩
  · intro i hi
    rcases hp i with ⟨_, hsi⟩ | he
    · exact hsi
    · have hc := he.symm.trans ((hmem i).1 hi)
      cases hc
  · funext v
    cases v with
    | base w => exact hw w
    | leaf i => exact hl i
    | parent i =>
      rcases hp i with ⟨he, _⟩ | he
      · simpa [mapOf, (hmem i).2 he] using he
      · have hnot : i ∉ K := by
          intro hi
          have hc := he.symm.trans ((hmem i).1 hi)
          cases hc
        simpa [mapOf, hnot] using he

theorem mapOf_comp [DecidableEq I] (σ τ : I ≃ I) (K L : Finset I)
    (hk : ∀ i ∈ K, σ i=i) :
    (mapOf (W := W) τ L) ∘ (mapOf σ K) = mapOf (σ.trans τ) (K ∩ L) := by
  funext v
  cases v with
  | base w => rfl
  | leaf i => rfl
  | parent i =>
    by_cases hi : i ∈ K
    · by_cases hj : i ∈ L
      · simp [mapOf,hi,hj]
      · simp [mapOf,hi,hj,hk i hi]
    · simp [mapOf,hi]

theorem mapOf_unique [DecidableEq I] (σ τ : I ≃ I) (K L : Finset I)
    (he : mapOf (W := W) σ K = mapOf τ L) : σ=τ ∧ K=L := by
  constructor
  · apply Equiv.ext
    intro i
    have hi := congrFun he (Vertex.leaf i)
    exact Vertex.leaf.inj hi
  · ext i
    have hi := congrFun he (Vertex.parent i)
    by_cases hK : i ∈ K <;> by_cases hL : i ∈ L <;>
      simp [mapOf,hK,hL] at hi ⊢

theorem mapOf_idempotent_iff [DecidableEq I] (σ : I ≃ I) (K : Finset I)
    (hk : ∀ i ∈ K, σ i=i) :
    (∀ v : Vertex W I, mapOf σ K (mapOf σ K v)=mapOf σ K v) ↔
      σ = Equiv.refl I := by
  constructor
  · intro hi
    apply Equiv.ext
    intro i
    exact σ.injective (Vertex.leaf.inj (hi (.leaf i)))
  · intro he v
    subst σ
    have hh := mapOf_comp (W := W) (Equiv.refl I) (Equiv.refl I) K K hk
    have h := congrFun hh v
    simpa using h

theorem full_pair_classification [Fintype W] [Fintype I] [DecidableEq I]
    (A : W → W → Prop) (B : I → W → Prop)
    (ha : ∀ w, ¬ A w w) (hr : Rigid A)
    (hn : ∀ w, ∃ z, z ≠ w ∧ ¬ A w z)
    (hb : ∀ i, ∃ w, B i w)
    (hbase_sep : ∀ i w, B i w → ∃ z, z ≠ w ∧ ¬ A w z ∧ ¬ B i z)
    (hparent_sep : ∀ i j, i ≠ j → ∃ w, B j w ∧ ¬ B i w)
    (f : Vertex W I → Vertex W I) :
    Hom (Dense A B) f ↔ ∃ σ : I ≃ I, ∃ K : Finset I, (∀ i ∈ K, σ i=i) ∧ f=mapOf σ K := by
  constructor
  · intro hf
    obtain ⟨σ, hs⟩ := necessary_form A B ha hr hn hb hbase_sep hparent_sep f hf
    obtain ⟨K,hk,he⟩ := all_form_mapOf σ f hs
    exact ⟨σ,K,hk,he⟩
  · rintro ⟨σ,K,hk,rfl⟩
    exact mapOf_hom A B σ K hk

theorem mapOf_parent_in_image [DecidableEq I] (σ : I ≃ I) (K : Finset I) (i : I) :
    (∃ v : Vertex W I, mapOf σ K v = .parent i) ↔ i ∈ K := by
  constructor
  · rintro ⟨v,hv⟩
    cases v with
    | base w => cases hv
    | leaf j => cases hv
    | parent j =>
      by_cases hj : j ∈ K
      · simp [mapOf, hj] at hv
        subst j
        exact hj
      · simp [mapOf, hj] at hv
  · intro hi
    exact ⟨.parent i, by simp [mapOf, hi]⟩

theorem mapOf_base_in_image [DecidableEq I] (σ : I ≃ I) (K : Finset I) (w : W) :
    ∃ v : Vertex W I, mapOf σ K v = .base w := ⟨.base w,rfl⟩

theorem mapOf_leaf_in_image [DecidableEq I] (σ : I ≃ I) (K : Finset I) (i : I) :
    ∃ v : Vertex W I, mapOf σ K v = .leaf i :=
  ⟨.leaf (σ.symm i), by simp [mapOf]⟩

#print axioms full_pair_classification
#print axioms mapOf_parent_in_image
#print axioms mapOf_base_in_image
#print axioms mapOf_leaf_in_image
#print axioms mapOf_hom
#print axioms all_form_mapOf
#print axioms mapOf_comp
#print axioms mapOf_unique
#print axioms mapOf_idempotent_iff
#print axioms finite_idempotent_power
#print axioms join_retraction_identity
#print axioms join_classification
#print axioms full_endomorphism_iff
end ZhaoZhaoUndir
