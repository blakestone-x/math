import PackedPath
import Issue
namespace Compact.Engine
open List Packed
def Down (a : Tail) := ∀ i j, i ≤ j → a j ≤ a i
def Flat (a : Tail) (H : Int) := ∀ i, H ≤ i → a i = a H
def Jumps (a : Tail) (s : List Int) :=
  ∀ i j, i ≤ j → (∀ x ∈ s, x < i ∨ j ≤ x) → a i = a j
def Covers (f : Tail) (s : List Int) (H : Int) :=
  ∀ i z, i ≤ z → f z ≤ f i ∨ f z ≤ f H ∨ ∃ y ∈ s, i ≤ y ∧ f z ≤ f y

theorem ceilSlot (s : List Int) (i : Int) :
    (∀ x ∈ s, x < i) ∨ ∃ y ∈ s, i ≤ y ∧ ∀ x ∈ s, x < i ∨ y ≤ x := by
  induction s with
  | nil => simp
  | cons a s ih =>
    rcases ih with l|⟨y,hy,e,k⟩
    · by_cases h : a < i
      · exact .inl (by simpa using And.intro h l)
      · exact .inr ⟨a,by simp,by omega,by simp; intro x m; exact .inl (l x m)⟩
    · by_cases h : i ≤ a ∧ a < y
      · right; refine ⟨a,by simp,by omega,?_⟩
        intro x m
        rcases mem_cons.mp m with rfl|m
        · omega
        · have := k x m; omega
      · right; refine ⟨y,by simp [hy],e,?_⟩
        intro x m
        rcases mem_cons.mp m with rfl|m
        · omega
        · exact k x m

theorem left_cover {a b : Tail} {s : List Int} {H : Int}
    (db : Down b) (fa : Flat a H) (fb : Flat b H)
    (u : Jumps a s) : Covers (fun t => a t - b t) s H := by
  intro i z iz
  dsimp
  rcases ceilSlot s z with m|⟨y,hy,e,k⟩
  · have p := u z (max z H) (by omega) (fun x h => .inl (m x h))
    have := fa (max z H) (by omega)
    have := fb (max z H) (by omega)
    have := db z (max z H) (by omega)
    omega
  · have := db z y e
    have := u z y e k
    exact .inr (.inr ⟨y,hy,by omega,by omega⟩)

theorem right_cover {a b : Tail} {s : List Int} {H : Int}
    (da : Down a) (u : Jumps b s) :
    Covers (fun t => a t - b t) (s.map (·+1)) H := by
  intro i z iz
  dsimp
  rcases ceilSlot (s.map (fun x => -x)) (1-z) with m|⟨y,hy,e,k⟩
  · have p := u i z iz (by
      intro x hx
      have := m (-x) (mem_map.mpr ⟨x,hx,rfl⟩)
      omega)
    have := da i z iz
    omega
  · obtain ⟨x,hx,rfl⟩ := mem_map.mp hy
    let l := max i (x+1)
    have lz : l ≤ z := by unfold l;omega
    have p := u l z lz (by
      intro v hv
      have := k (-v) (mem_map.mpr ⟨v,hv,rfl⟩)
      unfold l;omega)
    have := da l z lz
    by_cases h : i ≤ x+1
    · rw [show l=x+1 by unfold l;omega] at *
      exact .inr (.inr ⟨x+1,mem_map.mpr ⟨x,hx,rfl⟩,h,by omega⟩)
    · rw [show l=i by unfold l;omega] at p this;omega

def order (s : List Int) := s.mergeSort (fun x y => decide (y ≤ x))
theorem ordered (s : List Int) : (order s).Pairwise (fun x y => y ≤ x) := by
  have z := sorted_mergeSort (le:=fun x y : Int => decide (y ≤ x))
    (by simp;intros;omega) (by simp;intros;omega) s
  simpa [order] using z

def bins (a : Tail) : Int → List Int → List Nat
| _,[] => []
| h,l::s => (a l-a h).toNat :: bins a l s

def probe : List Int → List Nat → Int → Int → Int
| l::s,x::xs,v,t => if t ≤ l then probe s xs (v+x) t else v
| _,_,v,_ => v

def peak (f : Tail) : List Int → Int → Int → Int
| [],v,_ => v
| l::s,v,t => if t ≤ l then peak f s (max v (f l)) t else v

theorem probe_eq {a b : Tail} (da : Down a) (db : Down b)
    (s : List Int) (h v t : Int)
    (hs : (h::s).Pairwise (fun x y => y ≤ x)) (hv : a h-b h ≤ v) :
    probe s (scalar pay ((bins a h s).zip (bins b h s)) (v-a h+b h).toNat).1 v t =
      peak (fun i => a i-b i) s v t := by
  induction s generalizing h v with
  | nil => rfl
  | cons l s ih =>
    have le := (pairwise_cons.mp hs).1 l (by simp)
    have := da l h le
    have := db l h le
    simp only [bins,zip_cons_cons,scalar,pay,probe,peak]
    split
    · rw [show v+((↑((a l-a h).toNat-((v-a h+b h).toNat+(b l-b h).toNat))):Int)
           = max v (a l-b l) by omega,
         show (v-a h+b h).toNat+(b l-b h).toNat-(a l-a h).toNat =
           (max v (a l-b l)-a l+b l).toNat by omega]
      exact ih l _ (pairwise_cons.mp hs).2 (by omega)
    · rfl

theorem peak_ok (f : Tail) (s : List Int) (v t : Int)
    (hs : s.Pairwise (fun x y => y ≤ x)) :
    v ≤ peak f s v t ∧ (∀ z ∈ s, t ≤ z → f z ≤ peak f s v t) ∧
    (peak f s v t = v ∨ ∃ z ∈ s, t ≤ z ∧ peak f s v t = f z) := by
  induction s generalizing v with
  | nil => simp [peak]
  | cons l s ih =>
    rw [peak]
    split
    · next e =>
      obtain ⟨u,k,a⟩ := ih (max v (f l)) (pairwise_cons.mp hs).2
      refine ⟨by omega,?_,?_⟩
      · intro z m h
        rcases mem_cons.mp m with rfl|m
        · omega
        · exact k _ m h
      · rcases a with a|⟨z,m,h,r⟩
        · by_cases h : v < f l
          · exact .inr ⟨l,by simp,e,by omega⟩
          · left;omega
        · exact .inr ⟨z,mem_cons_of_mem _ m,h,r⟩
    · refine ⟨by omega,?_,.inl rfl⟩
      intro z m h
      rcases mem_cons.mp m with rfl|m
      · omega
      · have := (pairwise_cons.mp hs).1 z m;omega

structure Job where
  a : Tail
  b : Tail
  h : Int
  points : List Int

def Job.x (j : Job) := bins j.a j.h (order j.points)
def Job.y (j : Job) := bins j.b j.h (order j.points)
def Job.value (j : Job) (q : Nat) : Tail :=
  let out := decode (run q pay (stream q j.x) (stream q j.y) 0).1
  let f := fun z => j.a z-j.b z
  fun t => max (f t) (probe (order j.points) out (f j.h) t)
def Job.cost (j : Job) (q : Nat) := rounds q j.x j.y

structure Legal (j : Job) : Prop where
  da : Down j.a
  db : Down j.b
  fa : Flat j.a j.h
  fb : Flat j.b j.h
  high : ∀ z ∈ j.points, z ≤ j.h
  complete : Covers (fun i => j.a i-j.b i) j.points j.h

theorem Job.chain {j : Job} (e : Legal j) :
    (j.h::order j.points).Pairwise (fun x y => y ≤ x) := by
  exact pairwise_cons.mpr ⟨fun z m => e.high z (mem_mergeSort.mp m),ordered _⟩

theorem envelope {j : Job} (q : Nat) (e : Legal j) : Red j.a j.b (j.value q) := by
  let f := fun z => j.a z-j.b z
  intro t
  have p := probe_eq e.da e.db (order j.points) j.h (f j.h) t (Job.chain e) (by unfold f;omega)
  rw [show (f j.h-j.a j.h+j.b j.h).toNat = 0 by unfold f;omega] at p
  have r := congrArg Prod.fst (packed_scan q 0 pay j.x j.y 0).1
  change decode _ = (scalar pay _ _).1 at r
  have v : j.value q t = max (f t) (peak f (order j.points) (f j.h) t) := by
    unfold Job.value
    simp only [r]
    exact congrArg (max (f t)) p
  obtain ⟨u,k,a⟩ := peak_ok f _ (f j.h) t (ordered j.points)
  rw [v]
  change (∀ z, t ≤ z → f z ≤ _) ∧ ∃ z, t ≤ z ∧ _ = f z
  constructor
  · intro z tz
    rcases e.complete t z tz with b|b|⟨y,m,ty,fy⟩
    · exact Int.le_trans b (Int.le_max_left _ _)
    · exact Int.le_trans (Int.le_trans b u) (Int.le_max_right _ _)
    · exact Int.le_trans (Int.le_trans fy (k y (mem_mergeSort.mpr m) ty)) (Int.le_max_right _ _)
  · by_cases h : peak f (order j.points) (f j.h) t ≤ f t
    · exact ⟨t,Int.le_refl _,Int.max_eq_left h⟩
    rcases a with w|⟨z,m,le,d⟩
    · refine ⟨max t j.h,by omega,?_⟩
      have eq : f (max t j.h) = f j.h := by
        unfold f;rw [e.fa _ (by omega),e.fb _ (by omega)]
      rw [Int.max_eq_right (by omega : f t ≤ _),w,eq]
    · exact ⟨z,le,(Int.max_eq_right (by omega : f t ≤ peak f (order j.points) (f j.h) t)).trans d⟩
end Compact.Engine
#print axioms Compact.Engine.envelope
