import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Finset.Card

namespace SpanBudget
open scoped BigOperators
noncomputable section
open Classical

def ceilDiv (x q : ℕ) : ℕ := (x+q-1)/q

theorem ceilDiv_zero {q : ℕ} (hq : 0<q) : ceilDiv 0 q=0 := by
  unfold ceilDiv
  apply Nat.div_eq_of_lt
  omega

theorem ceilDiv_lower {x q : ℕ} (hq : 0<q) : x ≤ q*ceilDiv x q := by
  have h := Nat.lt_div_mul_add (a:=x+q-1) hq
  unfold ceilDiv
  rw [Nat.mul_comm ((x+q-1)/q) q] at h
  omega

theorem ceilDiv_upper {x q : ℕ} : q*ceilDiv x q ≤ x+q-1 := by
  unfold ceilDiv
  simpa [Nat.mul_comm] using Nat.div_mul_le_self (x+q-1) q

theorem ceilDiv_le {x q y : ℕ} (hq : 0<q) (h : x≤q*y) : ceilDiv x q≤y := by
  unfold ceilDiv
  apply (Nat.div_le_iff_le_mul hq).2
  rw [Nat.mul_comm y q]
  omega

theorem ceilDiv_mono {x y q : ℕ} (hq : 0<q) (h : x≤y) : ceilDiv x q≤ceilDiv y q :=
  ceilDiv_le hq (h.trans (ceilDiv_lower hq))

variable {ι : Type*} [Fintype ι]

def count (s : Finset ι) (x : ι → ℕ) : ℕ := ∑ i ∈ s, x i
def total (x : ι → ℕ) : ℕ := ∑ i, x i

omit [Fintype ι] in
theorem count_mono {s : Finset ι} {x y : ι → ℕ} (h : ∀ i, x i≤y i) :
    count s x≤count s y := Finset.sum_le_sum (fun i _ => h i)

omit [Fintype ι] in
theorem round_count_lower (s : Finset ι) (x : ι → ℕ) (q : ℕ) (hq : 0<q) :
    ceilDiv (count s x) q ≤ count s (fun i => ceilDiv (x i) q) := by
  apply ceilDiv_le hq
  unfold count
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum (fun i _ => ceilDiv_lower hq)

omit [Fintype ι] in
theorem round_count_upper (s : Finset ι) (x : ι → ℕ) (q : ℕ) (hq : 0<q) :
    count s (fun i => ceilDiv (x i) q) ≤ ceilDiv (count s x) q+s.card := by
  apply Nat.le_of_mul_le_mul_left _ hq
  have h := Finset.sum_le_sum (s:=s) (fun i _ => ceilDiv_upper (x:=x i) (q:=q))
  rw [←Finset.mul_sum] at h
  have h2 := Finset.sum_le_sum (s:=s) (fun i _ => show x i+q-1 ≤ x i+q by omega)
  simp [Finset.sum_add_distrib] at h2
  unfold count
  rw [Nat.mul_add]
  have h3 := ceilDiv_lower (x:=∑ i∈s,x i) hq
  simpa [Nat.mul_comm] using h.trans (h2.trans (Nat.add_le_add_right h3 (s.card*q)))

def initCompressed (q K' : ℕ) (L : ι → ℕ) (i : ι) : ℕ := min (ceilDiv (L i) q) K'

theorem compress_feasible (L x : ι → ℕ) (q K K' : ℕ)
    (hq : 0<q) (hx : ∀ i, x i≤L i) (hbudget : total x≤K)
    (hK' : ceilDiv K q+Fintype.card ι≤K') :
    let y := fun i => ceilDiv (x i) q
    (∀ i, y i≤ initCompressed q K' L i) ∧ total y≤K' ∧
      ∀ s : Finset ι, ∀ p≤count s x, ceilDiv p q≤count s y := by
  let y := fun i => ceilDiv (x i) q
  have hy : total y≤K' := by
    have h := round_count_upper Finset.univ x q hq
    change total y≤ceilDiv (total x) q+Fintype.card ι at h
    exact h.trans ((Nat.add_le_add_right (ceilDiv_mono hq hbudget) _).trans hK')
  refine ⟨?_,hy,?_⟩
  · intro i
    exact le_min (ceilDiv_mono hq (hx i)) ((Finset.single_le_sum (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)).trans hy)
  · intro s p hp
    exact (ceilDiv_mono hq hp).trans (round_count_lower s x q hq)

def liftCounts (L y : ι → ℕ) (q : ℕ) : ι → ℕ := fun i => min (q*y i) (L i)

omit [Fintype ι] in
theorem lift_count_bounds (L y : ι → ℕ) (q : ℕ) (i : ι)
    (hy : y i≤ceilDiv (L i) q) :
    liftCounts L y q i≤L i ∧ liftCounts L y q i≤q*y i ∧
       q*y i≤liftCounts L y q i+(q-1) := by
  unfold liftCounts
  refine ⟨min_le_right _ _,min_le_left _ _,?_⟩
  have h := (Nat.mul_le_mul_left q hy).trans ceilDiv_upper
  by_cases hz : q*y i≤L i
  · rw [min_eq_left hz]; omega
  · rw [min_eq_right (le_of_not_ge hz)]; omega

theorem lift_budget_deficit (L y : ι → ℕ) (q K' : ℕ)
    (hq : 0<q) (hy : ∀ i, y i≤ initCompressed q K' L i) (hb : total y≤K') :
    let x := liftCounts L y q
    (∀ i, x i≤L i) ∧ total x≤q*K' ∧
      ∀ s : Finset ι, ∀ p : ℕ, ceilDiv p q≤count s y →
         p≤count s x+s.card*(q-1) := by
  let x := liftCounts L y q
  have hh := fun i => lift_count_bounds L y q i ((hy i).trans (min_le_left _ _))
  refine ⟨fun i => (hh i).1,?_,?_⟩
  · unfold total
    have h := Finset.sum_le_sum (s:=Finset.univ) (fun i _ => (hh i).2.1)
    rw [←Finset.mul_sum] at h
    exact h.trans (Nat.mul_le_mul_left q hb)
  · intro s p hp
    have h := Finset.sum_le_sum (s:=s) (fun i _ => (hh i).2.2)
    rw [←Finset.mul_sum,Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul] at h
    exact ((ceilDiv_lower hq).trans (Nat.mul_le_mul_left q hp)).trans h

omit [Fintype ι] in
theorem allocate_exact (s : Finset ι) (cap : ι → ℕ) (d : ℕ)
    (h : d≤count s cap) :
    ∃ z : ι → ℕ, (∀ i, z i≤cap i) ∧ (∀ i∉s,z i=0) ∧ count s z=d := by
  induction s using Finset.induction_on generalizing d with
  | empty =>
    have hd : d=0 := by simpa [count] using h
    exact ⟨fun _ => 0,fun _ => Nat.zero_le _,fun _ _ => rfl,by simp [count,hd]⟩
  | insert i s hi ih =>
    have h' : d≤cap i+count s cap := by simpa [count,Finset.sum_insert hi] using h
    let e := min d (cap i)
    have he : d-e≤count s cap := by
      dsimp [e]
      by_cases hz : d≤cap i
      · simp [min_eq_left hz]
      · rw [min_eq_right (le_of_not_ge hz)]; omega
    obtain ⟨z,hz,hzs,hsum⟩ := ih (d-e) he
    let z' : ι → ℕ := fun j => if j=i then e else z j
    refine ⟨z',?_,?_,?_⟩
    · intro j
      by_cases hj:j=i
      · subst j; simp [z',e]
      · simp [z',hj,hz j]
    · intro j hj
      have h1 : j≠i := fun he => hj (by simp [he])
      have h2 : j∉s := fun he => hj (by simp [he])
      simp [z',h1,hzs j h2]
    · unfold count
      rw [Finset.sum_insert hi]
      have hsum' : ∑ j∈s,z' j = count s z := by
        apply Finset.sum_congr rfl
        intro j hj
        have hne : j≠i := fun he => hi (he ▸ hj)
        simp [z',hne]
      rw [hsum',hsum]
      simp only [z',if_pos rfl]
      have he' : e≤d := min_le_left _ _
      omega

theorem repair_one (L x : ι → ℕ) (s : Finset ι) (p D : ℕ)
    (hx : ∀ i, x i≤L i) (hcap : p≤count s L) (hdef : p≤count s x+D) :
    ∃ y : ι → ℕ, (∀ i, x i≤y i ∧ y i≤L i) ∧ p≤count s y ∧ total y≤total x+D := by
  let cap : ι → ℕ := fun i => L i-x i
  have hsum : count s cap+count s x=count s L := by
    unfold count
    rw [←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro i _
    exact Nat.sub_add_cancel (hx i)
  have hdef' : p-count s x≤count s cap := by omega
  obtain ⟨z,hz,hzs,hsumz⟩ := allocate_exact s cap (p-count s x) hdef'
  let y : ι → ℕ := fun i => x i+z i
  have hy : ∀ i, x i≤y i ∧ y i≤L i := by
    intro i
    have hzi := hz i
    have hxi := hx i
    dsimp [cap] at hzi
    dsimp [y]
    exact ⟨by omega,by omega⟩
  refine ⟨y,hy,?_,?_⟩
  · unfold count y
    rw [Finset.sum_add_distrib]
    change p≤count s x+count s z
    rw [hsumz]
    omega
  · have htotalz : total z=count s z := by
      unfold total count
      symm
      apply Finset.sum_subset (Finset.subset_univ s)
      intro i _ hi
      exact hzs i hi
    unfold total y
    rw [Finset.sum_add_distrib]
    change total x+total z≤total x+D
    rw [htotalz,hsumz]
    omega

theorem repair_many (L x : ι → ℕ) (jobs : List (Finset ι × ℕ)) (D : ℕ)
    (hx : ∀ i, x i≤L i) (hcap : ∀ j∈jobs,j.2≤count j.1 L)
    (hdef : ∀ j∈jobs,j.2≤count j.1 x+D) :
    ∃ y : ι → ℕ, (∀ i, x i≤y i ∧ y i≤L i) ∧
       (∀ j∈jobs,j.2≤count j.1 y) ∧ total y≤total x+jobs.length*D := by
  induction jobs generalizing x with
  | nil => exact ⟨x,fun i => ⟨le_rfl,hx i⟩,by simp,by simp⟩
  | cons j jobs ih =>
    obtain ⟨y,hy,hj,hyB⟩ := repair_one L x j.1 j.2 D hx (hcap j (by simp)) (hdef j (by simp))
    have hdef' : ∀ j'∈jobs,j'.2≤count j'.1 y+D :=
      fun j' hj' => (hdef j' (by simp [hj'])).trans (Nat.add_le_add_right (count_mono (fun i => (hy i).1)) _)
    obtain ⟨z,hz,hjobs,hzB⟩ := ih y (fun i => (hy i).2) (fun j' hj' => hcap j' (by simp [hj'])) hdef'
    refine ⟨z,fun i => ⟨(hy i).1.trans (hz i).1,(hz i).2⟩,?_,?_⟩
    · intro a ha
      rcases List.mem_cons.mp ha with rfl | ha
      · exact hj.trans (count_mono (fun i => (hz i).1))
      · exact hjobs a ha
    · simp only [List.length_cons,Nat.add_mul,one_mul]
      omega


theorem compress_scale (K n : ℕ) (hn : 0<n) (hK : 16*n^2≤K) :
    let q := K/(16*n^2)
    let K' := ceilDiv K q+2*n
    0<q ∧ K'≤32*n^2+1+2*n ∧
      16*n^2*q≤K ∧ 16*(q*K'+2*n^2*q)≤21*K := by
  dsimp only
  let q := K/(16*n^2)
  have hd : 0<16*n^2 := by positivity
  have hq : 0<q := by
    change 0 < K/(16*n^2)
    apply (Nat.lt_div_iff_mul_lt hd).2
    simp
    omega
  have hlow : 16*n^2*q≤K := by
    rw [Nat.mul_comm (16*n^2) q]
    exact Nat.div_mul_le_self K (16*n^2)
  have hhi := Nat.lt_div_mul_add (a:=K) hd
  change K<q*(16*n^2)+16*n^2 at hhi
  have hmul : 16*n^2 ≤ 16*n^2*q := by simpa using Nat.mul_le_mul_left (16*n^2) hq
  have hqK : K≤q*(32*n^2) := by nlinarith
  have hceil := ceilDiv_le (q:=q) hq hqK
  have hround := ceilDiv_upper (x:=K) (q:=q)
  have hnn : n≤n^2 := by nlinarith
  have hn2 : 1≤n^2 := by nlinarith
  have hcoef : 2*n+1+2*n^2≤5*n^2 := by nlinarith
  have hc := Nat.mul_le_mul_right q hcoef
  change 0<q ∧ ceilDiv K q+2*n≤32*n^2+1+2*n ∧
    16*n^2*q≤K ∧ 16*(q*(ceilDiv K q+2*n)+2*n^2*q)≤21*K
  refine ⟨hq,by omega,hlow,?_⟩
  have hround' : q*ceilDiv K q≤K+q := hround.trans (Nat.sub_le _ _)
  nlinarith

theorem lift_repair_budget (L y : ι → ℕ) (jobs : List (Finset ι × ℕ)) (K n : ℕ)
    (hn : 0<n) (hK : 16*n^2≤K) (hblocks : Fintype.card ι ≤ 2*n)
    (hjobs : jobs.length≤n)
    (hcap : ∀ j∈jobs,j.2≤count j.1 L)
    (hy : let q := K/(16*n^2); let K' := ceilDiv K q+2*n;
       (∀ i, y i≤ initCompressed q K' L i) ∧ total y≤K' ∧
         ∀ j∈jobs,ceilDiv j.2 q≤count j.1 y) :
    ∃ z : ι → ℕ, (∀ i,z i≤L i) ∧ (∀ j∈jobs,j.2≤count j.1 z) ∧ 16*total z≤21*K := by
  let q := K/(16*n^2)
  let K' := ceilDiv K q+2*n
  have hh := compress_scale K n hn hK
  dsimp only at hh hy
  change (∀ i, y i≤ initCompressed q K' L i) ∧ total y≤K' ∧ _ at hy
  have hq : 0<q := hh.1
  have h := lift_budget_deficit L y q K' hq hy.1 hy.2.1
  dsimp only at h
  let x := liftCounts L y q
  have hdef : ∀ j∈jobs,j.2≤count j.1 x+2*n*q := by
    intro j hj
    have h1 := h.2.2 j.1 j.2 (hy.2.2 j hj)
    have hcard : j.1.card≤2*n := (Finset.card_le_univ _).trans hblocks
    have h2 := Nat.mul_le_mul hcard (Nat.sub_le q 1)
    exact h1.trans (Nat.add_le_add_left h2 _)
  obtain ⟨z,hz,hzjobs,hzB⟩ := repair_many L x jobs (2*n*q) h.1 hcap hdef
  have htotal : total z≤q*K'+2*n^2*q := by
    have hb := h.2.1
    have hc := Nat.mul_le_mul_right (2*n*q) hjobs
    nlinarith
  exact ⟨z,fun i => (hz i).2,hzjobs,(Nat.mul_le_mul_left 16 htotal).trans hh.2.2.2⟩

def window (L : ℕ) (a : ZMod L) (p : ℕ) : Finset (ZMod L) :=
  (Finset.range p).image (fun t : ℕ => a+(t:ZMod L))
def starts (L : ℕ) (a : ZMod L) (K p : ℕ) : Finset (ZMod L) :=
  (Finset.range (K-p+1)).image (fun t : ℕ => a-(t:ZMod L))

theorem cast_inj_below {L a b : ℕ} (ha : a<L) (hb : b<L)
    (he : (a:ZMod L)=(b:ZMod L)) : a=b := by
  have h := congrArg ZMod.val he
  rw [ZMod.val_natCast,ZMod.val_natCast,Nat.mod_eq_of_lt ha,Nat.mod_eq_of_lt hb] at h
  exact h

theorem window_card {L p : ℕ} (a : ZMod L) (h : p≤L) :
    (window L a p).card=p := by
  unfold window
  rw [Finset.card_image_of_injOn,Finset.card_range]
  intro x hx y hy he
  have hx' : x<L := (Finset.mem_range.mp hx).trans_le h
  have hy' : y<L := (Finset.mem_range.mp hy).trans_le h
  exact cast_inj_below hx' hy' (add_left_cancel he)

theorem starts_card {L K p : ℕ} (a : ZMod L) (h : K-p+1≤L) :
    (starts L a K p).card=K-p+1 := by
  unfold starts
  rw [Finset.card_image_of_injOn,Finset.card_range]
  intro x hx y hy he
  have hx' : x<L := (Finset.mem_range.mp hx).trans_le h
  have hy' : y<L := (Finset.mem_range.mp hy).trans_le h
  exact cast_inj_below hx' hy' (sub_right_injective he)

theorem start_covers {L K p : ℕ} {a s : ZMod L} (hp : p≤K)
    (hs : s∈starts L a K p) : window L a p ⊆ window L s K := by
  obtain ⟨t,ht,rfl⟩ := Finset.mem_image.mp hs
  intro x hx
  obtain ⟨u,hu,rfl⟩ := Finset.mem_image.mp hx
  have h1 := Finset.mem_range.mp ht
  have h2 := Finset.mem_range.mp hu
  apply Finset.mem_image.mpr
  refine ⟨t+u,Finset.mem_range.mpr (by omega),?_⟩
  push_cast
  ring

def gain {J : Type*} [Fintype J] {L : ℕ} (K : ℕ) (a : J → ZMod L) (p : J → ℕ)
    (g : J → ℕ) (s : ZMod L) : ℕ :=
  ∑ j, if window L (a j) (p j) ⊆ window L s K then g j else 0

theorem sufficient_start_gain {J : Type*} [Fintype J] {L K : ℕ} [NeZero L]
    (hK : K<L) (a : J → ZMod L) (p g : J → ℕ) (hp : ∀ j, 1≤p j ∧ p j≤K/2) :
    ∑ j, (K-p j+1)*g j ≤ ∑ s : ZMod L, gain K a p g s := by
  unfold gain
  rw [Finset.sum_comm]
  apply Finset.sum_le_sum
  intro j _
  have hpj : p j≤K := by have h:= (hp j).2; omega
  have hcard : (starts L (a j) K (p j)).card=K-p j+1 :=
    starts_card _ (by have h:= (hp j).1; omega)
  rw [←hcard]
  have hcardSum : (starts L (a j) K (p j)).card*g j = ∑ s ∈ starts L (a j) K (p j), g j := by
    simp [Finset.sum_const]
  rw [hcardSum]
  have h1 : ∑ s ∈ starts L (a j) K (p j), g j ≤
      ∑ s ∈ starts L (a j) K (p j), (if window L (a j) (p j) ⊆ window L s K then g j else 0) := by
    apply Finset.sum_le_sum
    intro s hs
    simp [start_covers hpj hs]
  exact h1.trans (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) (by intros; omega))

theorem cyclic_gain_third {J : Type*} [Fintype J] {L K : ℕ} [NeZero L]
    (hK : K<L) (hL : 2*L≤3*K) (a : J → ZMod L) (p g : J → ℕ)
    (hp : ∀ j, 1≤p j ∧ p j≤K/2) :
    ∃ s : ZMod L, (∑ j,g j)≤3*gain K a p g s := by
  have h := sufficient_start_gain hK a p g hp
  have h1 : L*(∑ j,g j)≤3*(∑ s : ZMod L,gain K a p g s) := by
    have hlocal : ∀ j, L*g j≤3*((K-p j+1)*g j) := by
      intro j
      have hpj := (hp j).2
      have hz : L≤3*(K-p j+1) := by omega
      nlinarith
    have hh := Finset.sum_le_sum (s:=(Finset.univ : Finset J)) (fun j _ => hlocal j)
    rw [← Finset.mul_sum,←Finset.mul_sum] at hh
    exact hh.trans (Nat.mul_le_mul_left 3 h)
  by_contra hn
  have hlt : ∀ s : ZMod L, 3*gain K a p g s < ∑ j,g j :=
    fun s => lt_of_not_ge (fun hs => hn ⟨s,hs⟩)
  have hh := Finset.sum_lt_sum_of_nonempty (s:=(Finset.univ : Finset (ZMod L)))
    Finset.univ_nonempty (fun s _ => hlt s)
  rw [←Finset.mul_sum,Finset.sum_const,Finset.card_univ,ZMod.card,nsmul_eq_mul] at hh
  exact (not_lt_of_ge h1) hh


theorem compressed_short {p K q n : ℕ} (hq : 0<q) (hn : 0<n) (hp : p≤K/2) :
    ceilDiv p q ≤ (ceilDiv K q+2*n)/2 := by
  have h2p : 2*p≤K := by omega
  have hl := ceilDiv_lower (x:=K) hq
  have hu := ceilDiv_upper (x:=p) (q:=q)
  have he : q*(2*ceilDiv p q) < q*(ceilDiv K q+2) := by
    have htmp : q*ceilDiv p q < p+q := by omega
    nlinarith
  have hc : 2*ceilDiv p q < ceilDiv K q+2 := by
    exact Nat.lt_of_mul_lt_mul_left he
  omega

def overlap (s r d K : ℤ) : ℤ := max 0 (min (s+K) d-max s r)

theorem long_window_exact {s r d K p : ℤ} (hp : 0<p) (hpK : p≤K) (hpd : p≤d-r) :
    p≤overlap s r d K ↔ r+p-K≤s ∧ s≤d-p := by
  unfold overlap
  rcases le_total (s+K) d with h1 | h1 <;> rcases le_total s r with h2 | h2
  · rw [min_eq_left h1,max_eq_right h2]
    constructor <;> intro h
    · have h' : p≤s+K-r := by omega
      omega
    · omega
  · rw [min_eq_left h1,max_eq_left h2]
    constructor <;> intro h <;> omega
  · rw [min_eq_right h1,max_eq_right h2]
    constructor <;> intro h <;> omega
  · rw [min_eq_right h1,max_eq_left h2]
    constructor <;> intro h <;> omega

theorem final_factor (OPT small long middle G : ℕ)
    (h : OPT≤small+long+middle) (hs : small≤G) (hl : long≤G) (hm : middle≤480*G) :
    OPT≤482*G := by omega

end
end SpanBudget

#print axioms SpanBudget.ceilDiv_zero
#print axioms SpanBudget.ceilDiv_lower
#print axioms SpanBudget.ceilDiv_upper
#print axioms SpanBudget.ceilDiv_le
#print axioms SpanBudget.ceilDiv_mono
#print axioms SpanBudget.count_mono
#print axioms SpanBudget.round_count_lower
#print axioms SpanBudget.round_count_upper
#print axioms SpanBudget.compress_feasible
#print axioms SpanBudget.lift_count_bounds
#print axioms SpanBudget.lift_budget_deficit
#print axioms SpanBudget.allocate_exact
#print axioms SpanBudget.repair_one
#print axioms SpanBudget.repair_many
#print axioms SpanBudget.compress_scale
#print axioms SpanBudget.lift_repair_budget
#print axioms SpanBudget.cast_inj_below
#print axioms SpanBudget.window_card
#print axioms SpanBudget.starts_card
#print axioms SpanBudget.start_covers
#print axioms SpanBudget.sufficient_start_gain
#print axioms SpanBudget.cyclic_gain_third
#print axioms SpanBudget.compressed_short
#print axioms SpanBudget.long_window_exact
#print axioms SpanBudget.final_factor
