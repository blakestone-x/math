import Mathlib.Tactic
namespace IncidenceCubesFormal
variable {P R : Type*} [DecidableEq P] [CommRing R]

def delta (a b : P) : R := if a=b then 1 else 0

def tensor : List P → List P → R
  | [],[] => 1
  | a::as,b::bs => delta a b * tensor as bs
  | _,_ => 0

def cube (x : P) : List P → List Bool → List P → R
  | [],[],[] => 1
  | _a::as,false::ms,b::bs => delta x b * cube x as ms bs
  | a::as,true::ms,b::bs => (delta a b - delta x b)*cube a as ms bs
  | _,_,_ => 0

def masks : ℕ → List (List Bool)
  | 0 => [[]]
  | n+1 => ((masks n).map (false::·)) ++ ((masks n).map (true::·))

omit [DecidableEq P] in
theorem sum_map_mul {A : Type*} (l : List A) (f : A → R) (r : R) :
    (l.map (fun x => r * f x)).sum = r*(l.map f).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [List.map_cons,List.sum_cons,ih,mul_add]

theorem full_cube_expansion (a b : List P) (x : P) :
    ((masks a.length).map (fun m => cube (R:=R) x a m b)).sum = tensor a b := by
  induction a generalizing b x with
  | nil => cases b <;> simp [masks,cube,tensor]
  | cons v a ih =>
    cases b with
    | nil =>
      simp only [masks,List.map_append,List.sum_append,List.map_map]
      simp [cube,tensor,Function.comp_def]
    | cons w b =>
      simp only [masks,List.map_append,List.sum_append,List.map_map,tensor]
      change ((masks a.length).map (fun m => delta x w * cube x a m b)).sum +
        ((masks a.length).map (fun m => (delta v w-delta x w)*cube v a m b)).sum = _
      rw [sum_map_mul,sum_map_mul,ih b x,ih b v]
      ring

section Poset
variable [PartialOrder P]

def nominal (x : P) : List P → List Bool → List P
  | _a::as,false::ms => x::nominal x as ms
  | a::as,true::ms => a::nominal a as ms
  | _,_ => []

def valid (x : P) : List P → List Bool → Prop
  | [],[] => True
  | _a::as,false::ms => valid x as ms
  | a::as,true::ms => x<a ∧ valid a as ms
  | _,_ => False

def sortedFrom (x : P) : List P → Prop
  | [] => True
  | a::as => x≤a ∧ sortedFrom a as

omit [DecidableEq P] in
theorem sortedFrom_mono {x y : P} (h : x≤y) (a : List P) :
    sortedFrom y a → sortedFrom x a := by
  cases a with
  | nil => simp [sortedFrom]
  | cons a as =>
    intro ha
    exact ⟨h.trans ha.1,ha.2⟩

omit [DecidableEq P] in
theorem valid_nominal_sorted (x : P) (a : List P) (m : List Bool)
    (hv : valid x a m) : sortedFrom x (nominal x a m) := by
  induction a generalizing x m with
  | nil => simp [nominal,sortedFrom]
  | cons a as ih =>
    cases m with
    | nil => exact False.elim hv
    | cons b ms =>
      cases b
      · exact ⟨le_rfl,ih x ms hv⟩
      · exact ⟨hv.1.le,ih a ms hv.2⟩

theorem leading_coeff (x : P) (a : List P) (m : List Bool)
    (hv : valid x a m) : cube (R:=R) x a m (nominal x a m)=1 := by
  induction a generalizing x m with
  | nil =>
    cases m
    · rfl
    · exact False.elim hv
  | cons a as ih =>
    cases m with
    | nil => exact False.elim hv
    | cons b ms =>
      cases b
      · have h := ih x ms hv
        simp only [nominal,cube,delta,if_true,h,one_mul]
      · have h := ih a ms hv.2
        have hne : x≠a := ne_of_lt hv.1
        simp [nominal,cube,delta,hne,h]

theorem cube_support (x : P) (a b : List P) (m : List Bool)
    (hv : valid x a m) (hn : cube (R:=R) x a m b ≠ 0) :
    sortedFrom x b ∧ List.Forall₂ (·≤·) b (nominal x a m) := by
  induction a generalizing x m b with
  | nil =>
    cases m
    · cases b
      · exact ⟨trivial,List.Forall₂.nil⟩
      · exact False.elim (hn rfl)
    · exact False.elim hv
  | cons a as ih =>
    cases m with
    | nil => exact False.elim hv
    | cons k ms =>
      cases b with
      | nil => cases k <;> exact False.elim (hn rfl)
      | cons b bs =>
        cases k
        · have hn' : delta (R:=R) x b * cube x as ms bs ≠ 0 := hn
          have hxb : x=b := by
            by_contra h
            exact hn' (by simp [delta,h])
          subst b
          have htail : cube (R:=R) x as ms bs ≠ 0 := fun h => hn' (by simp [h])
          obtain ⟨hs,hl⟩ := ih x bs ms hv htail
          exact ⟨⟨le_rfl,hs⟩,List.Forall₂.cons le_rfl hl⟩
        · have hn' : (delta (R:=R) a b-delta x b)*cube a as ms bs ≠ 0 := hn
          have hab : b=a ∨ b=x := by
            by_contra h
            push Not at h
            exact hn' (by simp [delta,ne_comm.mp h.1,ne_comm.mp h.2])
          have htail : cube (R:=R) a as ms bs ≠ 0 := fun h => hn' (by simp [h])
          obtain ⟨hs,hl⟩ := ih a bs ms hv.2 htail
          rcases hab with rfl | rfl
          · exact ⟨⟨hv.1.le,hs⟩,List.Forall₂.cons le_rfl hl⟩
          · exact ⟨⟨le_rfl,sortedFrom_mono hv.1.le bs hs⟩,List.Forall₂.cons hv.1.le hl⟩

def ascentMask (x : P) : List P → List Bool
  | [] => []
  | a::as => (decide (a≠x))::ascentMask a as

theorem canonical_valid (x : P) (a : List P) (h : sortedFrom x a) :
    valid x a (ascentMask x a) ∧ nominal x a (ascentMask x a)=a := by
  induction a generalizing x with
  | nil => exact ⟨trivial,rfl⟩
  | cons a as ih =>
    obtain ⟨hv,he⟩ := ih a h.2
    by_cases hxa : a=x
    · subst a
      simpa [ascentMask,valid,nominal] using And.intro hv he
    · have hlt : x<a := lt_of_le_of_ne h.1 (Ne.symm hxa)
      simp [ascentMask,hxa,valid,nominal,hlt,hv,he]

def canon (x : P) (a b : List P) : R := cube x a (ascentMask x a) b

theorem canon_diagonal (x : P) (a : List P) (h : sortedFrom x a) :
    canon (R:=R) x a a = 1 := by
  obtain ⟨hv,he⟩ := canonical_valid x a h
  have hh := leading_coeff (R:=R) x a (ascentMask x a) hv
  simpa [canon,he] using hh

theorem canon_lower (x : P) (a b : List P) (h : sortedFrom x a)
    (hn : canon (R:=R) x a b ≠ 0) : List.Forall₂ (·≤·) b a := by
  obtain ⟨hv,he⟩ := canonical_valid x a h
  have hh := (cube_support x a b (ascentMask x a) hv hn).2
  rwa [he] at hh

theorem cube_to_canon (x : P) (a b : List P) (m : List Bool) (hv : valid x a m) :
    cube (R:=R) x a m b = canon x (nominal x a m) b := by
  induction a generalizing x m b with
  | nil =>
    cases m
    · cases b <;> rfl
    · exact False.elim hv
  | cons a as ih =>
    cases m with
    | nil => exact False.elim hv
    | cons k ms =>
      cases b with
      | nil => cases k <;> simp [canon,nominal,ascentMask,cube]
      | cons b bs =>
        cases k
        · have h := ih x bs ms hv
          have hd : decide (x≠x)=false := by simp
          simp only [canon,nominal,ascentMask,hd,cube]
          rw [h]
          rfl
        · have h := ih a bs ms hv.2
          have hne : a≠x := ne_of_gt hv.1
          simp only [canon,nominal,ascentMask,decide_eq_true_eq.mpr hne,cube]
          rw [h]
          rfl

theorem invalid_cube_zero (x : P) (a b : List P) (m : List Bool)
    (hs : sortedFrom x a) (hn : ¬valid x a m) : cube (R:=R) x a m b = 0 := by
  induction a generalizing x m b with
  | nil =>
    cases m
    · exact False.elim (hn trivial)
    · cases b <;> rfl
  | cons a as ih =>
    cases m with
    | nil => cases b <;> rfl
    | cons k ms =>
      cases b with
      | nil => cases k <;> rfl
      | cons b bs =>
        cases k
        · have h := ih x bs ms (sortedFrom_mono hs.1 as hs.2) hn
          simp [cube,h]
        · by_cases hlt : x<a
          · have h := ih a bs ms hs.2 (fun ht => hn ⟨hlt,ht⟩)
            simp [cube,h]
          · have he : x=a := hs.1.eq_or_lt.resolve_right hlt
            subst a
            simp [cube]

open scoped Classical in
theorem canonical_expansion (x : P) (a b : List P) (h : sortedFrom x a) :
    tensor (R:=R) a b =
      ((masks a.length).map (fun m => if valid x a m then canon x (nominal x a m) b else 0)).sum := by
  classical
  rw [← full_cube_expansion a b x]
  congr 1
  apply List.map_congr_left
  intro m hm
  by_cases hv : valid x a m
  · simp [hv,cube_to_canon x a b m hv]
  · simp [hv,invalid_cube_zero x a b m h hv]

variable [Fintype P] [DecidableLE P]
def height (x : P) : ℕ := (Finset.univ.filter (fun y => y≤x)).card

omit [DecidableEq P] in
theorem height_lt {x y : P} (h : x<y) : height x < height y := by
  classical
  unfold height
  apply Finset.card_lt_card
  apply Finset.ssubset_iff_subset_ne.mpr
  constructor
  · intro t ht
    simp only [Finset.mem_filter,Finset.mem_univ,true_and] at ht ⊢
    exact ht.trans h.le
  · intro he
    have hy : y ∈ Finset.univ.filter (fun z => z≤y) := by simp
    rw [← he] at hy
    exact h.not_ge (by simpa using hy)

omit [DecidableEq P] in
theorem height_le {x y : P} (h : x≤y) : height x ≤ height y := by
  rcases h.eq_or_lt with rfl | h
  · rfl
  · exact (height_lt h).le

def weight (a : List P) : ℕ := (a.map height).sum

omit [DecidableEq P] in
theorem weight_le {a b : List P} (h : List.Forall₂ (·≤·) a b) :
    weight a ≤ weight b := by
  induction h with
  | nil => rfl
  | cons hxy _ ih => exact Nat.add_le_add (height_le hxy) ih

theorem weight_strict {a b : List P} (h : List.Forall₂ (·≤·) a b) (hne : a≠b) :
    weight a < weight b := by
  induction h with
  | nil => contradiction
  | @cons x y as bs hxy htail ih =>
    by_cases he : x=y
    · subst y
      have ht : as≠bs := fun he => hne (by rw [he])
      exact Nat.add_lt_add_left (ih ht) _
    · exact Nat.add_lt_add_of_lt_of_le (height_lt (lt_of_le_of_ne hxy he)) (weight_le htail)

theorem canonical_independent (x : P) (A : Finset (List P))
    (hA : ∀ a∈A, sortedFrom x a) (c : List P → R)
    (hz : ∀ b, (∑ a∈A, c a * canon x a b)=0) :
    ∀ a∈A,c a=0 := by
  classical
  by_contra hn
  push Not at hn
  let B := A.filter (fun a => c a≠0)
  obtain ⟨a,haA,hca⟩ := hn
  have hB : B.Nonempty := ⟨a,Finset.mem_filter.mpr ⟨haA,hca⟩⟩
  obtain ⟨b,hb,hmax⟩ := Finset.exists_max_image B weight hB
  have hbA : b∈A := (Finset.mem_filter.mp hb).1
  have hbc : c b≠0 := (Finset.mem_filter.mp hb).2
  have he : (∑ a∈A, c a * canon x a b) = c b := by
    rw [Finset.sum_eq_single b]
    · rw [canon_diagonal x b (hA b hbA),mul_one]
    · intro a ha hne
      by_cases hca : c a=0
      · simp [hca]
      · have hba : a∈B := Finset.mem_filter.mpr ⟨ha,hca⟩
        have hcan : canon (R:=R) x a b=0 := by
          by_contra hcan
          have hl := canon_lower x a b (hA a ha) hcan
          exact (not_lt_of_ge (hmax a hba)) (weight_strict hl hne.symm)
        simp [hcan]
    · intro h; exact (h hbA).elim
  exact hbc (he.symm.trans (hz b))

end Poset
end IncidenceCubesFormal
#print axioms IncidenceCubesFormal.sum_map_mul
#print axioms IncidenceCubesFormal.full_cube_expansion
#print axioms IncidenceCubesFormal.sortedFrom_mono
#print axioms IncidenceCubesFormal.valid_nominal_sorted
#print axioms IncidenceCubesFormal.leading_coeff
#print axioms IncidenceCubesFormal.cube_support
#print axioms IncidenceCubesFormal.canonical_valid
#print axioms IncidenceCubesFormal.canon_diagonal
#print axioms IncidenceCubesFormal.canon_lower
#print axioms IncidenceCubesFormal.cube_to_canon
#print axioms IncidenceCubesFormal.invalid_cube_zero
#print axioms IncidenceCubesFormal.canonical_expansion
#print axioms IncidenceCubesFormal.height_lt
#print axioms IncidenceCubesFormal.height_le
#print axioms IncidenceCubesFormal.weight_le
#print axioms IncidenceCubesFormal.weight_strict
#print axioms IncidenceCubesFormal.canonical_independent
