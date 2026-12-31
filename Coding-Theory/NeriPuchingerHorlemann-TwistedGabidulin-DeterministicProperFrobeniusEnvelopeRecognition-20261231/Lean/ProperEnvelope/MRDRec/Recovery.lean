import MRDRec.Moore

namespace MRDRec
open scoped BigOperators
set_option linter.unusedSectionVars false
set_option linter.unnecessarySeqFocus false
variable {F M X : Type*} [Field F] [AddCommGroup M] [Module F M]

theorem independent_span_inf (G : X → M) (hG : LinearIndependent F G) (A B : Set X) :
    Submodule.span F (G '' A) ⊓ Submodule.span F (G '' B) =
      Submodule.span F (G '' (A ∩ B)) := by
  rw [Finsupp.span_image_eq_map_linearCombination,Finsupp.span_image_eq_map_linearCombination,
    Finsupp.span_image_eq_map_linearCombination]
  ext x
  constructor
  · rintro ⟨hx,hy⟩
    obtain ⟨a,ha,rfl⟩ := Submodule.mem_map.mp hx
    obtain ⟨b,hb,he⟩ := Submodule.mem_map.mp hy
    have he' : b = a := hG he
    subst b
    exact Submodule.mem_map.mpr ⟨a,(Finsupp.mem_supported F a).mpr
      (fun i hi => ⟨(Finsupp.mem_supported F a).mp ha hi,(Finsupp.mem_supported F a).mp hb hi⟩),rfl⟩
  · intro hx
    obtain ⟨a,ha,rfl⟩ := Submodule.mem_map.mp hx
    exact ⟨Submodule.mem_map.mpr ⟨a,(Finsupp.mem_supported F a).mpr
      (fun i hi => ((Finsupp.mem_supported F a).mp ha hi).1),rfl⟩,
      Submodule.mem_map.mpr ⟨a,(Finsupp.mem_supported F a).mpr
      (fun i hi => ((Finsupp.mem_supported F a).mp ha hi).2),rfl⟩⟩

theorem independent_on_span_inf (G : X → M) (U A B : Set X)
    (hG : LinearIndepOn F G U) (hA : A ⊆ U) (hB : B ⊆ U) :
    Submodule.span F (G '' A) ⊓ Submodule.span F (G '' B) =
      Submodule.span F (G '' (A ∩ B)) := by
  let G' : U → M := fun u => G u
  have he (C : Set X) (hc : C ⊆ U) :
      G '' C = G' '' {u : U | u.val ∈ C} := by
    ext x
    constructor
    · rintro ⟨i,hi,rfl⟩; exact ⟨⟨i,hc hi⟩,hi,rfl⟩
    · rintro ⟨i,hi,rfl⟩; exact ⟨i.val,hi,rfl⟩
  rw [he A hA,he B hB,he (A∩B) (fun _ h => hA h.1)]
  exact independent_span_inf G' hG _ _

def interval (G : ℤ → M) (a b : ℤ) : Submodule F M :=
  Submodule.span F (G '' Set.Icc a b)

def windowIndependent (G : ℤ → M) (N : ℕ) : Prop :=
  ∀ a b : ℤ, b-a+1 ≤ (N : ℤ) → LinearIndepOn F G (Set.Icc a b)

theorem interval_inf (G : ℤ → M) (N : ℕ)
    (hG : windowIndependent (F := F) G N)
    (a b c d : ℤ) (hlen : max b d - min a c + 1 ≤ (N : ℤ)) :
    interval (F := F) G a b ⊓ interval G c d =
      interval G (max a c) (min b d) := by
  rw [interval,interval,interval,independent_on_span_inf G (Set.Icc (min a c) (max b d)) _ _
    (hG _ _ hlen)]
  · congr 2
    ext x
    simp only [Set.mem_inter_iff,Set.mem_Icc,max_le_iff,le_min_iff]
    tauto
  · intro x hx
    exact ⟨(min_le_left _ _).trans hx.1,hx.2.trans (le_max_left _ _)⟩
  · intro x hx
    exact ⟨(min_le_right _ _).trans hx.1,hx.2.trans (le_max_right _ _)⟩

variable {V : Type*}

theorem envelope_interval (G : ℤ → V → F) (L : ℕ) :
    envelope (F := F) (fun i => G i) L = interval G 0 ((L : ℤ)-1) := by
  rw [envelope,interval]
  congr 1
  ext x
  constructor
  · rintro ⟨i,rfl⟩
    exact ⟨i.val,⟨by omega,by omega⟩,rfl⟩
  · rintro ⟨i,hi,rfl⟩
    have hi0 := hi.1
    have hi1 := hi.2
    have hcast : (i.toNat : ℤ) = i := Int.toNat_of_nonneg hi0
    refine ⟨⟨i.toNat,by omega⟩,?_⟩
    change G (i.toNat : ℤ) = G i
    rw [hcast]

theorem act_interval (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (g : V → F) (a b r : ℤ) :
    actSubspace (sigma r) (interval (moore sigma g) a b) =
      interval (moore sigma g) (r+a) (r+b) := by
  rw [interval,act_span,interval]
  congr 1
  ext x
  constructor
  · rintro ⟨y,⟨i,hi,rfl⟩,rfl⟩
    exact ⟨r+i,⟨by have := hi.1; omega,by have := hi.2; omega⟩,(act_moore sigma hadd g r i).symm⟩
  · rintro ⟨i,hi,rfl⟩
    refine ⟨moore sigma g (i-r),⟨i-r,⟨by have := hi.1; omega,by have := hi.2; omega⟩,rfl⟩,?_⟩
    rw [act_moore sigma hadd]
    congr 1
    omega

def recoverStep (G : ℤ → M) (L : ℕ) : ℕ → Submodule F M
  | 0 => interval G 0 ((L : ℤ)-1)
  | j+1 => recoverStep G L j ⊓ interval G (-((j:ℤ)+1)) ((L : ℤ)-1-((j:ℤ)+1))

-- Explicit integer coercion for the negative shift, not Nat.neg.
theorem recover_step (G : ℤ → M) (N L : ℕ) (hG : windowIndependent (F := F) G N)
    (hL : L < N) (j : ℕ) (hj : j < L) :
    recoverStep (F := F) G L j = interval G 0 ((L : ℤ)-1-j) := by
  induction j with
  | zero => simp [recoverStep]
  | succ j ih =>
    rw [recoverStep,ih (by omega),interval_inf G N hG]
    · congr 2 <;> simp <;> omega
    · simp <;> omega


theorem recover_step_mem (G : ℤ → M) (L j : ℕ) (x : M) :
    x ∈ recoverStep (F := F) G L j ↔ ∀ i : ℕ, i ≤ j →
      x ∈ interval (F := F) G (-(i:ℤ)) ((L:ℤ)-1-i) := by
  induction j with
  | zero =>
    simp [recoverStep]
  | succ j ih =>
    rw [recoverStep,Submodule.mem_inf,ih]
    constructor
    · rintro ⟨hp,hl⟩ i hi
      by_cases he : i = j+1
      · subst i; simpa using hl
      · exact hp i (by omega)
    · intro h
      exact ⟨fun i hi => h i (by omega),by simpa using h (j+1) (by omega)⟩

theorem source_recovery_line (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (hzero : ∀ x, sigma 0 x = x)
    (g : V → F) (N L : ℕ) (hL : 0 < L ∧ L < N)
    (hG : windowIndependent (F := F) (moore sigma g) N) :
    (⨅ j : Fin L, actSubspace (sigma (-(j.val:ℤ))) (envelope (fun i => moore sigma g i) L)) =
      Submodule.span F {g} := by
  have he : (⨅ j : Fin L, actSubspace (sigma (-(j.val:ℤ))) (envelope (F := F) (fun i => moore sigma g i) L)) =
      recoverStep (F := F) (moore sigma g) L (L-1) := by
    ext x
    rw [Submodule.mem_iInf,recover_step_mem]
    constructor
    · intro h i hi
      have hh := h ⟨i,by omega⟩
      rw [envelope_interval,act_interval sigma hadd] at hh
      change x ∈ interval (moore sigma g) (-(i:ℤ)+0) (-(i:ℤ)+((L:ℤ)-1)) at hh
      rwa [add_zero,show -(i:ℤ)+((L:ℤ)-1)=(L:ℤ)-1-i by omega] at hh
    · intro h i
      rw [envelope_interval,act_interval sigma hadd]
      have hh := h i.val (by omega)
      rw [add_zero,show -(i.val:ℤ)+((L:ℤ)-1)=(L:ℤ)-1-i.val by omega]
      exact hh
  rw [he,recover_step _ N L hG hL.2 (L-1) (by omega)]
  have hlast : (L:ℤ)-1-(↑(L-1):ℤ)=0 := by omega
  rw [hlast,interval]
  congr 1
  ext x
  constructor
  · rintro ⟨i,hi,rfl⟩
    have hi0 : i=0 := le_antisymm hi.2 hi.1
    subst i
    funext v; simp [moore,actVector,hzero]
  · intro hx
    have hxg : x=g := hx
    subst x
    exact ⟨0,by simp,by funext v; simp [moore,actVector,hzero]⟩


theorem envelope_independent (G : ℤ → M) (N L : ℕ)
    (hG : windowIndependent (F := F) G N) (hL : L ≤ N) :
    LinearIndependent F (fun i : Fin L => G i.val) := by
  let f : Fin L → Set.Icc (0:ℤ) ((L:ℤ)-1) := fun i => ⟨i.val,⟨by omega,by omega⟩⟩
  have hf : Function.Injective f := by
    intro a b hab
    apply Fin.ext
    have hh := congrArg Subtype.val hab
    change (a.val:ℤ)=(b.val:ℤ) at hh
    exact_mod_cast hh
  exact (hG 0 ((L:ℤ)-1) (by omega)).comp f hf

theorem envelope_dimension (G : ℤ → M) (N L : ℕ)
    (hG : windowIndependent (F := F) G N) (hL : L ≤ N) :
    Module.finrank F (envelope (F := F) (fun i => G i) L) = L := by
  simpa [envelope] using finrank_span_eq_card (envelope_independent G N L hG hL)

theorem source_recovery_converse [Fintype V] (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (hzero : ∀ x, sigma 0 x = x)
    (S : Submodule F (V → F)) (g : V → F) (N L : ℕ)
    (hL : L ≤ N) (hdim : Module.finrank F S = L)
    (hG : windowIndependent (F := F) (moore sigma g) N)
    (hg : g ∈ (⨅ j : Fin L, actSubspace (sigma (-(j.val:ℤ))) S)) :
    S = envelope (fun i => moore sigma g i) L := by
  symm
  apply Submodule.eq_of_le_of_finrank_eq
  · apply Submodule.span_le.mpr
    rintro _ ⟨i,rfl⟩
    rw [Submodule.mem_iInf] at hg
    have hh := hg i
    obtain ⟨x,hx⟩ := hh
    convert x.property using 1
    funext v
    have hv := congrFun hx v
    change sigma (-(i.val:ℤ)) (x.val v) = g v at hv
    change sigma i.val (g v) = x.val v
    rw [← hv,← hadd,show (i.val:ℤ)+ -(i.val:ℤ)=0 by omega,hzero]
  · rw [hdim,envelope_dimension _ N L hG hL]

theorem source_single_recognition [Fintype V] (sigma : ℤ → F ≃+* F)
    (hadd : ∀ a b x, sigma (a+b) x = sigma a (sigma b x))
    (hzero : ∀ x, sigma 0 x = x)
    (g : V → F) (N k h t : ℕ) (eta : F)
    (hk : 2 ≤ k) (ht : 1 ≤ t) (hh : h < k) (he : eta ≠ 0)
    (hL : k+2*t < N) (hG : windowIndependent (F := F) (moore sigma g) N) :
    let S := ⨆ j : Fin (t+1), actSubspace (sigma j.val) (baseCode (fun i => moore sigma g i) k h t eta)
    Module.finrank F S = k+2*t ∧
      (⨅ j : Fin (k+2*t), actSubspace (sigma (-(j.val:ℤ))) S) = Submodule.span F {g} := by
  dsimp
  rw [source_actual_single_envelope sigma hadd g k h t eta hk ht hh he]
  exact ⟨envelope_dimension _ N _ hG hL.le,
    source_recovery_line sigma hadd hzero g N _ ⟨by omega,hL⟩ hG⟩

end MRDRec
#print axioms MRDRec.independent_span_inf
#print axioms MRDRec.independent_on_span_inf
#print axioms MRDRec.interval_inf
#print axioms MRDRec.envelope_interval
#print axioms MRDRec.act_interval
#print axioms MRDRec.recover_step
#print axioms MRDRec.recover_step_mem
#print axioms MRDRec.source_recovery_line
#print axioms MRDRec.envelope_independent
#print axioms MRDRec.envelope_dimension
#print axioms MRDRec.source_recovery_converse
#print axioms MRDRec.source_single_recognition
