import Mathlib.Analysis.MeanInequalities

open Finset
open scoped BigOperators
namespace ACM
noncomputable section
variable {n : ℕ} {G : Type*} [AddCommGroup G]
abbrev V (n : ℕ) := Fin n → ℕ

def mass (x : V n) : ℕ := ∑ k, x k
def valid (d : V n) (ρ : V n →+ G) (v : V n) : Prop :=
  (∀ k, d k ≤ v k) ∧ ρ v = 0

def atom (d : V n) (ρ : V n →+ G) (v : V n) : Prop :=
  valid d ρ v ∧ ∀ x y, valid d ρ x → valid d ρ y → x+y=v → False

def atoms (d : V n) (ρ : V n →+ G) (s : Multiset (V n)) : Prop :=
  ∀ a ∈ s, atom d ρ a

def fact (d : V n) (ρ : V n →+ G) (v : V n) (s : Multiset (V n)) : Prop :=
  atoms d ρ s ∧ s.sum = v

def step (d : V n) (ρ : V n →+ G) (N : ℕ) (s t : Multiset (V n)) : Prop :=
  atoms d ρ s ∧ atoms d ρ t ∧ s.sum=t.sum ∧
    ∃ h p q : Multiset (V n), s=h+p ∧ t=h+q ∧ p.card≤N ∧ q.card≤N

def chain (d : V n) (ρ : V n →+ G) (N : ℕ) :=
  Relation.ReflTransGen (step d ρ N)

theorem mass_add (x y : V n) : mass (x+y) = mass x + mass y := by
  simp [mass,Pi.add_apply,sum_add_distrib]

theorem mass_pos {d v : V n} {ρ : V n →+ G} {i : Fin n}
    (hi : 0 < d i) (hv : valid d ρ v) : 0 < mass v :=
  lt_of_lt_of_le (lt_of_lt_of_le hi (hv.1 i)) (single_le_sum (fun _ _ => Nat.zero_le _) (mem_univ i))

theorem atom_of_small {d v : V n} {ρ : V n →+ G} (hv : valid d ρ v) {i : Fin n}
    (hs : v i < 2 * d i) : atom d ρ v := by
  refine ⟨hv,?_⟩
  intro x y hx hy h
  have he := congrFun h i
  change x i+y i=v i at he
  have hx' := hx.1 i
  have hy' := hy.1 i
  omega

theorem valid_add {d x y : V n} {ρ : V n →+ G}
    (hx : valid d ρ x) (hy : valid d ρ y) : valid d ρ (x+y) := by
  refine ⟨fun k => ?_,by rw [map_add,hx.2,hy.2,add_zero]⟩
  exact le_trans (hx.1 k) (Nat.le_add_right _ _)

theorem valid_sub {d x y : V n} {ρ : V n →+ G} (hx : valid d ρ x)
    (hy : valid d ρ y) (h : ∀ k, d k + y k ≤ x k) : valid d ρ (x-y) := by
  refine ⟨fun k => by have h' := h k; change d k ≤ x k - y k; omega,?_⟩
  have he : x-y+y=x := by
    funext k
    change x k - y k + y k = x k
    have hk := h k
    omega
  have hh := congrArg ρ he
  rw [map_add,hy.2,hx.2,add_zero] at hh
  exact hh

theorem factor_exists {d : V n} {ρ : V n →+ G} {i : Fin n} (hi : 0 < d i)
    (v : V n) (hv : valid d ρ v) : ∃ s, fact d ρ v s := by
  classical
  induction hm : mass v using Nat.strong_induction_on generalizing v with
  | h k ih =>
    by_cases ha : atom d ρ v
    · exact ⟨{v},by simp [fact,atoms,ha]⟩
    · have hsplit : ∃ x y, valid d ρ x ∧ valid d ρ y ∧ x+y=v := by
        by_contra! h
        exact ha ⟨hv,fun x y hx hy he => h x y hx hy he⟩
      obtain ⟨x,y,hx,hy,he⟩ := hsplit
      have hk : mass x + mass y = k := by rw [← mass_add,he,hm]
      have hxpos := mass_pos hi hx
      have hypos := mass_pos hi hy
      obtain ⟨s,hs⟩ := ih (mass x) (by omega) x hx rfl
      obtain ⟨t,ht⟩ := ih (mass y) (by omega) y hy rfl
      refine ⟨s+t,⟨?_,by rw [Multiset.sum_add,hs.2,ht.2,he]⟩⟩
      intro a ha
      rcases Multiset.mem_add.mp ha with h|h
      · exact hs.1 a h
      · exact ht.1 a h

theorem coord_lower {d : V n} {ρ : V n →+ G} (s : Multiset (V n))
    (hs : atoms d ρ s) (i : Fin n) : s.card * d i ≤ s.sum i := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    have ha := (hs a (by simp)).1.1 i
    have hss : atoms d ρ s := fun a h => hs a (by simp [h])
    have h := ih hss
    simp only [Multiset.card_cons,Multiset.sum_cons,Pi.add_apply]
    rw [Nat.add_mul]
    omega

theorem atoms_cons {d : V n} {ρ : V n →+ G} {a : V n} {s : Multiset (V n)}
    (ha : atom d ρ a) (hs : atoms d ρ s) : atoms d ρ (a ::ₘ s) := by
  intro x hx
  rcases Multiset.mem_cons.mp hx with rfl|h
  · exact ha
  · exact hs x h

theorem atoms_tail {d : V n} {ρ : V n →+ G} {a : V n} {s : Multiset (V n)}
    (hs : atoms d ρ (a ::ₘ s)) : atoms d ρ s := fun x hx => hs x (by simp [hx])

theorem step_lift {d : V n} {ρ : V n →+ G} {N : ℕ}
    {s t : Multiset (V n)} {a : V n} (ha : atom d ρ a) (h : step d ρ N s t) :
    step d ρ N (a ::ₘ s) (a ::ₘ t) := by
  obtain ⟨hs,ht,he,h,p,q,h1,h2,hp,hq⟩ := h
  refine ⟨atoms_cons ha hs,atoms_cons ha ht,by simp [Multiset.sum_cons,he],a::ₘ h,p,q,?_,?_,hp,hq⟩
  · rw [Multiset.cons_add,← h1]
  · rw [Multiset.cons_add,← h2]

theorem chain_lift {d : V n} {ρ : V n →+ G} {N : ℕ}
    {s t : Multiset (V n)} {a : V n} (ha : atom d ρ a) (h : chain d ρ N s t) :
    chain d ρ N (a ::ₘ s) (a ::ₘ t) :=
  Relation.ReflTransGen.lift (fun s => a ::ₘ s) (fun _ _ h => step_lift ha h) h

theorem step_short {d : V n} {ρ : V n →+ G} {N : ℕ}
    {s t : Multiset (V n)} (hs : atoms d ρ s) (ht : atoms d ρ t)
    (he : s.sum=t.sum) (hsc : s.card≤N) (htc : t.card≤N) : step d ρ N s t :=
  ⟨hs,ht,he,0,s,t,by simp,by simp,hsc,htc⟩

theorem step_symm {d : V n} {ρ : V n →+ G} {N : ℕ}
    {s t : Multiset (V n)} (h : step d ρ N s t) : step d ρ N t s := by
  obtain ⟨hs,ht,he,c,p,q,hp,hq,hpc,hqc⟩ := h
  exact ⟨ht,hs,he.symm,c,q,p,hq,hp,hqc,hpc⟩

theorem chain_symm {d : V n} {ρ : V n →+ G} {N : ℕ} {s t : Multiset (V n)}
    (h : chain d ρ N s t) : chain d ρ N t s := by
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | tail h1 h2 ih => exact Relation.ReflTransGen.head (step_symm h2) ih

/-- Coordinatewise residue-preserving ray. -/
def ray (j : Fin n) (t : ℕ) : V n := fun k => if k=j then t else 0

theorem ray_same (j : Fin n) (t : ℕ) : ray j t j = t := by simp [ray]

theorem ray_other {j k : Fin n} (h : k ≠ j) (t : ℕ) : ray j t k = 0 := by simp [ray,h]

theorem ray_mul (j : Fin n) (L t : ℕ) : ray j (t*L) = t • ray j L := by
  funext k
  by_cases h : k=j <;> simp [ray,h,nsmul_eq_mul]

theorem ray_res_zero {ρ : V n →+ G} {j : Fin n} {L : ℕ}
    (h : ρ (ray j L)=0) (t : ℕ) : ρ (ray j (t*L))=0 := by
  rw [ray_mul,map_nsmul,h,nsmul_zero]

/-- Any admissible anchor in [d,2d] with first coordinate strictly below 2d,
and a residue-preserving ray of step L whose second coordinate leaves <2d. -/
theorem anchor_three {d a : V n} {ρ : V n →+ G} {i j : Fin n}
    (hij : i ≠ j) (hi : 0 < d i) (hj : 0 < d j) (ha : valid d ρ a)
    (hsmall : ∀ k, 2*a k ≤ 3*d k) (L : ℕ) (hL : 0 < L)
    (hLj : L ≤ d j) (hρ : ρ (ray j L)=0)
    (v : V n) (hv : valid d ρ v) (h4 : ∀ k, 4*d k≤v k) :
    ∃ b c, atom d ρ a ∧ atom d ρ b ∧ atom d ρ c ∧ a+b+c=v := by
  let t := (v j-2*a j-d j)/L
  let b := a+ray j (t*L)
  have hb : valid d ρ b := by
    refine ⟨fun k => ?_,?_⟩
    · exact le_trans (ha.1 k) (Nat.le_add_right _ _)
    · dsimp [b]; rw [map_add,ha.2,ray_res_zero hρ,add_zero]
  have hab : valid d ρ (a+b) := valid_add ha hb
  have hroom : ∀ k, d k+(a+b) k≤v k := by
    intro k
    have hk := h4 k
    have hsk := hsmall k
    by_cases hkj : k=j
    · subst k
      have hm := Nat.mod_add_div (v j-2*a j-d j) L
      dsimp [b,t]
      simp only [Pi.add_apply,ray_same]
      rw [Nat.mul_comm L _] at hm
      omega
    · dsimp [b]
      simp only [Pi.add_apply,ray_other hkj,add_zero]
      omega
  let c := v-(a+b)
  have hc : valid d ρ c := valid_sub hv hab hroom
  have hci : c j < 2*d j := by
    have hsk := hsmall j
    have hk := h4 j
    have hrem := Nat.mod_lt (v j-2*a j-d j) hL
    have hm := Nat.mod_add_div (v j-2*a j-d j) L
    dsimp [c,b,t]
    simp only [Pi.sub_apply,Pi.add_apply,ray_same]
    rw [Nat.mul_comm L _] at hm
    omega
  have hai : a i < 2*d i := by have h := hsmall i; omega
  have hbi : b i < 2*d i := by simp [b,ray_other hij,hai]
  refine ⟨b,c,atom_of_small ha hai,atom_of_small hb hbi,atom_of_small hc hci,?_⟩
  funext k
  change a k + b k + (v k-(a k+b k))=v k
  have hk := hroom k
  change d k + (a k+b k) ≤ v k at hk
  omega


theorem atoms_res_zero {d : V n} {ρ : V n →+ G} (s : Multiset (V n))
    (hs : atoms d ρ s) : ρ s.sum=0 := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    rw [Multiset.sum_cons,map_add,(hs a (by simp)).1.2,ih (atoms_tail hs),add_zero]

theorem sum_valid {d : V n} {ρ : V n →+ G} (s : Multiset (V n))
    (hs : atoms d ρ s) (hc : 1≤s.card) : valid d ρ s.sum := by
  refine ⟨fun k => ?_,atoms_res_zero s hs⟩
  exact le_trans (by simpa using Nat.mul_le_mul_right (d k) hc) (coord_lower s hs k)

theorem long_four_coords {d : V n} {ρ : V n →+ G} {s : Multiset (V n)}
    (hs : atoms d ρ s) (hc : 4≤s.card) : ∀ k, 4*d k≤s.sum k := by
  intro k
  exact le_trans (Nat.mul_le_mul_right _ hc) (coord_lower s hs k)

theorem split_cons {s : Multiset (V n)} (h : s ≠ 0) : ∃ a t, s = a ::ₘ t := by
  induction s using Multiset.induction_on with
  | empty => exact (h rfl).elim
  | cons a t ih => exact ⟨a,t,rfl⟩

theorem mass_sum_cons (a : V n) (s : Multiset (V n)) :
    mass ((a ::ₘ s).sum)=mass a+mass s.sum := by rw [Multiset.sum_cons,mass_add]

theorem three_connected {d a : V n} {ρ : V n →+ G} {i j : Fin n}
    (hij : i ≠ j) (hi : 0 < d i) (hj : 0 < d j) (ha : valid d ρ a)
    (hsmall : ∀ k, 2*a k ≤ 3*d k) (L : ℕ) (hL : 0 < L)
    (hLj : L ≤ d j) (hρ : ρ (ray j L)=0)
    (v : V n) (hv : valid d ρ v) (s t : Multiset (V n))
    (hs : fact d ρ v s) (ht : fact d ρ v t) : chain d ρ 3 s t := by
  classical
  induction hm : mass v using Nat.strong_induction_on generalizing v s t with
  | h k ih =>
    by_cases hlong : 4≤s.card ∨ 4≤t.card
    · have h4 : ∀ l,4*d l≤v l := by
        rcases hlong with h|h
        · rw [← hs.2]; exact long_four_coords hs.1 h
        · rw [← ht.2]; exact long_four_coords ht.1 h
      obtain ⟨b,c,haa,hba,hca,habc⟩ := anchor_three hij hi hj ha hsmall L hL hLj hρ v hv h4
      let R : Multiset (V n) := b ::ₘ c ::ₘ 0
      let anchor : Multiset (V n) := a ::ₘ R
      have hR : atoms d ρ R := atoms_cons hba (atoms_cons hca (by simp [atoms]))
      have hanchor : fact d ρ v anchor := by
        refine ⟨atoms_cons haa hR,?_⟩
        simpa [anchor,R,Multiset.sum_cons,add_assoc] using habc
      have hcard : anchor.card = 3 := by simp [anchor,R]
      have connect : ∀ z : Multiset (V n), fact d ρ v z → chain d ρ 3 z anchor := by
        intro z hz
        by_cases hc3 : z.card≤3
        · exact Relation.ReflTransGen.single (step_short hz.1 hanchor.1 (hz.2.trans hanchor.2.symm) hc3 (by omega))
        · have hn : z ≠ 0 := by intro he; rw [he,Multiset.card_zero] at hc3; omega
          obtain ⟨x,Z,hzform⟩ := split_cons hn
          have hx : atom d ρ x := hz.1 x (by rw [hzform]; simp)
          have hZ : atoms d ρ Z := atoms_tail (by rw [← hzform]; exact hz.1)
          have hZ3 : 3≤Z.card := by rw [hzform,Multiset.card_cons] at hc3; omega
          have hZv : valid d ρ Z.sum := sum_valid Z hZ (by omega)
          have hZa : ∀ l, d l+a l≤Z.sum l := by
            intro l
            have hl := coord_lower Z hZ l
            have hh := Nat.mul_le_mul_right (d l) hZ3
            have hsa := hsmall l
            omega
          let y := Z.sum-a
          have hy : valid d ρ y := valid_sub hZv ha hZa
          obtain ⟨Y,hY⟩ := factor_exists hi y hy
          have hYa : a+Y.sum=Z.sum := by
            rw [hY.2]
            funext l
            change a l + (Z.sum l-a l)=Z.sum l
            have h := hZa l
            omega
          have hZmass : mass Z.sum < k := by
            have hh := mass_sum_cons x Z
            rw [← hzform,hz.2,hm] at hh
            have hxp := mass_pos hi hx.1
            omega
          have hfirst : chain d ρ 3 Z (a ::ₘ Y) := by
            apply ih (mass Z.sum) hZmass Z.sum hZv Z (a ::ₘ Y) ⟨hZ,rfl⟩
            · exact ⟨atoms_cons haa hY.1,by rw [Multiset.sum_cons,hYa]⟩
            · rfl
          let W : Multiset (V n) := x ::ₘ Y
          have hW : atoms d ρ W := atoms_cons hx hY.1
          have hcross : x ::ₘ a ::ₘ Y = a ::ₘ W := by simp [W,Multiset.cons_swap]
          have hWF : a+W.sum=v := by
            calc
              a+W.sum = x+(a+Y.sum) := by simp [W,Multiset.sum_cons]; ac_rfl
              _ = x+Z.sum := by rw [hYa]
              _ = v := by rw [← Multiset.sum_cons,← hzform,hz.2]
          have hRsum : a+R.sum=v := by rw [← Multiset.sum_cons]; exact hanchor.2
          have hWR : W.sum=R.sum := by
            apply add_left_cancel (a:=a)
            rw [hWF,hRsum]
          have hRv : valid d ρ R.sum := sum_valid R hR (by simp [R])
          have hRmass : mass R.sum < k := by
            have hh := mass_sum_cons a R
            rw [show a::ₘ R=anchor from rfl,hanchor.2,hm] at hh
            have hap := mass_pos hi ha
            omega
          have hsecond : chain d ρ 3 W R :=
            ih (mass R.sum) hRmass R.sum hRv W R ⟨hW,hWR⟩ ⟨hR,rfl⟩ rfl
          have hcfirst := chain_lift hx hfirst
          rw [← hzform,hcross] at hcfirst
          exact Relation.ReflTransGen.trans hcfirst (chain_lift haa hsecond)
      exact Relation.ReflTransGen.trans (connect s hs) (chain_symm (connect t ht))
    · have hc : s.card≤3 ∧ t.card≤3 := by omega
      exact Relation.ReflTransGen.single (step_short hs.1 ht.1 (hs.2.trans ht.2.symm) hc.1 hc.2)


theorem step_iff_distance {d : V n} {ρ : V n →+ G} (N : ℕ)
    (s t : Multiset (V n)) :
    step d ρ N s t ↔ atoms d ρ s ∧ atoms d ρ t ∧ s.sum=t.sum ∧
      max (s.card-(s∩t).card) (t.card-(s∩t).card) ≤ N := by
  classical
  constructor
  · rintro ⟨hs,ht,he,h,p,q,hp,hq,hpc,hqc⟩
    refine ⟨hs,ht,he,max_le ?_ ?_⟩
    · have hh : h≤s∩t := Multiset.le_inter
        (by rw [hp]; exact Multiset.le_add_right _ _)
        (by rw [hq]; exact Multiset.le_add_right _ _)
      have hh' := Multiset.card_le_card hh
      have hcp := congrArg Multiset.card hp
      rw [Multiset.card_add] at hcp
      omega
    · have hh : h≤s∩t := Multiset.le_inter
        (by rw [hp]; exact Multiset.le_add_right _ _)
        (by rw [hq]; exact Multiset.le_add_right _ _)
      have hh' := Multiset.card_le_card hh
      have hcq := congrArg Multiset.card hq
      rw [Multiset.card_add] at hcq
      omega
  · rintro ⟨hs,ht,he,hN⟩
    refine ⟨hs,ht,he,s∩t,s-(s∩t),t-(s∩t),?_,?_,?_,?_⟩
    · rw [Multiset.add_comm,Multiset.sub_add_cancel Multiset.inter_le_left]
    · rw [Multiset.add_comm,Multiset.sub_add_cancel Multiset.inter_le_right]
    · rw [Multiset.card_sub Multiset.inter_le_left]; exact (max_le_iff.mp hN).1
    · rw [Multiset.card_sub Multiset.inter_le_right]; exact (max_le_iff.mp hN).2

theorem two_residual_same_length {d : V n} {ρ : V n →+ G} {i : Fin n} (hi : 0 < d i)
    (p q : Multiset (V n)) (hp : atoms d ρ p) (hq : atoms d ρ q)
    (he : p.sum=q.sum) (hpc : p.card≤2) (hqc : q.card≤2) :
    p.card=q.card := by
  classical
  have aux : ∀ (p q : Multiset (V n)), atoms d ρ p → atoms d ρ q →
      p.sum=q.sum → p.card≤2 → q.card≤2 → p.card<q.card → False := by
    intro p q hp hq he hpc hqc hlt
    by_cases h0 : p.card=0
    · have hz := Multiset.card_eq_zero.mp h0
      have hqv := sum_valid q hq (by omega)
      have hc := hqv.1 i
      rw [← he,hz,Multiset.sum_zero] at hc
      change d i ≤ 0 at hc
      omega
    · have hp1 : p.card=1 := by omega
      have hq2 : q.card=2 := by omega
      obtain ⟨a,ha⟩ := Multiset.card_eq_one.mp hp1
      obtain ⟨b,Q,hQ⟩ := split_cons (show q≠0 from by intro h; rw [h,Multiset.card_zero] at hq2; omega)
      have hQ1 : Q.card=1 := by rw [hQ,Multiset.card_cons] at hq2; omega
      obtain ⟨c,hc⟩ := Multiset.card_eq_one.mp hQ1
      have hatom := hp a (by rw [ha]; simp)
      have hb := hq b (by rw [hQ]; simp)
      have hct := hq c (by rw [hQ,hc]; simp)
      rw [ha,hQ,hc,Multiset.sum_singleton,Multiset.sum_cons,Multiset.sum_singleton] at he
      exact hatom.2 b c hb.1 hct.1 he.symm
  by_contra hneq
  rcases lt_or_gt_of_ne hneq with h|h
  · exact aux p q hp hq he hpc hqc h
  · exact aux q p hq hp he.symm hqc hpc h

theorem step_two_length {d : V n} {ρ : V n →+ G} {i : Fin n} (hi : 0 < d i)
    {s t : Multiset (V n)} (h : step d ρ 2 s t) : s.card=t.card := by
  obtain ⟨hs,ht,he,c,p,q,hp,hq,hpc,hqc⟩ := h
  have hpa : atoms d ρ p := fun x hx => hs x (by rw [hp]; exact Multiset.mem_add.mpr (Or.inr hx))
  have hqa : atoms d ρ q := fun x hx => ht x (by rw [hq]; exact Multiset.mem_add.mpr (Or.inr hx))
  have hsum : p.sum=q.sum := by
    rw [hp,hq,Multiset.sum_add,Multiset.sum_add] at he
    exact add_left_cancel he
  have hh := two_residual_same_length hi p q hpa hqa hsum hpc hqc
  rw [hp,hq,Multiset.card_add,Multiset.card_add,hh]

theorem chain_two_length {d : V n} {ρ : V n →+ G} {i : Fin n} (hi : 0 < d i)
    {s t : Multiset (V n)} (h : chain d ρ 2 s t) : s.card=t.card := by
  induction h with
  | refl => rfl
  | tail h1 h2 ih => exact ih.trans (step_two_length hi h2)

theorem catenary_lower_three {d a : V n} {ρ : V n →+ G} {i j : Fin n}
    (hij : i ≠ j) (hi : 0 < d i) (hj : 0 < d j) (ha : valid d ρ a)
    (hsmall : ∀ k, 2*a k ≤ 3*d k) (L : ℕ) (hL : 0 < L)
    (hLj : L ≤ d j) (hρ : ρ (ray j L)=0) :
    ∃ (v : V n) (s t : Multiset (V n)), valid d ρ v ∧ fact d ρ v s ∧ fact d ρ v t ∧
      s.card=4 ∧ t.card=3 ∧ ¬chain d ρ 2 s t := by
  let s : Multiset (V n) := a ::ₘ a ::ₘ a ::ₘ a ::ₘ 0
  let v := s.sum
  have hai : a i < 2*d i := by have hh := hsmall i; omega
  have haa := atom_of_small ha hai
  have hs : atoms d ρ s := atoms_cons haa (atoms_cons haa (atoms_cons haa (atoms_cons haa (by simp [atoms]))))
  have hsc : s.card=4 := by simp [s]
  have hv : valid d ρ v := sum_valid s hs (by omega)
  have h4 : ∀ k, 4*d k≤v k := long_four_coords hs (by omega)
  obtain ⟨b,c,ha',hb',hc',hform⟩ := anchor_three hij hi hj ha hsmall L hL hLj hρ v hv h4
  let t : Multiset (V n) := a ::ₘ b ::ₘ c ::ₘ 0
  have ht : fact d ρ v t := ⟨atoms_cons ha' (atoms_cons hb' (atoms_cons hc' (by simp [atoms]))),by
    simpa [t,Multiset.sum_cons,add_assoc] using hform⟩
  have htc : t.card=3 := by simp [t]
  refine ⟨v,s,t,hv,⟨hs,rfl⟩,ht,hsc,htc,?_⟩
  intro h
  have he := chain_two_length hi h
  omega

/-- Exact catenary degree three for this general residue-vector monoid:
every nonunit admits a 3-chain between any two atom factorizations, and
a pair of factorizations of one element cannot be 2-connected. -/
theorem exact_three {d a : V n} {ρ : V n →+ G} {i j : Fin n}
    (hij : i ≠ j) (hi : 0 < d i) (hj : 0 < d j) (ha : valid d ρ a)
    (hsmall : ∀ k, 2*a k ≤ 3*d k) (L : ℕ) (hL : 0 < L)
    (hLj : L ≤ d j) (hρ : ρ (ray j L)=0) :
    (∀ v, valid d ρ v → ∀ s t, fact d ρ v s → fact d ρ v t → chain d ρ 3 s t) ∧
    (∃ v s t, valid d ρ v ∧ fact d ρ v s ∧ fact d ρ v t ∧
      s.card=4 ∧ t.card=3 ∧ ¬chain d ρ 2 s t) :=
  ⟨three_connected hij hi hj ha hsmall L hL hLj hρ,
    catenary_lower_three hij hi hj ha hsmall L hL hLj hρ⟩


def roundedAnchor (d : V n) (L : ℕ) : V n := fun k => L*((d k+L-1)/L)

theorem rounded_bounds (d : V n) (L : ℕ) (hL : 0<L) (k : Fin n) :
    d k ≤ roundedAnchor d L k ∧ roundedAnchor d L k ≤ d k+L-1 := by
  unfold roundedAnchor
  have h := Nat.mod_add_div (d k+L-1) L
  have hm := Nat.mod_lt (d k+L-1) hL
  omega

theorem rounded_valid (d : V n) (ρ : V n →+ G) (L : ℕ) (hL : 0<L)
    (hExp : ∀ g : G, L • g = 0) : valid d ρ (roundedAnchor d L) := by
  refine ⟨fun k => (rounded_bounds d L hL k).1,?_⟩
  have he : roundedAnchor d L = L • (fun k => (d k+L-1)/L : V n) := by
    funext k
    simp [roundedAnchor,nsmul_eq_mul]
  rw [he,map_nsmul,hExp]

/-- Full high-exponent regime on a finite-coordinate additive residue model.
Positive d at two distinct coordinates, arbitrary zero thresholds elsewhere.
The residue group exponent divides L. -/
theorem high_exponent_three (d : V n) (ρ : V n →+ G) {i j : Fin n}
    (hij : i ≠ j) (hi : 0<d i) (hj : 0<d j) (L : ℕ) (hL : 0<L)
    (hExp : ∀ g : G, L • g = 0)
    (hLarge : ∀ k, d k=0 ∨ 2*(L-1)≤d k) :
    (∀ v, valid d ρ v → ∀ s t, fact d ρ v s → fact d ρ v t → chain d ρ 3 s t) ∧
    (∃ v s t, valid d ρ v ∧ fact d ρ v s ∧ fact d ρ v t ∧
      s.card=4 ∧ t.card=3 ∧ ¬chain d ρ 2 s t) := by
  have hs : ∀ k, 2*roundedAnchor d L k≤3*d k := by
    intro k
    rcases hLarge k with h|h
    · rw [h]
      have hb := (rounded_bounds d L hL k).2
      unfold roundedAnchor at hb ⊢
      rw [h,Nat.zero_add] at hb
      have hz : (L-1)/L=0 := Nat.div_eq_of_lt (by omega)
      rw [h,Nat.zero_add,hz,mul_zero]
      simp
    · have hh := (rounded_bounds d L hL k).2
      omega
  have hLj : L≤d j := by
    rcases hLarge j with h|h <;> omega
  have hR : ρ (ray j L)=0 := by
    have he : ray j L = L • ray j 1 := by rw [← ray_mul]; simp
    rw [he,map_nsmul,hExp]
  exact exact_three hij hi hj (rounded_valid d ρ L hL hExp) hs L hL hLj hR


def pureThreshold : V 2 := fun _ => 25

def pureResidue : V 2 →+ ZMod 12 where
  toFun v := (v 0 : ZMod 12) + (v 1 : ZMod 12)
  map_zero' := by simp
  map_add' x y := by simp [Pi.add_apply,Nat.cast_add]; ring

theorem pure_valid (v : V 2) :
    valid pureThreshold pureResidue v ↔ 25≤v 0 ∧ 25≤v 1 ∧ 12∣v 0+v 1 := by
  change (∀ k : Fin 2, 25≤v k) ∧ (v 0 : ZMod 12)+(v 1 : ZMod 12)=0 ↔ _
  rw [← Nat.cast_add,ZMod.natCast_zmod_eq_zero_iff_dvd]
  constructor
  · rintro ⟨h,hR⟩
    exact ⟨h 0,h 1,hR⟩
  · rintro ⟨h0,h1,hR⟩
    refine ⟨?_,hR⟩
    intro k
    fin_cases k <;> assumption

theorem pure_atom_characterization (v : V 2) :
    atom pureThreshold pureResidue v ↔
      (25≤v 0 ∧ 25≤v 1 ∧ 12∣v 0+v 1) ∧
      (v 0<50 ∨ v 1<50 ∨ v 0+v 1<120) := by
  constructor
  · intro hv
    refine ⟨pure_valid v |>.mp hv.1,?_⟩
    by_contra! h
    obtain ⟨hx,hy,hs⟩ := h
    let a : V 2 := fun k => if k=0 then min 35 (v 0-25) else 60-min 35 (v 0-25)
    have h0 : a 0 = min 35 (v 0-25) := by simp [a]
    have h1 : a 1 = 60-min 35 (v 0-25) := by simp [a]
    have ha : valid pureThreshold pureResidue a := by
      rw [pure_valid,h0,h1]
      refine ⟨by omega,by omega,?_⟩
      have he : min 35 (v 0-25)+(60-min 35 (v 0-25))=60 := by omega
      rw [he]; decide
    have hr : ∀ k, pureThreshold k+a k≤v k := by
      intro k
      fin_cases k
      · change 25+a 0≤v 0; rw [h0]; omega
      · change 25+a 1≤v 1; rw [h1]; omega
    let b := v-a
    have hb := valid_sub hv.1 ha hr
    have he : a+b=v := by
      funext k
      change a k+(v k-a k)=v k
      have hk := hr k
      change 25+a k≤v k at hk
      omega
    exact hv.2 a b ha hb he
  · rintro ⟨hv,hsmall⟩
    refine ⟨(pure_valid v).mpr hv,?_⟩
    intro a b ha hb h
    obtain ⟨ha0,ha1,haR⟩ := (pure_valid a).mp ha
    obtain ⟨hb0,hb1,hbR⟩ := (pure_valid b).mp hb
    have ha60 : 60≤a 0+a 1 := by omega
    have hb60 : 60≤b 0+b 1 := by omega
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    change a 0+b 0=v 0 at h0
    change a 1+b 1=v 1 at h1
    omega

theorem pure_catenary_three :
    (∀ v, valid pureThreshold pureResidue v → ∀ s t, fact pureThreshold pureResidue v s →
      fact pureThreshold pureResidue v t → chain pureThreshold pureResidue 3 s t) ∧
    (∃ v s t, valid pureThreshold pureResidue v ∧ fact pureThreshold pureResidue v s ∧
      fact pureThreshold pureResidue v t ∧ s.card=4 ∧ t.card=3 ∧
      ¬chain pureThreshold pureResidue 2 s t) := by
  apply high_exponent_three pureThreshold pureResidue (i:=0) (j:=1) (by decide) (by decide) (by decide) 12 (by decide)
  · intro g
    rw [nsmul_eq_mul]
    rw [ZMod.natCast_self 12,zero_mul]
  · intro k
    right
    change 22≤25
    decide

def zetaEligible (k l : ℕ) : Prop := 1≤k ∧ 1≤l ∧ valid pureThreshold pureResidue (fun i => if i=0 then 25*k else 25*l)

theorem zeta_eligible_iff (k l : ℕ) : zetaEligible k l ↔ 1≤k ∧ 1≤l ∧ 12∣k+l := by
  unfold zetaEligible
  rw [pure_valid]
  simp only [if_pos (show (0:Fin 2)=0 by rfl),show (1:Fin 2)≠0 by decide,if_false,if_true]
  constructor
  · rintro ⟨hk,hl,h25k,h25l,hdiv⟩
    exact ⟨hk,hl,by omega⟩
  · rintro ⟨hk,hl,hdiv⟩
    exact ⟨hk,hl,by omega,by omega,by omega⟩

theorem zeta_six : (∀ k l, zetaEligible k l → 6≤max k l) ∧
    zetaEligible 6 6 ∧ (∀ k l, zetaEligible k l → max k l = 6 → k=6 ∧ l=6) := by
  refine ⟨?_,?_,?_⟩
  · intro k l h
    obtain ⟨hk,hl,hd⟩ := (zeta_eligible_iff k l).mp h
    omega
  · rw [zeta_eligible_iff]; decide
  · intro k l h hm
    obtain ⟨hk,hl,hd⟩ := (zeta_eligible_iff k l).mp h
    omega

def integerD : ℕ := 2^25 * 41^25
def integerB : ℕ := 13*integerD
def integerA : ℕ := 10*integerD

theorem concrete_modulus :
    Nat.Prime 2 ∧ Nat.Prime 41 ∧ Nat.Prime 13 ∧
    1 ≤ integerA ∧ integerA ≤ integerB ∧
    integerA.gcd integerB=integerD ∧ integerA*integerA % integerB = integerA ∧
    integerD % 13 = 4 ∧ integerA % 13=1 ∧
    (2^12:ℕ)%13=1 ∧ (∀ k ∈ Finset.range 12, k≠0 → (2^k:ℕ)%13≠1) := by
  refine ⟨by decide,by decide,by decide,by decide,by decide,?_,by decide,by decide,by decide,by decide,by decide⟩
  unfold integerA integerB
  rw [Nat.gcd_mul_right]
  decide


theorem concrete_order : orderOf (2:ZMod 13)=12 := by
  have hpow : (2:ZMod 13)^12=1 := by decide
  have hd := orderOf_dvd_of_pow_eq_one hpow
  have hle : orderOf (2:ZMod 13)≤12 := Nat.le_of_dvd (by decide) hd
  have hp : 0<orderOf (2:ZMod 13) := by
    by_contra! h
    have hz : orderOf (2:ZMod 13)=0 := by omega
    rw [hz] at hd
    simp at hd
  by_contra he
  have hlt : orderOf (2:ZMod 13)<12 := by omega
  have hb : ∀ k ∈ Finset.range 12, k≠0 → (2:ZMod 13)^k≠1 := by decide
  exact hb _ (mem_range.mpr hlt) (by omega) (pow_orderOf_eq_one _)

theorem pure_actual_residue (x y : ℕ) :
    (2^x*41^y:ℕ)%13=1 ↔ 12∣x+y := by
  have h : (41:ZMod 13)=(2:ZMod 13) := by decide
  have he : ((2^x*41^y:ℕ):ZMod 13) = (2:ZMod 13)^(x+y) := by
    push_cast
    rw [h,pow_add]
  have hc := ZMod.natCast_eq_natCast_iff' (2^x*41^y) 1 13
  simp only [Nat.cast_one,show 1%13=1 by decide] at hc
  rw [he] at hc
  rw [← hc,← orderOf_dvd_iff_pow_eq_one,concrete_order]

def pureVec (x y : ℕ) : V 2 := fun i => if i=0 then x else y

theorem pureVec_eval (x y : ℕ) : pureVec x y 0=x ∧ pureVec x y 1=y := by
  simp [pureVec,show (1:Fin 2)≠0 by decide]

theorem pure_factor_witness :
    let a := pureVec 25 35
    let b := pureVec 25 71
    let c := pureVec 50 34
    let s : Multiset (V 2) := a ::ₘ a ::ₘ a ::ₘ a ::ₘ 0
    let t : Multiset (V 2) := a ::ₘ b ::ₘ c ::ₘ 0
    fact pureThreshold pureResidue (pureVec 100 140) s ∧
    fact pureThreshold pureResidue (pureVec 100 140) t ∧
    ¬chain pureThreshold pureResidue 2 s t := by
  dsimp only
  have ha : atom pureThreshold pureResidue (pureVec 25 35) := by
    rw [pure_atom_characterization]; decide
  have hb : atom pureThreshold pureResidue (pureVec 25 71) := by
    rw [pure_atom_characterization]; decide
  have hc : atom pureThreshold pureResidue (pureVec 50 34) := by
    rw [pure_atom_characterization]; decide
  refine ⟨⟨atoms_cons ha (atoms_cons ha (atoms_cons ha (atoms_cons ha (by simp [atoms])))),?_⟩,
    ⟨atoms_cons ha (atoms_cons hb (atoms_cons hc (by simp [atoms]))),?_⟩,?_⟩
  · simp only [Multiset.sum_cons,Multiset.sum_zero]
    funext k; fin_cases k <;> decide
  · simp only [Multiset.sum_cons,Multiset.sum_zero]
    funext k; fin_cases k <;> decide
  · intro h
    have he := chain_two_length (i:=0) (show 0<pureThreshold 0 by decide) h
    simp at he

end
end ACM
