import Prism

namespace OCTLower
open Finset
open scoped BigOperators

theorem neq_not (a b : Bool) (h : a≠b) : b = !a := by cases a <;> cases b <;> simp_all

theorem color_path (f : ℕ→Bool) (a n : ℕ)
    (h : ∀ q, a≤q → q<a+n → f q ≠ f (q+1)) :
    f (a+n) = if n%2=0 then f a else !(f a) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hp := ih (fun q hq hq' => h q hq (by omega))
    have hlast := neq_not _ _ (h (a+n) (by omega) (by omega))
    rw [Nat.add_succ,hlast,hp]
    by_cases hn : n%2=0
    · have hh : (n+1)%2≠0 := by omega
      simp [hn,hh]
    · have hh : (n+1)%2=0 := by omega
      simp [hn,hh]

def ringNat {r t : ℕ} (c : Vertex r t→Bool) (j : Fin t) (l : Bool) (q : ℕ) : Bool :=
  if h : q<M r then c (ring j l ⟨q,h⟩) else false

theorem ring_path {r t : ℕ} (D : Finset (Vertex r t)) (c : Vertex r t→Bool)
    (hc : ∀ x y, Adj x y → x∉D → y∉D → c x≠c y)
    (j : Fin t) (l : Bool) (a n : ℕ) (hb : a+n<M r)
    (hkeep : ∀ (q : ℕ) (_hlo : a≤q) (_hhi : q≤a+n), ring j l (⟨q,by omega⟩ : Fin (M r)) ∉ D) :
    c (ring j l ⟨a+n,hb⟩) = if n%2=0 then c (ring j l ⟨a,by omega⟩) else !(c (ring j l ⟨a,by omega⟩)) := by
  have hpath := color_path (ringNat c j l) a n (by
    intro q hlo hhi
    have hq : q<M r := by omega
    have hq' : q+1<M r := by omega
    simp only [ringNat,dif_pos hq,dif_pos hq']
    apply hc
    · exact ring_adj j l _ _ (Or.inl rfl)
    · exact hkeep q hlo (by omega)
    · exact hkeep (q+1) (by omega) (by omega))
  simpa [ringNat,hb,show a<M r by omega] using hpath

theorem ring_hit {r t : ℕ} (D : Finset (Vertex r t)) (hD : IsOCT D)
    (j : Fin t) (l : Bool) : ∃ i : Fin (M r), ring j l i∈D := by
  classical
  obtain ⟨c,hc⟩ := hD
  by_contra h
  push Not at h
  have hpath := ring_path D c hc j l 0 (2*r) (by unfold M; omega) (fun q _ _ => h _)
  have hwrap : c (ring j l (⟨2*r,by unfold M; omega⟩ : Fin (M r))) ≠ c (ring j l 0) :=
    hc _ _ (ring_adj j l _ _ (by exact Or.inr (Or.inr (Or.inr ⟨rfl,rfl⟩)))) (h _) (h _)
  simp only [Nat.zero_add,show (2*r)%2=0 by omega,if_true] at hpath
  exact hwrap hpath

theorem minimum_lower {r t : ℕ} (D : Finset (Vertex r t)) (hD : IsOCT D) : 2*t≤D.card := by
  classical
  let f : Fin t × Bool → Vertex r t := fun q => ring q.1 q.2 (Classical.choose (ring_hit D hD q.1 q.2))
  have hf (q : Fin t × Bool) : f q∈D := Classical.choose_spec (ring_hit D hD q.1 q.2)
  have hi : Function.Injective f := by
    intro q q' h
    obtain ⟨j,l⟩ := q
    obtain ⟨j',l'⟩ := q'
    simp [f,ring] at h
    exact Prod.ext h.1 h.2.1
  have hs : univ.image f ⊆ D := by
    intro y hy
    obtain ⟨q,_,rfl⟩ := mem_image.mp hy
    exact hf q
  have hh := card_le_card hs
  rw [card_image_of_injective _ hi,card_univ,Fintype.card_prod,Fintype.card_fin,Fintype.card_bool] at hh
  omega

theorem target_minimum {r t : ℕ} (a : Fin t→Fin r) :
    IsOCT (target a) ∧ (target a).card=2*t ∧ ∀ D : Finset (Vertex r t), IsOCT D → (target a).card≤D.card := by
  refine ⟨aligned_oct a,target_card a,?_⟩
  intro D hD
  rw [target_card]
  exact minimum_lower D hD

theorem mixed_ordered {r t : ℕ} (_rpos : 2≤r) (D : Finset (Vertex r t)) (j : Fin t)
    (l : Bool) (u v : Fin r) (huv : u<v)
    (htop : ∀ i : Fin (M r), i≠targetCol u → ring j l i∉D)
    (hbot : ∀ i : Fin (M r), i≠targetCol v → ring j (!l) i∉D) :
    ¬ IsOCT D := by
  intro hD
  obtain ⟨c,hc⟩ := hD
  let a := 2*u.val+1
  let b := 2*v.val+1
  have hu := u.isLt
  have hv := v.isLt
  have hval : u.val<v.val := huv
  have hab : a<b := by dsimp [a,b]; omega
  have ha : a<M r := by unfold M; dsimp [a]; omega
  have hb : b<M r := by unfold M; dsimp [b]; omega
  have hb' : b≤2*r := by dsimp [b]; omega
  have htop_path := ring_path D c hc j l a (b-a) (by omega) (by
    intro q hq hq'
    apply htop
    intro he
    have hh := congrArg Fin.val he
    simp [targetCol] at hh
    dsimp [a] at hq
    omega)
  have htop_eq : c (ring j l ⟨b,hb⟩)=c (ring j l ⟨a,ha⟩) := by
    have hp : (b-a)%2=0 := by dsimp [a,b]; omega
    have hidx : a+(b-a)=b := by omega
    simp only [hp,if_true] at htop_path
    convert htop_path using 3; apply Fin.ext; change b = a+(b-a); omega
  have hbot_path1 := ring_path D c hc j (!l) b (2*r-b) (by unfold M; omega) (by
    intro q hq hq'
    apply hbot
    intro he
    have hh := congrArg Fin.val he
    simp [targetCol] at hh
    dsimp [b] at hq
    omega)
  have hbot_path2 := ring_path D c hc j (!l) 0 a (by simpa using ha) (by
    intro q hq hq'
    apply hbot
    intro he
    have hh := congrArg Fin.val he
    simp [targetCol] at hh
    dsimp [a] at hq'
    omega)
  have hp1 : (2*r-b)%2=1 := by dsimp [b]; omega
  have hp2 : a%2=1 := by dsimp [a]; omega
  have hbot1 : c (ring j (!l) ⟨2*r,by unfold M; omega⟩) = !(c (ring j (!l) ⟨b,hb⟩)) := by
    simp only [show (2*r-b)%2≠0 by omega,if_false] at hbot_path1
    convert hbot_path1 using 3; apply Fin.ext; change 2*r = b+(2*r-b); omega
  have hbot2 : c (ring j (!l) ⟨a,ha⟩)= !(c (ring j (!l) 0)) := by
    simpa [show a%2≠0 by omega] using hbot_path2
  have hwrap : c (ring j (!l) ⟨2*r,by unfold M; omega⟩) ≠ c (ring j (!l) 0) := by
    apply hc
    · exact ring_adj j (!l) _ _ (Or.inr (Or.inr (Or.inr ⟨rfl,rfl⟩)))
    · apply hbot
      intro he; have hh := congrArg Fin.val he; simp [targetCol] at hh; omega
    · apply hbot
      intro he; have hh := congrArg Fin.val he; simp [targetCol] at hh; omega
  have hra : c (ring j l ⟨a,ha⟩) ≠ c (ring j (!l) ⟨a,ha⟩) := by
    apply hc
    · cases l
      · exact rung_adj j _ (by dsimp [a]; omega)
      · exact adj_symm _ _ (rung_adj j _ (by dsimp [a]; omega))
    · apply htop; intro he; have hh := congrArg Fin.val he; simp [targetCol] at hh; dsimp [a] at hh; omega
    · apply hbot; intro he; have hh := congrArg Fin.val he; simp [targetCol] at hh; dsimp [a] at hh; omega
  have hrb : c (ring j l ⟨b,hb⟩) ≠ c (ring j (!l) ⟨b,hb⟩) := by
    apply hc
    · cases l
      · exact rung_adj j _ (by dsimp [b]; omega)
      · exact adj_symm _ _ (rung_adj j _ (by dsimp [b]; omega))
    · apply htop; intro he; have hh := congrArg Fin.val he; simp [targetCol] at hh; dsimp [b] at hh; omega
    · apply hbot; intro he; have hh := congrArg Fin.val he; simp [targetCol] at hh; dsimp [b] at hh; omega
  have hwrap' := neq_not _ _ hwrap
  rw [hbot1,Bool.not_not] at hwrap'
  have hsame : c (ring j (!l) ⟨a,ha⟩)=c (ring j (!l) ⟨b,hb⟩) := by
    rw [neq_not _ _ hra,neq_not _ _ hrb,htop_eq]
  rw [hwrap'] at hbot2
  rw [hbot2] at hsame
  cases c (ring j (!l) ⟨b,hb⟩) <;> simp_all

theorem mixed_obstruction {r t : ℕ} (hr : 2≤r) (D : Finset (Vertex r t)) (j : Fin t)
    (u v : Fin r) (hne : u≠v)
    (htop : ∀ i : Fin (M r), i≠targetCol u → ring j false i∉D)
    (hbot : ∀ i : Fin (M r), i≠targetCol v → ring j true i∉D) :
    ¬ IsOCT D := by
  rcases lt_or_gt_of_ne hne with h|h
  · exact mixed_ordered hr D j false u v h htop hbot
  · exact mixed_ordered hr D j true v u h hbot htop

#print axioms neq_not
#print axioms color_path
#print axioms ringNat
#print axioms ring_path
#print axioms ring_hit
#print axioms minimum_lower
#print axioms target_minimum
#print axioms mixed_ordered
#print axioms mixed_obstruction

end OCTLower
