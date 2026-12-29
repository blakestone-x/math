import Vertical
namespace Pak
open Step
structure HSeg where
  a : ℤ
  y : ℤ
  d : ℕ
  hd : 2≤d
structure VSeg where
  x : ℤ
  a : ℤ
  d : ℕ
  hd : 2≤d

def hStart (h:HSeg):Point:=(h.a,h.y,0)
def hEnd (h:HSeg):Point:=(h.a+h.d,h.y,2)
def vStart (v:VSeg):Point:=(v.x,v.a,-2)
def vEnd (v:VSeg):Point:=(v.x,v.a+v.d,0)
def hPath (h:HSeg) (on:Bool):List Step:=if on then onTrack h.d else offTrack h.d
def vPath (v:VSeg) (on:Bool):List Step:=if on then verticalOn v.d else verticalOff v.d

def Cross (h:HSeg) (v:VSeg):Prop:=
  h.a≤v.x ∧ v.x≤h.a+h.d ∧ v.a≤h.y ∧ h.y≤v.a+v.d
def StrictCross (h:HSeg) (v:VSeg):Prop:=
  h.a<v.x ∧ v.x<h.a+h.d ∧ v.a<h.y ∧ h.y<v.a+v.d

theorem h_shortest (h:HSeg) (on:Bool):shortest (hStart h) (hEnd h) (hPath h on) := by
  cases on
  · exact (track_shortest h.a h.y 0 h.d).1
  · exact (track_shortest h.a h.y 0 h.d).2
theorem v_shortest (v:VSeg) (on:Bool):shortest (vStart v) (vEnd v) (vPath v on) := by
  cases on
  · exact (vertical_track_shortest v.x v.a (-2) v.d).2
  · exact (vertical_track_shortest v.x v.a (-2) v.d).1

theorem h_bounds (h:HSeg) (on:Bool) (p:Point) (hp:p∈vertices (hStart h) (hPath h on)):
    py p=h.y ∧ h.a≤px p ∧ px p≤h.a+h.d ∧ 0≤pz p ∧ pz p≤2 := by
  cases on
  · change p∈vertices (h.a,h.y,0) (offTrack h.d) at hp
    rw [track_off_vertices] at hp
    have hd:0≤(h.d:ℤ):=by positivity
    omega
  · change p∈vertices (h.a,h.y,0) (onTrack h.d) at hp
    rw [track_on_vertices] at hp
    have hd:0≤(h.d:ℤ):=by positivity
    omega
theorem v_bounds (v:VSeg) (on:Bool) (p:Point) (hp:p∈vertices (vStart v) (vPath v on)):
    px p=v.x ∧ v.a≤py p ∧ py p≤v.a+v.d ∧ -2≤pz p ∧ pz p≤0 := by
  cases on
  · change p∈vertices (v.x,v.a,-2) (verticalOff v.d) at hp
    rw [vertical_off_vertices] at hp
    have hd:0≤(v.d:ℤ):=by positivity
    omega
  · change p∈vertices (v.x,v.a,-2) (verticalOn v.d) at hp
    rw [vertical_on_vertices] at hp
    have hd:0≤(v.d:ℤ):=by positivity
    omega

theorem h_interior_zero (h:HSeg) (on:Bool) (x:ℤ) (hx:h.a<x) (hb:x<h.a+h.d):
    (x,h.y,0)∈vertices (hStart h) (hPath h on) ↔ on=true := by
  cases on
  · change (x,h.y,0)∈vertices (h.a,h.y,0) (offTrack h.d) ↔ false=true
    rw [track_off_vertices]
    simp [px,py,pz]
    omega
  · change (x,h.y,0)∈vertices (h.a,h.y,0) (onTrack h.d) ↔ true=true
    rw [track_on_vertices]
    simp [px,py,pz]
    omega

theorem v_interior_zero (v:VSeg) (on:Bool) (y:ℤ) (hy:v.a<y) (hb:y<v.a+v.d):
    (v.x,y,0)∈vertices (vStart v) (vPath v on) ↔ on=true := by
  cases on
  · change (v.x,y,0)∈vertices (v.x,v.a,-2) (verticalOff v.d) ↔ false=true
    rw [vertical_off_vertices]
    simp [px,py,pz]
    omega
  · change (v.x,y,0)∈vertices (v.x,v.a,-2) (verticalOn v.d) ↔ true=true
    rw [vertical_on_vertices]
    simp [px,py,pz]
    omega

theorem cross_collision (h:HSeg) (v:VSeg) (hs:Cross h v→StrictCross h v) (onh onv:Bool):
    ¬DisjointRoutes (hStart h) (hPath h onh) (vStart v) (vPath v onv) ↔
      Cross h v ∧ onh=true ∧ onv=true := by
  classical
  constructor
  · intro hn
    unfold DisjointRoutes at hn
    push Not at hn
    obtain ⟨p,hp,hq⟩:=hn
    obtain ⟨hy,hlo,hhi,hz,hz'⟩:=h_bounds h onh p hp
    obtain ⟨hx,vlo,vhi,vz,vz'⟩:=v_bounds v onv p hq
    have hc:Cross h v:=by unfold Cross; omega
    obtain ⟨h1,h2,h3,h4⟩:=hs hc
    have he:p=(v.x,h.y,0):=by
      rcases p with ⟨X,Y,Z⟩
      simp [px,py,pz] at hx hy hz vz' ⊢
      omega
    rw [he] at hp hq
    exact ⟨hc,(h_interior_zero h onh v.x h1 h2).1 hp,(v_interior_zero v onv h.y h3 h4).1 hq⟩
  · rintro ⟨hc,hh,hv⟩ hd
    obtain ⟨h1,h2,h3,h4⟩:=hs hc
    exact hd (v.x,h.y,0) ((h_interior_zero h onh v.x h1 h2).2 hh) ((v_interior_zero v onv h.y h3 h4).2 hv)

theorem h_main_disjoint (h h':HSeg) (hne:h.y≠h'.y) (on on':Bool):
    DisjointRoutes (hStart h) (hPath h on) (hStart h') (hPath h' on') := by
  intro p hp hq
  exact hne ((h_bounds h on p hp).1.symm.trans (h_bounds h' on' p hq).1)

theorem v_main_disjoint (v v':VSeg) (hne:v.x≠v'.x) (on on':Bool):
    DisjointRoutes (vStart v) (vPath v on) (vStart v') (vPath v' on') := by
  intro p hp hq
  exact hne ((v_bounds v on p hp).1.symm.trans (v_bounds v' on' p hq).1)

def hBlockStart (h:HSeg) (i:Fin (h.d-1)):Point:=(h.a+i.val+1,h.y,1)
def hBlockEnd (h:HSeg) (i:Fin (h.d-1)):Point:=(h.a+i.val+1,h.y+1,1)
def vBlockStart (v:VSeg) (i:Fin (v.d-1)):Point:=(v.x,v.a+i.val+1,-1)
def vBlockEnd (v:VSeg) (i:Fin (v.d-1)):Point:=(v.x+1,v.a+i.val+1,-1)

theorem hblock_shortest (h:HSeg) (i:Fin (h.d-1)) (l:List Step):
    shortest (hBlockStart h i) (hBlockEnd h i) l ↔ l=[north] := unit_north _ _ _ _
theorem vblock_shortest (v:VSeg) (i:Fin (v.d-1)) (l:List Step):
    shortest (vBlockStart v i) (vBlockEnd v i) l ↔ l=[east] := unit_east _ _ _ _

theorem hblock_bounds (h:HSeg) (i:Fin (h.d-1)) (p:Point)
    (hp:p∈vertices (hBlockStart h i) [north]):
    px p=h.a+i.val+1 ∧ h.y≤py p ∧ py p≤h.y+1 ∧ pz p=1 := by
  simp [hBlockStart,vertices,move,px,py,pz] at hp
  rcases hp with rfl|rfl <;> simp [px,py,pz]

theorem vblock_bounds (v:VSeg) (i:Fin (v.d-1)) (p:Point)
    (hp:p∈vertices (vBlockStart v i) [east]):
    py p=v.a+i.val+1 ∧ v.x≤px p ∧ px p≤v.x+1 ∧ pz p= -1 := by
  simp [vBlockStart,vertices,move,px,py,pz] at hp
  rcases hp with rfl|rfl <;> simp [px,py,pz]

theorem own_hblock_disjoint (h:HSeg) (i:Fin (h.d-1)) (on:Bool):
    DisjointRoutes (hStart h) (hPath h on) (hBlockStart h i) [north] := by
  have hx:h.a<h.a+i.val+1:=by omega
  have hb:h.a+i.val+1<h.a+h.d:=by have hi:=i.isLt; omega
  apply (horizontal_blockers_iff h.a (h.a+h.d) h.y 0 (hPath h on)
    (fun p hp=>(h_bounds h on p hp).1)).1
  · cases on
    · exact (tracks_avoid h.a h.y 0 h.d).1
    · exact (tracks_avoid h.a h.y 0 h.d).2
  · exact hx
  · exact hb

theorem own_vblock_disjoint (v:VSeg) (i:Fin (v.d-1)) (on:Bool):
    DisjointRoutes (vStart v) (vPath v on) (vBlockStart v i) [east] := by
  have hx:v.a<v.a+i.val+1:=by omega
  have hb:v.a+i.val+1<v.a+v.d:=by have hi:=i.isLt; omega
  apply (vertical_blockers_iff v.x v.a (v.a+v.d) (-2) (vPath v on)
    (fun p hp=>(v_bounds v on p hp).1)).1
  · cases on
    · exact (vertical_tracks_avoid v.x v.a (-2) v.d).2
    · exact (vertical_tracks_avoid v.x v.a (-2) v.d).1
  · exact hx
  · exact hb

theorem other_hblock_disjoint (h h':HSeg) (hsp:4≤|h.y-h'.y|) (i:Fin (h'.d-1)) (on:Bool):
    DisjointRoutes (hStart h) (hPath h on) (hBlockStart h' i) [north] := by
  intro p hp hq
  have hp':=(h_bounds h on p hp).1
  obtain ⟨_,hy,hy',_⟩:=hblock_bounds h' i p hq
  rw [←hp'] at hsp
  rw [abs_of_nonneg (by omega)] at hsp
  omega

theorem other_vblock_disjoint (v v':VSeg) (hsp:4≤|v.x-v'.x|) (i:Fin (v'.d-1)) (on:Bool):
    DisjointRoutes (vStart v) (vPath v on) (vBlockStart v' i) [east] := by
  intro p hp hq
  have hp':=(v_bounds v on p hp).1
  obtain ⟨_,hx,hx',_⟩:=vblock_bounds v' i p hq
  rw [←hp'] at hsp
  rw [abs_of_nonneg (by omega)] at hsp
  omega

theorem hmain_vblock_disjoint (h:HSeg) (v:VSeg) (i:Fin (v.d-1)) (on:Bool):
    DisjointRoutes (hStart h) (hPath h on) (vBlockStart v i) [east] := by
  intro p hp hq
  have hp':=(h_bounds h on p hp).2.2.2.1
  have hq':=(vblock_bounds v i p hq).2.2.2
  omega

theorem vmain_hblock_disjoint (v:VSeg) (h:HSeg) (i:Fin (h.d-1)) (on:Bool):
    DisjointRoutes (vStart v) (vPath v on) (hBlockStart h i) [north] := by
  intro p hp hq
  have hp':=(v_bounds v on p hp).2.2.2.2
  have hq':=(hblock_bounds h i p hq).2.2.2
  omega

theorem hvblock_disjoint (h:HSeg) (v:VSeg) (i:Fin (h.d-1)) (j:Fin (v.d-1)):
    DisjointRoutes (hBlockStart h i) [north] (vBlockStart v j) [east] := by
  intro p hp hq
  have hp':=(hblock_bounds h i p hp).2.2.2
  have hq':=(vblock_bounds v j p hq).2.2.2
  omega

theorem hblock_same_disjoint (h:HSeg) (i j:Fin (h.d-1)) (hne:i≠j):
    DisjointRoutes (hBlockStart h i) [north] (hBlockStart h j) [north] := by
  intro p hp hq
  have h1:=(hblock_bounds h i p hp).1
  have h2:=(hblock_bounds h j p hq).1
  exact hne (Fin.ext (by omega))

theorem vblock_same_disjoint (v:VSeg) (i j:Fin (v.d-1)) (hne:i≠j):
    DisjointRoutes (vBlockStart v i) [east] (vBlockStart v j) [east] := by
  intro p hp hq
  have h1:=(vblock_bounds v i p hp).1
  have h2:=(vblock_bounds v j p hq).1
  exact hne (Fin.ext (by omega))

theorem hblock_other_disjoint (h h':HSeg) (hsp:4≤|h.y-h'.y|) (i:Fin (h.d-1)) (j:Fin (h'.d-1)):
    DisjointRoutes (hBlockStart h i) [north] (hBlockStart h' j) [north] := by
  intro p hp hq
  obtain ⟨_,hy,hy',_⟩:=hblock_bounds h i p hp
  obtain ⟨_,hy2,hy2',_⟩:=hblock_bounds h' j p hq
  by_cases h:0≤h.y-h'.y
  · rw [abs_of_nonneg h] at hsp; omega
  · rw [abs_of_nonpos (by omega)] at hsp; omega

theorem vblock_other_disjoint (v v':VSeg) (hsp:4≤|v.x-v'.x|) (i:Fin (v.d-1)) (j:Fin (v'.d-1)):
    DisjointRoutes (vBlockStart v i) [east] (vBlockStart v' j) [east] := by
  intro p hp hq
  obtain ⟨_,hx,hx',_⟩:=vblock_bounds v i p hp
  obtain ⟨_,hx2,hx2',_⟩:=vblock_bounds v' j p hq
  by_cases h:0≤v.x-v'.x
  · rw [abs_of_nonneg h] at hsp; omega
  · rw [abs_of_nonpos (by omega)] at hsp; omega

end Pak

#print axioms Pak.HSeg
#print axioms Pak.VSeg
#print axioms Pak.hStart
#print axioms Pak.hEnd
#print axioms Pak.vStart
#print axioms Pak.vEnd
#print axioms Pak.hPath
#print axioms Pak.vPath
#print axioms Pak.Cross
#print axioms Pak.StrictCross
#print axioms Pak.h_shortest
#print axioms Pak.v_shortest
#print axioms Pak.h_bounds
#print axioms Pak.v_bounds
#print axioms Pak.h_interior_zero
#print axioms Pak.v_interior_zero
#print axioms Pak.cross_collision
#print axioms Pak.h_main_disjoint
#print axioms Pak.v_main_disjoint
#print axioms Pak.hBlockStart
#print axioms Pak.hBlockEnd
#print axioms Pak.vBlockStart
#print axioms Pak.vBlockEnd
#print axioms Pak.hblock_shortest
#print axioms Pak.vblock_shortest
#print axioms Pak.hblock_bounds
#print axioms Pak.vblock_bounds
#print axioms Pak.own_hblock_disjoint
#print axioms Pak.own_vblock_disjoint
#print axioms Pak.other_hblock_disjoint
#print axioms Pak.other_vblock_disjoint
#print axioms Pak.hmain_vblock_disjoint
#print axioms Pak.vmain_hblock_disjoint
#print axioms Pak.hvblock_disjoint
#print axioms Pak.hblock_same_disjoint
#print axioms Pak.vblock_same_disjoint
#print axioms Pak.hblock_other_disjoint
#print axioms Pak.vblock_other_disjoint
