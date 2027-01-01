import Independent
namespace Compact.Engine
open List
def shift (e : Int) (R : Bag) := R.map (·+e)
variable {e T : Int} {A R S : Bag}

theorem shifted (h : Pay false A R S) (de : 0 ≤ e) :
    Pay false A (shift e R) (shift e S) := by
  induction h with
  | done => exact .done _
  | @use x y a s u v p k _ _ ih =>
    have z := p.map (·+e)
    rw [map_cons] at z
    exact .use z (by omega) (by simp) ih

theorem sideMono (b : Bool) (D : Bag) (de : 0 ≤ e) (k l : Bag → Prop)
    (ih : ∀ s, k s → l (shift e s)) :
    useSide T b D R k → useSide (T+e) b D (shift e R) l := by
  cases b with
  | false =>
    rintro ⟨s,h,z⟩
    exact ⟨_,shifted h de,ih s z⟩
  | true =>
    intro h
    have z := ih (offers T D ++ R) h
    have a : shift e (offers T D ++ R) = offers (T+e) D ++ shift e R := by
      simp only [offers,shift,map_append,map_map]
      have eq : (fun x : Int => x+e) ∘ (fun y => T-y) = (fun y => T+e-y) := by
        funext x;simp;omega
      rw [eq]
    rw [a] at z
    exact z

theorem shift_qty (e : Int) (de : 0 ≤ e) (R : Bag) (l : Int) :
    qty R l ≤ qty (shift e R) l := by
  induction R with
  | nil => exact Int.le_refl _
  | cons r s ih =>
    simp only [shift,map_cons,qty] at *
    split <;> split <;> omega

theorem monotone (x : Input) (p T e : Int) (de : 0 ≤ e) (R : Bag) :
    feasible T x p R → feasible (T+e) x p (shift e R) := by
  induction x generalizing p R with
  | v => exact id
  | split d a b ia ib =>
    rw [feasible,feasible]
    exact Or.imp (sideMono d _ de _ _ (ia _)) (sideMono d _ de _ _ (ib _))
  | spider thick k b a ih =>
    simp only [feasible]
    have := shift_qty e de R (legs p (k+2) thick)
    omega

def yes (x : Input) (k : Nat) := feasible k x 0 []

theorem rising (x : Input) (i j : Nat) (le : i ≤ j) : yes x i → yes x j := by
  have a := monotone x 0 i ((j:Int)-i) (by omega) []
  rw [show (i:Int)+(j-i)=j by omega] at a
  exact a

def cap (n : Nat) (p : Int) := p+(n:Int)
def below (s : Bag) (d : Int) := ∀ x ∈ s, x ≤ d
def rich (s : Bag) (d : Int) := ∀ x ∈ s, d ≤ x

theorem degrees_le (x : Input) (p : Int) (v : Int) (m : v ∈ degrees x p) :
    v ≤ cap (vertices x) p := by
  unfold cap
  induction x generalizing p with
  | v => simp [degrees] at m;rw [vertices];omega
  | split d a b ia ib =>
    rw [degrees,mem_append] at m
    rw [vertices]
    rcases m with m|m
    · have := ia _ m;split at this <;> omega
    · have := ib _ m;split at this <;> omega
  | spider thick e b a ih =>
    cases b <;> cases thick <;>
      simp only [vertices,degrees,mem_append,mem_replicate,bodies,legs,if_true,
        Bool.false_eq_true,if_false,degree_count,length_nil,not_mem_nil] at m ⊢
    all_goals
      rcases m with ((⟨_,rfl⟩|⟨_,rfl⟩)|m)
      all_goals first | contradiction | omega | have := ih _ m;omega

theorem richPay {d : Int} (a : below A d) (r : rich R d) (len : A.length ≤ R.length) :
    ∃ S, Pay false A R S ∧ rich S d ∧ S.length + A.length = R.length := by
  induction A generalizing R with
  | nil => exact ⟨R,.done _,r,by simp⟩
  | cons x xs ih =>
    cases R with
    | nil => simp at len
    | cons y ys =>
      simp only [length_cons] at len
      obtain ⟨s,g,l,e⟩ := ih (fun v m => a v (mem_cons_of_mem _ m))
        (R:=ys) (fun v m => r v (mem_cons_of_mem _ m)) (by omega)
      exact ⟨s,.use (.refl _) (Int.le_trans (a x (by simp)) (r y (by simp))) (by simp) g,
        l,by simp only [length_cons];omega⟩

theorem moreOffers {p T d : Int} (x : Input) {R : Bag} (r : rich R d)
    (b : cap (vertices x) p ≤ d) (le : 2*d ≤ T) :
    rich (offers T (degrees x p) ++ R) d := by
  intro v m
  rcases mem_append.mp m with u|u
  · obtain ⟨w,k,rfl⟩ := mem_map.mp u
    have := degrees_le x p w k
    omega
  exact r v u

theorem enough (x : Input) (R : Bag) (p d : Int) (bd : cap (vertices x) p ≤ d)
    (le : 2*d ≤ T) (r : rich R d) (big : vertices x ≤ R.length) :
    feasible T x p R := by
  induction x generalizing R p with
  | v => trivial
  | spider thick e b a _ =>
    left
    cases thick <;> cases b <;>
      simp only [cap,vertices,bodies,legs,if_true,if_false,Bool.false_eq_true,
        degree_count,length_nil] at bd ⊢ <;> omega
  | split j a b ia ib =>
    simp only [vertices,cap] at bd big
    left
    cases j with
    | true =>
      apply ia _ (p + vertices b) (by unfold cap;omega)
      · exact moreOffers b r (by unfold cap;omega) le
      · simp only [length_append];omega
    | false =>
      obtain ⟨s,g,h,k⟩ := richPay (A:=degrees b p) (fun v m =>
        Int.le_trans (degrees_le b p v m) (by unfold cap;omega)) r
        (by rw [degree_count];omega)
      rw [degree_count] at k
      exact ⟨s,g,ia s p (by unfold cap;omega) h (by omega)⟩

def ConnectedRoot : Input → Prop
| .split d _ _ => d=true
| _ => True

theorem ceiling (x : Input) (ok : ConnectedRoot x) : yes x (2*vertices x) := by
  cases x with
  | v => trivial
  | spider thick e b a =>
    left
    cases thick <;> cases b <;> simp only [vertices,bodies,legs,if_true,if_false,
      Bool.false_eq_true,degree_count,length_nil] <;> omega
  | split j a b =>
    change j=true at ok
    subst j
    let d : Int := vertices a + vertices b
    have r : rich [] d := by simp [rich]
    have le : 2*d ≤ (↑(2*vertices (.split true a b)) : Int) := by unfold d;rw [vertices];omega
    by_cases h : vertices a ≤ vertices b
    · left
      apply enough a _ (0+vertices b) d (by unfold d cap;omega) le
      · exact moreOffers b r (by unfold cap d;omega) le
      · simp [offers,degree_count,h]
    · right
      apply enough b _ (0+vertices a) d (by unfold d cap;omega) le
      · exact moreOffers a r (by unfold cap d;omega) le
      · simp [offers,degree_count];omega
end Compact.Engine
#print axioms Compact.Engine.rising
#print axioms Compact.Engine.ceiling
