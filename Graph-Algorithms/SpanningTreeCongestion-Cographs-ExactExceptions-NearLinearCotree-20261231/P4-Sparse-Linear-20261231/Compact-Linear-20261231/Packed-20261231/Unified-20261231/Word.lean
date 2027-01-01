import PackedPath
namespace Compact.Packed
open List
def store (w : Nat) (a : List Nat) := a.map (BitVec.ofNat w)
def load {w : Nat} (a : List (BitVec w)) := a.map BitVec.toNat
def Safe (w : Nat) (a : List Nat) := ∀ x ∈ a, x < 2^w
def Narrow (w : Nat) (a : List Nat) := ∀ x ∈ a, width x < w
variable {q w : Nat} {a b : List Nat}
theorem stored (h : Safe w a) : load (store w a) = a := by
  unfold store load
  rw [map_map]
  exact (map_congr_left (g:=id) (fun x hx => by
    simp [BitVec.toNat_ofNat,Nat.mod_eq_of_lt (h x hx)])).trans (map_id _)

theorem stream_safe (hw : q < w) (h : Narrow w a) : Safe w (stream q a) := by
  intro x hx
  obtain ⟨z,hz,rfl⟩ := mem_map.mp hx
  rw [word_fits]
  rcases ((build q a).2.2 z hz).2 with k|k
  · omega
  obtain ⟨t,rfl⟩ := length_eq_one_iff.mp k
  have ht : t ∈ a := by
    rw [←(build q a).1]; exact mem_flatten.mpr ⟨_,hz,by simp⟩
  simpa [span] using h t ht

theorem word_stream (hw : q < w) (h : Narrow w a) :
    decode (load (store w (stream q a))) = a := by rw [stored (stream_safe hw h),decode_stream]

theorem split_safe {x : List Nat} (hx : pack x < 2^w) (i : Nat) :
    pack (x.take i) < 2^w ∧ pack (x.drop i) < 2^w := by
  rw [word_fits] at hx
  have k := span_append (x.take i) (x.drop i)
  rw [take_append_drop] at k
  rw [word_fits,word_fits]; omega

theorem narrow64 (a : List Nat) (h : ∀ x ∈ a, x ≤ 2147483647) : Narrow 64 a := by
  intro x hx
  have := h x hx
  have l : (x+1).log2 < 32 := by
    rw [Nat.log2_lt (by omega)]
    exact Nat.lt_of_le_of_lt (show x+1 ≤ 2147483648 by omega) (by decide)
  unfold width; omega

theorem output_narrow (h : Narrow w a) (b : List Nat) (c : Nat) :
    Narrow w (scalar pay (a.zip b) c).1 := by
  induction a generalizing b c with
  | nil => simp [Narrow,scalar]
  | cons x xs ih =>
    cases b with
    | nil => simp [Narrow,scalar]
    | cons y ys =>
      simp only [zip_cons_cons,scalar,pay]
      intro z hz
      rcases mem_cons.mp hz with rfl|hz
      · have s := h x (by simp)
        have le := (Nat.le_log2 (by omega : x+1 ≠ 0)).mpr
          (Nat.le_trans (Nat.log2_self_le (by omega : x-(c+y)+1 ≠ 0)) (by omega))
        unfold width at *
        omega
      · exact ih (fun t ht => h _ (mem_cons_of_mem _ ht)) _ _ z hz

theorem safe_blocks (hw : q < w) (ps : List Pair) (c : Nat)
    (h : Narrow w (scalar pay (ps.flatMap fields) c).1) :
    Safe w (applyBlocks q pay ps c).1 := by
  induction ps generalizing c with
  | nil => simp [Safe,applyBlocks]
  | cons x xs ih =>
    rw [flatMap_cons,scalar_cat] at h
    simp only [Narrow,mem_append,or_imp,forall_and] at h
    simp only [applyBlocks,Safe,mem_append,or_imp,forall_and]
    exact ⟨stream_safe hw h.1,ih _ h.2⟩

def wordPay (q w : Nat) (a b : List Nat) (c : Nat) :=
  let z := run q pay (load (store w (stream q a))) (load (store w (stream q b))) c
  (store w z.1,z.2)

theorem word_pay (hw : q < w) (ha : Narrow w a) (hb : Narrow w b) (c : Nat) :
    let z := wordPay q w a b c
    (decode (load z.1),z.2) = scalar pay (a.zip b) c := by
  have r := (packed_scan q 0 pay a b c).1
  have z : Safe w (run q pay (stream q a) (stream q b) c).1 := by
    apply safe_blocks hw
    unfold cursor
    rw [(alignment _ _ _ (Nat.le_refl _)).1,decode_stream,decode_stream]
    exact output_narrow ha _ _
  unfold wordPay
  simp only [stored (stream_safe hw ha),stored (stream_safe hw hb),stored z]
  exact r
end Compact.Packed
#print axioms Compact.Packed.word_stream
#print axioms Compact.Packed.narrow64
#print axioms Compact.Packed.word_pay
