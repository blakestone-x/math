import Std

namespace MarkerAvoidance

def words (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | n+1 => alphabet.flatMap fun a => (words alphabet n).map (fun w => a :: w)

theorem flatMap_const_length (l : List α) (f : α → List β) (c : Nat)
    (h : ∀ a ∈ l, (f a).length = c) :
    (l.flatMap f).length = l.length * c := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.flatMap_cons, List.length_append, List.length_cons]
    rw [h a (List.mem_cons_self), ih (fun b hb => h b (List.mem_cons_of_mem a hb))]
    rw [Nat.add_mul]
    simp [Nat.add_comm]

theorem words_length (alphabet : List α) (n : Nat) :
    (words alphabet n).length = alphabet.length ^ n := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    unfold words
    rw [flatMap_const_length _ _ (alphabet.length ^ n)]
    · rw [Nat.pow_succ, Nat.mul_comm]
    · intro a ha
      simp [ih]

theorem mem_words (alphabet : List α) (w : List α)
    (h : ∀ a ∈ w, a ∈ alphabet) : w ∈ words alphabet w.length := by
  induction w with
  | nil => simp [words]
  | cons a t ih =>
    simp only [List.length_cons, words]
    apply List.mem_flatMap.mpr
    refine ⟨a, h a List.mem_cons_self, List.mem_map.mpr ?_⟩
    exact ⟨t, ih (fun b hb => h b (List.mem_cons_of_mem a hb)), rfl⟩

theorem nodup_length_le_subset [BEq α] [LawfulBEq α] (l r : List α)
    (hn : l.Nodup) (hs : ∀ a ∈ l, a ∈ r) : l.length ≤ r.length := by
  induction l generalizing r with
  | nil => simp
  | cons a t ih =>
    have ha : a ∈ r := hs a List.mem_cons_self
    have ht : ∀ b ∈ t, b ∈ r.erase a := by
      intro b hb
      have hba : b ≠ a := by
        intro he
        subst b
        exact (List.nodup_cons.mp hn).1 hb
      exact (List.mem_erase_of_ne hba).mpr (hs b (List.mem_cons_of_mem a hb))
    have hh := ih (r.erase a) (List.nodup_cons.mp hn).2 ht
    rw [List.length_erase_of_mem ha] at hh
    have hr : 0 < r.length := by
      cases r with
      | nil => simp at ha
      | cons x xs => simp
    simp only [List.length_cons]
    omega

theorem finite_avoider_bound [BEq α] [LawfulBEq α] [BEq β] [LawfulBEq β]
    (alphabet : List α) (marker : List α) (m s : Nat)
    (hm : ∀ a ∈ marker, a ∈ alphabet)
    (encode : List (List α) → List α → β)
    (avoids : β → Prop)
    (marker_forces : ∀ blocks tail, marker ∈ blocks → ¬ avoids (encode blocks tail))
    (outputs : List β) (hn : outputs.Nodup)
    (hrepr : ∀ b ∈ outputs, avoids b ∧ ∃ blocks tail,
      blocks.length = m ∧ tail.length = s ∧
      (∀ w ∈ blocks, w.length = marker.length ∧ ∀ a ∈ w, a ∈ alphabet) ∧
      (∀ a ∈ tail, a ∈ alphabet) ∧ encode blocks tail = b) :
    outputs.length ≤ (alphabet.length ^ marker.length - 1)^m * alphabet.length ^ s := by
  let all := words alphabet marker.length
  let good := all.erase marker
  let images := (words good m).flatMap fun blocks =>
    (words alphabet s).map (encode blocks)
  have hg : good.length = alphabet.length ^ marker.length - 1 := by
    unfold good all
    rw [List.length_erase_of_mem (mem_words alphabet marker hm), words_length]
  have hi : images.length = (alphabet.length ^ marker.length - 1)^m * alphabet.length ^ s := by
    unfold images
    rw [flatMap_const_length _ _ (alphabet.length ^ s)]
    · rw [words_length, hg]
    · intro bs hbs
      simp [words_length]
  rw [← hi]
  apply nodup_length_le_subset _ _ hn
  intro b hb
  obtain ⟨hav, bs, tail, hbl, htl, hbs, hta, he⟩ := hrepr b hb
  have hbad : marker ∉ bs := by
    intro hh
    apply marker_forces bs tail hh
    rwa [he]
  have hgood : ∀ w ∈ bs, w ∈ good := by
    intro w hw
    obtain ⟨hwlen, hwa⟩ := hbs w hw
    have hne : w ≠ marker := by
      intro h
      subst w
      exact hbad hw
    apply (List.mem_erase_of_ne hne).mpr
    have hmem := mem_words alphabet w hwa
    rwa [hwlen] at hmem
  have hbm := mem_words good bs hgood
  rw [hbl] at hbm
  have htm := mem_words alphabet tail hta
  rw [htl] at htm
  exact List.mem_flatMap.mpr ⟨bs, hbm, List.mem_map.mpr ⟨tail, htm, he⟩⟩


/-- Value indices are in numerical order. Position order is lexicographic
    on (label, value index), i.e. concatenation of increasing label blocks. -/
def labelBefore (w : List Nat) (i j : Nat) : Prop :=
  (w[i]?).getD 0 < (w[j]?).getD 0 ∨
    ((w[i]?).getD 0 = (w[j]?).getD 0 ∧ i < j)

/-- TOTO embedding on the two orders induced by the label encoding. -/
def containsPattern (p w : List Nat) : Prop :=
  ∃ f : Nat → Nat,
    (∀ i, i < p.length → f i < w.length) ∧
    (∀ i j, i < p.length → j < p.length →
      (i < j ↔ f i < f j) ∧
      (labelBefore p i j ↔ labelBefore w (f i) (f j)))

theorem contiguous_block_forces (pre p post : List Nat) :
    containsPattern p (pre ++ p ++ post) := by
  have hget (i : Nat) (hi : i < p.length) :
      (pre ++ p ++ post)[pre.length + i]? = p[i]? := by
    rw [List.getElem?_append_left (by simp; omega)]
    rw [List.getElem?_append_right (by omega)]
    congr 1
    omega
  refine ⟨fun i => pre.length + i, ?_, ?_⟩
  · intro i hi
    simp
    omega
  · intro i j hi hj
    dsimp only
    constructor
    · omega
    · unfold labelBefore
      rw [hget i hi, hget j hj]
      constructor
      · intro h
        rcases h with h | ⟨h, hij⟩
        · exact Or.inl h
        · exact Or.inr ⟨h, by omega⟩
      · intro h
        rcases h with h | ⟨h, hij⟩
        · exact Or.inl h
        · exact Or.inr ⟨h, by omega⟩

theorem block_forces (p : List Nat) (blocks : List (List Nat)) (tail : List Nat)
    (h : p ∈ blocks) : containsPattern p (blocks.flatten ++ tail) := by
  obtain ⟨pre, post, h⟩ := List.mem_iff_append.mp h
  subst blocks
  simp only [List.flatten_append, List.flatten_cons]
  simpa only [List.append_assoc] using contiguous_block_forces pre.flatten p (post.flatten ++ tail)

theorem encoded_word_avoider_bound
    (alphabet p : List Nat) (m s : Nat)
    (hm : ∀ a ∈ p, a ∈ alphabet)
    (outputs : List (List Nat)) (hn : outputs.Nodup)
    (hrepr : ∀ b ∈ outputs, ¬ containsPattern p b ∧ ∃ (blocks : List (List Nat)) (tail : List Nat),
      blocks.length = m ∧ tail.length = s ∧
      (∀ w ∈ blocks, w.length = p.length ∧ ∀ a ∈ w, a ∈ alphabet) ∧
      (∀ a ∈ tail, a ∈ alphabet) ∧ blocks.flatten ++ tail = b) :
    outputs.length ≤ (alphabet.length ^ p.length - 1)^m * alphabet.length ^ s := by
  exact finite_avoider_bound alphabet p m s hm
    (fun bs tail => bs.flatten ++ tail) (fun b => ¬ containsPattern p b)
    (fun bs tail h hnot => hnot (block_forces p bs tail h)) outputs hn hrepr

/-- Arbitrary decoded outputs, with only the one-way TOTO semantic preservation
    condition. This bridges the word enumeration to distinct permutations. -/
theorem decoded_avoider_bound [BEq β] [LawfulBEq β]
    (alphabet p : List Nat) (m s : Nat)
    (hm : ∀ a ∈ p, a ∈ alphabet)
    (decode : List Nat → β) (contains : β → Prop)
    (faithful : ∀ w, containsPattern p w → contains (decode w))
    (outputs : List β) (hn : outputs.Nodup)
    (hrepr : ∀ b ∈ outputs, ¬ contains b ∧ ∃ (blocks : List (List Nat)) (tail : List Nat),
      blocks.length = m ∧ tail.length = s ∧
      (∀ w ∈ blocks, w.length = p.length ∧ ∀ a ∈ w, a ∈ alphabet) ∧
      (∀ a ∈ tail, a ∈ alphabet) ∧ decode (blocks.flatten ++ tail) = b) :
    outputs.length ≤ (alphabet.length ^ p.length - 1)^m * alphabet.length ^ s := by
  exact finite_avoider_bound alphabet p m s hm
    (fun bs tail => decode (bs.flatten ++ tail)) (fun b => ¬ contains b)
    (fun bs tail h hnot => hnot (faithful _ (block_forces p bs tail h))) outputs hn hrepr

#print axioms decoded_avoider_bound
#print axioms contiguous_block_forces
#print axioms encoded_word_avoider_bound

#print axioms finite_avoider_bound
end MarkerAvoidance
