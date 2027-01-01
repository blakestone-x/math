import Lean

namespace KelvinSpanner
namespace TranslateCatalog

universe u v w

/-- Greedy finite-list coloring using explicit lists of possible neighbors.
Duplicate list entries are allowed, which simplifies finite cardinal estimates. -/
theorem greedy_list_coloring {V : Type u} [DecidableEq V]
    (adj : V → V → Prop)
    (symm : ∀ a b, adj a b → adj b a)
    (irref : ∀ a, ¬ adj a a)
    (neighbors : V → List V) (k : Nat) (_hk : 0 < k)
    (hbound : ∀ a, (neighbors a).length < k)
    (hmem : ∀ a b, adj a b → b ∈ neighbors a)
    (vertices : List V) :
    ∃ color : V → Nat,
      (∀ a ∈ vertices, color a < k) ∧
      (∀ a ∈ vertices, ∀ b ∈ vertices, adj a b → color a ≠ color b) := by
  induction vertices with
  | nil =>
    exact ⟨fun _ => 0, by simp, by simp⟩
  | cons v vs ih =>
    obtain ⟨color, hb, hc⟩ := ih
    by_cases hduplicate : v ∈ vs
    · refine ⟨color, ?_, ?_⟩
      · intro a ha
        rcases List.mem_cons.mp ha with h | h
        · subst a
          exact hb v hduplicate
        · exact hb a h
      · intro a ha b hb' hab
        have sub : ∀ x, x ∈ v :: vs → x ∈ vs := by
          intro x hx
          rcases List.mem_cons.mp hx with h | h
          · subst x
            exact hduplicate
          · exact h
        exact hc a (sub a ha) b (sub b hb') hab
    · let used := (neighbors v).map color
      have hused : used.length < k := by
        dsimp [used]
        simpa using hbound v
      have havail : ∃ n, n < k ∧ n ∉ used := by
        classical
        by_cases h : ∃ n, n < k ∧ n ∉ used
        · exact h
        · exfalso
          have hsub : List.range k ⊆ used := by
            intro n hn
            have hn' := List.mem_range.mp hn
            by_cases hnu : n ∈ used
            · exact hnu
            · exact False.elim (h ⟨n, hn', hnu⟩)
          have hle := List.Nodup.length_le_of_subset List.nodup_range hsub
          rw [List.length_range] at hle
          omega
      obtain ⟨n, hn, hnu⟩ := havail
      let newColor : V → Nat := fun a => if a = v then n else color a
      have hnv : ∀ a, adj v a → n ≠ color a := by
        intro a ha heq
        apply hnu
        rw [heq]
        exact List.mem_map_of_mem (hmem v a ha)
      refine ⟨newColor, ?_, ?_⟩
      · intro a ha
        rcases List.mem_cons.mp ha with he | htail
        · subst a
          simpa [newColor] using hn
        · have hne : a ≠ v := by
            intro he
            subst a
            exact hduplicate htail
          simpa [newColor, hne] using hb a htail
      · intro a ha b hb' hab
        rcases List.mem_cons.mp ha with hea | hta
        · subst a
          have hne : b ≠ v := by
            intro he
            subst b
            exact irref v hab
          simpa [newColor, hne] using hnv b hab
        · have hna : a ≠ v := by
            intro he
            subst a
            exact hduplicate hta
          rcases List.mem_cons.mp hb' with heb | htb
          · subst b
            simpa [newColor, hna] using (hnv a (symm a v hab)).symm
          · have hnb : b ≠ v := by
              intro he
              subst b
              exact hduplicate htb
            simpa [newColor, hna, hnb] using hc a hta b htb hab

/-- Abstract translate collision: two copies overlap when an image
point agrees. The shift-difference resolver is supplied by the chosen
translation law, so no particular finite group or alphabet is assumed. -/
def AbstractOverlap {V : Type u} {A : Type v} {B : Type w}
    (image : V → A → B) (P : List A) (s t : V) : Prop :=
  ∃ p ∈ P, ∃ q ∈ P, image s p = image t q

def abstractCandidates {V : Type u} {A : Type v}
    (resolve : V → A → A → V) (s : V) (P Q : List A) : List V :=
  P.flatMap (fun p => Q.map (fun q => resolve s p q))

theorem abstractCandidates_length {V : Type u} {A : Type v}
    (resolve : V → A → A → V) (s : V) (P Q : List A) :
    (abstractCandidates resolve s P Q).length = P.length * Q.length := by
  induction P with
  | nil => simp [abstractCandidates]
  | cons p P ih =>
    simp only [abstractCandidates, List.flatMap_cons, List.length_append,
      List.length_map, List.length_cons] at *
    rw [ih, Nat.add_mul, Nat.one_mul, Nat.add_comm]

/-- Abstract catalog theorem under exact resolution of shift differences.
For ordinary group translates one takes image(s,p) = s+p and
resolve(s,p,q) = s+p-q. The hypotheses are explicit, not axioms. -/
theorem abstract_translate_catalog_coloring {V : Type u} {A : Type v} {B : Type w}
    [DecidableEq V] [BEq V] [LawfulBEq V]
    (image : V → A → B) (resolve : V → A → A → V)
    (hresolve : ∀ s t p q, image s p = image t q → resolve s p q = t)
    (hself : ∀ s p, resolve s p p = s)
    (P : List A) (shifts : List V) (hne : P ≠ []) :
    ∃ color : V → Nat,
      (∀ s ∈ shifts, color s < P.length * P.length) ∧
      (∀ s ∈ shifts, ∀ t ∈ shifts, s ≠ t →
        color s = color t → ¬ AbstractOverlap image P s t) := by
  let candidates := fun s => (abstractCandidates resolve s P P).erase s
  let adj := fun s t => s ≠ t ∧ AbstractOverlap image P s t
  have hsym : ∀ s t, adj s t → adj t s := by
    intro s t h
    obtain ⟨hst,p,hp,q,hq,he⟩ := h
    exact ⟨hst.symm,q,hq,p,hp,he.symm⟩
  have hmem : ∀ s t, adj s t → t ∈ candidates s := by
    intro s t h
    obtain ⟨hst,p,hp,q,hq,he⟩ := h
    apply (List.mem_erase_of_ne hst.symm).mpr
    apply List.mem_flatMap.mpr
    exact ⟨p,hp,List.mem_map.mpr ⟨q,hq,hresolve s t p q he⟩⟩
  have hselfmem : ∀ s, s ∈ abstractCandidates resolve s P P := by
    intro s
    cases P with
    | nil => exact False.elim (hne rfl)
    | cons p ps =>
      apply List.mem_flatMap.mpr
      exact ⟨p,by simp,List.mem_map.mpr ⟨p,by simp,hself s p⟩⟩
  have hpos : 0 < P.length := by
    cases P with
    | nil => exact False.elim (hne rfl)
    | cons p ps => simp
  have hk : 0 < P.length * P.length := Nat.mul_pos hpos hpos
  have hbound : ∀ s, (candidates s).length < P.length * P.length := by
    intro s
    dsimp [candidates]
    rw [List.length_erase_of_mem (hselfmem s), abstractCandidates_length]
    omega
  obtain ⟨color,hb,hc⟩ := greedy_list_coloring adj hsym
    (fun a h => h.1 rfl) candidates _ hk hbound hmem shifts
  exact ⟨color,hb,fun s hs t ht hst heq hov =>
    hc s hs t ht ⟨hst,hov⟩ heq⟩

/-- Modular cancellation for a single residue, valid for every q>0,
including composite moduli. -/
theorem fin_add_sub_cancel {q : Nat} (a b : Fin q) :
    (a + b) - b = a := by
  apply Fin.ext
  rw [Fin.val_sub, Fin.val_add, Nat.add_mod_mod]
  have hb := b.isLt
  have ha := a.isLt
  have h : q - b.val + (a.val + b.val) = q + a.val := by omega
  rw [h, Nat.add_mod_left, Nat.mod_eq_of_lt ha]

abbrev ModularWord (q b : Nat) := Fin b → Fin q

def modularTranslate {q b : Nat} (s p : ModularWord q b) : ModularWord q b :=
  fun i => s i + p i

def modularResolve {q b : Nat} (s p t : ModularWord q b) : ModularWord q b :=
  fun i => (s i + p i) - t i

/-- The same catalog packing applies to q-ary block-sum translates,
with no primality assumption on the alphabet. -/
theorem modular_translate_catalog_coloring {q b : Nat}
    (P shifts : List (ModularWord q b)) (hne : P ≠ []) :
    ∃ color : ModularWord q b → Nat,
      (∀ s ∈ shifts, color s < P.length * P.length) ∧
      (∀ s ∈ shifts, ∀ t ∈ shifts, s ≠ t →
        color s = color t → ¬ AbstractOverlap modularTranslate P s t) := by
  classical
  apply abstract_translate_catalog_coloring modularTranslate modularResolve
  · intro s t p z h
    funext i
    have he := congrFun h i
    change s i + p i = t i + z i at he
    change (s i + p i) - z i = t i
    rw [he, fin_add_sub_cancel]
  · intro s p
    funext i
    exact fin_add_sub_cancel (s i) (p i)
  · exact hne

/-- Explicit finite enumeration of all q-ary words, including b=0. -/
def allModularWords (q : Nat) : (b : Nat) → List (ModularWord q b)
  | 0 => [Fin.elim0]
  | b+1 => (List.finRange q).flatMap (fun a =>
      (allModularWords q b).map (fun tail => Fin.cases a tail))

theorem allModularWords_mem (q b : Nat) (s : ModularWord q b) :
    s ∈ allModularWords q b := by
  induction b with
  | zero =>
    have h : s = Fin.elim0 := by
      funext i
      exact Fin.elim0 i
    simp [allModularWords,h]
  | succ b ih =>
    simp only [allModularWords]
    apply List.mem_flatMap.mpr
    refine ⟨s 0,List.mem_finRange _,List.mem_map.mpr
      ⟨fun i => s i.succ,ih _,?_⟩⟩
    funext i
    refine Fin.cases ?_ (fun j => ?_) i
    · simp
    · simp

theorem flatMap_fixed_length {A : Type u} {B : Type v}
    (as : List A) (bs : List B) {C : Type w} (f : A → B → C) :
    (as.flatMap (fun a => bs.map (f a))).length = as.length * bs.length := by
  induction as with
  | nil => simp
  | cons a as ih =>
    simp only [List.flatMap_cons,List.length_append,List.length_map,List.length_cons]
    rw [ih,Nat.add_mul,Nat.one_mul,Nat.add_comm]

theorem allModularWords_length (q b : Nat) :
    (allModularWords q b).length = q^b := by
  induction b with
  | zero => simp [allModularWords]
  | succ b ih =>
    simp only [allModularWords]
    rw [flatMap_fixed_length,List.length_finRange,ih,Nat.pow_succ,Nat.mul_comm]

/-- Pack every q^b residue shift, not just a caller-supplied subcatalog. -/
theorem all_modular_translate_catalog_coloring {q b : Nat}
    (P : List (ModularWord q b)) (hne : P ≠ []) :
    ∃ color : ModularWord q b → Nat,
      (∀ s, color s < P.length * P.length) ∧
      (∀ s t, s ≠ t → color s = color t → ¬ AbstractOverlap modularTranslate P s t) := by
  obtain ⟨color,hb,hc⟩ := modular_translate_catalog_coloring P (allModularWords q b) hne
  exact ⟨color,fun s => hb s (allModularWords_mem q b s),
    fun s t => hc s (allModularWords_mem q b s) t (allModularWords_mem q b t)⟩

/-- Shifted vertex lists intersect exactly when some pair of original
vertices gives the corresponding difference of shift vectors. -/
def Overlap {r : Nat} (P : List (BitVec r)) (s t : BitVec r) : Prop :=
  ∃ p ∈ P, ∃ q ∈ P, s ^^^ p = t ^^^ q

def Conflict {r : Nat} (P : List (BitVec r)) (s t : BitVec r) : Prop :=
  s ≠ t ∧ Overlap P s t

def pairCandidates {r : Nat} (s : BitVec r)
    (P Q : List (BitVec r)) : List (BitVec r) :=
  P.flatMap (fun p => Q.map (fun q => s ^^^ p ^^^ q))

theorem pairCandidates_length {r : Nat} (s : BitVec r)
    (P Q : List (BitVec r)) :
    (pairCandidates s P Q).length = P.length * Q.length := by
  induction P with
  | nil => simp [pairCandidates]
  | cons p P ih =>
    simp only [pairCandidates, List.flatMap_cons, List.length_append,
      List.length_map, List.length_cons] at *
    rw [ih, Nat.add_mul, Nat.one_mul, Nat.add_comm]

theorem overlap_mem_candidates {r : Nat} (P : List (BitVec r))
    (s t : BitVec r) (hov : Overlap P s t) :
    t ∈ pairCandidates s P P := by
  obtain ⟨p,hp,q,hq,he⟩ := hov
  unfold pairCandidates
  apply List.mem_flatMap.mpr
  refine ⟨p,hp, List.mem_map.mpr ⟨q,hq,?_⟩⟩
  rw [he, BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero]

theorem self_mem_candidates {r : Nat} (P : List (BitVec r))
    (s : BitVec r) (hne : P ≠ []) :
    s ∈ pairCandidates s P P := by
  cases P with
  | nil => exact False.elim (hne rfl)
  | cons a as =>
    apply overlap_mem_candidates
    exact ⟨a, by simp, a, by simp, rfl⟩

/-- Remove one copy of the self shift. This already saves one in
the upper bound, even if the candidate list has many repeats. -/
def neighborCandidates {r : Nat} (s : BitVec r)
    (P : List (BitVec r)) : List (BitVec r) :=
  (pairCandidates s P P).erase s

theorem neighborCandidates_length {r : Nat} (P : List (BitVec r))
    (s : BitVec r) (hne : P ≠ []) :
    (neighborCandidates s P).length = P.length * P.length - 1 := by
  unfold neighborCandidates
  rw [List.length_erase_of_mem (self_mem_candidates P s hne),
      pairCandidates_length]

theorem conflict_mem_neighbors {r : Nat} (P : List (BitVec r))
    (s t : BitVec r) (h : Conflict P s t) :
    t ∈ neighborCandidates s P := by
  unfold neighborCandidates
  exact (List.mem_erase_of_ne h.1.symm).mpr (overlap_mem_candidates P s t h.2)

theorem conflict_symmetric {r : Nat} (P : List (BitVec r))
    (s t : BitVec r) (h : Conflict P s t) : Conflict P t s := by
  obtain ⟨hne,p,hp,q,hq,he⟩ := h
  exact ⟨hne.symm,q,hq,p,hp,he.symm⟩

/-- For ANY finite catalog of shifts, pack translated copies of P
into at most |P|² disjoint-copy families. The list P need not be a
geodesic, simple path, or have distinct entries. -/
theorem translate_catalog_coloring {r : Nat} (P shifts : List (BitVec r))
    (hne : P ≠ []) :
    ∃ color : BitVec r → Nat,
      (∀ s ∈ shifts, color s < P.length * P.length) ∧
      (∀ s ∈ shifts, ∀ t ∈ shifts, s ≠ t →
        color s = color t → ¬ Overlap P s t) := by
  have hpos : 0 < P.length := by
    cases P with
    | nil => exact False.elim (hne rfl)
    | cons p ps => simp
  have hk : 0 < P.length * P.length := Nat.mul_pos hpos hpos
  obtain ⟨color,hb,hc⟩ := greedy_list_coloring (Conflict P)
    (conflict_symmetric P) (fun a h => h.1 rfl)
    (fun s => neighborCandidates s P) (P.length * P.length) hk
    (fun s => by rw [neighborCandidates_length P s hne]; omega)
    (conflict_mem_neighbors P) shifts
  refine ⟨color,hb,?_⟩
  intro s hs t ht hst heq hov
  exact hc s hs t ht ⟨hst,hov⟩ heq

/-- Packing all 2^r binary shifts, without requiring a separate
finite-universe assumption on the caller. -/
theorem all_translate_catalog_coloring {r : Nat} (P : List (BitVec r))
    (hne : P ≠ []) :
    ∃ color : BitVec r → Nat,
      (∀ s, color s < P.length * P.length) ∧
      (∀ s t, s ≠ t → color s = color t → ¬ Overlap P s t) := by
  let shifts := (List.range (2^r)).map (BitVec.ofNat r)
  have hmem : ∀ s : BitVec r, s ∈ shifts := by
    intro s
    apply List.mem_map.mpr
    refine ⟨s.toNat, List.mem_range.mpr s.isLt, ?_⟩
    apply BitVec.eq_of_toNat_eq
    rw [BitVec.toNat_ofNat, Nat.mod_eq_of_lt s.isLt]
  obtain ⟨color,hb,hc⟩ := translate_catalog_coloring P shifts hne
  exact ⟨color, fun s => hb s (hmem s), fun s t => hc s (hmem s) t (hmem t)⟩

#print axioms greedy_list_coloring
#print axioms abstractCandidates_length
#print axioms abstract_translate_catalog_coloring
#print axioms fin_add_sub_cancel
#print axioms modular_translate_catalog_coloring
#print axioms allModularWords_mem
#print axioms allModularWords_length
#print axioms all_modular_translate_catalog_coloring
#print axioms pairCandidates_length
#print axioms overlap_mem_candidates
#print axioms neighborCandidates_length
#print axioms conflict_mem_neighbors
#print axioms translate_catalog_coloring
#print axioms all_translate_catalog_coloring

end TranslateCatalog
end KelvinSpanner
