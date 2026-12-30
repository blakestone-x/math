import Seed
import Tensor

namespace PinwheelBridge
open JalanPinwheel PinwheelTensor
open Classical
noncomputable section
local instance (p : Prop) : Decidable p := Classical.propDecidable p

noncomputable def timer (u : Set ℤ) : ℕ → ℤ → ℕ
  | 0,_ => 0
  | n+1,t => if t-1∈u then n+1 else timer u n (t-1)

theorem timer_bound (u : Set ℤ) (n : ℕ) (t : ℤ) : timer u n t ≤ n := by
  induction n generalizing t with
  | zero => rfl
  | succ n ih =>
    simp only [timer]
    split
    · rfl
    · exact (ih _).trans (Nat.le_succ _)

theorem timer_sub (u : Set ℤ) (n : ℕ) (t : ℤ) : timer u (n+1) t-1=timer u n t := by
  induction n generalizing t with
  | zero => simp [timer]; split <;> omega
  | succ n ih =>
    simp only [timer]
    split
    · omega
    · exact ih _

theorem timer_next (u : Set ℤ) (n : ℕ) (t : ℤ) :
    timer u (n+1) (t+1)=if t∈u then n+1 else timer u (n+1) t-1 := by
  rw [timer_sub]
  simp only [timer,add_sub_cancel_right]

theorem timer_zero (u : Set ℤ) (n : ℕ) (t : ℤ)
    (h : ∀ x : ℤ, t-(n:ℤ)≤x → x<t → x∉u) : timer u n t=0 := by
  induction n generalizing t with
  | zero => rfl
  | succ n ih =>
    simp only [timer]
    rw [if_neg (h (t-1) (by omega) (by omega))]
    exact ih _ (fun x hx hx' => h x (by omega) (by omega))

theorem timer_congr (u v : Set ℤ) (n : ℕ) (t : ℤ)
    (h : ∀ x : ℤ, t-(n:ℤ)≤x → x<t → (x∈u ↔ x∈v)) :
    timer u n t=timer v n t := by
  induction n generalizing t with
  | zero => rfl
  | succ n ih =>
    simp only [timer]
    rw [h (t-1) (by omega) (by omega)]
    split
    · rfl
    · exact ih _ (fun x hx hx' => h x (by omega) (by omega))

def periods (a : Fin 5) : ℤ := (a.val:ℤ)+3

noncomputable def state (use : Fin 5→Set ℤ) (t : ℤ) : ℕ :=
  encode (timer (use 0) 2 t) (timer (use 1) 3 t) (timer (use 2) 4 t)
     (timer (use 3) 5 t) (timer (use 4) 6 t)

theorem state_bound (use : Fin 5→Set ℤ) (t : ℤ) : state use t<2520 := by
  unfold state encode
  have h0 := timer_bound (use 0) 2 t
  have h1 := timer_bound (use 1) 3 t
  have h2 := timer_bound (use 2) 4 t
  have h3 := timer_bound (use 3) 5 t
  have h4 := timer_bound (use 4) 6 t
  omega

theorem state_cd (use : Fin 5→Set ℤ) (t : ℤ) (a : Fin 5) :
    cd (state use t) a=timer (use a) (period a-1) t := by
  obtain ⟨h0,h1,h2,h3,h4⟩ := decode_encode
    (timer (use 0) 2 t) (timer (use 1) 3 t) (timer (use 2) 4 t)
    (timer (use 3) 5 t) (timer (use 4) 6 t)
    (by have hh := timer_bound (use 1) 3 t; omega)
    (by have hh := timer_bound (use 2) 4 t; omega)
    (by have hh := timer_bound (use 3) 5 t; omega)
    (by have hh := timer_bound (use 4) 6 t; omega)
  fin_cases a
  · simpa [state,period] using h0
  · simpa [state,period] using h1
  · simpa [state,period] using h2
  · simpa [state,period] using h3
  · simpa [state,period] using h4

theorem timer_ready (use : Fin 5→Set ℤ) (hl : Legal periods use) (t : ℤ) (a : Fin 5) (ht : t∈use a) :
    cd (state use t) a=0 := by
  rw [state_cd]
  apply timer_zero
  intro x hx hxt hxu
  have hh := hl.2 a x t hxu ht hxt
  unfold periods at hh
  unfold period at hx
  push_cast [Nat.cast_sub (by omega : 1≤a.val+3)] at hx
  omega

theorem state_eq_of_cd (s t : ℕ) (hs : s<2520) (ht : t<2520)
    (h : ∀ a : Fin 5, cd s a=cd t a) : s=t := by
  rw [← encode_decode s hs,← encode_decode t ht]
  congr 1
  exact h 0
  exact h 1
  exact h 2
  exact h 3
  exact h 4

theorem state_step (use : Fin 5→Set ℤ) (hl : Legal periods use) (t : ℤ) (a : Fin 5) (ha : t∈use a) :
    state use (t+1)=step (state use t) a := by
  apply state_eq_of_cd _ _ (state_bound _ _) (step_bound _ _ (state_bound _ _))
  intro b
  rw [step_cd,state_cd,state_cd]
  have hn : period b-1=b.val+2 := by unfold period; omega
  rw [hn,show b.val+2=b.val+1+1 by omega,timer_next]
  by_cases hab : a=b
  · subst b
    simp [ha,period]
  · have hb : t∉use b := fun hb => Set.disjoint_left.mp (hl.1 a b hab) ha hb
    simp [hb,hab]

theorem state_hole (use : Fin 5→Set ℤ) (t : ℤ) (hh : Hole use t) :
    state use (t+1)=hole (state use t) := by
  unfold state
  rw [hole,encode_step]
  · simp only [timer_next,if_neg (hh 0),if_neg (hh 1),if_neg (hh 2),if_neg (hh 3),if_neg (hh 4)]
    rfl
  all_goals first | exact (timer_bound _ _ _).trans_lt (by decide)

theorem state_safe_from (use : Fin 5→Set ℤ) (hl : Legal periods use) (t : ℤ)
    (hs : safe (state use t)) (n : ℕ) : safe (state use (t+n)) := by
  induction n with
  | zero => simpa using hs
  | succ n ih =>
    push_cast
    rw [← add_assoc]
    by_cases hh : Hole use (t+n)
    · rw [state_hole _ _ hh]; exact (local_certificate _ ih).2.1
    · obtain ⟨a,ha⟩ := not_forall.mp hh
      push Not at ha
      rw [state_step use hl _ a ha]
      exact ((local_certificate _ ih).2.2.2.2 a (timer_ready _ hl _ a ha)).1

theorem state_safe (use : Fin 5→Set ℤ) (hl : Legal periods use) (t : ℤ) : safe (state use t) := by
  let u : Fin 5→Set ℤ := fun a => use a ∩ Set.Ici (t-6)
  have hu : Legal periods u := by
    constructor
    · intro a b hn
      rw [Set.disjoint_left]
      intro x hx hy
      exact Set.disjoint_left.mp (hl.1 a b hn) hx.1 hy.1
    · intro a i j hi hj hij
      exact hl.2 a i j hi.1 hj.1 hij
  have hzero : state u (t-6)=0 := by
    unfold state encode
    have hz (a : Fin 5) (n : ℕ) : timer (u a) n (t-6)=0 := timer_zero _ _ _ (fun x hx hx' hxu => (not_le_of_gt hx') hxu.2)
    simp [hz]
  have hs : safe (state u ((t-6)+(6:ℕ))) := state_safe_from u hu _ (hzero ▸ zero_safe) 6
  have he : state use t=state u t := by
    unfold state
    congr 1 <;> apply timer_congr <;> intro x hx hx' <;> change _ ↔ _ ∧ t-6≤x <;> constructor <;> intro hh <;> first | exact hh.1 | exact ⟨hh,by omega⟩
  push_cast at hs
  rw [show t-6+6=t by ring] at hs
  rwa [he]

theorem busy_interval (use : Fin 5→Set ℤ) (hl : Legal periods use) (a : ℤ) (n : ℕ)
    (h : ∀ t, a≤t → t<a+n → ¬Hole use t) :
    value (state use (a+n))+n ≤ value (state use a) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hh := ih (fun t hat htn => h t hat (by push_cast; omega))
    obtain ⟨i,hi⟩ := not_forall.mp (h (a+n) (by omega) (by push_cast; omega))
    push Not at hi
    have hlocal := ((local_certificate _ (state_safe use hl (a+n))).2.2.2.2 i (timer_ready _ hl _ _ hi)).2.2
    push_cast
    rw [show a+((n:ℤ)+1)=a+n+1 by ring,state_step use hl _ i hi]
    omega

theorem seed_local_upper : LocalUpperProperty periods 34 {0,1} := by
  intro use hl
  refine ⟨fun t => (phi (state use (t+1)):ℤ),?_,?_⟩
  · intro t ht
    have hh := phi_le_one (state use (t+1))
    have he : phi (state use (t+1))=0 ∨ phi (state use (t+1))=1 := by omega
    rcases he with h|h <;> simp [h]
  · intro a b h
    obtain ⟨ha,hb,hab,hno⟩ := h
    let n := (b-a-1).toNat
    have he : a+1+(n:ℤ)=b := by dsimp [n]; omega
    have hbusy := busy_interval use hl (a+1) n (fun t ht ht' => hno t (by omega) (by omega))
    rw [he] at hbusy
    have hlower := (local_certificate _ (state_safe use hl b)).2.2.1
    have hupper := (local_certificate _ (state_safe use hl a)).2.2.2.1
    rw [←state_hole _ _ hb] at hlower
    rw [←state_hole _ _ ha] at hupper
    dsimp
    omega

theorem seed_upper : UpperProperty periods 34 {0,1} := by
  apply localUpper_implies_enumerated periods 34 1 {0,1}
  · norm_num
  · norm_num
  · simp
  · exact seed_local_upper

def bit (p : ({0,1}:Finset ℤ)) : Bool := (p:ℤ)==1

theorem bit_val (p : ({0,1}:Finset ℤ)) : (p:ℤ)=if bit p then 1 else 0 := by
  have hp := p.prop
  have hp' : (p:ℤ)=0 ∨ (p:ℤ)=1 := by simpa only [Finset.mem_insert,Finset.mem_singleton] using hp
  rcases hp' with h|h <;> simp [bit,h]

theorem seedBusy_length (s t : Bool) :
    ((seedBusy s t).length:ℤ)+1=34+(if t then 1 else 0)-(if s then 1 else 0) := by
  cases s <;> cases t <;> decide +kernel

def offsets (s t : ({0,1}:Finset ℤ)) (a : Fin 5) : Set ℤ :=
  {x | ∃ i : ℕ, (seedBusy (bit s) (bit t))[i]?=some a ∧ x=(i:ℤ)+1}

theorem offsets_inside (s t : ({0,1}:Finset ℤ)) (a : Fin 5) (x : ℤ) (hx : x∈offsets s t a) :
    0<x ∧ x<34+(t:ℤ)-s := by
  obtain ⟨i,hi,rfl⟩ := hx
  have hlt := (List.getElem?_eq_some_iff.mp hi).choose
  have hlen := seedBusy_length (bit s) (bit t)
  rw [bit_val s,bit_val t]
  omega

theorem offsets_cover (s t : ({0,1}:Finset ℤ)) (x : ℤ) (h0 : 0<x) (h1 : x<34+(t:ℤ)-s) :
    ∃ a, x∈offsets s t a := by
  let i := (x-1).toNat
  have hlen := seedBusy_length (bit s) (bit t)
  have hi : i<(seedBusy (bit s) (bit t)).length := by
    rw [bit_val s,bit_val t] at h1
    dsimp [i]
    omega
  refine ⟨(seedBusy (bit s) (bit t))[i],i,by simp [hi],?_⟩
  dsimp [i]
  omega

theorem gapGood_indices (xs : List (Fin 5)) (h : GapGood xs) (i j : ℕ) (a : Fin 5)
    (hi : xs[i]?=some a) (hj : xs[j]?=some a) (hij : i<j) : period a≤j-i := by
  induction xs generalizing i j with
  | nil => simp at hi
  | cons b xs ih =>
    cases i with
    | zero =>
      have hba : b=a := by simpa using hi
      subst b
      obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j≠0)
      have hj' : xs[k]?=some a := by simpa using hj
      have hk := (List.getElem?_eq_some_iff.mp hj').choose
      have hh := h.1 ⟨k,hk⟩ hj'
      omega
    | succ i =>
      obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j≠0)
      exact (ih h.2 i j (by simpa using hi) (by simpa using hj) (by omega)).trans (by omega)

theorem seedBusy_good (s t : Bool) : GapGood (seedBusy s t) := by
  cases s <;> cases t <;> decide +kernel

theorem adjacent_separation_check : ∀ s t u : Bool, ∀ a : Fin 5, ∀ i j : Fin 6,
    (seedBusy s t)[(seedBusy s t).length-1-i.val]?=some a →
    (seedBusy t u)[j.val]?=some a → period a ≤ i.val+2+j.val := by decide +kernel

theorem adjacent_offsets (s t u : ({0,1}:Finset ℤ)) (a : Fin 5) (x y : ℤ)
    (hx : x∈offsets s t a) (hy : y∈offsets t u a) :
    periods a≤34+(t:ℤ)-s+y-x := by
  obtain ⟨i,hi,rfl⟩ := hx
  obtain ⟨j,hj,rfl⟩ := hy
  have hil := (List.getElem?_eq_some_iff.mp hi).choose
  have hlen := seedBusy_length (bit s) (bit t)
  rw [bit_val s,bit_val t]
  by_contra! hn
  unfold periods at hn
  let k := (seedBusy (bit s) (bit t)).length-1-i
  have hk : k<6 := by dsimp [k]; omega
  have hj6 : j<6 := by omega
  have hki : (seedBusy (bit s) (bit t)).length-1-k=i := by dsimp [k]; omega
  have hsep := adjacent_separation_check (bit s) (bit t) (bit u) a ⟨k,hk⟩ ⟨j,hj6⟩ (by simpa [hki] using hi) hj
  unfold period at hsep
  dsimp [k] at hsep
  omega

theorem seed_template : TemplateProperty periods 34 {0,1} := by
  refine ⟨offsets,offsets_inside,offsets_cover,?_⟩
  intro p l r hlr
  have hp (z : ℤ) : 0 ≤ (p z:ℤ) ∧ (p z:ℤ) ≤ 1 := by
    have hh : (p z:ℤ)=0 ∨ (p z:ℤ)=1 := by simpa only [Finset.mem_insert,Finset.mem_singleton] using (p z).prop
    omega
  have hm : StrictMono (templateTime 34 p) :=
    templateTime_strict 34 1 p (by norm_num) (by norm_num) (by simp)
  have htime (i : ℤ) : templateTime 34 p (i+1)-templateTime 34 p i=34+(p (i+1):ℤ)-p i := by
    simp [templateTime]
    ring
  have hIn (a : Fin 5) (x i : ℤ)
    (h : x-templateTime 34 p i∈offsets (p i) (p (i+1)) a) :
    templateTime 34 p i<x ∧ x<templateTime 34 p (i+1) := by
    have hh := offsets_inside _ _ _ _ h
    have ht := htime i
    omega
  constructor
  · intro a b hab
    rw [Set.disjoint_left]
    rintro x ⟨i,hil,hir,hi⟩ ⟨j,hjl,hjr,hj⟩
    have hii := hIn _ _ _ hi
    have hjj := hIn _ _ _ hj
    have he : i=j := by
      rcases lt_trichotomy i j with h|h|h
      · have hh := hm.monotone (show i+1 ≤ j by omega); omega
      · exact h
      · have hh := hm.monotone (show j+1 ≤ i by omega); omega
    subst j
    obtain ⟨k,hk,hkx⟩ := hi
    obtain ⟨m,hm',hmx⟩ := hj
    have hkm : k=m := by omega
    subst m
    rw [hk] at hm'
    exact hab (Option.some.inj hm')
  · intro a x y hx hy hxy
    obtain ⟨i,hil,hir,hi⟩ := hx
    obtain ⟨j,hjl,hjr,hj⟩ := hy
    have hii := hIn _ _ _ hi
    have hjj := hIn _ _ _ hj
    have hij : i≤j := by
      by_contra! hn
      have hh := hm.monotone (show j+1 ≤ i by omega)
      omega
    by_cases he : i=j
    · subst j
      obtain ⟨k,hk,hkx⟩ := hi
      obtain ⟨m,hm',hmx⟩ := hj
      have hkm : k<m := by omega
      have hgap := gapGood_indices _ (seedBusy_good _ _) k m a hk hm' hkm
      unfold periods period at *
      omega
    · by_cases he' : j=i+1
      · subst j
        have hh := adjacent_offsets (p i) (p (i+1)) (p (i+1+1)) a _ _ hi hj
        have ht := htime i
        omega
      · have hh := hm.monotone (show i+2 ≤ j by omega)
        have hnext := htime (i+1)
        have hp0 := hp (i+1)
        have hp1 := hp (i+1+1)
        unfold periods
        have ha : a.val<5 := a.isLt
        rw [show i+1+1=i+2 by ring] at hnext hp1
        omega

theorem seed_exact : ExactProperty periods 34 {0,1} := by
  apply template_to_exact_property periods 34 1 {0,1}
  · norm_num
  · norm_num
  · simp
  · exact seed_template

theorem actual_superexponential (k : ℕ) (hk : 10≤k) :
    ∃ t m : ℕ, Fintype.card (FamilyAgents (Fin 5) t m)=k ∧ 20*t*m+25≥k^2 ∧
      (¬ ∃ use : FamilyAgents (Fin 5) t m→Set ℤ, Legal (familyPeriods periods t m) use ∧ ∀ i, ¬Hole use i) ∧
      ∃ (use : FamilyAgents (Fin 5) t m→Set ℤ) (a : ℤ),
        Legal (familyPeriods periods t m) use ∧ CoversWindow use a ((2:ℤ)^(t*m)-1) :=
  family_superexponential_witness periods (by decide) seed_upper seed_exact k hk

theorem actual_periods (t m : ℕ) :
    Function.Injective (familyPeriods periods t m) ∧
    ∀ a, 0 < familyPeriods periods t m a ∧ familyPeriods periods t m a ≤ finalLength t m := by
  have hs : ∀ a, 3 ≤ periods a ∧ periods a ≤ 7 := by intro a; unfold periods; have h := a.isLt; omega
  have hi : Function.Injective periods := by intro a b h; apply Fin.ext; unfold periods at h; omega
  exact ⟨familyPeriods_injective periods hs hi t m,familyPeriods_bound periods hs t m⟩

theorem actual_exact_lifetime (t m : ℕ) :
    (∀ (use : FamilyAgents (Fin 5) t m→Set ℤ) (a N : ℤ),
      Legal (familyPeriods periods t m) use → 0 ≤ N → CoversWindow use a N →
      N ≤ finalLength t m+baseRange t-1) ∧
    (∃ (use : FamilyAgents (Fin 5) t m→Set ℤ) (a : ℤ),
      Legal (familyPeriods periods t m) use ∧ CoversWindow use a (finalLength t m+baseRange t-1)) :=
  exact_family_lifetime periods seed_upper seed_exact t m

end
end PinwheelBridge

#print axioms PinwheelBridge.timer_bound
#print axioms PinwheelBridge.timer_sub
#print axioms PinwheelBridge.timer_next
#print axioms PinwheelBridge.timer_zero
#print axioms PinwheelBridge.timer_congr
#print axioms PinwheelBridge.state_bound
#print axioms PinwheelBridge.state_cd
#print axioms PinwheelBridge.timer_ready
#print axioms PinwheelBridge.state_eq_of_cd
#print axioms PinwheelBridge.state_step
#print axioms PinwheelBridge.state_hole
#print axioms PinwheelBridge.state_safe_from
#print axioms PinwheelBridge.state_safe
#print axioms PinwheelBridge.busy_interval
#print axioms PinwheelBridge.seed_local_upper
#print axioms PinwheelBridge.seed_upper
#print axioms PinwheelBridge.bit_val
#print axioms PinwheelBridge.seedBusy_length
#print axioms PinwheelBridge.offsets_inside
#print axioms PinwheelBridge.offsets_cover
#print axioms PinwheelBridge.gapGood_indices
#print axioms PinwheelBridge.seedBusy_good
#print axioms PinwheelBridge.adjacent_separation_check
#print axioms PinwheelBridge.adjacent_offsets
#print axioms PinwheelBridge.seed_template
#print axioms PinwheelBridge.seed_exact
#print axioms PinwheelBridge.actual_superexponential
#print axioms PinwheelBridge.actual_periods
#print axioms PinwheelBridge.actual_exact_lifetime
