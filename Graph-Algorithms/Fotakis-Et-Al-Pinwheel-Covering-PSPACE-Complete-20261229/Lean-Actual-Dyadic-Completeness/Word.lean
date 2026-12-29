import Dyadic
namespace PinwheelDyadic
variable {I : Type*} {w : ℕ} [NeZero w]

def block (w : ℕ) (n : ℤ) : ℤ := n/(w:ℤ)

def offset (n : ℤ) : Fin w := ⟨(n%(w:ℤ)).toNat,by
  have hw : 0<(w:ℤ) := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne w)
  have h1 := Int.emod_lt_of_pos n hw
  have h2 := Int.emod_nonneg n (ne_of_gt hw)
  omega⟩

theorem slot_decompose (n : ℤ) : n=block w n*(w:ℤ)+((offset (w:=w) n).val:ℤ) := by
  have hw : 0<(w:ℤ) := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne w)
  have hh := Int.emod_add_mul_ediv n (w:ℤ)
  unfold block offset
  rw [Int.toNat_of_nonneg (Int.emod_nonneg _ (ne_of_gt hw))]
  linarith [hh]

noncomputable def clockLevel (z : ℤ) (k : ℕ) (hn : ¬(2:ℤ)^k∣z) : Fin k := by
  classical
  let ex := (dyadic_unique z k hn).exists
  exact ⟨ex.choose,ex.choose_spec.1⟩

theorem clockLevel_spec (z : ℤ) (k : ℕ) (hn : ¬(2:ℤ)^k∣z) : clockAt z (clockLevel z k hn).val := by
  unfold clockLevel
  exact (dyadic_unique z k hn).exists.choose_spec.2

-- Literal infinite word: every integer slot contains exactly one label.
noncomputable def placement (k : ℕ) (sched : ℤ→Fin w→I) (n : ℤ) : I⊕(Fin k×Fin w) := by
  classical
  exact if h : (2:ℤ)^k∣block w n then Sum.inl (sched (block w n/(2:ℤ)^k) (offset n))
    else Sum.inr (clockLevel (block w n) k h,offset n)

theorem payload_occurs (k : ℕ) (sched : ℤ→Fin w→I) (n : ℤ) (i : I) (h : placement k sched n=Sum.inl i) :
    (2:ℤ)^k∣block w n ∧ sched (block w n/(2:ℤ)^k) (offset n)=i := by
  unfold placement at h
  split_ifs at h with he
  exact ⟨he,Sum.inl.inj h⟩

theorem clock_occurs (k : ℕ) (sched : ℤ→Fin w→I) (n : ℤ) (j : Fin k×Fin w) (h : placement k sched n=Sum.inr j) :
    clockAt (block w n) j.1.val ∧ offset n=j.2 := by
  unfold placement at h
  split_ifs at h with he
  have hh := Sum.inr.inj h
  rw [←hh]
  exact ⟨clockLevel_spec (block w n) k he,rfl⟩

theorem payload_slot_decompose (n : ℤ) (k : ℕ) (h : (2:ℤ)^k∣block w n) :
    n=(block w n/(2:ℤ)^k)*((w:ℤ)*2^k)+((offset (w:=w) n).val:ℤ) := by
  have hh := slot_decompose (w:=w) n
  have he := Int.ediv_mul_cancel h
  calc
    _ = block w n*(w:ℤ)+((offset (w:=w) n).val:ℤ) := hh
    _ = _ := by linear_combination -(w:ℤ)*he

theorem clock_min_gap (k : ℕ) (sched : ℤ→Fin w→I) (n m : ℤ) (j : Fin k×Fin w) (hnm : n<m)
    (hn : placement k sched n=Sum.inr j) (hm : placement k sched m=Sum.inr j) :
    (w:ℤ)*2^(j.1.val+1)≤m-n := by
  obtain ⟨hc,ho⟩ := clock_occurs k sched n j hn
  obtain ⟨hc',ho'⟩ := clock_occurs k sched m j hm
  have h1 := slot_decompose (w:=w) n
  have h2 := slot_decompose (w:=w) m
  rw [ho] at h1; rw [ho'] at h2
  have hw : 0<(w:ℤ) := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne w)
  have hlt : block w n<block w m := by
    by_contra! h
    have hh := mul_le_mul_of_nonneg_right h (le_of_lt hw)
    linarith
  have hg := same_clock_gap hc hc' hlt
  have hh := mul_le_mul_of_nonneg_left hg (le_of_lt hw)
  nlinarith

-- Reflected saturated Daily schedule: every day has exactly one job per hour; one phase class per job,
-- and the reflected hour cannot decrease more than δ across adjacent visits.
def Daily (sched : ℤ→Fin w→I) (b δ : I→ℤ) : Prop :=
  (∀ i,0<b i ∧ 0≤δ i) ∧ (∀ t,Function.Injective (sched t)) ∧
  (∀ i t t' (r r' : Fin w),t<t'→sched t r=i→sched t' r'=i→b i≤t'-t) ∧
  (∀ i t (r r' : Fin w),sched t r=i→sched (t+b i) r'=i→(r.val:ℤ)-(r'.val:ℤ)≤δ i)

theorem payload_min_gap (k : ℕ) (sched : ℤ→Fin w→I) (b δ : I→ℤ) (hD : Daily sched b δ)
    (n m : ℤ) (i : I) (hnm : n<m) (hn : placement k sched n=Sum.inl i) (hm : placement k sched m=Sum.inl i) :
    ((w:ℤ)*2^k)*b i-δ i≤m-n := by
  obtain ⟨hd,hs⟩ := payload_occurs k sched n i hn
  obtain ⟨hd',hs'⟩ := payload_occurs k sched m i hm
  let t := block w n/(2:ℤ)^k
  let t' := block w m/(2:ℤ)^k
  let r := offset (w:=w) n
  let r' := offset (w:=w) m
  let T := (w:ℤ)*2^k
  have h1 : n=t*T+(r.val:ℤ) := payload_slot_decompose n k hd
  have h2 : m=t'*T+(r'.val:ℤ) := payload_slot_decompose m k hd'
  have hw : 0<(w:ℤ) := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne w)
  have hT : 0<T := mul_pos hw (pow_pos k)
  have hTw : (w:ℤ)≤T := by
    have hh : 1≤(2:ℤ)^k := by have hp:=pow_pos k; omega
    exact (by simpa [T] using mul_le_mul_of_nonneg_left hh (le_of_lt hw))
  have hr : (r.val:ℤ)<w := by exact_mod_cast r.isLt
  have hr' : (r'.val:ℤ)<w := by exact_mod_cast r'.isLt
  have hr0 : 0≤(r.val:ℤ) := by positivity
  have hr0' : 0≤(r'.val:ℤ) := by positivity
  have hs0 : sched t r=i := hs
  have hs1 : sched t' r'=i := hs'
  have hlt : t<t' := by
    by_contra! h
    by_cases he : t'=t
    · have he' : r=r' := (hD.2.1 t) (hs0.trans (he ▸ hs1.symm))
      have hh : n=m := by rw [h1,h2,he,he']
      omega
    · have hge : t'+1≤t := by omega
      have hh := mul_le_mul_of_nonneg_right hge (le_of_lt hT)
      nlinarith
  have hb := hD.2.2.1 i t t' r r' hlt hs0 hs1
  have hδ := (hD.1 i).2
  by_cases he : t'=t+b i
  · have hh := hD.2.2.2 i t r r' hs0 (he ▸ hs1)
    change T*b i-δ i≤m-n
    nlinarith
  · have hh : b i+1≤t'-t := by omega
    have hg := mul_le_mul_of_nonneg_left hh (le_of_lt hT)
    change T*b i-δ i≤m-n
    nlinarith

-- Unified minimum gap semantics for all labels of the fully occupied word.
def minGap (k : ℕ) (b δ : I→ℤ) : I⊕(Fin k×Fin w)→ℤ := Sum.elim (fun i=>(w:ℤ)*2^k*b i-δ i) (fun j=>(w:ℤ)*2^(j.1.val+1))

theorem placement_valid (k : ℕ) (sched : ℤ→Fin w→I) (b δ : I→ℤ) (hD : Daily sched b δ) :
    ∀ n m : ℤ,n<m→placement k sched n=placement k sched m→minGap (w:=w) k b δ (placement k sched n)≤m-n := by
  intro n m hnm he
  cases h : placement k sched n with
  | inl i => exact payload_min_gap k sched b δ hD n m i hnm h (he.symm.trans h)
  | inr j => exact clock_min_gap k sched n m j hnm h (he.symm.trans h)
end PinwheelDyadic

#print axioms PinwheelDyadic.block
#print axioms PinwheelDyadic.offset
#print axioms PinwheelDyadic.slot_decompose
#print axioms PinwheelDyadic.clockLevel
#print axioms PinwheelDyadic.clockLevel_spec
#print axioms PinwheelDyadic.placement
#print axioms PinwheelDyadic.payload_occurs
#print axioms PinwheelDyadic.clock_occurs
#print axioms PinwheelDyadic.payload_slot_decompose
#print axioms PinwheelDyadic.clock_min_gap
#print axioms PinwheelDyadic.Daily
#print axioms PinwheelDyadic.payload_min_gap
#print axioms PinwheelDyadic.minGap
#print axioms PinwheelDyadic.placement_valid
