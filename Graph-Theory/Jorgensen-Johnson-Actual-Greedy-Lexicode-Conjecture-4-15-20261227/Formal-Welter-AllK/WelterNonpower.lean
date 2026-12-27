import WelterFinite
import Mathlib.Order.Interval.Finset.Nat

noncomputable section
open scoped BigOperators
open Finset

namespace WelterFinite

def cons {d : ℕ} (h : ZMod 2) (x : Bits d) : Bits (d+1) := Fin.cases h x

@[simp] theorem cons_head {d : ℕ} (h : ZMod 2) (x : Bits d) : cons h x 0=h := rfl
@[simp] theorem cons_tail {d : ℕ} (h : ZMod 2) (x : Bits d) : tail (cons h x)=x := by ext i; rfl

theorem cons_head_tail {d : ℕ} (x : Bits (d+1)) : cons (x 0) (tail x)=x := by
  ext i
  exact Fin.cases rfl (fun j=>rfl) i

def splitEquiv (d : ℕ) : Bits (d+1) ≃ ZMod 2 × Bits d where
  toFun x := (x 0,tail x)
  invFun p := cons p.1 p.2
  left_inv := cons_head_tail
  right_inv p := by simp

def part {d : ℕ} (h : ZMod 2) (S : Finset (Bits (d+1))) : Finset (Bits (d+1)) :=
  S.filter fun x=>x 0=h

def reduced {d : ℕ} (h : ZMod 2) (S : Finset (Bits (d+1))) : Finset (Bits d) :=
  (part h S).image tail

theorem tail_inj_part {d : ℕ} (h : ZMod 2) (S : Finset (Bits (d+1))) :
    Set.InjOn tail (part h S : Set (Bits (d+1))) := by
  intro x hx y hy hxy
  have hx0 := (mem_filter.mp hx).2
  have hy0 := (mem_filter.mp hy).2
  rw [← cons_head_tail x,← cons_head_tail y,hx0,hy0,hxy]

theorem part_card {d : ℕ} (h : ZMod 2) (S : Finset (Bits (d+1))) :
    (reduced h S).card=(part h S).card := card_image_of_injOn (tail_inj_part h S)

theorem part_union {d : ℕ} (S : Finset (Bits (d+1))) : part 0 S∪part 1 S=S := by
  ext x
  simp [part]
  rcases bit_cases (x 0) with h|h <;> simp [h]

theorem part_disjoint {d : ℕ} (S : Finset (Bits (d+1))) : Disjoint (part 0 S) (part 1 S) := by
  rw [Finset.disjoint_left]
  intro x hx hy
  have h0 := (mem_filter.mp hx).2
  have h1 := (mem_filter.mp hy).2
  exact zero_ne_one (h0.symm.trans h1)

theorem low_succ_cons {d : ℕ} (j : Fin d) (h : ZMod 2) (x : Bits d) :
    low j.succ (cons h x) = cons h (low j x) := by
  ext i
  refine Fin.cases ?_ (fun i=>?_) i
  · simp [low,Fin.succ_pos j]
  · by_cases hi : i<j <;> simp [low,cons,Fin.succ_lt_succ_iff,hi]

theorem part_fiber_card {d : ℕ} (j : Fin d) (h : ZMod 2) (r : Bits d) (S : Finset (Bits (d+1))) :
    fiberCount j.succ S (cons h r)=fiberCount j (reduced h S) r := by
  unfold fiberCount reduced
  symm
  have hmap : ((part h S).image tail).filter (fun x=>low j x=r) =
      ((part h S).filter fun x=>low j (tail x)=r).image tail := by
    ext x
    simp only [mem_filter,mem_image]
    constructor
    · rintro ⟨⟨y,hy,rfl⟩,hr⟩
      exact ⟨y,⟨hy,hr⟩,rfl⟩
    · rintro ⟨y,⟨hy,hr⟩,rfl⟩
      exact ⟨⟨y,hy,rfl⟩,hr⟩
  rw [hmap,card_image_of_injOn]
  · congr 1
    ext x
    simp only [part,mem_filter]
    have hh : low j.succ x=cons h r ↔ x 0=h ∧ low j (tail x)=r := by
      rw [← cons_head_tail x,low_succ_cons,cons_head,cons_tail]
      constructor
      · intro hh
        exact ⟨congrFun hh 0,congrArg tail hh⟩
      · rintro ⟨hh,hr⟩
        rw [hh,hr]
    rw [hh]
    tauto
  · exact (tail_inj_part h S).mono (by intro x hx; exact (mem_filter.mp hx).1)

theorem correction_succ {d : ℕ} (j : Fin d) (S : Finset (Bits (d+1))) :
    correction j.succ S=correction j (reduced 0 S)+correction j (reduced 1 S) := by
  unfold correction
  rw [← Equiv.sum_comp (splitEquiv d).symm]
  change (∑ p : ZMod 2 × Bits d, ((fiberCount j.succ S (cons p.1 p.2)).choose 2 : ZMod 2))=_
  simp_rw [part_fiber_card]
  rw [Fintype.sum_prod_type]
  -- split the two possible bits
  have hu : (univ : Finset (ZMod 2))={0,1} := by
    ext x
    simp only [mem_univ,mem_insert,mem_singleton,true_iff]
    exact bit_cases x
  rw [hu,sum_insert (by decide),sum_singleton]

theorem singleton_succ {d : ℕ} (j : Fin d) (S : Finset (Bits (d+1))) :
    (∑ x ∈ S,x j.succ) =
      (∑ x ∈ reduced 0 S,x j)+(∑ x ∈ reduced 1 S,x j) := by
  calc
    _ = ∑ x ∈ part 0 S ∪ part 1 S, x j.succ := by rw [part_union]
    _ = _ := by
      rw [sum_union (part_disjoint S)]
      congr 1 <;> symm <;> unfold reduced <;> rw [sum_image] <;>
        first | rfl | exact tail_inj_part _ _

theorem W_succ {d : ℕ} (j : Fin d) (S : Finset (Bits (d+1))) :
    W S j.succ = W (reduced 0 S) j + W (reduced 1 S) j := by
  simp only [W,correction_succ,singleton_succ]
  ring

theorem correction_zero {d : ℕ} (S : Finset (Bits (d+1))) :
    correction 0 S = (S.card.choose 2 : ZMod 2) := by
  rw [correction_exact_pairs]
  have h : ∀ P : Finset (Bits (d+1)), pairMaskBit 0 P=1 := by
    intro P
    unfold pairMaskBit
    rw [if_pos]
    intro x hx y hy
    ext i
    simp [low,Fin.not_lt_zero]
  simp_rw [h]
  simp [card_powersetCard]

theorem singleton_zero {d : ℕ} (S : Finset (Bits (d+1))) :
    (∑ x ∈ S,x 0) = ((reduced 1 S).card : ZMod 2) := by
  rw [part_card]
  calc
    _ = ∑ x ∈ part 0 S ∪ part 1 S,x 0 := by rw [part_union]
    _ = _ := by
      rw [sum_union (part_disjoint S)]
      have h0 : ∑ x∈part 0 S,x 0=0 := by
        apply sum_eq_zero; intro x hx; exact (mem_filter.mp hx).2
      have h1 : ∑ x∈part 1 S,x 0=((part 1 S).card:ZMod 2) := by
        calc
          _ = ∑ x∈part 1 S,(1:ZMod 2) := sum_congr rfl (fun x hx=>(mem_filter.mp hx).2)
          _ = _ := by simp
      rw [h0,h1,zero_add]

theorem W_zero {d : ℕ} (S : Finset (Bits (d+1))) :
    W S 0 = ((reduced 1 S).card:ZMod 2)+(S.card.choose 2 : ZMod 2) := by
  simp [W,singleton_zero,correction_zero]

theorem W_recurrence {d : ℕ} (S : Finset (Bits (d+1))) :
    W S=cons (((reduced 1 S).card:ZMod 2)+(S.card.choose 2 : ZMod 2))
      (W (reduced 0 S)+W (reduced 1 S)) := by
  ext i
  exact Fin.cases (W_zero S) (fun j=>W_succ j S) i

#print axioms W_recurrence

def consEmb {d : ℕ} (h : ZMod 2) : Bits d ↪ Bits (d+1) where
  toFun := cons h
  inj' := fun _ _ hx=>by simpa using congrArg tail hx

def lift {d : ℕ} (h : ZMod 2) (S : Finset (Bits d)) : Finset (Bits (d+1)) :=
  S.map (consEmb h)

def join {d : ℕ} (E O : Finset (Bits d)) : Finset (Bits (d+1)) :=
  lift 0 E ∪ lift 1 O

theorem mem_lift {d : ℕ} (h : ZMod 2) (S : Finset (Bits d)) (x : Bits (d+1)) :
    x∈lift h S ↔ x 0=h ∧ tail x∈S := by
  simp only [lift,mem_map]
  constructor
  · rintro ⟨y,hy,rfl⟩
    simpa [consEmb] using hy
  · rintro ⟨hx,hy⟩
    exact ⟨tail x,hy,by change cons h (tail x)=x; rw [← hx,cons_head_tail]⟩

theorem lift_disjoint {d : ℕ} (E O : Finset (Bits d)) : Disjoint (lift 0 E) (lift 1 O) := by
  rw [Finset.disjoint_left]
  intro x hx hy
  exact zero_ne_one (((mem_lift _ _ _).1 hx).1.symm.trans ((mem_lift _ _ _).1 hy).1)

theorem join_card {d : ℕ} (E O : Finset (Bits d)) : (join E O).card=E.card+O.card := by
  unfold join
  rw [card_union_of_disjoint (lift_disjoint E O)]
  simp [lift]

theorem reduced_join_zero {d : ℕ} (E O : Finset (Bits d)) : reduced 0 (join E O)=E := by
  ext x
  simp only [reduced,mem_image,part,mem_filter,join,mem_union,mem_lift]
  constructor
  · rintro ⟨y,⟨h,hy⟩,rfl⟩
    rcases h with h|h
    · exact h.2
    · exact (zero_ne_one (hy.symm.trans h.1)).elim
  · intro hx
    exact ⟨cons 0 x,⟨Or.inl ⟨rfl,by simpa⟩,rfl⟩,cons_tail _ _⟩

theorem reduced_join_one {d : ℕ} (E O : Finset (Bits d)) : reduced 1 (join E O)=O := by
  ext x
  simp only [reduced,mem_image,part,mem_filter,join,mem_union,mem_lift]
  constructor
  · rintro ⟨y,⟨h,hy⟩,rfl⟩
    rcases h with h|h
    · exact (zero_ne_one (h.1.symm.trans hy)).elim
    · exact h.2
  · intro hx
    exact ⟨cons 1 x,⟨Or.inr ⟨rfl,by simpa⟩,rfl⟩,cons_tail _ _⟩

theorem join_disjoint {d : ℕ} {E O F P : Finset (Bits d)}
    (hE : Disjoint E F) (hO : Disjoint O P) : Disjoint (join E O) (join F P) := by
  rw [Finset.disjoint_left]
  intro x hx hy
  simp only [join,mem_union,mem_lift] at hx hy
  rcases hx with hx|hx <;> rcases hy with hy|hy
  · exact Finset.disjoint_left.mp hE hx.2 hy.2
  · exact zero_ne_one (hx.1.symm.trans hy.1)
  · exact zero_ne_one (hy.1.symm.trans hx.1)
  · exact Finset.disjoint_left.mp hO hx.2 hy.2

theorem W_join {d : ℕ} (E O : Finset (Bits d)) :
    W (join E O) =
      cons ((O.card:ZMod 2)+((E.card+O.card).choose 2 : ZMod 2)) (W E+W O) := by
  rw [W_recurrence,reduced_join_zero,reduced_join_one,join_card]

theorem value_cons {d : ℕ} (h : ZMod 2) (x : Bits d) :
    value (cons h x)=h.val+2*value x := by rw [value_succ,cons_head,cons_tail]

def block (d a b : ℕ) : Finset (Bits d) := univ.filter fun x=>a≤value x ∧ value x<b

theorem mem_block {d a b : ℕ} {x : Bits d} : x∈block d a b ↔ a≤value x ∧ value x<b := by simp [block]

def labelEquiv (d : ℕ) : Bits d ≃ Fin (2^d) := Equiv.ofBijective encode (encode_bijective d)
def label (d n : ℕ) : Bits d := if h:n<2^d then (labelEquiv d).symm ⟨n,h⟩ else 0

theorem label_value {d n : ℕ} (hn : n<2^d) : value (label d n)=n := by
  unfold label
  rw [dif_pos hn]
  exact congrArg Fin.val ((labelEquiv d).apply_symm_apply ⟨n,hn⟩)

theorem block_card {d a b : ℕ} (hb : b≤2^d) : (block d a b).card=b-a := by
  rw [← Nat.card_Ico]
  apply card_bij' (fun x _=>value x) (fun n _=>label d n)
  · intro x hx
    simpa [mem_block] using hx
  · intro n hn
    have hn' : n<2^d := lt_of_lt_of_le (mem_Ico.mp hn).2 hb
    rw [mem_block,label_value hn']
    exact mem_Ico.mp hn
  · intro x hx
    apply value_injective d
    rw [label_value (value_lt x)]
  · intro n hn
    exact label_value (lt_of_lt_of_le (mem_Ico.mp hn).2 hb)

theorem block_join (d a b : ℕ) :
    block (d+1) (2*a) (2*b)=join (block d a b) (block d a b) := by
  ext x
  simp only [mem_block,join,mem_union,mem_lift]
  rw [value_succ]
  rcases bit_cases (x 0) with hx|hx <;> simp [hx,ZMod.val_one_eq_one_mod]
  all_goals omega

theorem even_block_zero (d a b : ℕ) :
    W (block (d+1) (2*a) (2*b))=0 := by
  rw [block_join,W_join,choose_even_cast]
  ext i
  refine Fin.cases ?_ (fun j=>?_) i
  · simp only [cons_head,Pi.zero_apply]
    exact char_two_add_self _
  · change W (block d a b) j+W (block d a b) j=0
    exact char_two_add_self _

theorem middle_low_zero (l : ℕ) (hl : 1≤l) :
    ((l-1:ℕ):ZMod 2)+((l+(l-1)).choose 2 : ZMod 2)=0 := by
  rw [show l+(l-1)=(l-1)+(l-1)+1 by omega,Nat.choose_succ_succ,Nat.choose_one_right]
  push_cast
  rw [choose_even_cast]
  have h := char_two_add_self ((l-1:ℕ):ZMod 2)
  rw [h,zero_add]
  exact char_two_add_self _

theorem join_middle_zero {d l : ℕ} (hl : 1≤l) (E O : Finset (Bits d))
    (hE : E.card=l) (hO : O.card=l-1) (hzeroE : W E=0) (hzeroO : W O=0) :
    W (join E O)=0 := by
  rw [W_join,hE,hO,hzeroE,hzeroO,add_zero,middle_low_zero l hl]
  ext i; exact Fin.cases rfl (fun j=>rfl) i

def bounded {d : ℕ} (n : ℕ) (S : Finset (Bits d)) : Prop :=
  ∀ x∈S,value x<n

def Witness (d k : ℕ) : Prop :=
  ∃ A B : Finset (Bits d), A.card=k-1 ∧ B.card=k-1 ∧
    bounded (2*k) A ∧ bounded (2*k) B ∧ Disjoint A B ∧ W A=0 ∧ W B=0

theorem odd_witness (d l : ℕ) (hl : 1≤l) (hcap : 2*(2*l+1)≤2^(d+1)) :
    Witness (d+1) (2*l+1) := by
  let A := block (d+1) 0 (2*l)
  let B := block (d+1) (2*(l+1)) (2*(2*l+1))
  refine ⟨A,B,?_,?_,?_,?_,?_,?_,?_⟩
  · dsimp [A]; rw [block_card (by omega)]; omega
  · dsimp [B]; rw [block_card hcap]; omega
  · intro x hx; have h := (mem_block.mp hx).2; omega
  · intro x hx; exact (mem_block.mp hx).2
  · rw [Finset.disjoint_left]; intro x hx hy
    have ha := (mem_block.mp hx).2
    have hb := (mem_block.mp hy).1
    omega
  · exact even_block_zero d 0 l
  · exact even_block_zero d (l+1) (2*l+1)

theorem double_witness (d l : ℕ) (hl : 1≤l) (heven : Even l)
    (hcap : 2*l≤2^(d+1)) (hW : Witness (d+1) l) :
    Witness (d+2) (2*l) := by
  obtain ⟨X,Y,hX,hY,hbX,hbY,hdis,hWX,hWY⟩ := hW
  let E := block (d+1) 0 l
  let F := block (d+1) l (2*l)
  let A := join E X
  let B := join F Y
  obtain ⟨q,hq⟩ := heven
  have hE : E.card=l := by dsimp [E]; rw [block_card (by omega),Nat.sub_zero]
  have hF : F.card=l := by dsimp [F]; rw [block_card hcap]; omega
  have hZE : W E=0 := by dsimp [E]; rw [show l=2*q by omega]; exact even_block_zero d 0 q
  have hZF : W F=0 := by dsimp [F]; rw [show l=2*q by omega,show 2*(2*q)=2*(2*q) by rfl]; exact even_block_zero d q (2*q)
  refine ⟨A,B,?_,?_,?_,?_,?_,join_middle_zero hl E X hE hX hZE hWX,
      join_middle_zero hl F Y hF hY hZF hWY⟩
  · dsimp [A]; rw [join_card,hE,hX]; omega
  · dsimp [B]; rw [join_card,hF,hY]; omega
  · intro x hx
    simp only [A,join,mem_union,mem_lift] at hx
    rw [value_succ]
    rcases hx with ⟨h0,he⟩|⟨h1,hx⟩
    · have hh := (mem_block.mp he).2
      simp [h0]; omega
    · have hh := hbX _ hx
      simp [h1,ZMod.val_one_eq_one_mod]; omega
  · intro x hx
    simp only [B,join,mem_union,mem_lift] at hx
    rw [value_succ]
    rcases hx with ⟨h0,hf⟩|⟨h1,hy⟩
    · have hh := (mem_block.mp hf).2
      simp [h0]; omega
    · have hh := hbY _ hy
      simp [h1,ZMod.val_one_eq_one_mod]; omega
  · apply join_disjoint _ hdis
    rw [Finset.disjoint_left]
    intro x hx hy
    have ha := (mem_block.mp hx).2
    have hb := (mem_block.mp hy).1
    omega

#print axioms W_join
#print axioms block_card
#print axioms even_block_zero
#print axioms odd_witness
#print axioms double_witness

theorem block_split (d a b : ℕ) :
    block (d+1) a b=join (block d ((a+1)/2) ((b+1)/2)) (block d (a/2) (b/2)) := by
  ext x
  simp only [mem_block,join,mem_union,mem_lift]
  rw [value_succ]
  rcases bit_cases (x 0) with hx|hx <;> simp [hx,ZMod.val_one_eq_one_mod]
  all_goals omega

theorem W_empty (d : ℕ) : W (∅ : Finset (Bits d))=0 := by
  ext j
  simp [W,correction,fiberCount]

theorem terminal_zero (d n : ℕ) (hn : n≤2^d) : W (block d 0 n)=0 := by
  induction d generalizing n with
  | zero => ext i; exact Fin.elim0 i
  | succ d ih =>
    by_cases he : n%2=0
    · have hh : n=2*(n/2) := by omega
      rw [hh]
      exact even_block_zero d 0 (n/2)
    · let q := n/2
      have hq : n=2*q+1 := by dsimp [q]; omega
      have hqcap : q+1≤2^d := by rw [pow_succ] at hn; omega
      rw [block_split]
      have h1 : (n+1)/2=q+1 := by omega
      have h2 : n/2=q := rfl
      rw [h1,h2,W_join,block_card hqcap,block_card (by omega : q≤2^d),Nat.sub_zero,Nat.sub_zero,
          ih (q+1) hqcap,ih q (by omega),add_zero]
      have hlow := middle_low_zero (q+1) (by omega)
      have hh : q+1-1=q := by omega
      rw [hh] at hlow
      rw [hlow]
      ext i; exact Fin.cases rfl (fun j=>rfl) i

/-- A terminal prefix with its next coin moved up one place. -/
def gapOne (d n : ℕ) : Finset (Bits d) := insert (label d (n+1)) (block d 0 n)

theorem gapOne_mem {d n : ℕ} (hcap : n+1<2^d) (x : Bits d) :
    x∈gapOne d n ↔ value x<n ∨ value x=n+1 := by
  unfold gapOne
  rw [mem_insert,mem_block]
  have he : x=label d (n+1) ↔ value x=n+1 := by
    constructor
    · rintro rfl; exact label_value hcap
    · intro h; exact value_injective d (h.trans (label_value hcap).symm)
  rw [he]
  simp [or_comm]

theorem gapOne_card {d n : ℕ} (hcap : n+1<2^d) : (gapOne d n).card=n+1 := by
  unfold gapOne
  rw [card_insert_of_notMem,block_card (by omega),Nat.sub_zero]
  intro h
  have hh := (mem_block.mp h).2
  rw [label_value hcap] at hh
  omega

theorem gapOne_join_even (d q : ℕ) (hcap : 2*q+1<2^(d+1)) :
    gapOne (d+1) (2*q)=join (block d 0 q) (block d 0 (q+1)) := by
  ext x
  rw [gapOne_mem (by omega)]
  simp only [join,mem_union,mem_lift,mem_block,zero_le,true_and,value_succ]
  rcases bit_cases (x 0) with hx|hx <;> simp [hx,ZMod.val_one_eq_one_mod]
  all_goals omega

theorem gapOne_join_odd (d q : ℕ) (hcap : 2*q+2<2^(d+1)) :
    gapOne (d+1) (2*q+1)=join (block d 0 (q+2)) (block d 0 q) := by
  ext x
  rw [gapOne_mem (by omega)]
  simp only [join,mem_union,mem_lift,mem_block,zero_le,true_and,value_succ]
  rcases bit_cases (x 0) with hx|hx <;> simp [hx,ZMod.val_one_eq_one_mod]
  all_goals omega

theorem gapOne_score (d n : ℕ) (hcap : n+1<2^(d+1)) :
    W (gapOne (d+1) n)=cons 1 (0:Bits d) := by
  let q:=n/2
  by_cases he : n%2=0
  · have hn : n=2*q := by dsimp [q]; omega
    have hq : q+1≤2^d := by rw [pow_succ] at hcap; omega
    rw [hn,gapOne_join_even d q (by omega),W_join,
      block_card (by omega : q≤2^d),block_card hq,Nat.sub_zero,Nat.sub_zero,
      terminal_zero d q (by omega),terminal_zero d (q+1) hq,add_zero]
    have hlow := middle_low_zero (q+1) (by omega)
    rw [show q+1-1=q by omega,add_comm (q+1) q] at hlow
    have hl : ((q+1:ℕ):ZMod 2)+((q+(q+1)).choose 2 : ZMod 2)=1 := by
      push_cast
      calc
        _ = (q : ZMod 2)+((q+(q+1)).choose 2 : ZMod 2)+1 := by ring
        _ = _ := by rw [hlow,zero_add]
    rw [hl]
  · have hn : n=2*q+1 := by dsimp [q]; omega
    have hq : q+2≤2^d := by rw [pow_succ] at hcap; omega
    rw [hn,gapOne_join_odd d q (by omega),W_join,
      block_card hq,block_card (by omega : q≤2^d),Nat.sub_zero,Nat.sub_zero,
      terminal_zero d (q+2) hq,terminal_zero d q (by omega),add_zero,
      show q+2+q=(q+1)+(q+1) by omega,choose_even_cast]
    push_cast
    rw [← add_assoc,char_two_add_self,zero_add]

#print axioms block_split
#print axioms terminal_zero
#print axioms gapOne_score

/-- Recursive contiguous-block identity replacing the telescoping mask
    calculation: [a,2a] and [a+1,2a] have identical Welter scores. -/
theorem paired_blocks (d a : ℕ) (hcap : 2*a+1≤2^d) :
    W (block d a (2*a+1))=W (block d (a+1) (2*a+1)) := by
  induction d generalizing a with
  | zero => ext i; exact Fin.elim0 i
  | succ d ih =>
    let q:=a/2
    have hcap' : a+1≤2^d := by rw [pow_succ] at hcap; omega
    by_cases he : a%2=0
    · have ha : a=2*q := by dsimp [q]; omega
      have hceilA : (a+1)/2=q := by omega
      have hceilB : (a+1+1)/2=q+1 := by omega
      have hfloorA : a/2=q := rfl
      have hfloorB : (a+1)/2=q := hceilA
      have hU : (2*a+1+1)/2=a+1 := by omega
      have hV : (2*a+1)/2=a := by omega
      simp only [block_split,hceilA,hceilB,hfloorA,hU,hV]
      rw [W_join,W_join,ha,ih q (by omega)]
      simp_rw [block_card (b:=2*q) (by omega : 2*q≤2^d),block_card (b:=2*q+1) (by omega : 2*q+1≤2^d)]
      have h1 : 2*q+1-(q+1)=q := by omega
      have h2 : 2*q-q=q := by omega
      have h3 : 2*q+1-q=q+1 := by omega
      rw [h1,h2,h3]
      have hh : (q:ZMod 2)+( (q+q).choose 2 : ZMod 2)=0 := by rw [choose_even_cast,char_two_add_self]
      rw [hh]
      have hhh := middle_low_zero (q+1) (by omega)
      have hhh' : (q:ZMod 2)+((q+1+q).choose 2 : ZMod 2)=0 := by simpa using hhh
      rw [hhh']
    · have ha : a=2*q+1 := by dsimp [q]; omega
      have hceilA : (a+1)/2=q+1 := by omega
      have hceilB : (a+1+1)/2=q+1 := by omega
      have hfloorA : a/2=q := rfl
      have hfloorB : (a+1)/2=q+1 := hceilA
      have hU : (2*a+1+1)/2=a+1 := by omega
      have hV : (2*a+1)/2=a := by omega
      simp only [block_split,hceilA,hceilB,hfloorA,hU,hV]
      rw [W_join,W_join,show a=2*q+1 from ha,ih q (by omega)]
      -- common even block; low parity is zero on each side
      have hb : 2*q+1+1≤2^d := by omega
      rw [block_card hb,block_card (by omega : 2*q+1≤2^d),block_card (by omega : 2*q+1≤2^d)]
      have h1 : 2*q+1+1-(q+1)=q+1 := by omega
      have h2 : 2*q+1-(q+1)=q := by omega
      have h3 : 2*q+1-q=q+1 := by omega
      rw [h1,h2,h3]
      have hh : (q:ZMod 2)+((q+1+q).choose 2 : ZMod 2)=0 := by
        have h := middle_low_zero (q+1) (by omega)
        simpa using h
      rw [hh,choose_even_cast,char_two_add_self]

#print axioms paired_blocks

theorem join_middle_equal {d l : ℕ} (hl : 1≤l) (E O : Finset (Bits d))
    (hE : E.card=l) (hO : O.card=l-1) (hEq : W E=W O) :
    W (join E O)=0 := by
  rw [W_join,hE,hO,hEq,two_add,middle_low_zero l hl]
  ext i; exact Fin.cases rfl (fun j=>rfl) i

def suffixExtra (d l : ℕ) : Finset (Bits d) :=
  insert (label d (l-1)) (block d (l+1) (2*l))

theorem suffixExtra_mem {d l : ℕ} (hl : 1≤l) (hcap : 2*l≤2^d) (x : Bits d) :
    x∈suffixExtra d l ↔ value x=l-1 ∨ l+1≤value x ∧ value x<2*l := by
  unfold suffixExtra
  rw [mem_insert,mem_block]
  have he : x=label d (l-1) ↔ value x=l-1 := by
    constructor
    · rintro rfl; exact label_value (by omega)
    · intro h; exact value_injective d (h.trans (label_value (by omega)).symm)
  rw [he]

theorem suffixExtra_card {d l : ℕ} (hl : 1≤l) (hcap : 2*l≤2^d) :
    (suffixExtra d l).card=l := by
  unfold suffixExtra
  rw [card_insert_of_notMem,block_card hcap]
  · omega
  · intro h
    have hh := (mem_block.mp h).1
    rw [label_value (by omega : l-1<2^d)] at hh
    omega

theorem suffixExtra_join (d q : ℕ) (hcap : 2*(2*q+1)≤2^(d+1)) :
    suffixExtra (d+1) (2*q+1)=join (block d q (2*q+1)) (block d (q+1) (2*q+1)) := by
  ext x
  rw [suffixExtra_mem (by omega) hcap]
  simp only [join,mem_union,mem_lift,mem_block,value_succ]
  rcases bit_cases (x 0) with h|h <;> simp [h,ZMod.val_one_eq_one_mod]
  all_goals omega

theorem suffixExtra_zero (d q : ℕ) (hcap : 2*(2*q+1)≤2^(d+1)) :
    W (suffixExtra (d+1) (2*q+1))=0 := by
  have hc : 2*q+1≤2^d := by rw [pow_succ] at hcap; omega
  rw [suffixExtra_join d q hcap]
  apply join_middle_equal (l:=q+1) (by omega)
  · rw [block_card hc]; omega
  · rw [block_card hc]; omega
  · exact paired_blocks d q hc

/-- Explicit source even-base witnesses, via the exact parity
    recurrence, a one-gap prefix lemma, and the paired-block identity. -/
theorem even_base_witness (d q : ℕ) (hq : 1≤q) (hcap : 2*(2*(2*q+1))≤2^(d+2)) :
    Witness (d+2) (2*(2*q+1)) := by
  let l:=2*q+1
  have hl : 3≤l := by dsimp [l]; omega
  have hc : 2*l≤2^(d+1) := by rw [pow_succ] at hcap; omega
  let EA := gapOne (d+1) (l-1)
  let OA := gapOne (d+1) (l-2)
  let EB := suffixExtra (d+1) l
  let OB := block (d+1) (l+1) (2*l)
  let A := join EA OA
  let B := join EB OB
  have hEA : EA.card=l := by dsimp [EA]; rw [gapOne_card (by omega)]; omega
  have hOA : OA.card=l-1 := by dsimp [OA]; rw [gapOne_card (by omega)]; omega
  have hEB : EB.card=l := suffixExtra_card (by omega) hc
  have hOB : OB.card=l-1 := by dsimp [OB]; rw [block_card hc]; omega
  have hWA : W A=0 := by
    apply join_middle_equal (by omega) EA OA hEA hOA
    dsimp [EA,OA]
    rw [gapOne_score d (l-1) (by omega),gapOne_score d (l-2) (by omega)]
  have hWB : W B=0 := by
    apply join_middle_zero (by omega) EB OB hEB hOB
    · exact suffixExtra_zero d q hc
    · dsimp [OB,l]
      rw [show 2*q+1+1=2*(q+1) by omega]
      exact even_block_zero d (q+1) (2*q+1)
  have hEAvalue (x : Bits (d+1)) : x∈EA ↔ value x<l-1 ∨ value x=l := by
    dsimp [EA]; rw [gapOne_mem (by omega),show l-1+1=l by omega]
  have hOAvalue (x : Bits (d+1)) : x∈OA ↔ value x<l-2 ∨ value x=l-1 := by
    dsimp [OA]; rw [gapOne_mem (by omega),show l-2+1=l-1 by omega]
  have hEBvalue (x : Bits (d+1)) : x∈EB ↔ value x=l-1 ∨ l+1≤value x ∧ value x<2*l :=
    suffixExtra_mem (by omega) hc x
  have hOBvalue (x : Bits (d+1)) : x∈OB ↔ l+1≤value x ∧ value x<2*l := mem_block
  refine ⟨A,B,?_,?_,?_,?_,?_,hWA,hWB⟩
  · dsimp [A]; rw [join_card,hEA,hOA]; omega
  · dsimp [B]; rw [join_card,hEB,hOB]; omega
  · intro x hx
    simp only [A,join,mem_union,mem_lift,hEAvalue,hOAvalue] at hx
    rw [value_succ]
    rcases hx with ⟨h0,h⟩|⟨h1,h⟩
    · simp [h0]; omega
    · simp [h1,ZMod.val_one_eq_one_mod]; omega
  · intro x hx
    simp only [B,join,mem_union,mem_lift,hEBvalue,hOBvalue] at hx
    rw [value_succ]
    rcases hx with ⟨h0,h⟩|⟨h1,h⟩
    · simp [h0]; omega
    · simp [h1,ZMod.val_one_eq_one_mod]; omega
  · apply join_disjoint <;> rw [Finset.disjoint_left]
    · intro x hx hy; rw [hEAvalue] at hx; rw [hEBvalue] at hy; omega
    · intro x hx hy; rw [hOAvalue] at hx; rw [hOBvalue] at hy; omega

#print axioms suffixExtra_zero
#print axioms even_base_witness

def PowerTwo (k : ℕ) : Prop := ∃ j : ℕ, k=2^j

theorem not_power_half {k l : ℕ} (hk : k=2*l) (hn : ¬PowerTwo k) : ¬PowerTwo l := by
  rintro ⟨j,rfl⟩
  apply hn
  exact ⟨j+1,by rw [hk,pow_succ]; ring⟩

theorem nonpower_witness (d k : ℕ) (hk : 2≤k) (hcap : 2*k≤2^d)
    (hn : ¬PowerTwo k) : Witness d k := by
  induction d generalizing k with
  | zero => norm_num at hcap; omega
  | succ d ih =>
    by_cases he : k%2=0
    · let l:=k/2
      have hkl : k=2*l := by dsimp [l]; omega
      have hl : 2≤l := by
        by_contra! hh
        have hl1 : l=1 := by omega
        apply hn
        exact ⟨1,by rw [hkl,hl1]; norm_num⟩
      have hc : 2*l≤2^d := by rw [pow_succ] at hcap; omega
      have hnl := not_power_half hkl hn
      cases d with
      | zero => norm_num at hc; omega
      | succ d =>
        by_cases hel : l%2=0
        · have hlEven : Even l := by
            exact ⟨l/2,by omega⟩
          rw [hkl]
          exact double_witness d l (by omega) hlEven hc (ih l hl hc hnl)
        · let q:=l/2
          have hql : l=2*q+1 := by dsimp [q]; omega
          have hq : 1≤q := by omega
          rw [hkl,hql]
          exact even_base_witness d q hq (by rw [← hql,← hkl]; exact hcap)
    · let l:=k/2
      have hkl : k=2*l+1 := by dsimp [l]; omega
      rw [hkl]
      exact odd_witness d l (by omega) (by rw [← hkl]; exact hcap)

def middleGreedy (d k : ℕ) : Finset (Finset (Bits d)) := by
  classical
  exact (greedyLevel d (k-1)).filter (bounded (2*k))

theorem middleGreedy_mem {d k : ℕ} {S : Finset (Bits d)}
    (hmex : MexLaw d) :
    S∈middleGreedy d k ↔ S.card=k-1 ∧ W S=0 ∧ bounded (2*k) S := by
  classical
  simp [middleGreedy,greedy_level_eq d (k-1) hmex,level_mem,and_assoc]

theorem nonpower_greedy_pair (d k : ℕ) (hk : 2≤k) (hcap : 2*k≤2^d)
    (hn : ¬PowerTwo k) (hmex : MexLaw d) :
    ∃ A∈middleGreedy d k, ∃ B∈middleGreedy d k, Disjoint A B := by
  obtain ⟨A,B,hA,hB,hbA,hbB,hd,hWA,hWB⟩ := nonpower_witness d k hk hcap hn
  exact ⟨A,(middleGreedy_mem hmex).2 ⟨hA,hWA,hbA⟩,
    B,(middleGreedy_mem hmex).2 ⟨hB,hWB,hbB⟩,hd⟩

theorem power_exact_size {d k : ℕ} (_hk : 2≤k) (hcap : 2*k≤2^d)
    (hminimal : ∀ e<d, 2^e<2*k) (hp : PowerTwo k) : 2*k=2^d := by
  obtain ⟨j,hj⟩ := hp
  have hpow : 2*k=2^(j+1) := by rw [hj,pow_succ]; ring
  have hd : j+1≤d := by
    by_contra! h
    have hlt : 2^d<2^(j+1) := Nat.pow_lt_pow_right (by decide) h
    omega
  have heq : j+1=d := by
    by_contra! h
    have hlt : j+1<d := by omega
    exact (not_lt_of_ge hpow.le) (hminimal (j+1) hlt)
  rw [hpow,heq]

theorem power_odd_weight {k : ℕ} (hk : 2≤k) (hp : PowerTwo k) : Odd (k-1) := by
  obtain ⟨j,hj⟩ := hp
  cases j with
  | zero => norm_num at hj; omega
  | succ j =>
    rw [hj,pow_succ]
    refine ⟨2^j-1,?_⟩
    have h : 0<(2:ℕ)^j := by positivity
    omega

theorem greedy_intersecting_iff_power (d k : ℕ) (hk : 2≤k) (hcap : 2*k≤2^d)
    (hminimal : ∀ e<d, 2^e<2*k) (hmex : MexLaw d) :
    (∀ A∈middleGreedy d k, ∀ B∈middleGreedy d k, ¬Disjoint A B) ↔ PowerTwo k := by
  constructor
  · intro h
    by_contra hp
    obtain ⟨A,hA,B,hB,hd⟩ := nonpower_greedy_pair d k hk hcap hp hmex
    exact h A hA B hB hd
  · intro hp A hA B hB
    have hsize := power_exact_size hk hcap hminimal hp
    have hd : 2≤d := by
      by_contra! hh
      interval_cases d <;> norm_num at hcap <;> omega
    have hm := power_odd_weight hk hp
    have hA' := (middleGreedy_mem hmex).1 hA
    have hB' := (middleGreedy_mem hmex).1 hB
    exact middle_zero_intersect hd hm (by omega) A B
      (level_mem.mpr ⟨hA'.1,hA'.2.1⟩) (level_mem.mpr ⟨hB'.1,hB'.2.1⟩)

#print axioms nonpower_witness
#print axioms nonpower_greedy_pair
#print axioms greedy_intersecting_iff_power
end WelterFinite
