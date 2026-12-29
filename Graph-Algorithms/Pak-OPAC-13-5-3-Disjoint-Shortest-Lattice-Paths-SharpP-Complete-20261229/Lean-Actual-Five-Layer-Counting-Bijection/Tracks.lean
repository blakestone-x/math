import Lattice
namespace Pak
open Step
theorem no_up (l:List Step) (h:∀ s∈l,s=east∨s=up) (hc:countDir up l=0):
    ∃ a:ℕ,l=List.replicate a east := by
  induction l with
  | nil=>exact ⟨0,rfl⟩
  | cons s l ih=>
    have hs:=h s (by simp)
    have ht:∀ s∈l,s=east∨s=up:=fun a ha=>h a (List.mem_cons_of_mem _ ha)
    rcases hs with rfl|rfl
    · have hc':countDir up l=0:=by simpa [countDir] using hc
      obtain ⟨a,rfl⟩:=ih ht hc'
      exact ⟨a+1,rfl⟩
    · simp [countDir] at hc

theorem one_up (l:List Step) (h:∀ s∈l,s=east∨s=up) (hc:countDir up l=1):
    ∃ a b:ℕ,l=List.replicate a east++[up]++List.replicate b east := by
  induction l with
  | nil=>simp [countDir] at hc
  | cons s l ih=>
    have hs:=h s (by simp)
    have ht:∀ s∈l,s=east∨s=up:=fun a ha=>h a (List.mem_cons_of_mem _ ha)
    rcases hs with rfl|rfl
    · have hc':countDir up l=1:=by simpa [countDir] using hc
      obtain ⟨a,b,rfl⟩:=ih ht hc'
      exact ⟨a+1,b,rfl⟩
    · have hc':countDir up l=0:=by simp [countDir] at hc ⊢; omega
      obtain ⟨b,rfl⟩:=no_up l ht hc'
      exact ⟨0,b,rfl⟩

theorem two_up (l:List Step) (h:∀ s∈l,s=east∨s=up) (hc:countDir up l=2):
    ∃ a b c:ℕ,l=List.replicate a east++[up]++List.replicate b east++[up]++List.replicate c east := by
  induction l with
  | nil=>simp [countDir] at hc
  | cons s l ih=>
    have hs:=h s (by simp)
    have ht:∀ s∈l,s=east∨s=up:=fun a ha=>h a (List.mem_cons_of_mem _ ha)
    rcases hs with rfl|rfl
    · have hc':countDir up l=2:=by simpa [countDir] using hc
      obtain ⟨a,b,c,rfl⟩:=ih ht hc'
      exact ⟨a+1,b,c,rfl⟩
    · have hc':countDir up l=1:=by simp [countDir] at hc ⊢; omega
      obtain ⟨b,c,rfl⟩:=one_up l ht hc'
      exact ⟨0,b,c,rfl⟩

theorem east_endpoint (a y z:ℤ) (n:ℕ):
    endpoint (a,y,z) (List.replicate n east)=(a+n,y,z) := by
  induction n generalizing a with
  | zero=>simp [endpoint]
  | succ n ih=>
    simp [List.replicate_succ,endpoint,move,px,py,pz,ih]
    ring

theorem east_vertices (a y z:ℤ) (n:ℕ) (p:Point):
    p∈vertices (a,y,z) (List.replicate n east) ↔
      py p=y ∧ pz p=z ∧ a≤px p ∧ px p≤a+n := by
  induction n generalizing a with
  | zero=>
    rcases p with ⟨x,Y,Z⟩
    simp [vertices,px,py,pz]
    omega
  | succ n ih=>
    simp only [List.replicate_succ,vertices,List.mem_cons,move,px,py,pz,ih,Nat.cast_succ]
    rcases p with ⟨x,Y,Z⟩
    simp
    omega

def offTrack (d:ℕ):List Step:=[up,up]++List.replicate d east
def onTrack (d:ℕ):List Step:=List.replicate d east++[up,up]

def AvoidInterior (a b y z:ℤ) (l:List Step):Prop:=
  ∀ x:ℤ,a<x→x<b→(x,y,z+1)∉vertices (a,y,z) l

theorem horizontal_two_tracks (a y z:ℤ) (d:ℕ) (hd:2≤d) (l:List Step)
    (hl:shortest (a,y,z) (a+d,y,z+2) l) (hb:AvoidInterior a (a+d) y z l):
    l=offTrack d ∨ l=onTrack d := by
  obtain ⟨hpos,hup,heast⟩:=horizontal_positive a (a+d) y z (by omega) l hl
  obtain ⟨i,j,k,rfl⟩:=two_up l hpos hup
  have hcnt : i+j+k=d := by
    simp [countDir] at heast
    omega
  have hfirst : (a+i,y,z+1)∈vertices (a,y,z)
      (List.replicate i east++[up]++List.replicate j east++[up]++List.replicate k east) := by
    repeat rw [mem_vertices_append_iff]
    left; left; left; right
    rw [east_endpoint]
    simp [vertices,move,px,py,pz]
  have hsecond : (a+i+j,y,z+1)∈vertices (a,y,z)
      (List.replicate i east++[up]++List.replicate j east++[up]++List.replicate k east) := by
    repeat rw [mem_vertices_append_iff]
    left; left; right
    rw [endpoint_append,east_endpoint]
    simp [endpoint,move,px,py,pz,east_vertices]
  have hi : i=0 ∨ i=d := by
    by_contra! hn
    exact (hb (a+i) (by omega) (by omega)) hfirst
  have hij : i+j=0 ∨ i+j=d := by
    by_contra! hn
    exact (hb (a+i+j) (by omega) (by omega)) hsecond
  rcases hi with hi|hi
  · subst i
    rcases hij with hj|hj
    · have h0:j=0:=by omega
      have hk:k=d:=by omega
      subst j; subst k
      exact Or.inl rfl
    · have hjd:j=d:=by omega
      subst j
      have hk:k=0:=by omega
      subst k
      have hm:(a+1,y,z+1)∈vertices (a,y,z)
          (List.replicate 0 east++[up]++List.replicate d east++[up]++List.replicate 0 east) := by
        repeat rw [mem_vertices_append_iff]
        left; left; right
        rw [endpoint_append,east_endpoint]
        simp [endpoint,move,px,py,pz,east_vertices]
        omega
      exact False.elim ((hb (a+1) (by omega) (by omega)) hm)
  · subst i
    have hj:j=0:=by omega
    have hk:k=0:=by omega
    subst j; subst k
    exact Or.inr (by simp [onTrack])

theorem track_shortest (a y z:ℤ) (d:ℕ):
    shortest (a,y,z) (a+d,y,z+2) (offTrack d) ∧
    shortest (a,y,z) (a+d,y,z+2) (onTrack d) := by
  constructor <;> simp [shortest,offTrack,onTrack,endpoint_append,east_endpoint,endpoint,move,px,py,pz]
  all_goals omega

theorem track_off_vertices (a y z:ℤ) (d:ℕ) (p:Point):
    p∈vertices (a,y,z) (offTrack d) ↔
      py p=y ∧ ((px p=a ∧ (pz p=z ∨ pz p=z+1)) ∨
      (pz p=z+2 ∧ a≤px p ∧ px p≤a+d)) := by
  rw [offTrack,mem_vertices_append_iff]
  simp [vertices,endpoint,move,px,py,pz,east_vertices]
  rcases p with ⟨x,Y,Z⟩
  simp
  omega

theorem track_on_vertices (a y z:ℤ) (d:ℕ) (p:Point):
    p∈vertices (a,y,z) (onTrack d) ↔
      py p=y ∧ ((pz p=z ∧ a≤px p ∧ px p≤a+d) ∨
      (px p=a+d ∧ (pz p=z+1 ∨ pz p=z+2))) := by
  rw [onTrack,mem_vertices_append_iff,east_endpoint]
  simp [vertices,move,px,py,pz,east_vertices]
  rcases p with ⟨x,Y,Z⟩
  simp
  omega

theorem tracks_avoid (a y z:ℤ) (d:ℕ):
    AvoidInterior a (a+d) y z (offTrack d) ∧ AvoidInterior a (a+d) y z (onTrack d) := by
  constructor
  · intro x hx hb h
    rw [track_off_vertices] at h
    simp [px,py,pz] at h
    omega
  · intro x hx hb h
    rw [track_on_vertices] at h
    simp [px,py,pz] at h
    omega
end Pak

#print axioms Pak.no_up
#print axioms Pak.one_up
#print axioms Pak.two_up
#print axioms Pak.east_endpoint
#print axioms Pak.east_vertices
#print axioms Pak.offTrack
#print axioms Pak.onTrack
#print axioms Pak.AvoidInterior
#print axioms Pak.horizontal_two_tracks
#print axioms Pak.track_shortest
#print axioms Pak.track_off_vertices
#print axioms Pak.track_on_vertices
#print axioms Pak.tracks_avoid
