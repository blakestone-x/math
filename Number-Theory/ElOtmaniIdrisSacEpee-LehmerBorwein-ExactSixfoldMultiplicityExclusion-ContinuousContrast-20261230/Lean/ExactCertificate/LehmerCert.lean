-- Lean core only. Exact ternary certificate tree and integer arithmetic.
namespace LehmerCert
inductive Digit where
  | neg | zero | pos
  deriving DecidableEq

def value : Digit→Int
  | .neg => -1
  | .zero => 0
  | .pos => 1

abbrev Prefix := List Digit
abbrev Witness := Prefix × List Int

def streamPrefix (a:Nat→Digit) : Nat→Prefix
  | 0 => [.pos]
  | n+1 => streamPrefix a n ++ [a n]

def extend (p:Prefix) : List Prefix :=
  [p++[.neg],p++[.zero],p++[.pos]]

def frontier (C:List Prefix) : Nat→List Prefix
  | 0 => [[.pos]]
  | n+1 => ((frontier C n).flatMap extend).filter (fun p=>decide (p∉C))

theorem prefix_length (a:Nat→Digit) (n:Nat) : (streamPrefix a n).length=n+1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [streamPrefix,ih]

theorem prefix_frontier (C:List Prefix) (a:Nat→Digit) (n:Nat)
    (h:∀ j,j≤n→streamPrefix a j∉C) : streamPrefix a n∈frontier C n := by
  induction n with
  | zero => simp [streamPrefix,frontier]
  | succ n ih =>
    rw [frontier,List.mem_filter]
    constructor
    · apply List.mem_flatMap.mpr
      refine ⟨streamPrefix a n,ih (fun j hj=>h j (by omega)),?_⟩
      change streamPrefix a n++[a n]∈extend (streamPrefix a n)
      cases a n <;> simp [extend]
    · exact decide_eq_true (h (n+1) (by omega))

theorem cover_if_empty (C:List Prefix) (N:Nat) (h:frontier C N=[]) :
    ∀ a:Nat→Digit,∃ n,n≤N ∧ streamPrefix a n∈C := by
  intro a
  apply Classical.byContradiction
  intro hn
  have hp:∀j,j≤N→streamPrefix a j∉C := by
    intro j hj hmem
    exact hn ⟨j,hj,hmem⟩
  have e:=prefix_frontier C a N hp
  rw [h] at e
  exact List.not_mem_nil e

def scaleCoeffs (C:List Int) : List Int :=
  C.zipIdx.map fun (c,j)=>c*20^(5-j)
def evalPoly (C:List Int) (s:Int) : Int := C.foldr (fun c v=>c+s*v) 0
def absI (x:Int) : Int := Int.ofNat x.natAbs

def truncG (w:Witness) : List Int :=
  let k:=w.1.length-1
  let C:=scaleCoeffs w.2
  (w.1.zipIdx.map fun (a,i)=>value a*evalPoly C ((i:Int)-(k:Int))) ++
    ((List.range 240).map fun (j:Nat)=>absI (evalPoly C ((j: Int)+1)))

def derivative (G:List Int) : List Int :=
  (G.drop 1).zipIdx 1 |>.map fun (v,i)=>v*(i:Int)

def homogeneous (G:List Int) (X H:Int) : Int :=
  (G.foldl (fun (acc,powX) g=>(H*acc+g*powX,powX*X)) (0,1)).1

def boundNumerator (w:Witness) : Int :=
  let G:=truncG w
  let M:=w.1.length-1+240
  let H:Int:=20000
  let D:Int:=10000
  let B:Int:=8502
  let X:Int:=17003
  let m0:=homogeneous G X H
  let m1:=homogeneous (derivative G) X H
  let m2:=homogeneous (derivative (derivative (G.map absI))) (2*B) H
  let nom:=2*(m0+absI m1)+m2
  let den:=2*H^M
  let K:=(scaleCoeffs w.2).foldl (fun s c=>s+absI c) 0
  let rhoD:=D*241^5
  let rhoN:=B*242^5
  let tailN:=K*241^5*B^(M+1)*rhoD
  let tailD:=D^(M+1)*(rhoD-rhoN)
  nom*tailD+tailN*den

def strictCheck (w:Witness) : Bool := decide (boundNumerator w<0)

theorem positive_tail_denominator : (10000:Int)*241^5-8502*242^5>0 := by decide

def certificate : List Witness := [
  ([.pos,.zero],[-47983195,403197422,-1000000000,1000000000,-422619714,62194662]),
  ([.pos,.pos],[-203148843,1000000000,-1000000000,-503993923,909296593,-250462163]),
  ([.pos,.neg,.zero],[-22171852,245072681,-786833253,1000000000,-528592023,96107641]),
  ([.pos,.neg,.pos],[-55880141,417475378,-1000000000,1000000000,-429277145,64676341]),
  ([.pos,.neg,.neg,.pos],[-12941756,191315286,-713398961,1000000000,-568772218,109379273]),
  ([.pos,.neg,.neg,.neg,.neg],[311407741,-1000000000,397534179,1000000000,-892403356,192962588]),
  ([.pos,.neg,.neg,.neg,.zero],[205617022,-1000000000,941490711,633038745,-1000000000,270274824]),
  ([.pos,.neg,.neg,.zero,.neg],[202781092,-1000000000,1000000000,529239574,-952215523,264355946]),
  ([.pos,.neg,.neg,.zero,.pos],[-11002687,167757540,-671454165,1000000000,-597193192,119438638]),
  ([.pos,.neg,.neg,.neg,.pos,.neg],[235579722,-1000000000,777113105,766978083,-1000000000,256271705]),
  ([.pos,.neg,.neg,.neg,.pos,.zero],[177780477,-983503979,1000000000,591163164,-1000000000,271199011]),
  ([.pos,.neg,.neg,.zero,.zero,.neg],[229906737,-1000000000,842013480,713274616,-1000000000,261074496]),
  ([.pos,.neg,.neg,.zero,.zero,.pos],[-4506358,116926881,-584369481,1000000000,-657011657,141292829]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.neg],[187700221,-1000000000,1000000000,597383102,-1000000000,270475201]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.zero],[53102796,-431500743,1000000000,-918321401,348957630,-45026791]),
  ([.pos,.neg,.neg,.zero,.zero,.zero,.neg],[241032926,-1000000000,700007832,861837760,-1000000000,242007837]),
  ([.pos,.neg,.neg,.zero,.zero,.zero,.zero],[181558340,-1000000000,1000000000,613539005,-1000000000,267635429]),
  ([.pos,.neg,.neg,.zero,.zero,.zero,.pos],[-3583601,96015437,-535124298,1000000000,-705693665,160384924]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.neg],[56108188,-448531886,1000000000,-857123192,290602082,-30589693]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.zero],[31355140,-327032300,926988031,-1000000000,439416298,-65584522]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.neg],[20250000,-280285714,873321429,-1000000000,460714286,-71428571]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.pos],[-81305225,484839597,-1000000000,924992362,-391078521,61106019]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.neg],[15397031,-223129835,786661091,-1000000000,501777127,-83629521]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.pos],[-325758815,1000000000,-309067604,-1000000000,787271221,-152444801]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.zero],[-229747181,1000000000,-1000000000,-65860890,370854201,-94087406]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.pos],[-591401527,1000000000,1000000000,-1000000000,-764942734,454734329]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.neg],[6493056,-162347884,698388648,-1000000000,543530544,-96200096]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.pos],[-295040827,1000000000,-376384091,-1000000000,815613459,-157951409]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.zero],[-226711849,1000000000,-597821786,-1000000000,992239471,-214539049]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.pos],[-307618974,1000000000,-283538755,-1000000000,711700488,-120542759]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.zero],[-190145988,1000000000,-809089613,-829638025,1000000000,-234564180]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.pos],[-255379896,1000000000,-528633594,-1000000000,935810407,-196202776]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.zero],[-155133982,995310635,-1000000000,-681267738,1000000000,-243760112]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.pos],[-187016335,1000000000,-867333665,-797068045,1000000000,-232829987]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.pos],[-156010806,1000000000,-1000000000,-689003952,1000000000,-241132623]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.neg],[73368341,-450124466,1000000000,-1000000000,445300774,-70142016]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.zero],[-63102077,735121400,-1000000000,-507356673,1000000000,-270624065]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.pos],[-155829492,1000000000,-1000000000,-711867347,1000000000,-236153338]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.neg],[302638812,-1000000000,1000000000,-337641781,5961086,9753185]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.zero],[13792832,-161089280,636733732,-1000000000,622445772,-125746621]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.pos,.zero],[-29950595,390881166,-1000000000,893195609,-310723053,35511206]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.pos,.pos],[-98330884,815212470,-1000000000,-574124921,1000000000,-257645925]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.neg,.zero],[-14322728,334003222,-1000000000,1000000000,-391919641,51840521]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.neg,.pos],[-57180755,675264537,-1000000000,-442879872,1000000000,-281840462]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.pos,.neg],[20561021,-199466646,682769751,-1000000000,608668921,-122963418]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.pos,.pos],[-51512074,617909277,-1000000000,-375912539,1000000000,-294104693]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.pos,.neg,.neg],[801372635,-1000000000,-1000000000,262548395,1000000000,-356006799]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.pos,.neg,.pos],[-14287716,333302382,-1000000000,1000000000,-386903903,49684266]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.neg,.neg,.neg],[1000000000,-1000000000,-1000000000,-324915,1000000000,-304382342]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.neg,.neg,.zero],[814211301,-1000000000,-1000000000,198063657,1000000000,-341988825]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.pos,.zero,.neg],[606605079,-1000000000,-1000000000,1000000000,421508174,-254378892]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.pos,.zero,.pos],[-46081331,562904806,-1000000000,-306073937,1000000000,-307578558]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.pos,.neg,.zero,.neg],[1000000000,-1000000000,-1000000000,-10718555,1000000000,-299762947]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.pos,.neg,.zero,.zero],[637330720,-1000000000,-1000000000,503767114,1000000000,-409651483]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.neg,.neg,.pos,.neg],[1000000000,-1000000000,-1000000000,1588921,1000000000,-301332778]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.neg,.neg,.pos,.zero],[716300319,-1000000000,-1000000000,384991180,1000000000,-384662771]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.pos,.zero,.zero,.neg],[718164593,-1000000000,-1000000000,371527977,1000000000,-377198482]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.pos,.zero,.zero,.pos],[-20423280,458851368,-1000000000,-203492679,1000000000,-326390099]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.pos,.neg,.zero,.pos,.neg],[801372635,-1000000000,-1000000000,262548395,1000000000,-356006799]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.pos,.neg,.zero,.pos,.zero],[378679299,-1000000000,1045622,1000000000,-518209577,66862134]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.pos,.neg,.zero,.pos,.pos],[-11864320,281933702,-941956829,1000000000,-398303996,51394064]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.neg,.neg,.pos,.pos,.neg],[888758719,-1000000000,-1000000000,161534783,1000000000,-337212576]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.neg,.neg,.pos,.pos,.zero],[544410778,-1000000000,-1000000000,1000000000,555554888,-315236543]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.pos,.zero,.zero,.zero,.neg],[906524951,-1000000000,-1000000000,89279480,1000000000,-319312913]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.pos,.zero,.zero,.zero,.zero],[627966526,-1000000000,-1000000000,583809090,1000000000,-430165185]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.neg,.neg,.pos,.pos,.pos,.neg],[637330720,-1000000000,-1000000000,503767114,1000000000,-409651483]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.neg,.neg,.pos,.pos,.pos,.zero],[329211613,-1000000000,134029331,1000000000,-610319796,94519629]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.pos,.zero,.zero,.zero,.pos,.neg],[705052435,-1000000000,-1000000000,458010113,1000000000,-402558054]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.pos,.zero,.zero,.zero,.pos,.zero],[489480316,-1000000000,-1000000000,777294052,1000000000,-471399940]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.neg,.neg,.pos,.pos,.pos,.pos,.neg],[481615890,-1000000000,-1000000000,1000000000,718225971,-390866728]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.neg,.neg,.pos,.pos,.pos,.pos,.zero],[279761962,-1000000000,308291278,1000000000,-740664358,135553208]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.zero,.neg,.neg,.pos,.pos,.pos,.pos,.pos],[-8054795,198493151,-796776256,1000000000,-471232877,73059361]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.pos,.zero,.zero,.zero,.pos,.pos,.neg],[553014527,-1000000000,-1000000000,737510716,1000000000,-472905754]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.pos,.zero,.zero,.zero,.pos,.pos,.zero],[417416348,-1000000000,-1000000000,1000000000,1000000000,-532653793]),
  ([.pos,.neg,.neg,.neg,.pos,.pos,.pos,.pos,.zero,.zero,.neg,.zero,.neg,.neg,.neg,.neg,.zero,.pos,.zero,.zero,.zero,.pos,.pos,.pos],[-8134712,202804360,-851218558,1000000000,-395751817,44717719])
]

def leaves : List Prefix := certificate.map Prod.fst

set_option maxRecDepth 100000 in
set_option maxHeartbeats 2000000 in
theorem complete_depth23 : frontier leaves 23=[] := by decide +kernel

theorem every_stream_hit (a:Nat→Digit) :
    ∃ n,n≤23 ∧ ∃w,w∈certificate ∧ w.1=streamPrefix a n := by
  obtain ⟨n,hn,hmem⟩:=cover_if_empty leaves 23 complete_depth23 a
  obtain ⟨w,hw,he⟩:=List.mem_map.mp hmem
  exact ⟨n,hn,w,hw,he⟩

def ceilDiv (x d:Int) : Int := -((-x)/d)

def evalUpper (G:List Int) (x d:Int) : Int :=
  G.foldr (fun g acc=>g+ceilDiv (x*acc) d) 0
def evalLower (G:List Int) (x d:Int) : Int :=
  G.foldr (fun g acc=>g+(x*acc)/d) 0

def powUpper (x d scale:Int) : Nat→Int
  | 0 => scale
  | n+1 => ceilDiv (x*powUpper x d scale n) d

def fastBound (w:Witness) : Int :=
  let G:=truncG w
  let M:=w.1.length-1+240
  let H:Int:=20000
  let D:Int:=10000
  let B:Int:=8502
  let X:Int:=17003
  let m0:=evalUpper G X H
  let dG:=derivative G
  let m1:=max (absI (evalLower dG X H)) (absI (evalUpper dG X H))
  let m2:=evalUpper (derivative (derivative (G.map absI))) B D
  let K:=(scaleCoeffs w.2).foldl (fun s c=>s+absI c) 0
  let rhoD:=D*241^5
  let rhoN:=B*242^5
  let scale:Int:=10^40
  let p:=powUpper B D scale (M+1)
  let tail:=ceilDiv (K*241^5*p*rhoD) (scale*(rhoD-rhoN))
  m0+ceilDiv m1 H+ceilDiv m2 (2*H^2)+tail

set_option maxRecDepth 100000 in
set_option maxHeartbeats 2000000 in
theorem all_fast_checks : certificate.all (fun w=>decide (fastBound w<0))=true := by decide +kernel

def scaledPoly (G:List Int) (x d:Int) : Int :=
  match G with
  | [] => 0
  | g::gs => g*d^(gs.length+1)+x*scaledPoly gs x d

theorem floor_mul_le (x d:Int) (hd:0<d) : (x/d)*d≤x := by
  have h:=Int.emod_add_mul_ediv x d
  have hn:=Int.emod_nonneg x (by omega : d≠0)
  rw [Int.mul_comm]
  omega

theorem ceil_mul_ge (x d:Int) (hd:0<d) : x≤ceilDiv x d*d := by
  have e:=floor_mul_le (-x) d hd
  unfold ceilDiv
  rw [Int.neg_mul]
  omega

theorem evalUpper_sound (G:List Int) (x d:Int) (hx:0≤x) (hd:0<d) :
    scaledPoly G x d≤evalUpper G x d*d^G.length := by
  induction G with
  | nil => simp [scaledPoly,evalUpper]
  | cons g G ih =>
    have hp:0≤d^G.length:=Int.pow_nonneg (Int.le_of_lt hd)
    have e1:=Int.mul_le_mul_of_nonneg_left ih hx
    have e2:=Int.mul_le_mul_of_nonneg_right (ceil_mul_ge (x*evalUpper G x d) d hd) hp
    change g*d^(G.length+1)+x*scaledPoly G x d≤
      (g+ceilDiv (x*evalUpper G x d) d)*d^(G.length+1)
    calc
      g*d^(G.length+1)+x*scaledPoly G x d ≤
          g*d^(G.length+1)+x*(evalUpper G x d*d^G.length) := by omega
      _ = g*d^(G.length+1)+(x*evalUpper G x d)*d^G.length := by rw [Int.mul_assoc]
      _ ≤ g*d^(G.length+1)+(ceilDiv (x*evalUpper G x d) d*d)*d^G.length := by omega
      _ = (g+ceilDiv (x*evalUpper G x d) d)*d^(G.length+1) := by
        simp [Int.add_mul,Int.mul_add,Int.pow_succ,Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]

theorem evalLower_sound (G:List Int) (x d:Int) (hx:0≤x) (hd:0<d) :
    evalLower G x d*d^G.length≤scaledPoly G x d := by
  induction G with
  | nil => simp [scaledPoly,evalLower]
  | cons g G ih =>
    have hp:0≤d^G.length:=Int.pow_nonneg (Int.le_of_lt hd)
    have e1:=Int.mul_le_mul_of_nonneg_left ih hx
    have e2:=Int.mul_le_mul_of_nonneg_right (floor_mul_le (x*evalLower G x d) d hd) hp
    change (g+(x*evalLower G x d)/d)*d^(G.length+1)≤
      g*d^(G.length+1)+x*scaledPoly G x d
    calc
      (g+(x*evalLower G x d)/d)*d^(G.length+1) =
        g*d^(G.length+1)+(((x*evalLower G x d)/d)*d)*d^G.length := by
          simp [Int.add_mul,Int.mul_add,Int.pow_succ,Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
      _ ≤ g*d^(G.length+1)+(x*evalLower G x d)*d^G.length := by omega
      _ = g*d^(G.length+1)+x*(evalLower G x d*d^G.length) := by rw [Int.mul_assoc]
      _ ≤ g*d^(G.length+1)+x*scaledPoly G x d := by omega

theorem powUpper_sound (x d scale:Int) (hx:0≤x) (hd:0<d) (n:Nat) :
    scale*x^n≤powUpper x d scale n*d^n := by
  induction n with
  | zero => simp [powUpper]
  | succ n ih =>
    have e1:=Int.mul_le_mul_of_nonneg_right ih hx
    have hp:0≤d^n:=Int.pow_nonneg (Int.le_of_lt hd)
    have e2:=Int.mul_le_mul_of_nonneg_right
      (ceil_mul_ge (x*powUpper x d scale n) d hd) hp
    calc
      scale*x^(n+1) = (scale*x^n)*x := by rw [Int.pow_succ,Int.mul_assoc]
      _ ≤ (powUpper x d scale n*d^n)*x := e1
      _ = (x*powUpper x d scale n)*d^n := by
        simp [Int.mul_comm,Int.mul_left_comm]
      _ ≤ (ceilDiv (x*powUpper x d scale n) d*d)*d^n := e2
      _ = powUpper x d scale (n+1)*d^(n+1) := by
        simp [powUpper,Int.pow_succ,Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]

theorem absI_of_nonneg {x:Int} (h:0≤x) : absI x=x := by
  cases x with
  | ofNat n => rfl
  | negSucc n => omega

theorem absI_of_nonpos {x:Int} (h:x≤0) : absI x=-x := by
  cases x with
  | ofNat n =>
    change (n:Int)≤0 at h
    have e:n=0:=by omega
    subst n
    rfl
  | negSucc n => rfl

theorem absI_ge (x:Int) : x≤absI x ∧ -x≤absI x := by
  by_cases hx:0≤x
  · rw [absI_of_nonneg hx]; omega
  · rw [absI_of_nonpos (by omega)]; omega

theorem abs_interval {z L U p:Int} (hp:0≤p) (hl:L*p≤z) (hu:z≤U*p) :
    absI z≤max (absI L) (absI U)*p := by
  by_cases hz:0≤z
  · rw [absI_of_nonneg hz]
    exact Int.le_trans hu (Int.mul_le_mul_of_nonneg_right
      (Int.le_trans (absI_ge U).1 (Int.le_max_right _ _)) hp)
  · rw [absI_of_nonpos (by omega)]
    have e:=Int.mul_le_mul_of_nonneg_right
      (Int.le_trans (absI_ge L).2 (Int.le_max_left (absI L) (absI U))) hp
    rw [Int.neg_mul] at e
    omega

theorem derivative_abs_upper (G:List Int) (x d:Int) (hx:0≤x) (hd:0<d) :
    absI (scaledPoly G x d)≤max (absI (evalLower G x d)) (absI (evalUpper G x d))*d^G.length :=
  abs_interval (Int.pow_nonneg (Int.le_of_lt hd)) (evalLower_sound G x d hx hd)
    (evalUpper_sound G x d hx hd)

abbrev Fraction := Int×Int
def ratAdd (a b:Fraction) : Fraction :=
  (a.1*b.2+b.1*a.2,a.2*b.2)

def UpperBound (a:Fraction) (k:Int) : Prop :=
  0<a.2 ∧ a.1≤k*a.2

theorem upper_div {a:Fraction} {k d:Int} (h:UpperBound a k) (hd:0<d) :
    UpperBound (a.1,d*a.2) (ceilDiv k d) := by
  refine ⟨Int.mul_pos hd h.1,?_⟩
  change a.1≤ceilDiv k d*(d*a.2)
  have e:=Int.mul_le_mul_of_nonneg_right (ceil_mul_ge k d hd) (Int.le_of_lt h.1)
  rw [Int.mul_assoc] at e
  exact Int.le_trans h.2 e

theorem upper_add {a b:Fraction} {u v:Int} (ha:UpperBound a u) (hb:UpperBound b v) :
    UpperBound (ratAdd a b) (u+v) := by
  refine ⟨Int.mul_pos ha.1 hb.1,?_⟩
  change a.1*b.2+b.1*a.2≤(u+v)*(a.2*b.2)
  have h1:=Int.mul_le_mul_of_nonneg_right ha.2 (Int.le_of_lt hb.1)
  have h2:=Int.mul_le_mul_of_nonneg_right hb.2 (Int.le_of_lt ha.1)
  calc
    a.1*b.2+b.1*a.2≤u*a.2*b.2+v*b.2*a.2 := by omega
    _=(u+v)*(a.2*b.2) := by simp [Int.mul_add,Int.mul_comm,Int.mul_left_comm]

theorem upper_negative {a:Fraction} {k:Int} (h:UpperBound a k) (hk:k<0) :
    a.1<0 := by
  exact Int.lt_of_le_of_lt h.2 (by
    have e:=Int.mul_lt_mul_of_pos_right hk h.1
    simpa using e)

theorem poly_upper (G:List Int) (x d:Int) (hx:0≤x) (hd:0<d) :
    UpperBound (scaledPoly G x d,d^G.length) (evalUpper G x d) :=
  ⟨Int.pow_pos hd,evalUpper_sound G x d hx hd⟩

theorem poly_abs_upper (G:List Int) (x d:Int) (hx:0≤x) (hd:0<d) :
    UpperBound (absI (scaledPoly G x d),d^G.length)
      (max (absI (evalLower G x d)) (absI (evalUpper G x d))) :=
  ⟨Int.pow_pos hd,derivative_abs_upper G x d hx hd⟩

theorem tail_upper (x d scale K rhoD rhoDelta:Int) (n:Nat)
    (hx:0≤x) (hd:0<d) (hs:0<scale) (hK:0≤K) (hr:0≤rhoD) (hdelta:0<rhoDelta) :
    UpperBound (K*x^n*rhoD,d^n*rhoDelta)
      (ceilDiv (K*powUpper x d scale n*rhoD) (scale*rhoDelta)) := by
  have hp:=powUpper_sound x d scale hx hd n
  have h1:=Int.mul_le_mul_of_nonneg_left hp (Int.mul_nonneg hK hr)
  have hsdelta:=Int.mul_pos hs hdelta
  have h2:=ceil_mul_ge (K*powUpper x d scale n*rhoD) (scale*rhoDelta) hsdelta
  have hdpos:0<d^n:=Int.pow_pos hd
  have h3:=Int.mul_le_mul_of_nonneg_right h2 (Int.le_of_lt hdpos)
  refine ⟨Int.mul_pos hdpos hdelta,?_⟩
  let t:=ceilDiv (K*powUpper x d scale n*rhoD) (scale*rhoDelta)
  change K*x^n*rhoD≤t*(d^n*rhoDelta)
  have e:scale*(K*x^n*rhoD)≤scale*(t*(d^n*rhoDelta)) := calc
    scale*(K*x^n*rhoD)=(K*rhoD)*(scale*x^n) := by simp [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
    _≤(K*rhoD)*(powUpper x d scale n*d^n) := h1
    _=(K*powUpper x d scale n*rhoD)*d^n := by simp [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
    _≤(t*(scale*rhoDelta))*d^n := h3
    _=scale*(t*(d^n*rhoDelta)) := by simp [Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
  exact Int.le_of_mul_le_mul_left e hs

theorem absI_nonnegative (v:Int) : 0≤absI v := by
  unfold absI
  exact Int.natCast_nonneg _

theorem abs_sum_nonnegative (G:List Int) (a:Int) (ha:0≤a) :
    0≤G.foldl (fun s c=>s+absI c) a := by
  induction G generalizing a with
  | nil => exact ha
  | cons g G ih =>
    exact ih _ (Int.add_nonneg ha (absI_nonnegative g))

-- Exact rational Taylor+tail upper expression, stored as integer numerator and
-- positive denominator. scaledPoly represents denominator d^G.length.
def exactBoundFrac (w:Witness) : Fraction :=
  let G:=truncG w
  let M:=w.1.length-1+240
  let H:Int:=20000
  let D:Int:=10000
  let B:Int:=8502
  let X:Int:=17003
  let dG:=derivative G
  let ddG:=derivative (derivative (G.map absI))
  let K:=(scaleCoeffs w.2).foldl (fun s c=>s+absI c) 0
  let rhoD:=D*241^5
  let rhoDelta:=rhoD-B*242^5
  ratAdd (ratAdd (ratAdd
    (scaledPoly G X H,H^G.length)
    (absI (scaledPoly dG X H),H*H^dG.length))
    (scaledPoly ddG B D,(2*H^2)*D^ddG.length))
    (K*241^5*B^(M+1)*rhoD,D^(M+1)*rhoDelta)

theorem fastBound_sound (w:Witness) : UpperBound (exactBoundFrac w) (fastBound w) := by
  unfold exactBoundFrac fastBound
  let G:=truncG w
  let dG:=derivative G
  let ddG:=derivative (derivative (G.map absI))
  let K:=(scaleCoeffs w.2).foldl (fun s c=>s+absI c) 0
  have hK:0≤K:=abs_sum_nonnegative _ 0 (by decide)
  apply upper_add
  · apply upper_add
    · apply upper_add
      · exact poly_upper G 17003 20000 (by decide) (by decide)
      · exact upper_div (poly_abs_upper dG 17003 20000 (by decide) (by decide)) (by decide)
    · exact upper_div (poly_upper ddG 8502 10000 (by decide) (by decide)) (by decide)
  · exact tail_upper 8502 10000 (10^40) (K*241^5) (10000*241^5)
      (10000*241^5-8502*242^5) (w.1.length-1+240+1)
      (by decide) (by decide) (by decide) (Int.mul_nonneg hK (by decide)) (by decide) (by decide)

theorem every_witness_exact_negative (w:Witness) (hw:w∈certificate) :
    0<(exactBoundFrac w).2 ∧ (exactBoundFrac w).1<0 := by
  have hcheck:fastBound w<0 := of_decide_eq_true ((List.all_eq_true.mp all_fast_checks) w hw)
  have hs:=fastBound_sound w
  exact ⟨hs.1,upper_negative hs hcheck⟩

theorem every_stream_exact_negative (a:Nat→Digit) :
    ∃ n,n≤23 ∧ ∃w,w∈certificate ∧ w.1=streamPrefix a n ∧
      0<(exactBoundFrac w).2 ∧ (exactBoundFrac w).1<0 := by
  obtain ⟨n,hn,w,hw,he⟩:=every_stream_hit a
  exact ⟨n,hn,w,hw,he,every_witness_exact_negative w hw⟩

def lehmer : List Int := [1,1,0,-1,-1,-1,-1,-1,0,1,1]

theorem reciprocal_root_bracket_signs :
    0<scaledPoly lehmer 85013713092704235249 (10^20) ∧
    scaledPoly lehmer 85013713092704235250 (10^20)<0 := by decide +kernel

theorem reciprocal_bracket_inside :
    (8501:Int)*(10^20)<85013713092704235249*10000 ∧
    (85013713092704235250:Int)*10000<8502*(10^20) := by decide +kernel

theorem fourth_power_below_two :
    (10:Int)^80<2*85013713092704235249^4 := by decide +kernel

end LehmerCert


#print axioms LehmerCert.prefix_length
#print axioms LehmerCert.prefix_frontier
#print axioms LehmerCert.cover_if_empty
#print axioms LehmerCert.positive_tail_denominator
#print axioms LehmerCert.complete_depth23
#print axioms LehmerCert.every_stream_hit
#print axioms LehmerCert.all_fast_checks
#print axioms LehmerCert.floor_mul_le
#print axioms LehmerCert.ceil_mul_ge
#print axioms LehmerCert.evalUpper_sound
#print axioms LehmerCert.evalLower_sound
#print axioms LehmerCert.powUpper_sound
#print axioms LehmerCert.absI_of_nonneg
#print axioms LehmerCert.absI_of_nonpos
#print axioms LehmerCert.absI_ge
#print axioms LehmerCert.abs_interval
#print axioms LehmerCert.derivative_abs_upper
#print axioms LehmerCert.upper_div
#print axioms LehmerCert.upper_add
#print axioms LehmerCert.upper_negative
#print axioms LehmerCert.poly_upper
#print axioms LehmerCert.poly_abs_upper
#print axioms LehmerCert.tail_upper
#print axioms LehmerCert.absI_nonnegative
#print axioms LehmerCert.abs_sum_nonnegative
#print axioms LehmerCert.fastBound_sound
#print axioms LehmerCert.every_witness_exact_negative
#print axioms LehmerCert.every_stream_exact_negative
#print axioms LehmerCert.reciprocal_root_bracket_signs
#print axioms LehmerCert.reciprocal_bracket_inside
#print axioms LehmerCert.fourth_power_below_two
