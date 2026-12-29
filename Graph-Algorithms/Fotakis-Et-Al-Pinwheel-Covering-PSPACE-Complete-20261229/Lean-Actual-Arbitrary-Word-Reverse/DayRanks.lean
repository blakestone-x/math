import Assembly
import Mathlib.Data.Finset.Sort
open scoped BigOperators
namespace PinwheelGap
variable {I : Type*} [Fintype I] [DecidableEq I] {w k : ℕ}

def daySlots (word : ℤ→Labels I w k) (T γ t : ℤ) : Finset ℤ := Pinwheel.payloadSlots word (γ+t*T-1) T

omit [Fintype I] [DecidableEq I] in
theorem daySlots_mem (word : ℤ→Labels I w k) (T γ t u : ℤ) (hT : 0<T) : u∈daySlots word T γ t ↔ Pinwheel.day T γ u=t ∧ (word u).isLeft := by
  unfold daySlots Pinwheel.payloadSlots
  rw [Finset.mem_filter,day_iff T γ u t hT,Finset.mem_Ioc]
  constructor <;> rintro ⟨⟨h1,h2⟩,h3⟩ <;> refine ⟨⟨?_,?_⟩,h3⟩ <;> nlinarith

omit [DecidableEq I] in
theorem profile_count (word : ℤ→Labels I w k) (T γ t : ℤ) (hT : 0<T) (p b : I→ℤ)
    (hprof : ∀ i,(Pinwheel.due (p i) (b i) t ↔ ∃ u,dayVisit word T γ i t u) ∧ (∀ u v,dayVisit word T γ i t u→dayVisit word T γ i t v→u=v)) :
    (daySlots word T γ t).card=Pinwheel.dueCount p b t := by
  classical
  let F := Finset.univ.filter (fun i=>Pinwheel.due (p i) (b i) t)
  let f : I→ℤ := fun i=>if h : Pinwheel.due (p i) (b i) t then ((hprof i).1.mp h).choose else 0
  have hf : ∀ i∈F,dayVisit word T γ i t (f i) := by
    intro i hi
    have hh := (Finset.mem_filter.mp hi).2
    unfold f; rw [dif_pos hh]; exact ((hprof i).1.mp hh).choose_spec
  have hset : daySlots word T γ t=F.image f := by
    ext u
    constructor
    · intro hu
      obtain ⟨ht,hw⟩ := (daySlots_mem word T γ t u hT).mp hu
      cases he : word u with
      | inl i =>
        have hv : dayVisit word T γ i t u := ⟨he,ht⟩
        have hd := (hprof i).1.mpr ⟨u,hv⟩
        have hi : i∈F := Finset.mem_filter.mpr ⟨Finset.mem_univ _,hd⟩
        exact Finset.mem_image.mpr ⟨i,hi,(hprof i).2 _ _ (hf i hi) hv⟩
      | inr j => simp [he] at hw
    · rintro hu
      obtain ⟨i,hi,rfl⟩ := Finset.mem_image.mp hu
      have hh := hf i hi
      exact (daySlots_mem word T γ t (f i) hT).mpr ⟨hh.2,by rw [hh.1]; rfl⟩
  have hinj : (F:Set I).InjOn f := by
    intro i hi j hj he
    have h1 := (hf i hi).1
    have h2 := (hf j hj).1
    rw [he] at h1
    exact Sum.inl.inj (h1.symm.trans h2)
  rw [hset,Finset.card_image_of_injOn hinj,Pinwheel.dueCount]
  exact Finset.card_filter _ _

theorem due_shift (p b L t a : ℤ) (hdiv : b∣L) : Pinwheel.due p b (t+a*L) ↔ Pinwheel.due p b t := by
  obtain ⟨q,hq⟩ := hdiv
  unfold Pinwheel.due
  rw [hq,show t+a*(b*q)-p=t-p+(a*q)*b from by ring,Int.add_mul_emod_self_right]

omit [DecidableEq I] in
theorem dueCount_shift (p b : I→ℤ) (L t a : ℤ) (hdiv : ∀ i,b i∣L) : Pinwheel.dueCount p b (t+a*L)=Pinwheel.dueCount p b t := by
  classical
  unfold Pinwheel.dueCount
  apply Finset.sum_congr rfl
  intro i _
  simp [due_shift _ _ _ _ _ (hdiv i)]

omit [DecidableEq I] in
theorem saturated_all_days (p b : I→ℤ) (lo hi L : ℤ) (w : ℕ) (hb : ∀ i,0<b i) (hL : 0<L) (hdiv : ∀ i,b i∣L)
    (hlen : L≤hi+1-lo) (hsat : ∑ i,(L/b i).toNat=w*L.toNat)
    (hlower : ∀ t,lo≤t→t≤hi→w≤Pinwheel.dueCount p b t) : ∀ t,Pinwheel.dueCount p b t=w := by
  intro t
  let u := lo+(t-lo)%L
  have hu0 : lo≤u := by dsimp [u]; have hh:=Int.emod_nonneg (t-lo) (ne_of_gt hL); omega
  have huL : u<lo+L := by dsimp [u]; have hh:=Int.emod_lt_of_pos (t-lo) hL; omega
  have hU : Pinwheel.dueCount p b u=w := Pinwheel.saturated_period p b lo L w hb hL hdiv hsat
    (fun v hv=>hlower v (Finset.mem_Ico.mp hv).1 (by have hlt:=(Finset.mem_Ico.mp hv).2; omega)) u (Finset.mem_Ico.mpr ⟨hu0,huL⟩)
  have he : t=u+((t-lo)/L)*L := by dsimp [u]; have hh:=Int.emod_add_mul_ediv (t-lo) L; nlinarith
  nth_rw 1 [he]
  rw [dueCount_shift p b L u ((t-lo)/L) hdiv,hU]

omit [DecidableEq I] in
theorem sat_integer (b : I→ℤ) (L : ℤ) (w : ℕ) (hL : 0<L) (hb : ∀ i,0<b i) (hdiv : ∀ i,b i∣L)
    (h : ∑ i,(1:ℚ)/(b i:ℚ)=w) : ∑ i,(L/b i).toNat=w*L.toNat := by
  have hcast : ∑ i,((L/b i).toNat:ℚ)=(w:ℚ)*(L:ℚ) := by
    simp_rw [PinwheelDyadic.quotient_cast _ _ (le_of_lt hL) (hb _) (hdiv _)]
    simp_rw [div_eq_mul_inv,←Finset.mul_sum]
    rw [show ∑ i,(b i:ℚ)⁻¹=w from by simpa [one_div] using h]
    ring
  have heq : ((L.toNat:ℕ):ℚ)=(L:ℚ) := by exact_mod_cast Int.toNat_of_nonneg (le_of_lt hL)
  rw [←heq] at hcast
  exact_mod_cast hcast

noncomputable def dayOffsets (word : ℤ→Labels I w k) (T γ t : ℤ) (h : (daySlots word T γ t).card=w) (r : Fin w) : ℤ := (daySlots word T γ t).orderEmbOfFin h r-(γ+t*T)

omit [Fintype I] [DecidableEq I] in
theorem offsets_full (word : ℤ→Labels I w k) (T γ t : ℤ) (hT : 0<T) (h : (daySlots word T γ t).card=w) :
    Pinwheel.fullDay word T γ t w (dayOffsets word T γ t h) := by
  have hmem : ∀ r : Fin w,(daySlots word T γ t).orderEmbOfFin h r∈daySlots word T γ t := Finset.orderEmbOfFin_mem _ _
  refine ⟨?_,?_,?_⟩
  · intro r q hrq
    have hh := (daySlots word T γ t).orderEmbOfFin h |>.strictMono hrq
    unfold dayOffsets; linarith
  · intro r
    have hh := (daySlots_mem word T γ t _ hT).mp (hmem r)
    have hb := (day_iff _ _ _ _ hT).mp hh.1
    unfold dayOffsets; constructor <;> nlinarith
  · intro u hu0 hu1
    have hd := (day_iff T γ u t hT).mpr ⟨hu0,hu1⟩
    constructor
    · intro hw
      have hm := (daySlots_mem word T γ t u hT).mpr ⟨hd,hw⟩
      obtain ⟨r,hr⟩ := (show u∈Set.range ((daySlots word T γ t).orderEmbOfFin h) from by rw [Finset.range_orderEmbOfFin]; exact hm)
      exact ⟨r,by unfold dayOffsets; linarith⟩
    · rintro ⟨r,hr⟩
      have hh := (daySlots_mem word T γ t _ hT).mp (hmem r)
      have he : u=(daySlots word T γ t).orderEmbOfFin h r := by unfold dayOffsets at hr; linarith
      rw [he]; exact hh.2
end PinwheelGap

#print axioms PinwheelGap.daySlots
#print axioms PinwheelGap.daySlots_mem
#print axioms PinwheelGap.profile_count
#print axioms PinwheelGap.due_shift
#print axioms PinwheelGap.dueCount_shift
#print axioms PinwheelGap.saturated_all_days
#print axioms PinwheelGap.sat_integer
#print axioms PinwheelGap.dayOffsets
#print axioms PinwheelGap.offsets_full
