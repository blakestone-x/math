import DirectoryCost
namespace Compact.Machine
open List
def addBack (x z : Counts) : Counts := fun i => x i+z i
def reserve (x z : Counts) (k : Nat) := ∀ i, z i=0 ∨ k ≤ x i

theorem remove_one (x z : Counts) (i k d : Nat) (r : reserve x z k) (h : d ≤ k) :
    decAt (addBack x z) i d = addBack (decAt x i d) z ∧
    reserve (decAt x i d) z (k-d) := by
  constructor
  · funext j;have := r j
    simp only [addBack,decAt];split <;> omega
  · intro j;have := r j;unfold decAt;split <;> omega

def extra (t : Scratch) (z : Counts) : Scratch := {t with colors := addBack t.colors z}

theorem spend_eq (join : Bool) (s : List Nat) (t : Scratch) (z : Counts) (k : Nat)
    (r : reserve t.colors z (k+t.debt)) :
    spend join s (extra t z) = extra (spend join s t) z ∧
      reserve (spend join s t).colors z k := by
  induction s generalizing t with
  | nil => exact ⟨rfl,fun i => by have := r i;rw [spend];omega⟩
  | cons i s ih =>
    let u := slot join i
    let v := slot (!join) i
    let d := min t.debt (t.colors u)
    have e : min t.debt (addBack t.colors z u) = d := by
      have := r u
      unfold addBack d;omega
    obtain ⟨p,a⟩ := remove_one t.colors z u _ d r (by unfold d;omega)
    let y := decAt t.colors u d
    have b : incAt (addBack y z) v d = addBack (incAt y v d) z := by
      funext j;simp only [addBack,incAt];split <;> omega
    let m : Scratch := ⟨incAt y v d,if join then t.fills else incAt t.fills i d,t.debt-d⟩
    have c : reserve m.colors z (k+m.debt) := by
      intro j;have h := a j
      change z j=0 ∨ k+t.debt-d ≤ y j at h
      change z j=0 ∨ k+(t.debt-d) ≤ incAt y v d j
      have : d ≤ t.debt := Nat.min_le_left _ _
      unfold incAt;split <;> omega
    have eq : spend join (i::s) (extra t z) = spend join s (extra m z) := by
      rw [spend]
      change spend join s ⟨incAt (decAt (addBack t.colors z) u (min t.debt (addBack t.colors z u)))
        v (min t.debt (addBack t.colors z u)),if join then t.fills else
        incAt t.fills i (min t.debt (addBack t.colors z u)),t.debt-min t.debt (addBack t.colors z u)⟩ = _
      rw [e,p,b];rfl
    rw [eq];exact ih m c

theorem sum_cap (s : List Nat) (x y : Counts) (k : Nat) (e : ∀ i, min k (x i)=min k (y i)) :
    min k (s.map x).sum = min k (s.map y).sum := by
  induction s with
  | nil => rfl
  | cons i s ih => have := e i;simp only [map_cons,sum_cons];omega

def checkTiny (a : Micro) (i j : Nat) (x : Counts) :=
  let cap := if i < j then a.component else a.closed
  let bands := range 9
  if a.join then
      let hi := ((bands.drop i).map (fun k => x (slot false k))).sum
      let lo := ((bands.take j).map (fun k => x (slot true k)+x (slot false k))).sum
      decide (a.size-cap+(if i<j then a.size else 0) ≤ hi+lo)
    else decide ((bands.map (fun k => x (slot true k))).sum ≤ cap) &&
      (bands.drop (i+1)).all (fun k => x (slot true k) == 0)

theorem check_eq (a : Micro) (i j : Nat) (x z : Counts)
    (h : LegalStep a) (r : reserve x z (3*a.size)) :
    checkTiny a i j (addBack x z) = checkTiny a i j x := by
  obtain ⟨ha,hb,hc⟩ := h
  let c := 3*a.size
  have e (v : Nat) : min c (addBack x z v) = min c (x v) := by
    have := r v;unfold c addBack;omega
  have f (k : Nat) : min c (addBack x z (slot true k)+addBack x z (slot false k)) =
      min c (x (slot true k)+x (slot false k)) := by
    have := e (slot true k);have := e (slot false k);omega
  by_cases hj : a.join=true
  · have := sum_cap ((range 9).drop i) _ _ c (fun k => e (slot false k))
    have := sum_cap ((range 9).take j) _ _ c f
    simp only [checkTiny,hj,if_true,decide_eq_decide]
    unfold c at *
    split <;> constructor <;> intro <;> omega
  · have u : (fun k => addBack x z (slot true k) == 0) = (fun k => x (slot true k) == 0) := by
      funext k;have := e (slot true k);unfold c at *
      rw [Bool.eq_iff_iff, beq_iff_eq,beq_iff_eq];omega
    have := sum_cap (range 9) _ _ c (fun k => e (slot true k))
    simp only [checkTiny,hj,if_false,u]
    apply congrArg (fun b => b && ((range 9).drop (i+1)).all (fun k => x (slot true k) == 0))
    rw [decide_eq_decide];unfold c at *;split <;> omega

def transition (a : Micro) (i j : Nat) (x : Counts) : Delta :=
  if checkTiny a i j x then ⟨.found,x,fun _ => 0⟩ else
    let u := slot a.join i
    let d := min a.size (x u)
    let y := decAt (decAt x u d) (slot (!a.join) i) (a.size-d)
    let m := spend a.join (if a.join then ((range 9).take i).reverse else (range 9).drop (i+1))
      ⟨y,fun _ => 0,a.size-d⟩
    let v := if a.join then spend true ((range 9).take j).reverse {m with debt:=a.size} else m
    ⟨if a.join || v.debt == 0 then .more else .failed,v.colors,v.fills⟩

def liftD (t : Delta) (z : Counts) : Delta := {t with colors := addBack t.colors z}

theorem transition_eq (a : Micro) (i j : Nat) (x z : Counts) (h : LegalStep a)
    (r : reserve x z (3*a.size)) :
    transition a i j (addBack x z) = liftD (transition a i j x) z := by
  unfold transition
  rw [check_eq a i j x z h r]
  split
  · rfl
  · let u := slot a.join i
    let v := slot (!a.join) i
    let d := min a.size (x u)
    have e : min a.size (addBack x z u) = d := by
      have := r u;unfold addBack d;omega
    have dd : d ≤ a.size := Nat.min_le_left _ _
    obtain ⟨p,b⟩ := remove_one x z u _ d r (by omega)
    obtain ⟨q,c⟩ := remove_one _ z v _ (a.size-d) b (by omega)
    let y := decAt (decAt x u d) v (a.size-d)
    let t : Scratch := ⟨y,fun _ => 0,a.size-d⟩
    let ks := if a.join then ((range 9).take i).reverse else (range 9).drop (i+1)
    let m := spend a.join ks t
    have r1 : reserve t.colors z (a.size+t.debt) := by
      intro k
      have ca : z k = 0 ∨ 3*a.size-d-(a.size-d) ≤ y k := c k
      change z k=0 ∨ a.size+(a.size-d) ≤ y k
      omega
    obtain ⟨w,g⟩ := spend_eq a.join ks t z _ r1
    let visitRest := fun s : Scratch =>
      if a.join then spend true ((range 9).take j).reverse {s with debt:=a.size} else s
    have same : visitRest (extra m z) = extra (visitRest m) z := by
      unfold visitRest;split
      · exact (spend_eq true _ {m with debt:=a.size} z 0 (by rw [Nat.zero_add];exact g)).1
      · rfl
    let finish := fun s : Scratch => Delta.mk
      (if a.join || s.debt == 0 then .more else .failed) s.colors s.fills
    dsimp only
    rw [e,p,q]
    change finish (visitRest (spend a.join ks (extra t z))) = liftD (finish (visitRest m)) z
    rw [w,same];rfl

theorem step_exact (w : Window) (a : Micro) (h : LegalStep a) (x : Counts) :
    step w a x = tiny w a x := by
  let y := limitAt (3*a.size) x
  let z := residue (3*a.size) x
  have e : addBack y z = x := by
    funext i;simp only [addBack,y,z,limitAt,residue];omega
  have r : reserve y z (3*a.size) := by intro i;unfold y z residue limitAt;omega
  have k := transition_eq a (if a.join then w.high else w.low)
    (if a.join then w.highEnd else w.lowEnd) y z h r
  rw [e] at k
  simp only [step,snapshot_eq]
  have u : (fun i => x i-limitAt (3*a.size) x i) = z := by
    funext i;unfold z residue limitAt;omega
  have v : (fun i => (tiny w a y).colors i + (x i-limitAt (3*a.size) x i)) =
      addBack (tiny w a y).colors z := by
    funext i;rw [←u];rfl
  rw [v];exact k.symm

-- Independent of all clipping, restoring, freezing and caches.
def raw (w : Window) : List Micro → Counts → Answer
| [],x => ⟨.more,0,x,fun _ => 0⟩
| a::s,x =>
  let d := tiny w a x
  if d.stop = .more then
    let t := raw w s d.colors
    ⟨t.stop,t.used+1,t.colors,fun i => t.fills i+d.fills i⟩
  else ⟨d.stop,1,d.colors,d.fills⟩

theorem raw_eq (w : Window) (s : List Micro) (x : Counts) (h : ∀ a ∈ s, LegalStep a) :
    execute w s x = raw w s x := by
  induction s generalizing x with
  | nil => rfl
  | cons a s ih =>
    rw [execute,raw,step_exact _ _ (h a (by simp))]
    have v : execute w s = raw w s := by
      funext y;exact ih y (fun b m => h b (mem_cons_of_mem _ m))
    rw [v]

theorem cached_raw (x : Engine.Input) (h : 512 ≤ Engine.bitsR x)
    (s : List (Query (Engine.bitsR x/512))) :
    let b := Engine.bitsR x/512
    (portionBatch s).1 = s.map (fun q => raw q.w q.s q.x) ∧
    roots b + s.length*4 + (portionBatch s).2*(leaves b+b) ≤ s.length*4 + 4*Engine.vertices x := by
  obtain ⟨e,k⟩ := key_budget x h s
  refine ⟨e.trans ?_,k⟩
  exact map_congr_left (fun q _ => raw_eq _ _ _ q.legal)

end Compact.Machine
#print axioms Compact.Machine.cached_raw
