module
public import LX9Base
@[expose] public section
namespace LX9

def oppRow (r : Row) : Row := ⟨-r.a,-r.b,-r.c,r.d⟩
theorem base_symmetric : baseRows.all (fun r=>decide (oppRow r ∈ baseRows)) = true := by decide
theorem opp_mem {r : Row} (h : r∈baseRows) : oppRow r∈baseRows := by
  exact of_decide_eq_true (List.all_eq_true.mp base_symmetric r h)

def dotZ (r : Row) (z : ZTriple) : ℤ := r.a*z.1+r.b*z.2.1+r.c*z.2.2
def goodShort (z : ZTriple) : Bool := baseRows.all (fun r=>decide (dotZ r z≤2*r.d))
def signedDirs : List ZTriple :=
  [(0,0,0),(-1,-1,1),(1,1,-1),(-1,0,0),(1,0,0),(-1,0,1),(1,0,-1),
    (-1,1,-1),(1,-1,1),(-1,1,0),(1,-1,0),(0,-1,0),(0,1,0),
    (0,-1,1),(0,1,-1),(0,-1,2),(0,1,-2),(0,0,-1),(0,0,1)]

def dirAt (i j : Fin 3) (k : Fin 5) : ZTriple :=
  ((i.val:ℤ)-1,(j.val:ℤ)-1,(k.val:ℤ)-2)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem short_table : ∀ (i j : Fin 3) (k : Fin 5),
    goodShort (dirAt i j k)=true → dirAt i j k ∈ signedDirs := by decide

theorem short_in_dirs (z : ZTriple) (h : goodShort z = true) : z∈signedDirs := by
  have hrow (r : Row) (hr : r∈baseRows) : dotZ r z≤2*r.d :=
    of_decide_eq_true (List.all_eq_true.mp h r hr)
  have h1 := hrow ⟨20,0,0,15⟩ (by decide)
  have h2 := hrow ⟨-20,0,0,15⟩ (by decide)
  have h3 := hrow ⟨0,20,0,15⟩ (by decide)
  have h4 := hrow ⟨0,-20,0,15⟩ (by decide)
  have h5 := hrow ⟨0,0,20,21⟩ (by decide)
  have h6 := hrow ⟨0,0,-20,21⟩ (by decide)
  norm_num [dotZ] at h1 h2 h3 h4 h5 h6
  let i : Fin 3 := ⟨(z.1+1).toNat,by omega⟩
  let j : Fin 3 := ⟨(z.2.1+1).toNat,by omega⟩
  let k : Fin 5 := ⟨(z.2.2+2).toNat,by omega⟩
  have he : dirAt i j k=z := by
    apply Prod.ext
    · change ((z.1+1).toNat:ℤ)-1=z.1
      omega
    · apply Prod.ext
      · change ((z.2.1+1).toNat:ℤ)-1=z.2.1
        omega
      · change ((z.2.2+2).toNat:ℤ)-2=z.2.2
        omega
  exact he ▸ short_table i j k (he ▸ h)

theorem short_of_pair {p q : Point} (hp : Sat baseRows p) (hq : Sat baseRows q)
    (z : ZTriple) (he : p-q=castZ z) : z∈signedDirs := by
  apply short_in_dirs
  apply List.all_eq_true.mpr
  intro r hr
  have h1 := hp r hr
  have h2 := hq (oppRow r) (opp_mem hr)
  unfold Row.holds at h1 h2
  unfold oppRow at h2
  push_cast at h2
  have h3 : (r.a:ℝ)*(p-q).1+(r.b:ℝ)*(p-q).2.1+
      (r.c:ℝ)*(p-q).2.2≤2*(r.d:ℝ) := by
    change (r.a:ℝ)*(p.1-q.1)+(r.b:ℝ)*(p.2.1-q.2.1)+
      (r.c:ℝ)*(p.2.2-q.2.2)≤2*(r.d:ℝ)
    linarith
  rw [he] at h3
  unfold castZ at h3
  change (r.a:ℝ)*(z.1:ℝ)+(r.b:ℝ)*(z.2.1:ℝ)+(r.c:ℝ)*(z.2.2:ℝ)≤2*(r.d:ℝ) at h3
  have h4 : dotZ r z≤2*r.d := by
    unfold dotZ
    exact_mod_cast h3
  exact decide_eq_true h4

def det3 (u v w : ZTriple) : ℤ :=
  u.1*(v.2.1*w.2.2-v.2.2*w.2.1)
  -u.2.1*(v.1*w.2.2-v.2.2*w.1)
  +u.2.2*(v.1*w.2.1-v.2.1*w.1)

def path (a b c : ZTriple) : List ZTriple := [0,a,a+b,a+b+c]
def family (a b c : ZTriple) : List (List ZTriple) :=
  [path a b c,path a c b,path b a c,path b c a,path c a b,path c b a]
def U1 : List ZTriple := [(0,0,0),(0,0,1),(1,-1,1),(1,0,0)]
def U2 : List ZTriple := [(0,0,0),(0,0,1),(0,1,0),(1,0,0)]
def embeds (u t : List ZTriple) : Bool :=
  t.any (fun w=>u.all (fun v=>decide (v+w ∈ t)))
def reject (a b c : ZTriple) : Bool :=
  (family a b c).any (fun t=>embeds U1 t || embeds U2 t)
def partials (a b c : ZTriple) : List ZTriple := [a,b,c,a+b,b+c,a+c,a+b+c]
def validPartial (a b c : ZTriple) : Bool :=
  (partials a b c).all (fun v=>decide (v∈signedDirs))
def getDir (i : Fin 19) : ZTriple := signedDirs.getD i.val 0

def rejectProp (i j k : Fin 19) : Prop :=
  |det3 (getDir i) (getDir j) (getDir k)|=1 →
  validPartial (getDir i) (getDir j) (getDir k)=true →
  reject (getDir i) (getDir j) (getDir k)=true

instance (i j k : Fin 19) : Decidable (rejectProp i j k) := by
  unfold rejectProp
  infer_instance

set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case0 : ∀ j k : Fin 19, rejectProp ⟨0,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case1 : ∀ j k : Fin 19, rejectProp ⟨1,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case2 : ∀ j k : Fin 19, rejectProp ⟨2,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case3 : ∀ j k : Fin 19, rejectProp ⟨3,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case4 : ∀ j k : Fin 19, rejectProp ⟨4,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case5 : ∀ j k : Fin 19, rejectProp ⟨5,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case6 : ∀ j k : Fin 19, rejectProp ⟨6,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case7 : ∀ j k : Fin 19, rejectProp ⟨7,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case8 : ∀ j k : Fin 19, rejectProp ⟨8,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case9 : ∀ j k : Fin 19, rejectProp ⟨9,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case10 : ∀ j k : Fin 19, rejectProp ⟨10,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case11 : ∀ j k : Fin 19, rejectProp ⟨11,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case12 : ∀ j k : Fin 19, rejectProp ⟨12,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case13 : ∀ j k : Fin 19, rejectProp ⟨13,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case14 : ∀ j k : Fin 19, rejectProp ⟨14,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case15 : ∀ j k : Fin 19, rejectProp ⟨15,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case16 : ∀ j k : Fin 19, rejectProp ⟨16,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case17 : ∀ j k : Fin 19, rejectProp ⟨17,by decide⟩ j k := by decide
set_option maxRecDepth 200000 in
set_option maxHeartbeats 30000000 in
theorem reject_case18 : ∀ j k : Fin 19, rejectProp ⟨18,by decide⟩ j k := by decide
theorem reject_table (i j k : Fin 19) : rejectProp i j k := by
  fin_cases i
  · exact reject_case0 j k
  · exact reject_case1 j k
  · exact reject_case2 j k
  · exact reject_case3 j k
  · exact reject_case4 j k
  · exact reject_case5 j k
  · exact reject_case6 j k
  · exact reject_case7 j k
  · exact reject_case8 j k
  · exact reject_case9 j k
  · exact reject_case10 j k
  · exact reject_case11 j k
  · exact reject_case12 j k
  · exact reject_case13 j k
  · exact reject_case14 j k
  · exact reject_case15 j k
  · exact reject_case16 j k
  · exact reject_case17 j k
  · exact reject_case18 j k

#print axioms short_table
#print axioms short_of_pair
#print axioms reject_table
end LX9
