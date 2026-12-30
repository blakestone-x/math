import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Tactic

open scoped BigOperators
namespace AbelMinimum

variable {n : ℕ} [NeZero n]

def rho (x : ZMod n) := 1-x

omit [NeZero n] in
theorem rho_involutive : Function.Involutive (rho : ZMod n→ZMod n) := by
  intro x
  simp [rho]

def symmetric (T : Finset (ZMod n)) : Prop := ∀ x∈T,rho x∈T

def collision (T : Finset (ZMod n)) : Prop :=
  ∀ a∈T,∀ b∈T,∀ c∈T,∀ d∈T,a≠b→c≠d→a-b=c-d→
    (a=c ∧ b=d) ∨ (c=rho b ∧ d=rho a)

def pairs (T : Finset (ZMod n)) : Finset (ZMod n×ZMod n) :=
  (T×ˢT).filter (fun p=>p.1≠p.2)

def flip (p : ZMod n×ZMod n) := (rho p.2,rho p.1)

omit [NeZero n] in
theorem flip_involutive : Function.Involutive (flip : ZMod n×ZMod n→_) := by
  rintro ⟨a,b⟩
  simp [flip,rho]

omit [NeZero n] in
theorem flip_mem (T : Finset (ZMod n)) (h : symmetric T) {p : ZMod n×ZMod n}
    (hp : p∈pairs T) : flip p∈pairs T := by
  obtain ⟨hp,hn⟩ := Finset.mem_filter.mp hp
  obtain ⟨ha,hb⟩ := Finset.mem_product.mp hp
  refine Finset.mem_filter.mpr ⟨Finset.mem_product.mpr ⟨h _ hb,h _ ha⟩,?_⟩
  intro he
  exact hn ((rho_involutive.injective he).symm)

omit [NeZero n] in
theorem pair_card (T : Finset (ZMod n)) : (pairs T).card=T.card*(T.card-1) := by
  classical
  let D := (T×ˢT).filter (fun p=>p.1=p.2)
  have hsum := Finset.card_filter_add_card_filter_not (s:=T×ˢT) (fun p=>p.1=p.2)
  have hd : D=T.image (fun x=>(x,x)) := by
    ext p
    rcases p with ⟨a,b⟩
    simp [D]
    aesop
  have hc : D.card=T.card := by
    rw [hd,Finset.card_image_of_injective]
    exact fun _ _ h=>congrArg Prod.fst h
  change D.card+(pairs T).card=(T×ˢT).card at hsum
  rw [hc,Finset.card_product] at hsum
  calc
    _ = T.card*T.card-T.card := by omega
    _ = _ := by rw [Nat.mul_sub_left_distrib]; simp

def fixed (T : Finset (ZMod n)) : Finset (ZMod n) :=
  T.filter (fun x=>rho x=x)

def fixedPairs (T : Finset (ZMod n)) : Finset (ZMod n×ZMod n) :=
  (pairs T).filter (fun p=>flip p=p)

omit [NeZero n] in
theorem fixed_pair_card (T : Finset (ZMod n)) (h : symmetric T) :
    (fixedPairs T).card=T.card-(fixed T).card := by
  classical
  let U := T.filter (fun x=>rho x≠x)
  have he : fixedPairs T=U.image (fun x=>(x,rho x)) := by
    ext p
    rcases p with ⟨a,b⟩
    simp only [fixedPairs,pairs,Finset.mem_filter,Finset.mem_product,flip,Prod.mk.injEq,
      Finset.mem_image,U]
    constructor
    · rintro ⟨⟨⟨ha,hb⟩,hn⟩,he1,he2⟩
      exact ⟨a,⟨ha,fun he=>hn (he.symm.trans he2)⟩,rfl,he2⟩
    · rintro ⟨x,⟨hx,hn⟩,rfl,he⟩
      subst b
      exact ⟨⟨⟨hx,h _ hx⟩,Ne.symm hn⟩,rho_involutive x,rfl⟩
  rw [he,Finset.card_image_of_injective]
  · have hh := Finset.card_filter_add_card_filter_not (s:=T) (fun x=>rho x=x)
    change (fixed T).card+U.card=T.card at hh
    omega
  · exact fun _ _ he=>congrArg Prod.fst he

-- Pair-difference orbit count via a canonical finite ordering.
theorem difference_image_bound (T : Finset (ZMod n)) (hs : symmetric T) (hc : collision T) :
    T.card*T.card-(fixed T).card≤2*((pairs T).image (fun p=>p.1-p.2)).card := by
  classical
  let P := pairs T
  let F := fixedPairs T
  let ord := Fintype.equivFin (ZMod n×ZMod n)
  let A := P.filter (fun p=>ord p<ord (flip p))
  let B := P.filter (fun p=>ord (flip p)<ord p)
  let R := P.filter (fun p=>ord p≤ord (flip p))
  have hab : A.image flip=B := by
    ext p
    simp only [A,B,Finset.mem_image,Finset.mem_filter]
    constructor
    · rintro ⟨q,⟨hq,hlt⟩,rfl⟩
      exact ⟨flip_mem T hs hq,by simpa only [flip_involutive q] using hlt⟩
    · rintro ⟨hp,hlt⟩
      exact ⟨flip p,⟨flip_mem T hs hp,by simpa only [flip_involutive p] using hlt⟩,flip_involutive p⟩
  have hAB : A.card=B.card := by
    rw [←hab,Finset.card_image_of_injective _ flip_involutive.injective]
  have hPart : R.card+B.card=P.card := by
    have hh := Finset.card_filter_add_card_filter_not (s:=P) (fun p=>ord p≤ord (flip p))
    simpa [R,B,not_le] using hh
  have hR : R.card=A.card+F.card := by
    have he : A∪F=R := by
      ext p
      simp only [A,F,R,fixedPairs,Finset.mem_union,Finset.mem_filter]
      change (p∈P ∧ ord p<ord (flip p) ∨ p∈P ∧ flip p=p) ↔ p∈P ∧ ord p≤ord (flip p)
      constructor
      · rintro (⟨hp,hl⟩|⟨hp,he⟩)
        · exact ⟨hp,hl.le⟩
        · exact ⟨hp,by rw [he]⟩
      · rintro ⟨hp,hl⟩
        rcases lt_or_eq_of_le hl with h|h
        · exact Or.inl ⟨hp,h⟩
        · exact Or.inr ⟨hp,(ord.injective h).symm⟩
    have hd : Disjoint A F := by
      apply Finset.disjoint_left.mpr
      intro p hp hF
      have hlt := (Finset.mem_filter.mp hp).2
      have he := (Finset.mem_filter.mp hF).2
      change flip p=p at he
      rw [he] at hlt
      exact lt_irrefl _ hlt
    rw [←he,Finset.card_union_of_disjoint hd]
  have hi : Set.InjOn (fun p : ZMod n×ZMod n=>p.1-p.2) (↑R : Set _) := by
    intro p hp q hq he
    change p∈R at hp
    change q∈R at hq
    obtain ⟨hp,hple⟩ := Finset.mem_filter.mp hp
    obtain ⟨hq,hqle⟩ := Finset.mem_filter.mp hq
    obtain ⟨hp,hpn⟩ := Finset.mem_filter.mp hp
    obtain ⟨hq,hqn⟩ := Finset.mem_filter.mp hq
    obtain ⟨hpa,hpb⟩ := Finset.mem_product.mp hp
    obtain ⟨hqa,hqb⟩ := Finset.mem_product.mp hq
    rcases hc _ hpa _ hpb _ hqa _ hqb hpn hqn he with ⟨h1,h2⟩|⟨h1,h2⟩
    · exact Prod.ext h1 h2
    · have hflip : q=flip p := Prod.ext h1 h2
      subst q
      rw [flip_involutive p] at hqle
      exact ord.injective (le_antisymm hple hqle)
  have hsub : R.image (fun p=>p.1-p.2) ⊆ (pairs T).image (fun p=>p.1-p.2) := by
    intro x hx
    obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp hx
    exact Finset.mem_image.mpr ⟨p,(Finset.mem_filter.mp hp).1,rfl⟩
  have hh := Finset.card_le_card hsub
  rw [Finset.card_image_of_injOn hi] at hh
  have hP := pair_card T
  have hF := fixed_pair_card T hs
  change P.card=T.card*(T.card-1) at hP
  change F.card=T.card-(fixed T).card at hF
  have hfs : (fixed T).card≤T.card := Finset.card_filter_le _ _
  rw [Nat.mul_sub_left_distrib] at hP
  simp only [Nat.mul_one] at hP
  have hm : T.card≤T.card*T.card := by
    cases ht : T.card with
    | zero => simp
    | succ k => nlinarith
  omega

theorem difference_bound (T : Finset (ZMod n)) (hs : symmetric T) (hc : collision T) :
    T.card*T.card-(fixed T).card≤2*(n-1) := by
  classical
  have hsub : (pairs T).image (fun p=>p.1-p.2) ⊆ (Finset.univ : Finset (ZMod n)).erase 0 := by
    intro x hx
    obtain ⟨p,hp,rfl⟩ := Finset.mem_image.mp hx
    exact Finset.mem_erase.mpr ⟨sub_ne_zero.mpr (Finset.mem_filter.mp hp).2,Finset.mem_univ _⟩
  have hh := Finset.card_le_card hsub
  rw [Finset.card_erase_of_mem (Finset.mem_univ _),Finset.card_univ,ZMod.card] at hh
  exact (difference_image_bound T hs hc).trans (Nat.mul_le_mul_left _ hh)


end AbelMinimum

#print axioms AbelMinimum.rho_involutive
#print axioms AbelMinimum.flip_involutive
#print axioms AbelMinimum.flip_mem
#print axioms AbelMinimum.pair_card
#print axioms AbelMinimum.fixed_pair_card
#print axioms AbelMinimum.difference_image_bound
#print axioms AbelMinimum.difference_bound
