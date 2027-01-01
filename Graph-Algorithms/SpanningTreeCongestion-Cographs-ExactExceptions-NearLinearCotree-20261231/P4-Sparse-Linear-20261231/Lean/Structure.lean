import Std
/-!
A vertex-list formalization of the centroid-branch packing argument.
The relation E denotes allowed edges, d ambient degrees, K a cut threshold.
Each final list is a permutation of the original list, so NoDup is preserved.
-/
namespace Congestion
open List
variable {V : Type} {E : V → V → Prop} {d : V → Int} {K : Int}

def Link (E : V → V → Prop) (d : V → Int) (K : Int) (x y : V) : Prop :=
  E x y ∧ d x + d y - 2 ≤ K

inductive Arms (E : V → V → Prop) (d : V → Int) (K : Int) (r : V) : List V → Prop
| nil : Arms E d K r []
| single {x s} : E r x → d x ≤ K → Arms E d K r s → Arms E d K r (x :: s)
| double {x y s} : E r x → Link E d K x y → d y ≤ K →
    Arms E d K r s → Arms E d K r (x :: y :: s)
| perm {s t} : Arms E d K r s → s.Perm t → Arms E d K r t

def Quasi (E : V → V → Prop) (d : V → Int) (K : Int) (U : List V) : Prop :=
  ∃ r s, U.Perm (r :: s) ∧ Arms E d K r s

def Cross (E : V → V → Prop) (A B : List V) : Prop :=
  ∀ x ∈ A, ∀ y ∈ B, E x y

inductive Match (R : V → V → Prop) : List V → List V → Prop
| nil : Match R [] []
| cons {x y xs ys} : R x y → Match R xs ys → Match R (x :: xs) (y :: ys)

variable {R : V → V → Prop} {A B C X Y P Q : List V}

theorem Match.join (h : Match R A B) (k : Match R X Y) :
    Match R (A ++ X) (B ++ Y) := by
  induction h with
  | nil => exact k
  | cons e _ ih => exact .cons e ih

theorem Match.flip (h : Match R A B) (sym : ∀ x y, R x y → R y x) :
    Match R B A := by
  induction h with
  | nil => exact .nil
  | cons e _ ih => exact .cons (sym _ _ e) ih

theorem Match.size (h : Match R A B) : A.length = B.length := by
  induction h with
  | nil => rfl
  | cons _ _ ih => simp [ih]

theorem exhaust (h : Cross R A B) :
    ∃ P Q X Y, A = P ++ X ∧ B = Q ++ Y ∧ Match R P Q ∧ (X = [] ∨ Y = []) := by
  induction A generalizing B with
  | nil => exact ⟨[],[],[],B,rfl,rfl,.nil,.inl rfl⟩
  | cons x xs ih =>
    cases B with
    | nil => exact ⟨[],[],x::xs,[],rfl,rfl,.nil,.inr rfl⟩
    | cons y ys =>
      obtain ⟨p,q,l,r,hl,hr,m,u⟩ := ih (B:=ys)
        (fun a ha b hb => h a (by simp [ha]) b (by simp [hb]))
      exact ⟨x::p,y::q,l,r,by simp [hl],by simp [hr],
        .cons (h x (by simp) y (by simp)) m,u⟩

theorem mix (a b c d : List V) :
    ((a ++ b) ++ (c ++ d)).Perm ((a ++ c) ++ (b ++ d)) := by
  simp only [List.append_assoc]
  exact (List.perm_append_comm_assoc b c d).append_left a

/-- A block may also represent a pure A branch, by taking J empty. -/
inductive Blocks (R : V → V → Prop) (F : List V) : List V → List V → Prop
| nil : Blocks R F [] []
| add {I J A B : List V} : I ≠ [] → Cross R I J →
    (J.length > I.length → Cross R F J) →
    Blocks R F A B → Blocks R F (I ++ A) (J ++ B)

theorem pack {F : List V} (bl : Blocks R F A B) :
    ∃ P Q X Y, A.Perm (P ++ X) ∧ B.Perm (Q ++ Y) ∧ Match R P Q ∧ Cross R F Y := by
  induction bl with
  | nil =>
    exact ⟨[],[],[],[],.refl _,.refl _,.nil,by simp [Cross]⟩
  | @add I J A B neI inside flex _ ih =>
    obtain ⟨p,q,l,r,hi,hj,m,u⟩ := exhaust inside
    obtain ⟨p',q',l',r',ha,hb,m',free⟩ := ih
    refine ⟨p++p',q++q',l++l',r++r',?_,?_,m.join m',?_⟩
    · rw [hi]
      exact (ha.append_left _).trans (mix _ _ _ _)
    · rw [hj]
      exact (hb.append_left _).trans (mix _ _ _ _)
    · intro x hx y hy
      rcases List.mem_append.mp hy with h | h
      · have ne : r ≠ [] := by intro e; simp [e] at h
        have big : J.length > I.length := by
          rw [hi,hj,u.resolve_right ne,List.length_append,List.length_append]
          have eq := m.size
          have pos := List.length_pos_of_mem h
          simp only [List.length_nil]
          omega
        exact flex big x hx y (by rw [hj]; exact List.mem_append_right _ h)
      · exact free x hx y h

theorem saturate (bl : Blocks R A A B) :
    ∃ P Q X Y, A.Perm (P ++ X) ∧ B.Perm (Q ++ Y) ∧ Match R P Q ∧ (X=[] ∨ Y=[]) := by
  obtain ⟨p,q,l,r,ha,hb,m,free⟩ := pack bl
  have cross : Cross R l r := fun a h => free a (ha.symm.subset (List.mem_append_right _ h))
  obtain ⟨p',q',l',r',hl,hr,m',u⟩ := exhaust cross
  refine ⟨p++p',q++q',l',r',?_,?_,m.join m',u⟩
  · rw [List.append_assoc,←hl]; exact ha
  · rw [List.append_assoc,←hr]; exact hb

theorem singles {r : V} (deg : ∀ v, d v ≤ K) (e : ∀ x ∈ A, E r x) :
    Arms E d K r A := by
  induction A with
  | nil => exact .nil
  | cons x xs ih =>
    exact .single (e _ (by simp)) (deg _) (ih (fun y h => e y (by simp [h])))

theorem pairs {r : V} (deg : ∀ v, d v ≤ K)
    (m : Match (Link E d K) A B) (e : ∀ x ∈ A, E r x)
    (base : Arms E d K r C) : Arms E d K r (A ++ (B ++ C)) := by
  induction m with
  | nil => exact base
  | @cons x y xs ys l _ ih =>
    have sub := ih (fun z hz => e z (by simp [hz]))
    have u := Arms.double (e x (by simp)) l (deg y) sub
    exact u.perm (List.Perm.cons x List.perm_middle.symm)

theorem step (deg : ∀ v, d v ≤ K) (sym : ∀ x y, E x y → E y x)
    (all : Cross E A (B++C)) (bl : Blocks (Link E d K) A A B)
    (child : Quasi E d K C) : Quasi E d K (A++(B++C)) := by
  obtain ⟨p,q,l,r,ha,hb,m,u⟩ := saturate bl
  have pa : (A++(B++C)).Perm ((p++l)++((q++r)++C)) :=
    ha.append (hb.append_right _)
  have psub : p ⊆ A := fun _ h => ha.symm.subset (List.mem_append_left _ h)
  have lsub : l ⊆ A := fun _ h => ha.symm.subset (List.mem_append_right _ h)
  have sub : (q++r)++C ⊆ B++C := (hb.symm.append_right C).subset
  by_cases h : r = []
  · obtain ⟨z,s,cs,ar⟩ := child
    have hz : z ∈ C := cs.symm.subset (by simp)
    have toA : ∀ x ∈ A, E z x := fun x hx => sym _ _ (all x hx z (List.mem_append_right _ hz))
    have base : Arms E d K z (l++s) := by
      clear pa ha hb u sub
      induction l with
      | nil => exact ar
      | cons a ls ih =>
        apply Arms.single (toA a (lsub (by simp))) (deg _)
        exact ih (fun x hx => lsub (by simp [hx]))
    refine ⟨z,p++(q++(l++s)),?_,pairs deg m (fun x hx => toA x (psub hx)) base⟩
    rw [h,List.append_nil] at pa
    apply pa.trans
    have reorder := mix p l q C
    apply reorder.trans
    have hp := ((cs.append_left ((p++q)++l)).trans List.perm_middle)
    simp only [List.append_assoc] at hp ⊢
    exact hp
  · have empty := u.resolve_right h
    subst l
    cases m with
    | nil =>
      have emp : A=[] := by simpa using ha
      have empB : B=[] := by
        subst A
        have no : ∀ {F U W : List V}, Blocks (Link E d K) F U W → U = [] → W = [] := by
          intro F U W b eq
          cases b with
          | nil => rfl
          | add ne _ _ _ => exact (ne (List.append_eq_nil_iff.mp eq).1).elim
        exact no bl rfl
      simp [emp,empB,child]
    | @cons x y xs ys e rest =>
      have hx : x ∈ A := psub (by simp)
      have reach : ∀ w ∈ ((y::ys)++r)++C, E x w := fun w hw => all x hx w (sub hw)
      have near : ∀ w ∈ ys, E x w := fun w hw => reach w (by simp [hw])
      have far : ∀ w ∈ y::(r++C), E x w := by
        intro w hw
        simp at hw
        rcases hw with eq | hr | hc
        · exact reach w (by simp [eq])
        · exact reach w (by simp [hr])
        · exact reach w (by simp [hc])
      have sy : ∀ v w, Link E d K v w → Link E d K w v := by
        intro v w k
        exact ⟨sym _ _ k.1,by rw [Int.add_comm]; exact k.2⟩
      refine ⟨x,ys++(xs++(y::(r++C))),?_,pairs deg (rest.flip sy) near (singles deg far)⟩
      apply pa.trans
      simp only [List.append_nil,List.cons_append,List.append_assoc]
      apply List.Perm.cons
      exact (List.perm_middle.symm.append_left xs).trans (List.perm_append_comm_assoc xs ys _)

/- Integer arithmetic for a mixed branch, u = |I|-1, v = |J|-1.
Each form uses full side sizes a,b even after removal of earlier branches. -/
def M (a b p u v : Int) := u*(b-3+p) + v*(a-3+p) - u*v - v*u

def Region (a b p u v : Int) : Prop :=
  0 ≤ u ∧ 0 ≤ v ∧ u+1 ≤ a ∧ v+1 < b ∧
  ((p=0 ∧ 3 ≤ a ∧ 3 ≤ b ∧ 2*(u+v+2) ≤ a+b) ∨ 2 ≤ p)

theorem root_ordered {a b u v : Int} (z : 0 ≤ u) (l : u ≤ v) (ha : 3 ≤ a)
    (ct : 2*(u+v+2) ≤ a+b) :
    0 ≤ M a b 0 u v ∧ (u<v → a-3 ≤ M a b 0 u v) := by
  have h1 := Int.mul_nonneg z (show 0 ≤ a+b-(u+v+2)-(u+v+2) by omega)
  have h2 : 0 ≤ u*(u-1) := by
    by_cases e : u=0
    · simp [e]
    exact Int.mul_nonneg z (by omega)
  have h3 := Int.mul_nonneg (show 0 ≤ v-u by omega) (show 0 ≤ a-3 by omega)
  have uv := Int.mul_comm u v
  constructor
  · simp only [M, Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.mul_one,
      Int.one_mul, Int.mul_zero, Int.mul_assoc] at *
    omega
  · intro less
    have h4 := Int.mul_nonneg (show 0 ≤ v-u-1 by omega) (show 0 ≤ a-3 by omega)
    simp only [M, Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.mul_one,
      Int.one_mul, Int.mul_zero, Int.mul_assoc] at *
    omega

theorem margin {a b p u v : Int} (ok : Region a b p u v) :
    0 ≤ M a b p u v ∧ (u<v → (2 ≤ p ∧ a-1 ≤ M a b p u v) ∨
      (p=0 ∧ a-3 ≤ M a b p u v)) := by
  obtain ⟨zu,zv,au,bv,root | deep⟩ := ok
  · obtain ⟨rfl,ha,hb,h⟩ := root
    by_cases le : u ≤ v
    · have f := root_ordered zu le ha h
      exact ⟨f.1,fun lt => .inr ⟨rfl,f.2 lt⟩⟩
    · have f := (root_ordered zv (show v ≤ u by omega) hb (by omega : 2*(v+u+2) ≤ b+a)).1
      unfold M at *
      omega
  · have hu := Int.mul_nonneg zu (show 0 ≤ b-3+p-v-1 by omega)
    have hv := Int.mul_nonneg zv (show 0 ≤ a-3+p-u by omega)
    constructor
    · simp only [M, Int.mul_add, Int.mul_sub, Int.mul_one] at *
      omega
    · intro more
      have hv' := Int.mul_nonneg (show 0 ≤ v-1 by omega) (show 0 ≤ a-3+p-u by omega)
      left
      refine ⟨deep,?_⟩
      simp only [M, Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul, Int.one_mul,
        Int.mul_one] at *
      omega

def Load (a b p u v cA cB : Int) :=
  p*(u+v+2)+(u+1)*b+(v+1)*a-2*((u+1)*(v+1))+cA+cB

theorem subtract {a b p u v cA cB dy dx : Int}
    (ha : dy-u ≤ cA) (hb : dx-v ≤ cB) :
    (p+b+dy)+(p+a+dx)-2+M a b p u v ≤ Load a b p u v cA cB := by
  have pu := Int.mul_comm p u
  have pv := Int.mul_comm p v
  have uv := Int.mul_comm u v
  simp only [M, Load, Int.mul_add, Int.add_mul, Int.mul_sub, Int.sub_mul,
    Int.mul_one, Int.one_mul] at *
  omega

theorem extract {z : V} (h : z ∈ A) : ∃ s, A.Perm (z::s) := by
  obtain ⟨l,r,eq⟩ := List.mem_iff_append.mp h
  rw [eq]
  exact ⟨l++r,List.perm_middle⟩

theorem near {r x y : V} {U : List V}
    (deg : ∀ w, d w ≤ K) (nd : U.Nodup)
    (hr : r ∈ U) (hx : x ∈ U) (hy : y ∈ U)
    (xr : x ≠ r) (yr : y ≠ r) (yx : y ≠ x)
    (e : ∀ w ∈ U, w ≠ r → w ≠ y → E r w)
    (good : Link E d K x y) : Quasi E d K U := by
  obtain ⟨l,h⟩ := extract hr
  have xl : x ∈ l := by simpa [xr] using h.subset hx
  obtain ⟨s,i⟩ := extract xl
  have ys : y ∈ s := by simpa [yr,yx] using (h.trans (i.cons r)).subset hy
  obtain ⟨t,j⟩ := extract ys
  have eq := h.trans ((i.trans (j.cons x)).cons r)
  have nn := eq.nodup_iff.mp nd
  simp only [List.nodup_cons, List.mem_cons, not_or] at nn
  refine ⟨r,x::y::t,eq,.double (e _ hx xr (Ne.symm yx)) good (deg _) ?_⟩
  apply singles deg
  intro w hw
  apply e w (eq.symm.subset (by simp [hw]))
  · intro hwr; subst w; exact nn.1.2.2 hw
  · intro hwy; subst w; exact nn.2.2.1 hw

/-- A mixed branch. ca and cb are ambient internal boundary counts.
The estimates are stated as inequalities so that an upper estimate for the
branch load also suffices. Here u=|I|-1 and v=|J|-1. -/
structure Slice (d : V → Int) (K a b p : Int) (I J : List V) (u v : Int) : Prop where
  lenA : (I.length : Int) = u + 1
  lenB : (J.length : Int) = v + 1
  reg : Region a b p u v
  budget : ∃ ca cb, 0 ≤ ca ∧ Load a b p u v ca cb ≤ K ∧
    (∀ y ∈ I, d y-(p+b)-u ≤ ca) ∧ (∀ x ∈ J, d x-(p+a)-v ≤ cb)

structure Frame (E : V → V → Prop) (d : V → Int) (U F B : List V)
    (a b p : Int) : Prop where
  distinct : U.Nodup
  inclA : F ⊆ U
  inclB : B ⊆ U
  across : Cross E F B
  low : ∀ y ∈ F, p+b ≤ d y
  high : ∀ y ∈ F, d y ≤ p+b+a-1
  root : p=0 → ∀ y ∈ F, d y ≤ b+a-2
  almost : p=0 → ∀ y ∈ F, ∀ z ∈ F, d y=b → d z=b+a-2 →
    ∀ w ∈ U, w ≠ z → w ≠ y → E z w

theorem local_rule {a b p u v : Int} {I J F U : List V}
    (deg : ∀ w, d w ≤ K) (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (fr : Frame E d U F B a b p) (si : I ⊆ F) (sj : J ⊆ B)
    (h : Slice d K a b p I J u v) (no : ¬ Quasi E d K U) :
    Cross (Link E d K) I J ∧ (J.length > I.length → Cross (Link E d K) F J) := by
  obtain ⟨ca,cb,za,cap,ha,hb⟩ := h.budget
  obtain ⟨pos,flex⟩ := margin h.reg
  have bound : ∀ y ∈ I, ∀ x ∈ J, d y + d x - 2 + M a b p u v ≤ K := by
    intro y hy x hx
    have hsub := subtract (a:=a) (b:=b) (p:=p) (ha y hy) (hb x hx)
    omega
  constructor
  · intro y hy x hx
    have n := bound y hy x hx
    exact ⟨fr.across _ (si hy) _ (sj hx),by omega⟩
  · intro big z hz x hx
    have la := h.lenA
    have lb := h.lenB
    have reg := h.reg
    unfold Region at reg
    have lt : u < v := by omega
    have ex : ∃ y, y ∈ I := by
      cases I with
      | nil => simp at la; omega
      | cons y ys => exact ⟨y,by simp⟩
    obtain ⟨y,hy⟩ := ex
    have hi := fr.high z hz
    have lo := fr.low y (si hy)
    have n := bound y hy x hx
    refine ⟨fr.across _ hz _ (sj hx),?_⟩
    rcases flex lt with deep | ⟨rp,ma⟩
    · omega
    have hi' := fr.root rp z hz
    by_cases fits : d z + d x - 2 ≤ K
    · exact fits
    have dy : d y=b := by omega
    have dz : d z=b+a-2 := by omega
    have yz : y ≠ z := by intro eq; rw [eq] at dy; omega
    have xy := fr.across y (si hy) x (sj hx)
    have zx := fr.across z hz x (sj hx)
    have xz : x ≠ z := by intro eq; subst x; exact irr _ zx
    have yx : y ≠ x := by intro eq; subst x; exact irr _ xy
    exact (no (near deg fr.distinct (fr.inclA hz) (fr.inclB (sj hx)) (fr.inclA (si hy))
      xz yz yx (fr.almost rp y (si hy) z hz dy dz) ⟨sym _ _ xy,by omega⟩)).elim

/-- Partition of the removed parts of the centroid branches. A pure
left branch is retained in full; a mixed branch supplies its two sides. -/
inductive Pieces (d : V → Int) (K a b p : Int) : List V → List V → Prop
| nil : Pieces d K a b p [] []
| pure {x A B} : Pieces d K a b p A B → Pieces d K a b p (x::A) B
| mixed {I J A B u v} : Slice d K a b p I J u v →
    Pieces d K a b p A B → Pieces d K a b p (I++A) (J++B)

theorem blocks_of_pieces {a b p : Int} {F U W : List V}
    (deg : ∀ w, d w ≤ K) (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (fr : Frame E d U F W a b p) (no : ¬ Quasi E d K U)
    (pr : Pieces d K a b p A B) (sa : A ⊆ F) (sb : B ⊆ W) :
    Blocks (Link E d K) F A B := by
  induction pr with
  | nil => exact .nil
  | @pure x l r _ ih =>
    have sub : l ⊆ F := fun y hy => sa (by simp [hy])
    exact Blocks.add (I:=[x]) (J:=[]) (by simp) (by simp [Cross]) (by simp) (ih sub sb)
  | @mixed I J A B u v sl _ ih =>
    have la := sl.lenA
    have pos := sl.reg.1
    have nz : I ≠ [] := by intro eq; rw [eq] at la; simp at la; omega
    have hh := local_rule deg sym irr fr
      (fun _ hi => sa (List.mem_append_left A hi))
      (fun _ hj => sb (List.mem_append_left B hj)) sl no
    exact .add nz hh.1 hh.2 (ih
      (fun _ hi => sa (List.mem_append_right I hi))
      (fun _ hj => sb (List.mem_append_right J hj)))

/-- Abstract input certificate, from the centroid partition down the
join spine. Each step records the data in Sections 3 and 4, not a matching. -/
inductive Spine (E : V → V → Prop) (d : V → Int) (K : Int) : List V → Prop
| leaf (z) : Spine E d K [z]
| join {A B C : List V} {a b p : Int} :
    Frame E d (A++(B++C)) A B a b p → Cross E A C →
    Pieces d K a b p A B → Spine E d K C → Spine E d K (A++(B++C))
| reorder {S T : List V} : S.Perm T → Spine E d K S → Spine E d K T

theorem replacement {U : List V} (deg : ∀ w, d w ≤ K)
    (sym : ∀ x y, E x y → E y x) (irr : ∀ x, ¬ E x x)
    (cert : Spine E d K U) : Quasi E d K U := by
  induction cert with
  | leaf z => exact ⟨z,[],.refl _,.nil⟩
  | reorder eq _ ih =>
    obtain ⟨z,s,h,q⟩ := ih
    exact ⟨z,s,eq.symm.trans h,q⟩
  | @join A B C a b p fr ec pieces _ ih =>
    apply Classical.byContradiction
    intro no
    have bl := blocks_of_pieces deg sym irr fr no pieces (fun _ h => h) (fun _ h => h)
    apply no
    apply step deg sym _ bl ih
    intro x hx y hy
    rcases List.mem_append.mp hy with l | r
    · exact fr.across x hx y l
    · exact ec x hx y r

/-- For a co-component {z,y}, the opposite side L is connected. If
its minimum-degree witness x satisfies the cut bound, attach y via x. -/
theorem two_vertex_side {z x y : V} {L : List V} {a delta : Int}
    (deg : ∀ v, d v ≤ K) (n : ∀ w ∈ L, E z w)
    (hx : x ∈ L) (xy : E x y) (dx : d x = delta + 2)
    (dy : d y = a) (cap : a + delta ≤ K) : Quasi E d K (z::y::L) := by
  obtain ⟨s,h⟩ := extract hx
  have rest := singles (r:=z) (A:=s) deg (fun v hv => n v (h.symm.subset (by simp [hv])))
  refine ⟨z,x::y::s,?_,.double (n _ hx) ⟨xy,by omega⟩ (deg _) rest⟩
  exact ((h.cons y).trans (List.Perm.swap x y s)).cons z

/-- Numeric cut obligations at a non-root spider with at least two bodies. -/
theorem spider_many (p k i r legs ell : Int) (hp : 2 ≤ p) (hi : 2 ≤ i)
    (hk : i ≤ k) (caseLegs : (ell=1 ∧ i ≤ legs) ∨ (ell=k-1 ∧ k ≤ legs)) :
    (p+k-1+r+ell)+(p+ell)-2 ≤ p*i+i*(k-i)+r+legs := by
  have z := Int.mul_nonneg (show 0 ≤ i-2 by omega) (show 0 ≤ k-i+p-2 by omega)
  have ip := Int.mul_comm i p
  simp only [Int.sub_mul, Int.mul_add, Int.mul_sub] at *
  omega

theorem thick_root (k i r : Int) (hk : 2*i ≤ k) (hi : 2 ≤ i) (hr : 0 ≤ r) :
    3*k+r-5 ≤ i*(k-i)+i*r+k*(i-1) := by
  have z := Int.mul_nonneg (show 0 ≤ i-2 by omega) (show 0 ≤ k-i-2 by omega)
  have x := Int.mul_nonneg (show 0 ≤ i-2 by omega) hr
  have y := Int.mul_nonneg (show 0 ≤ k by omega) (show 0 ≤ i-2 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_one] at *
  omega
end Congestion
#print axioms Congestion.replacement
#print axioms Congestion.two_vertex_side
#print axioms Congestion.spider_many
#print axioms Congestion.thick_root
