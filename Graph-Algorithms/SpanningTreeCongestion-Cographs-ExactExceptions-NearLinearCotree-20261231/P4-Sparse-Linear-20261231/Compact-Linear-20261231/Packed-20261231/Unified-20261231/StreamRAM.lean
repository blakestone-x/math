import CellSafety
namespace Compact.Machine
open List Packed

def alignW (q : Nat) (t : Array Data) : Nat → List Nat → List Nat → List Pair
| 0,_,_ => []
| _+1,[],_ => []
| _+1,_,[] => []
| n+1,x::a,y::b =>
  let u := lengthW q t x
  let v := lengthW q t y
  if u ≤ v then
    let r := cutW q t y u
    (x,r.1)::alignW q t n a (r.2::b)
  else
    let r := cutW q t x v
    (r.1,y)::alignW q t n (r.2::a) b

theorem align_eq {q : Nat} (n : Nat) (x y : List Nat) (hx : Ready q x) (hy : Ready q y) :
    alignW q (init q) n x y = align n x y := by
  induction n generalizing x y with
  | zero => rfl
  | succ n ih =>
    cases x with
    | nil => cases y <;> rfl
    | cons a x =>
      cases y with
      | nil => rfl
      | cons b y =>
        have u := hx a (by simp)
        have v := hy b (by simp)
        have ax : Ready q x := fun z hz => hx _ (mem_cons_of_mem _ hz)
        have bys : Ready q y := fun z hz => hy _ (mem_cons_of_mem _ hz)
        simp only [alignW,align,lengthW_eq u,lengthW_eq v]
        split
        · next e =>
          rw [cutW_eq v _ e]
          have s : Ready q (pack (drop (unpack a).length (unpack b))::y) := by
            intro z hz
            rcases mem_cons.mp hz with rfl|h
            · exact (ready_split v _).2
            · exact bys _ h
          rw [ih _ _ ax s]
        · next e =>
          rw [cutW_eq u _ (Nat.le_of_not_ge e)]
          have s : Ready q (pack (drop (unpack b).length (unpack a))::x) := by
            intro z hz
            rcases mem_cons.mp hz with rfl|h
            · exact (ready_split u _).2
            · exact ax _ h
          rw [ih _ _ s bys]

def chainW (q : Nat) (t : Array Data) : List Pair → Nat → List Nat × Nat
| [], c => ([],c)
| p::ps, c =>
  let r := wordStep q t p c
  let u := chainW q t ps r.2
  (r.1::u.1,u.2)

theorem chain_eq {q : Nat} (ps : List Pair) (c : Nat) (h : ∀ p ∈ ps, alignedPair q p) :
    let r := chainW q (init q) ps c
    (decode r.1,r.2) = scalar pay (ps.flatMap fields) c ∧ r.1.length = ps.length := by
  induction ps generalizing c with
  | nil => exact ⟨rfl,rfl⟩
  | cons a ps ih =>
    have p := h a (by simp)
    obtain ⟨u,v⟩ := ih (scalar pay (fields a) c).2 (fun t m => h t (mem_cons_of_mem _ m))
    simp only [chainW,fused a c p,decode,flatMap_cons,roundtrip,scalar_cat,length_cons,v,←u];trivial

def payScan (q : Nat) (t : Array Data) (a b : List Nat) (c : Nat) :=
  chainW q t (alignW q t (a.length+b.length) a b) c

theorem pay_scan (q : Nat) (x y : List Nat) (c : Nat) :
    let r := payScan q (init q) (stream q x) (stream q y) c
    (decode r.1,r.2) = scalar pay (x.zip y) c ∧ r.1.length = rounds q x y := by
  have a := ready_stream q x
  have b := ready_stream q y
  unfold payScan
  rw [align_eq _ _ _ a b]
  have h := chain_eq _ c (eligible ((stream q x).length+(stream q y).length) _ _ a b)
  rw [(alignment _ _ _ (Nat.le_refl _)).1,decode_stream,decode_stream] at h
  exact h

theorem cell_space {q i : Nat} (hi : i < cells q) :
    let z := cell (radix q) (assemble q) i
    z.len ≤ q ∧ z.sides.1 < radix q ∧ z.sides.2 < radix q ∧
    z.result.1 < radix q ∧ z.result.2 < 2^(q+2) := by
  have e : i < radix q * radix q * radix q := by
    unfold cells at hi;split at hi <;> omega
  have a := rp q
  let x := i/radix q/radix q
  let y := i/radix q%radix q
  let c := i%radix q
  have dx : x < radix q := (Nat.div_lt_iff_lt_mul a).mpr ((Nat.div_lt_iff_lt_mul a).mpr e)
  have dy : y < radix q := Nat.mod_lt _ a
  have dc : c < radix q := Nat.mod_lt _ a
  have ex : x.log2 ≤ q := Nat.le_of_lt_succ (logsmall (Nat.succ_pos q) dx)
  have ey : y.log2 ≤ q := Nat.le_of_lt_succ (logsmall (Nat.succ_pos q) dy)
  have k := cut_width (min y q) 1 x
  have r := pay_width q x y c 1
  rw [show Nat.log2 1=0 from @Nat.log2_two_pow 0] at k r
  have b (v : Nat) (h : v.log2 ≤ q) : v < radix q :=
    Nat.lt_of_lt_of_le Nat.lt_log2_self (Nat.pow_le_pow_right (by decide) (by omega : v.log2+1 ≤ q+1))
  have z (n a : Nat) : countReg n a ≤ n := by
    induction n generalizing a with
    | zero => exact Nat.le_refl _
    | succ n ih => rw [countReg];split <;> first | omega | exact Nat.succ_le_succ (ih _)
  change countReg q x ≤ q ∧ (splitReg (min y q) 1 x).1 < _ ∧ (splitReg (min y q) 1 x).2 < _ ∧
    (kernel q x y c 1).1 < _ ∧ (kernel q x y c 1).2 < _
  refine ⟨z _ _,b _ (by omega),b _ (by omega),b _ (by omega),?_⟩
  have := Nat.pow_le_pow_right (by decide : 0<2) ey
  unfold radix at dc
  rw [Nat.pow_succ] at dc
  rw [Nat.pow_succ,Nat.pow_succ];omega

end Compact.Machine
#print axioms Compact.Machine.pay_scan
#print axioms Compact.Machine.cell_space
