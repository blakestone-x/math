import RiisCombined49StdFormal
import RiisRootStdTagMaskFormal
import RiisRootStdLocalRowGuardsFormal
/-! Coverage and prefix chaining for a whole interval of combined numerical
    windows. A pair is checked once, in the slab owning its maximum band.
    Every actual window inherits exact coverage and its own pair obligation. -/
namespace RiisCombined49Std
open RiisRootStd RiisGap49Std
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000

def slabIndices (lo hi:Nat):List Nat:=List.range' (lo-6) (hi-(lo-6)+1)
def slabEssential (lo hi:Nat) (ab:Row×Row):Bool:= !(skip49 ab.1.payload.top ab.2.payload.top) &&
  decide (lo≤max (bandScan ab.1.payload.top) (bandScan ab.2.payload.top) ∧ max (bandScan ab.1.payload.top) (bandScan ab.2.payload.top)≤hi)
def slabPairCheck (lo hi:Nat) (P:List (Row×Row)):Bool:=(P.filter (slabEssential lo hi)).all (fun ab=>combinedGood ab.1 ab.2)
def slabPrefixCheck (lo hi k:Nat) (R:List Row):Bool:=slabPairCheck lo hi (sweptPrefix k R)

theorem slab_to_window (lo hi j:Nat) (P:List (Row×Row)) (hlo:lo≤j) (hhi:j≤hi)
    (H:slabPairCheck lo hi P=true):combinedPairCheck j P=true:=by
  unfold combinedPairCheck slabPairCheck at *
  apply List.all_eq_true.mpr
  intro ab Hab
  obtain ⟨Hab,HE⟩:=List.mem_filter.mp Hab
  have HS:slabEssential lo hi ab=true:=by
    unfold essential49 at HE
    obtain ⟨Hs,Hb⟩:=Bool.and_eq_true_iff.mp HE
    have EQ:=of_decide_eq_true Hb
    unfold slabEssential
    simp [Hs,EQ,hlo,hhi]
  exact List.all_eq_true.mp H _ (List.mem_filter.mpr ⟨Hab,HS⟩)

theorem slabPairCheck_append (lo hi:Nat) (P Q:List (Row×Row)):
    slabPairCheck lo hi (P++Q)=(slabPairCheck lo hi P && slabPairCheck lo hi Q):=by simp [slabPairCheck,List.filter_append,List.all_append]
theorem slab_prefix_chain (lo hi k:Nat) (R:List Row) (HP:slabPrefixCheck lo hi k R=true)
    (HT:slabPairCheck lo hi (sweptPairs (R.drop k))=true):slabPairCheck lo hi (sweptPairs R)=true:=by
  unfold slabPrefixCheck at HP
  rw [sweptPairs_split k R,slabPairCheck_append,HP,HT];rfl

theorem slab_prefix_cut (lo hi k:Nat) (P Q:List Row) (b:Row) (hk:k≤P.length) (H:∀ a∈P.take k,a.upper<b.lower):
    slabPrefixCheck lo hi k (P++b::Q)=slabPrefixCheck lo hi k P:=by unfold slabPrefixCheck;rw [sweptPrefix_cut k P Q b hk H]

/-- Exact numeric slab certificate carrying all data coverage, masks,
    sortedness, and complete pair-check conclusions. -/
structure SlabCertificate (lo hi:Nat) where
  data : Nat→List Row
  tags : List Tag
  rows : List Row
  coverage : ∀ b∈slabIndices lo hi,∀ r∈combinedBandRows b,r∈data b
  masks : ∀ b∈slabIndices lo hi,bandTagMask b tags=2^(data b).length-1
  decode : rows=decoded data tags
  ordered : adjacentOrdered rows=true
  checked : slabPairCheck lo hi (sweptPairs rows)=true

theorem windowIndices_subset_slab (lo hi j b:Nat) (hlo:lo≤j) (hhi:j≤hi) (hb:b∈windowIndices j) : b∈slabIndices lo hi:=by
  have Hlo : lo-6≤j-6:=Nat.sub_le_sub_right hlo 6
  have Hj:j-6≤j:=Nat.sub_le _ _
  have Hhi:lo-6≤hi:=Nat.le_trans Hlo (Nat.le_trans Hj hhi)
  simp only [windowIndices,slabIndices,List.mem_range'] at hb ⊢
  obtain ⟨k,hk,heq⟩:=hb
  refine ⟨b-(lo-6),?_,?_⟩ <;> omega

theorem slab_row_coverage (lo hi j:Nat) (K:SlabCertificate lo hi) (hlo:lo≤j) (hhi:j≤hi)
    (b:Nat) (hb:b∈windowIndices j) (r:Row) (hr:r∈combinedBandRows b):r∈K.rows:=by
  have hb':=windowIndices_subset_slab lo hi j b hlo hhi hb
  obtain ⟨i,hi,heq⟩:=List.mem_iff_getElem.mp (K.coverage b hb' r hr)
  have Htag:(b,i)∈K.tags:=by
    apply (bandTagMask_bit b i K.tags).1
    rw [K.masks b hb',Nat.testBit_two_pow_sub_one]
    exact decide_eq_true hi
  rw [K.decode]
  exact List.mem_filterMap.mpr ⟨(b,i),Htag,List.getElem?_eq_some_iff.mpr ⟨hi,heq⟩⟩

theorem slab_window_checked (lo hi j:Nat) (K:SlabCertificate lo hi) (hlo:lo≤j) (hhi:j≤hi):
    combinedPairCheck j (sweptPairs K.rows)=true:=slab_to_window lo hi j _ hlo hhi K.checked
end RiisCombined49Std
#print axioms RiisCombined49Std.slab_to_window
#print axioms RiisCombined49Std.slab_row_coverage
#print axioms RiisCombined49Std.slab_window_checked
