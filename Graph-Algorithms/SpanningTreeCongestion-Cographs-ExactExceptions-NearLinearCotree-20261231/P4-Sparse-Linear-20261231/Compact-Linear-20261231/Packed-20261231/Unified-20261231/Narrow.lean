import Span
namespace Compact.Engine
open List Packed
def trimJob (a : Job) : Job := {a with points := uniq a.points}

theorem trim_ok {a : Job} (v : Legal a) : Legal (trimJob a) := by
  refine ⟨v.da,v.db,v.fa,v.fb,?_,?_⟩
  · intro i m;exact v.high i ((unique_sites _ _).mp m)
  · simpa only [Covers,trimJob,unique_sites] using v.complete

theorem trim_eq {a : Job} (v : Legal a) (q : Nat) :
    (trimJob a).value q = a.value q :=
  unique_red (envelope q (trim_ok v)) (envelope q v)

theorem field_bound {g n : Nat} {a : Bag} (h : Spread g n a) (T : Int) (d l : Bool)
    (A B : Bag) (e : a = if l then A else B) (u : Tail) :
    g*(uniq (side d l T A B u).points).length ≤ 12*n := by
  obtain ⟨t,h,k⟩ := h
  have mapb (f : Int → Int) {x y : Bag} (s : x ⊆ y) : x.map f ⊆ y.map f := by
    intro z m
    obtain ⟨i,v,rfl⟩ := mem_map.mp m
    exact mem_map.mpr ⟨i,s v,rfl⟩
  have z (s : Bag) (f : Int → Int) (p : s ⊆ t) : g*(uniq (s.map f)).length ≤ 12*n := by
    have r := Nat.mul_le_mul_left g (pigeon (unique_once (s.map f)) (t:=t.map f)
      (fun {x} m => mapb f p ((unique_sites _ _).mp m)))
    rw [length_map] at r;omega
  cases d <;> cases l <;> simp only [if_true,if_false,Bool.false_eq_true] at e <;> subst a
  · simp only [side,sparse,sites,Bool.false_eq_true,if_false,map_map]
    exact z B _ h
  · exact z A _ h
  · let f := fun v : Int => v+1
    have p : B++offers T B ⊆ t++offers T t := by
      intro i m
      exact mem_append.mpr ((mem_append.mp m).imp (fun b => h b) (fun b => mapb _ h b))
    have r := Nat.mul_le_mul_left g (pigeon (unique_once ((B++offers T B).map f))
      (t:=(t++offers T t).map f) (fun {x} m => mapb f p ((unique_sites _ _).mp m)))
    simp only [length_map,length_append,offers,Nat.mul_add] at r
    change g*(uniq ((B++offers T B).map f)).length ≤ _
    unfold offers;omega
  · have r := Nat.mul_le_mul_left g (pigeon (unique_once A) (t:=t)
      (fun {x} m => h ((unique_sites _ _).mp m)))
    exact Nat.le_trans r (by omega)

def Limited (j l H : Nat) (a : Job) :=
  Packed.Fits j 24 H l (trimJob a).x (trimJob a).y

theorem narrow {j H : Nat} {A B : Bag} {u : Tail} (d l : Bool) (T : Int)
    (s : State (desk A B) u) (h : A.length+B.length ≤ H)
    (sp : Spread (2^j) (if l then A.length else B.length) (if l then A else B)) :
    Limited j (if l then A.length else B.length) H (side d l T A B u) := by
  constructor
  · simp only [Job.x,Job.y,bin_length,order,length_mergeSort,trimJob,Nat.mul_add]
    have := field_bound sp T d l A B rfl u
    omega
  · have v := trim_ok (resources d l T A B u s H h).1
    obtain ⟨⟨U,rfl⟩,W,hw⟩ := s
    have len := (colors hw (wall_ok _)).2.2
    rw [length_append] at len
    have p (x y r : Bag) (t : Int) (k : x.length+y.length ≤ 24*H)
        (e : Legal (trimJob (sparse d l r (qty x) (qty y) t))) :
        let a := trimJob (sparse d l r (qty x) (qty y) t)
        a.x.sum+a.y.sum ≤ 24*H := by
      intro a
      have b := Job.chain e
      exact Nat.le_trans (Nat.add_le_add (turn_mass x d _ _ b) (turn_mass y d _ _ b)) k
    unfold side at v ⊢
    rw [hw] at v ⊢
    cases d <;> cases l <;> simp only [if_true,if_false,Bool.false_eq_true,sum_eq] at v ⊢
    all_goals exact p _ _ _ _ (by (try simp only [length_append,offers,length_map]);omega) v

/-- Materialize the scalar differences once, before constructing the query
closure. Recomputing the previous tail at every ancestor cut is unsafe. -/
def directValue (a : Job) : Tail :=
  let out := (scalar pay (a.x.zip a.y) 0).1
  let v := a.a a.h - a.b a.h
  let cuts := order a.points
  fun t => max (a.a t-a.b t) (probe cuts out v t)

theorem direct_eq {a : Job} (_e : Legal a) (q : Nat) :
    directValue a = a.value q := by
  have r := congrArg Prod.fst (packed_scan q 0 pay a.x a.y 0).1
  change decode _ = (scalar pay _ _).1 at r
  unfold Job.value directValue
  simp only [r]

end Compact.Engine
#print axioms Compact.Engine.narrow
