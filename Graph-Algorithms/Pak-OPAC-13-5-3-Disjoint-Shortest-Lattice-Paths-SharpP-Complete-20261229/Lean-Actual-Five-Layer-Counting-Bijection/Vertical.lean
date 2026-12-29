import Tracks
namespace Pak
open Step
def swapPt (p:Point):Point:=(py p,px p,pz p)
def swapStep : Step→Step
| east=>north
| west=>south
| north=>east
| south=>west
| up=>up
| down=>down

theorem swapPt_inv (p:Point):swapPt (swapPt p)=p := by rcases p with ⟨x,y,z⟩; rfl
theorem swapStep_inv (s:Step):swapStep (swapStep s)=s := by cases s <;> rfl
theorem swap_move (p:Point) (s:Step):swapPt (move p s)=move (swapPt p) (swapStep s) := by
  cases s <;> rfl
theorem swap_endpoint (p:Point) (l:List Step):swapPt (endpoint p l)=endpoint (swapPt p) (l.map swapStep) := by
  induction l generalizing p with
  | nil=>rfl
  | cons s l ih=>simp only [endpoint,List.map_cons,ih,swap_move]
theorem swap_vertices (p:Point) (l:List Step):(vertices p l).map swapPt=vertices (swapPt p) (l.map swapStep) := by
  induction l generalizing p with
  | nil=>rfl
  | cons s l ih=>simp only [vertices,List.map_cons,ih,swap_move]
theorem swap_mem (p q:Point) (l:List Step):
    q∈vertices p l ↔ swapPt q∈vertices (swapPt p) (l.map swapStep) := by
  rw [←swap_vertices,List.mem_map]
  constructor
  · intro h; exact ⟨q,h,rfl⟩
  · rintro ⟨a,ha,he⟩
    have hh:=congrArg swapPt he
    rw [swapPt_inv,swapPt_inv] at hh
    subst a; exact ha
theorem swap_shortest (p q:Point) (l:List Step):
    shortest p q l→shortest (swapPt p) (swapPt q) (l.map swapStep) := by
  rintro ⟨h1,h2⟩
  refine ⟨by rw [←swap_endpoint,h1],?_⟩
  simpa [swapPt,px,py,pz,add_comm,add_left_comm] using h2
theorem swap_list_inv (l:List Step):(l.map swapStep).map swapStep=l := by
  simp [List.map_map,Function.comp_def,swapStep_inv]

-- Vertical on corresponds to horizontal off under swapping x and y.
def verticalOn (d:ℕ):List Step:=(offTrack d).map swapStep
def verticalOff (d:ℕ):List Step:=(onTrack d).map swapStep

def AvoidVertical (x a b z:ℤ) (l:List Step):Prop:=
  ∀ y:ℤ,a<y→y<b→(x,y,z+1)∉vertices (x,a,z) l

theorem vertical_two_tracks (x a z:ℤ) (d:ℕ) (hd:2≤d) (l:List Step)
    (hl:shortest (x,a,z) (x,a+d,z+2) l) (hb:AvoidVertical x a (a+d) z l):
    l=verticalOn d ∨ l=verticalOff d := by
  have hshort:shortest (a,x,z) (a+d,x,z+2) (l.map swapStep):=swap_shortest _ _ _ hl
  have havoid:AvoidInterior a (a+d) x z (l.map swapStep) := by
    intro y hy hdy he
    exact hb y hy hdy ((swap_mem (x,a,z) (x,y,z+1) l).2 he)
  obtain h|h:=horizontal_two_tracks a x z d hd _ hshort havoid
  · left
    have hh:=congrArg (List.map swapStep) h
    rwa [swap_list_inv] at hh
  · right
    have hh:=congrArg (List.map swapStep) h
    rwa [swap_list_inv] at hh

theorem vertical_track_shortest (x a z:ℤ) (d:ℕ):
    shortest (x,a,z) (x,a+d,z+2) (verticalOn d) ∧
    shortest (x,a,z) (x,a+d,z+2) (verticalOff d) := by
  exact ⟨swap_shortest _ _ _ (track_shortest a x z d).1,
    swap_shortest _ _ _ (track_shortest a x z d).2⟩

theorem vertical_on_vertices (x a z:ℤ) (d:ℕ) (p:Point):
    p∈vertices (x,a,z) (verticalOn d) ↔
      px p=x ∧ ((py p=a ∧ (pz p=z ∨ pz p=z+1)) ∨
      (pz p=z+2 ∧ a≤py p ∧ py p≤a+d)) := by
  have he:=swap_mem (a,x,z) (swapPt p) (offTrack d)
  rw [swapPt_inv] at he
  change p∈vertices (swapPt (a,x,z)) ((offTrack d).map swapStep) ↔ _
  rw [←he,track_off_vertices]
  rfl

theorem vertical_off_vertices (x a z:ℤ) (d:ℕ) (p:Point):
    p∈vertices (x,a,z) (verticalOff d) ↔
      px p=x ∧ ((pz p=z ∧ a≤py p ∧ py p≤a+d) ∨
      (py p=a+d ∧ (pz p=z+1 ∨ pz p=z+2))) := by
  have he:=swap_mem (a,x,z) (swapPt p) (onTrack d)
  rw [swapPt_inv] at he
  change p∈vertices (swapPt (a,x,z)) ((onTrack d).map swapStep) ↔ _
  rw [←he,track_on_vertices]
  rfl

theorem vertical_tracks_avoid (x a z:ℤ) (d:ℕ):
    AvoidVertical x a (a+d) z (verticalOn d) ∧ AvoidVertical x a (a+d) z (verticalOff d) := by
  constructor
  · intro y hy hb h
    rw [vertical_on_vertices] at h
    simp [px,py,pz] at h
    omega
  · intro y hy hb h
    rw [vertical_off_vertices] at h
    simp [px,py,pz] at h
    omega

theorem unit_north (x y z:ℤ) (l:List Step) :
    shortest (x,y,z) (x,y+1,z) l ↔ l=[north] := by
  constructor
  · intro h
    obtain ⟨he,hl⟩:=h
    have hlen:l.length=1:=by simp [px,py,pz] at hl; omega
    obtain ⟨s,rfl⟩:=List.length_eq_one_iff.mp hlen
    cases s <;> simp [endpoint,move,px,py,pz] at he ⊢; omega
  · rintro rfl; simp [shortest,endpoint,move,px,py,pz]

theorem unit_east (x y z:ℤ) (l:List Step) :
    shortest (x,y,z) (x+1,y,z) l ↔ l=[east] := by
  constructor
  · intro h
    have h':shortest (y,x,z) (y,x+1,z) (l.map swapStep):=swap_shortest _ _ _ h
    have he: l.map swapStep=[north]:=(unit_north y x z _).1 h'
    have hh:=congrArg (List.map swapStep) he
    rw [swap_list_inv] at hh
    exact hh
  · rintro rfl; simp [shortest,endpoint,move,px,py,pz]

def DisjointRoutes (p:Point) (l:List Step) (q:Point) (m:List Step):Prop:=
  ∀ v,v∈vertices p l→v∉vertices q m

theorem disjoint_symm (p q:Point) (l m:List Step):DisjointRoutes p l q m ↔ DisjointRoutes q m p l := by
  unfold DisjointRoutes
  constructor <;> intro h v hv hm <;> exact h v hm hv

theorem horizontal_blockers_iff (a b y z:ℤ) (l:List Step)
    (hy:∀ p∈vertices (a,y,z) l,py p=y):
    AvoidInterior a b y z l ↔
      ∀ x:ℤ,a<x→x<b→DisjointRoutes (a,y,z) l (x,y,z+1) [north] := by
  constructor
  · intro h x hx hb p hp he
    have hey:=hy p hp
    simp [vertices,move,px,py,pz] at he
    rcases he with rfl|rfl
    · exact h x hx hb hp
    · simp [py] at hey
  · intro h x hx hb he
    exact h x hx hb _ he (mem_vertices_start _ _)

theorem vertical_blockers_iff (x a b z:ℤ) (l:List Step)
    (hx:∀ p∈vertices (x,a,z) l,px p=x):
    AvoidVertical x a b z l ↔
      ∀ y:ℤ,a<y→y<b→DisjointRoutes (x,a,z) l (x,y,z+1) [east] := by
  constructor
  · intro h y hy hb p hp he
    have hex:=hx p hp
    simp [vertices,move,px,py,pz] at he
    rcases he with rfl|rfl
    · exact h y hy hb hp
    · simp [px] at hex
  · intro h y hy hb he
    exact h y hy hb _ he (mem_vertices_start _ _)

end Pak

#print axioms Pak.swapPt
#print axioms Pak.swapStep
#print axioms Pak.swapPt_inv
#print axioms Pak.swapStep_inv
#print axioms Pak.swap_move
#print axioms Pak.swap_endpoint
#print axioms Pak.swap_vertices
#print axioms Pak.swap_mem
#print axioms Pak.swap_shortest
#print axioms Pak.swap_list_inv
#print axioms Pak.verticalOn
#print axioms Pak.verticalOff
#print axioms Pak.AvoidVertical
#print axioms Pak.vertical_two_tracks
#print axioms Pak.vertical_track_shortest
#print axioms Pak.vertical_on_vertices
#print axioms Pak.vertical_off_vertices
#print axioms Pak.vertical_tracks_avoid
#print axioms Pak.unit_north
#print axioms Pak.unit_east
#print axioms Pak.DisjointRoutes
#print axioms Pak.disjoint_symm
#print axioms Pak.horizontal_blockers_iff
#print axioms Pak.vertical_blockers_iff
