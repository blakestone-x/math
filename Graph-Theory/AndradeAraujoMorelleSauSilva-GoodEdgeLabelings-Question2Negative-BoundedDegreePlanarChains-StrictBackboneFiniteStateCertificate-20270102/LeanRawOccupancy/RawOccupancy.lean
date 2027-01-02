import MaskSemantics
namespace GelChain

/-- Equality of occupied nonempty patterns disregards token identities, duplicates
    and empty patterns; the active mask must still agree exactly. -/
def OccupancyEq (s t : State) : Prop :=
  s.active=t.active ∧ ∀ p, p≠0 → (p∈s.patterns ↔ p∈t.patterns)

def rawIntroduce (s : State) (x : Nat) : State :=
  if s.active.testBit x then s else ⟨s.active ||| (1<<<x),(1<<<x)::s.patterns⟩

def rawStep (s : State) (ab : Nat×Nat) : Option State :=
  let a:=ab.1
  let b:=ab.2
  let s:=rawIntroduce (rawIntroduce s a) b
  if s.patterns.any (fun p=>p.testBit a && p.testBit b) then none else
    some ⟨s.active,s.patterns.map (fun p=>
      if p.testBit a || p.testBit b then p ||| (1<<<a) ||| (1<<<b) else p)⟩

def rawShift (s : State) : State :=
  ⟨s.active>>>5,s.patterns.map (·>>>5)⟩

def rawForget (s : State) : State :=
  ⟨forgetMask s.active,s.patterns.map forgetMask⟩

theorem occupancyEq_any (s t : State) (h : OccupancyEq s t) (a b : Nat) :
    s.patterns.any (fun p=>p.testBit a && p.testBit b)=
      t.patterns.any (fun p=>p.testBit a && p.testBit b) := by
  apply Bool.eq_iff_iff.mpr
  rw [occupied_collision,occupied_collision]
  constructor <;> rintro ⟨p,hp,ha,hb⟩
  · have hp0 : p≠0 := by intro he; simp [he] at ha
    exact ⟨p,(h.2 p hp0).mp hp,ha,hb⟩
  · have hp0 : p≠0 := by intro he; simp [he] at ha
    exact ⟨p,(h.2 p hp0).mpr hp,ha,hb⟩

theorem introduce_occupancy (s t : State) (h : OccupancyEq s t) (a : Nat) :
    OccupancyEq (introduce s a) (rawIntroduce t a) := by
  unfold introduce rawIntroduce
  rw [h.1]
  split
  · exact h
  · refine ⟨rfl,?_⟩
    intro p hp
    change p∈canonical ((1<<<a)::s.patterns) ↔ p∈(1<<<a)::t.patterns
    rw [canonical_mem,and_iff_left hp]
    simp only [List.mem_cons]
    exact or_congr Iff.rfl (h.2 p hp)

theorem mapped_occupancy (s t : State) (h : OccupancyEq s t)
    (f : Nat→Nat) (h0 : f 0=0) (A : Nat→Nat) :
    OccupancyEq ⟨A s.active,canonical (s.patterns.map f)⟩ ⟨A t.active,t.patterns.map f⟩ := by
  refine ⟨congrArg A h.1,?_⟩
  intro p hp
  change p∈canonical (s.patterns.map f) ↔ p∈t.patterns.map f
  rw [canonical_mem,and_iff_left hp]
  simp only [List.mem_map]
  constructor <;> rintro ⟨x,hx,rfl⟩
  · have hx0 : x≠0 := by intro he; exact hp (by simp [he,h0])
    exact ⟨x,(h.2 x hx0).mp hx,rfl⟩
  · have hx0 : x≠0 := by intro he; exact hp (by simp [he,h0])
    exact ⟨x,(h.2 x hx0).mpr hx,rfl⟩

theorem shift_occupancy (s t : State) (h : OccupancyEq s t) :
    OccupancyEq (shift s) (rawShift t) := by
  exact mapped_occupancy s t h (·>>>5) (by rfl) (·>>>5)

theorem forget_occupancy (s t : State) (h : OccupancyEq s t) :
    OccupancyEq (forget s) (rawForget t) := by
  exact mapped_occupancy s t h forgetMask (by rfl) forgetMask

def OptionOccupancy : Option State→Option State→Prop
  | none,none=>True
  | some s,some t=>OccupancyEq s t
  | _,_=>False

theorem edgeStep_occupancy (s t : State) (h : OccupancyEq s t) (a b : Nat) :
    OptionOccupancy (edgeStep s (a,b)) (rawStep t (a,b)) := by
  have hi := introduce_occupancy (introduce s a) (rawIntroduce t a)
    (introduce_occupancy s t h a) b
  unfold edgeStep rawStep
  dsimp only
  rw [occupancyEq_any _ _ hi a b]
  split
  · trivial
  · exact mapped_occupancy _ _ hi (fun p=>if p.testBit a || p.testBit b then
      p ||| (1<<<a) ||| (1<<<b) else p) (by simp) id

end GelChain

#print axioms GelChain.OccupancyEq
#print axioms GelChain.rawIntroduce
#print axioms GelChain.rawStep
#print axioms GelChain.rawShift
#print axioms GelChain.rawForget
#print axioms GelChain.occupancyEq_any
#print axioms GelChain.introduce_occupancy
#print axioms GelChain.mapped_occupancy
#print axioms GelChain.shift_occupancy
#print axioms GelChain.forget_occupancy
#print axioms GelChain.OptionOccupancy
#print axioms GelChain.edgeStep_occupancy
