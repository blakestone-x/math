import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic
namespace Mitchell

abbrev Word := List ℕ

def join (A B : Finset Word) : Finset Word := (A ×ˢ B).image fun p => p.1 ++ p.2

theorem mem_join {A B : Finset Word} {w : Word} :
    w ∈ join A B ↔ ∃ u ∈ A, ∃ v ∈ B, u++v=w := by
  simp [join,Finset.mem_image,Finset.mem_product]
  constructor
  · rintro ⟨a,b,⟨ha,hb⟩,h⟩; exact ⟨a,ha,b,hb,h⟩
  · rintro ⟨a,ha,b,hb,h⟩; exact ⟨a,b,⟨ha,hb⟩,h⟩

def expand (F : ℕ → Finset Word) : Word → Finset Word
  | [] => {[]}
  | a::w => join (F a) (expand F w)

theorem join_card (A B : Finset Word) (l : ℕ)
    (h : ∀ w ∈ A, w.length=l) : (join A B).card=A.card*B.card := by
  rw [join,Finset.card_image_iff.mpr,Finset.card_product]
  intro p hp q hq he
  have hp' := (Finset.mem_product.mp hp).1
  have hq' := (Finset.mem_product.mp hq).1
  have hh := List.append_inj he ((h _ hp').trans (h _ hq').symm)
  exact Prod.ext hh.1 hh.2

theorem expand_card (F : ℕ → Finset Word) (l : ℕ)
    (h : ∀ a w, w ∈ F a → w.length=l) (u : Word) :
    (expand F u).card = (u.map (fun a => (F a).card)).prod := by
  induction u with
  | nil => simp [expand]
  | cons a u ih => simp only [expand,List.map_cons,List.prod_cons]; rw [join_card _ _ l (h a),ih]

theorem expand_length (F : ℕ → Finset Word) (l : ℕ)
    (h : ∀ a w, w ∈ F a → w.length=l) (u w : Word) (hw : w ∈ expand F u) :
    w.length=u.length*l := by
  induction u generalizing w with
  | nil => simpa [expand] using hw
  | cons a u ih =>
    rcases mem_join.mp hw with ⟨v,hv,z,hz,rfl⟩
    simp [List.length_append,h a v hv,ih z hz,Nat.succ_mul,Nat.add_comm]

theorem expand_nonempty (F : ℕ → Finset Word) (h : ∀ a, (F a).Nonempty)
    (u : Word) : (expand F u).Nonempty := by
  induction u with
  | nil => exact ⟨[],by simp [expand]⟩
  | cons a u ih =>
    obtain ⟨v,hv⟩ := h a; obtain ⟨z,hz⟩ := ih
    exact ⟨v++z,mem_join.mpr ⟨v,hv,z,hz,rfl⟩⟩

theorem join_assoc (A B C : Finset Word) : join (join A B) C = join A (join B C) := by
  ext w
  constructor
  · intro hw
    rcases mem_join.mp hw with ⟨u,hu,v,hv,rfl⟩
    rcases mem_join.mp hu with ⟨x,hx,y,hy,rfl⟩
    exact mem_join.mpr ⟨x,hx,y++v,mem_join.mpr ⟨y,hy,v,hv,rfl⟩,by simp⟩
  · intro hw
    rcases mem_join.mp hw with ⟨u,hu,v,hv,rfl⟩
    rcases mem_join.mp hv with ⟨x,hx,y,hy,rfl⟩
    exact mem_join.mpr ⟨u++x,mem_join.mpr ⟨u,hu,x,hx,rfl⟩,y,hy,by simp⟩

theorem join_emptyWord (A : Finset Word) : join A {[]} = A := by
  ext w; simp [mem_join]

theorem emptyWord_join (A : Finset Word) : join {[]} A = A := by
  ext w; simp [mem_join]

theorem expand_append (F : ℕ → Finset Word) (u v : Word) :
    expand F (u++v)=join (expand F u) (expand F v) := by
  induction u with
  | nil => simp [expand,emptyWord_join]
  | cons a u ih => simp [expand,ih,join_assoc]

theorem expand_singleton (F : ℕ → Finset Word) (a : ℕ) : expand F [a] = F a := by
  simp [expand,join_emptyWord]

theorem expand_replicate_single (F : ℕ → Finset Word) (a n : ℕ) (v : Word)
    (h : F a={v}) : expand F (List.replicate n a) = {List.flatten (List.replicate n v)} := by
  induction n with
  | zero => simp [expand]
  | succ n ih =>
    rw [List.replicate_succ,expand,h,ih]
    ext w; simp [mem_join,List.replicate_succ,eq_comm]

theorem flatten_replicate_constant (n l a : ℕ) :
    List.flatten (List.replicate n (List.replicate l a)) = List.replicate (n*l) a := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp [List.replicate_succ,ih,Nat.succ_mul,Nat.add_comm]

structure Params where
  k : ℕ
  r : ℕ
  S : Finset ℕ
  t : ℕ → ℕ
  hk : 2≤k
  hr : 2≤r
  hS : ∀ j ∈ S, j<k
  hs : 2≤S.card
  ht : ∀ i, 1≤t i ∧ t i≤k-1

def posWord (k j : ℕ) : Word := List.replicate j 0 ++ [1] ++ List.replicate (k-1-j) 0

def rule (P : Params) (a : ℕ) : Finset Word :=
  if a=0 then {List.replicate P.k 0}
  else if a=1 then P.S.image (posWord P.k)
  else if a=P.r+1 then {0::P.r::List.replicate (P.k-2) 0}
  else {a::List.replicate (P.t a) (a-1) ++ List.replicate (P.k-1-P.t a) 0}

theorem rule_zero (P : Params) : rule P 0 = {List.replicate P.k 0} := by simp [rule]

theorem rule_one (P : Params) : rule P 1 = P.S.image (posWord P.k) := by simp [rule]

theorem rule_d (P : Params) : rule P (P.r+1) = {0::P.r::List.replicate (P.k-2) 0} := by
  have hr := P.hr
  simp [rule,show P.r≠0 by omega]

theorem rule_level (P : Params) (a : ℕ) (ha : 2≤a) (hr : a≤P.r) :
    rule P a = {a::List.replicate (P.t a) (a-1) ++ List.replicate (P.k-1-P.t a) 0} := by
  simp [rule,show a≠0 by omega,show a≠1 by omega,show a≠P.r+1 by omega]

theorem posWord_length (P : Params) (j : ℕ) (hj : j∈P.S) :
    (posWord P.k j).length=P.k := by
  have hh := P.hS j hj
  simp [posWord]; omega

theorem rule_length (P : Params) (a : ℕ) (w : Word) (hw : w ∈ rule P a) : w.length=P.k := by
  unfold rule at hw
  split at hw
  · simp only [Finset.mem_singleton] at hw; subst w; simp
  · split at hw
    · rcases Finset.mem_image.mp hw with ⟨j,hj,rfl⟩
      exact posWord_length P j hj
    · split at hw
      · simp only [Finset.mem_singleton] at hw; subst w
        simp; have := P.hk; omega
      · simp only [Finset.mem_singleton] at hw; subst w
        simp; have hh := (P.ht a).2; have hk := P.hk; omega

theorem rule_nonempty (P : Params) (a : ℕ) : (rule P a).Nonempty := by
  unfold rule
  split
  · simp
  · split
    · have hh : P.S.Nonempty := Finset.card_pos.mp (by have := P.hs; omega)
      exact hh.image _
    · split <;> simp

def words (P : Params) : ℕ → ℕ → Finset Word
  | 0,a => {[a]}
  | m+1,a => (rule P a).biUnion (expand (words P m))

theorem words_length (P : Params) (m a : ℕ) (w : Word) (hw : w ∈ words P m a) :
    w.length=P.k^m := by
  induction m generalizing a w with
  | zero => simp [words] at hw; subst w; simp
  | succ m ih =>
    rcases Finset.mem_biUnion.mp hw with ⟨u,hu,hw⟩
    rw [expand_length _ _ ih u w hw,rule_length P a u hu,pow_succ,Nat.mul_comm]

theorem words_nonempty (P : Params) (m a : ℕ) : (words P m a).Nonempty := by
  induction m generalizing a with
  | zero => exact ⟨[a],by simp [words]⟩
  | succ m ih =>
    obtain ⟨u,hu⟩ := rule_nonempty P a
    obtain ⟨w,hw⟩ := expand_nonempty (words P m) ih u
    exact ⟨w,Finset.mem_biUnion.mpr ⟨u,hu,hw⟩⟩

theorem words_zero (P : Params) (m : ℕ) : words P m 0 = {List.replicate (P.k^m) 0} := by
  induction m with
  | zero => simp [words]
  | succ m ih =>
    rw [words,rule_zero,Finset.singleton_biUnion,expand_replicate_single _ _ _ _ ih,
      flatten_replicate_constant,pow_succ,Nat.mul_comm]

end Mitchell

#print axioms Mitchell.mem_join
#print axioms Mitchell.join_card
#print axioms Mitchell.expand_card
#print axioms Mitchell.expand_length
#print axioms Mitchell.expand_nonempty
#print axioms Mitchell.join_assoc
#print axioms Mitchell.join_emptyWord
#print axioms Mitchell.emptyWord_join
#print axioms Mitchell.expand_append
#print axioms Mitchell.expand_singleton
#print axioms Mitchell.expand_replicate_single
#print axioms Mitchell.flatten_replicate_constant
#print axioms Mitchell.rule_zero
#print axioms Mitchell.rule_one
#print axioms Mitchell.rule_d
#print axioms Mitchell.rule_level
#print axioms Mitchell.posWord_length
#print axioms Mitchell.rule_length
#print axioms Mitchell.rule_nonempty
#print axioms Mitchell.words_length
#print axioms Mitchell.words_nonempty
#print axioms Mitchell.words_zero
