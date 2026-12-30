import Mathlib.Data.Nat.Basic
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic

namespace JalanPinwheel
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def cd (s i : ℕ) : ℕ :=
  if i=0 then s/840 else if i=1 then s/210%4 else if i=2 then s/42%5 else if i=3 then s/7%6 else s%7

def encode (a b c d e : ℕ) : ℕ := (((a*4+b)*5+c)*6+d)*7+e

def step (s i : ℕ) : ℕ :=
  encode (if i=0 then 2 else cd s 0-1)
    (if i=1 then 3 else cd s 1-1)
    (if i=2 then 4 else cd s 2-1)
    (if i=3 then 5 else cd s 3-1)
    (if i=4 then 6 else cd s 4-1)

def hole (s : ℕ) := step s 5
def phi (s : ℕ) : ℕ := if s=924 ∨ s=1092 then 1 else 0

def rankTable : Array ℕ := #[55047492829975416168288535735619735324424045805015374811936733411,58504414811260245406862577825601821048191415062012919715666991201,185468753640657438636614302774993563211730890409203929853987,888048064854962211085452561810162394542333584922113363780042752,55150324060447843928573729563847021559709713285453132935282090018,57606943399117571644058800579737618594060818400348001600683773972,128765475901965392001264897761488748314515965570138740583708893,55047269698624493362853081337342838108844300407355949840897030371,83888225,87879437218213677331068413037521378582166935753768411594752,861927701253411940327805077137468517129666532076774762238443520,58492767974573705373997601366633714136514816974586358394941080832,900108489773193913828607512799251246631914414765353074974143808,4420793670084196102369953165120388984627295222797752556730566,49365136719636181264649075479378971337228531743258588654449862818,8350,4074391414284587334727987006336442325528276544851241933077479424,861927712771073739650619841332743935405597242327190955618205698,54301860773246520844653652234080821674174001614573359790361937633,19759522358279812093429659141648678990596498221129812963747692571,2907236430025729856446291761690511130566465600,45314977450551929628243193258226850823276576,0,56835164029340459597147447185391874540994144310343533530684850176,2747046150642599844539409481954679593274554846910545395746,874391095156267844658145177546611154297943192500312004064968704,1678988957981285366309538752179098026281636865792,0,70088554610148537196193468806379432277579873,1918221087048447711448067027824760983722177593344,1427247694660210611857423793938114132054114304,309167430675372085084160,0,10241040908930521091865764618511411797667933489252040248918016,1175158027783771072,0,0,0,0,0,707664905545223386604156570858535926165330107937958942707023872,1133238784710283212599968030398528,355765214615841163551031939424440704698400,5538893058514994063338059640816785162240,0,0,56821546001850585843062363564037105488839708009002248811657035776,46948518709344808350994311884618801027999108573219946265439772700,366100357813468397341821174571926442455454591104,199786011085719775018363927210978649480678970097714731105,3116044256971633916000632486205912321756496820516683776,0,888046698587297043182823007851690439081300224625565750597255168,9121533188510082857961776206893833532728110142321808376128,331886772772253310179355607957505,0,81027044135004236328445777887,0,3711223416281972957613027044559685486685342917940315291253735424,23945365569391019031271485208222032212322970675183618,25717972367893458644448662431766007779023750637079027751845888,17047552,0,0,0,0,0,0,0,0]
def valueTable : Array ℕ := #[53376270887207795414143112923869889815641790295283077123052021922,56832791233593770152797552375062822536285698988761856200375666720,179093571810572121873591866288689642258166413139814970957858,861928946429984136971652380502369103148064004259944330090774528,53479102119212718713867301897810975708924366120736783405912739873,55961030730571355311371406277575197676160375518039604682901553171,103048090455556615933965319077052578399780087595219825941686428,53376054131038328548178365678390772659454194206934358982729541794,67110944,81602335102743799755726109296648821352986418982918494879744,835808679399598183612990226390061504921969065588667996851666944,56821546031830029861251314355672269207468582782463925871968257216,874391104351098587656097946398489923661060199461363116665349376,4018959522864049424679155937624010196172761794942457300002950,47719632162314975222494106296821620830988513024072587071776495713,8349,4048278671064998660980517859384138047743673054354875731832471552,835808690893314740109770032655617015883567808459685304933023746,52656349840719545320362445285155006016358534415741744029147596448,19759114247054801802897234022043284059125132703941240925238329370,2906882536364132080444289852080486218123577344,45314977450551849142797826594389042561677279,0,55163540450165433952271108469028165123798135272063125587469795328,2648942490691563521874109307716022679344611040067144384545,848673709734172518485984060268478096961421659227863534866268160,1586195208761055716376622041951009902449610069696,0,47433830679428327332594607281590861020923936,1826877229184327819332619827035520136654320828416,1427247694639116905849976289761983929142738944,309093643699077246877696,0,9832929683920230559440645013446148710524345167318936071438336,1174876552807060352,0,0,0,0,0,681545785612069251663060057776012061437831271715501153164722176,803569162543666480792707925149696,355680144024110928935166095768184699353055,5538893058514994063338041340476532981760,0,0,55150324060615460628355935898022158414644559494444410411528749056,45277296766601512921467131678151685097316879774347464927605035035,274733850840097603408093915559923245341183449152,199761691698474588793805017894104962955312990790155896864,3116038410965084591059726525831457110798707987201392640,0,861927678265978827334245464606357495010805464962571059819708416,9023453473801872570255756074264283314215259721949289382208,331807544609739045841762064007169,0,81007701321890116388626991006,0,3685110673062758428284714608754441352217914795896981008739729408,23945364142143324974989902377222452618115632674635778,25711597186443455097249453803642558292998208960187246077804544,17047552,0,0,0,0,0,0,0,0]

def rank (s : ℕ) : ℕ := (rankTable[s/36]?.getD 0)/(64^(s%36))%64
def value (s : ℕ) : ℕ := (valueTable[s/36]?.getD 0)/(64^(s%36))%64

def safe (s : ℕ) : Prop := s < 2520 ∧ 0 < rank s

instance (s : ℕ) : Decidable (safe s) := by unfold safe; infer_instance

def check (s : ℕ) : Prop :=
  safe s → rank s    ≤    35 ∧ safe (hole s) ∧
    1    ≤    value s+phi (hole s) ∧ value (hole s)+phi (hole s)    ≤    34 ∧
    ∀ i : Fin 5, cd s i=0 → safe (step s i) ∧ rank (step s i) < rank s ∧
      value (step s i)+1    ≤    value s

instance (s : ℕ) : Decidable (check s) := by unfold check; infer_instance

def safeB (s : ℕ) : Bool := (s < 2520) && (0 < rank s)
def checkB (s : ℕ) : Bool :=
  !safeB s || (rank s    ≤    35) && safeB (hole s) &&
    (1    ≤    value s+phi (hole s)) && (value (hole s)+phi (hole s)    ≤    34) &&
    (List.range 5).all (fun i => !(cd s i==0) || safeB (step s i) &&
       (rank (step s i) < rank s) && (value (step s i)+1    ≤    value s))

theorem safeB_correct (s : ℕ) : safeB s=true ↔ safe s := by simp [safeB,safe]

theorem checkB_correct (s : ℕ) : checkB s=true ↔ check s := by
  have hf : safeB s=false ↔ ¬safe s := by rw [← safeB_correct]; cases safeB s <;> decide
  simp [checkB,check,safeB_correct,hf,Fin.forall_iff,or_iff_not_imp_left,and_assoc]

theorem checked_all : (List.range 2520).all checkB = true := by decide +kernel

theorem encode_decode (s : ℕ) (hs : s < 2520) :
    encode (cd s 0) (cd s 1) (cd s 2) (cd s 3) (cd s 4)=s := by
  simp [cd,encode]
  omega

theorem decode_encode (a b c d e : ℕ)
    (hb : b < 4) (hc : c < 5) (hd : d < 6) (he : e < 7) :
    cd (encode a b c d e) 0=a ∧ cd (encode a b c d e) 1=b ∧
    cd (encode a b c d e) 2=c ∧ cd (encode a b c d e) 3=d ∧
    cd (encode a b c d e) 4=e := by
  simp [cd,encode]
  omega

theorem encode_step (a b c d e i : ℕ)
    (hb : b < 4) (hc : c < 5) (hd : d < 6) (he : e < 7) :
    step (encode a b c d e) i =
      encode (if i=0 then 2 else a-1) (if i=1 then 3 else b-1)
        (if i=2 then 4 else c-1) (if i=3 then 5 else d-1) (if i=4 then 6 else e-1) := by
  obtain ⟨h0,h1,h2,h3,h4⟩ := decode_encode a b c d e hb hc hd he
  simp only [step,h0,h1,h2,h3,h4]

theorem local_certificate (s : ℕ) (hs : safe s) :
    rank s    ≤    35 ∧ safe (hole s) ∧ 1    ≤    value s+phi (hole s) ∧
      value (hole s)+phi (hole s)    ≤    34 ∧
      ∀ i : Fin 5, cd s i=0 → safe (step s i) ∧ rank (step s i) < rank s ∧
        value (step s i)+1    ≤    value s := by
  have hmem : s ∈ List.range 2520 := List.mem_range.mpr hs.1
  have h := List.all_eq_true.mp checked_all s hmem
  exact (checkB_correct s).mp h hs

theorem zero_safe : safe 0 := by decide +kernel

theorem zero_rank : rank 0=35 := by decide +kernel

inductive BusyRun : ℕ → List (Fin 5) → ℕ → Prop
  | nil (s : ℕ) : BusyRun s [] s
  | cons {s t : ℕ} {i : Fin 5} {xs : List (Fin 5)} :
      cd s i=0 → BusyRun (step s i) xs t → BusyRun s (i::xs) t

theorem busy_rank_bound {s t : ℕ} {xs : List (Fin 5)} (h : BusyRun s xs t) (hs : safe s) :
    safe t ∧ rank t+xs.length    ≤    rank s ∧ value t+xs.length    ≤    value s := by
  induction h with
  | nil s => exact ⟨hs,by simp,by simp⟩
  | @cons s t i xs hi h ih =>
    obtain ⟨hstep,hr,hv⟩ := (local_certificate s hs).2.2.2.2 i hi
    obtain ⟨ht,hr',hv'⟩ := ih hstep
    exact ⟨ht,by simp; omega,by simp; omega⟩

theorem busy_maximum {s t : ℕ} {xs : List (Fin 5)} (h : BusyRun s xs t) (hs : safe s) :
    xs.length    ≤    34 := by
  obtain ⟨ht,hr,hv⟩ := busy_rank_bound h hs
  have hr0 := (local_certificate s hs).1
  have hrt := ht.2
  omega

def postHole (s : ℕ) : Prop := ∃ q, safe q ∧ hole q=s

theorem postHole_safe {s : ℕ} (h : postHole s) : safe s := by
  obtain ⟨q,hq,rfl⟩ := h
  exact (local_certificate q hq).2.1

theorem postHole_value {s : ℕ} (h : postHole s) : value s+phi s   ≤   34 := by
  obtain ⟨q,hq,rfl⟩ := h
  exact (local_certificate q hq).2.2.2.1

theorem hole_interval {s t : ℕ} {xs : List (Fin 5)} (h : BusyRun s xs t) (hs : postHole s) :
    postHole (hole t) ∧ xs.length+1+phi s   ≤   34+phi (hole t) := by
  obtain ⟨ht,hr,hv⟩ := busy_rank_bound h (postHole_safe hs)
  have h1 := (local_certificate t ht).2.2.1
  have h2 := postHole_value hs
  exact ⟨⟨t,ht,rfl⟩,by omega⟩

def runBusy (s : ℕ) : List (Fin 5) → Option ℕ
  | [] => some s
  | i::xs => if cd s i=0 then runBusy (step s i) xs else none

theorem runBusy_sound (s t : ℕ) (xs : List (Fin 5)) (h : runBusy s xs=some t) :
    BusyRun s xs t := by
  induction xs generalizing s with
  | nil => simp [runBusy] at h; subst t; exact BusyRun.nil _
  | cons i xs ih =>
    by_cases hc : cd s i=0
    · exact BusyRun.cons hc (ih _ (by simpa [runBusy,hc] using h))
    · simp [runBusy,hc] at h

def longestWord : List (Fin 5) := [0,1,2,0,3,4,0,1,2,0,3,1,0,4,2,0,1,3,0,2,4,0,1,3,0,2,1,0,4,3,0,1,2,0]

theorem longest_exists : ∃ t, BusyRun 0 longestWord t ∧ longestWord.length=34 := by
  have h : runBusy 0 longestWord = some (longestWord.foldl (fun s i => step s i) 0) := by decide +kernel
  exact ⟨_,runBusy_sound _ _ _ h,by decide⟩

theorem phi_le_one (s : ℕ) : phi s   ≤   1 := by unfold phi; split <;> omega

inductive HoleChain : ℕ → List (List (Fin 5)) → ℕ → Prop
  | nil (s : ℕ) : HoleChain s [] s
  | cons {s u t : ℕ} {xs : List (Fin 5)} {rest : List (List (Fin 5))} :
      BusyRun s xs u → HoleChain (hole u) rest t → HoleChain s (xs::rest) t

def duration (xs : List (List (Fin 5))) : ℕ := (xs.map fun x => x.length+1).sum

theorem hole_telescoping {s t : ℕ} {xs : List (List (Fin 5))} (h : HoleChain s xs t)
    (hs : postHole s) : postHole t ∧ duration xs+phi s   ≤   34*xs.length+phi t := by
  induction h with
  | nil s => exact ⟨hs,by simp [duration]⟩
  | @cons s u t xs rest hbusy hrest ih =>
    obtain ⟨hu,hgap⟩ := hole_interval hbusy hs
    obtain ⟨ht,hsum⟩ := ih hu
    exact ⟨ht,by simp [duration] at *; omega⟩

-- A hole chain at an arbitrary level, with each segment (length, endpoint potential).
def GapChain (L p : ℕ) : List (ℕ×ℕ) → Prop
  | [] => True
  | (d,q)::xs => p  ≤  1 ∧ q  ≤  1 ∧ d+p  ≤  L+q ∧ GapChain L q xs

def lastPot (p : ℕ) : List (ℕ×ℕ) → ℕ
  | [] => p
  | (_,q)::xs => lastPot q xs

theorem gap_telescoping (L p : ℕ) (xs : List (ℕ×ℕ)) (h : GapChain L p xs) :
    (xs.map Prod.fst).sum+p   ≤   L*xs.length+lastPot p xs := by
  induction xs generalizing p with
  | nil => simp [lastPot]
  | cons x xs ih =>
    rcases x with ⟨d,q⟩
    rcases h with ⟨hp,hq,hstep,hrest⟩
    have hh := ih q hrest
    simp only [List.map_cons,List.sum_cons,List.length_cons,lastPot,Nat.mul_succ]
    omega

theorem tight_new_gap (L p q d : ℕ) (hp : p  ≤  1) (hq : q  ≤  1)
    (hd : d+p  ≤  L+q) (hf : L+1  ≤  d) : p=0 ∧ q=1 ∧ d=L+1 := by omega

def FilledInteriors (L : ℕ) (xs : List (ℕ×ℕ)) : Prop :=
  ∀ i : ℕ, 1  ≤  i → i+1 < xs.length → L+1  ≤  (xs[i]?.getD (0,0)).1

theorem at_most_two_filled (L p : ℕ) (xs : List (ℕ×ℕ))
    (h : GapChain L p xs) (hf : FilledInteriors L xs) : xs.length  ≤  3 := by
  rcases xs with _ | ⟨⟨d1,p1⟩,xs⟩
  · simp
  rcases xs with _ | ⟨⟨d2,p2⟩,xs⟩
  · simp
  rcases xs with _ | ⟨⟨d3,p3⟩,xs⟩
  · simp
  rcases xs with _ | ⟨⟨d4,p4⟩,xs⟩
  · simp
  exfalso
  rcases h with ⟨hp,hp1,hd1,hrest⟩
  rcases hrest with ⟨hp1',hp2,hd2,hrest⟩
  rcases hrest with ⟨hp2',hp3,hd3,hrest⟩
  have h2 := hf 1 (by norm_num) (by simp)
  have h3 := hf 2 (by norm_num) (by simp)
  simp at h2 h3
  have h12 := tight_new_gap L p1 p2 d2 hp1 hp2 hd2 h2
  have h23 := tight_new_gap L p2 p3 d3 hp2 hp3 hd3 h3
  omega

theorem ternary_upper (L p : ℕ) (xs : List (ℕ×ℕ))
    (h : GapChain L p xs) (hf : FilledInteriors L xs) :
    (xs.map Prod.fst).sum+p   ≤   (3*L)+lastPot p xs := by
  have hlen := at_most_two_filled L p xs h hf
  have htel := gap_telescoping L p xs h
  exact htel.trans (Nat.add_le_add_right (by
    simpa [Nat.mul_comm] using Nat.mul_le_mul_left L hlen) _)

theorem tripling_lengths (L s t u v w : ℕ)
    (hu : u+s=L) (hv : v=L+1) (hw : w+1=L+t) :
    u+v+w+s=3*L+t := by omega

theorem tripling_boundary_gap (L t x y : ℕ) (hL : 3  ≤  L)
    (hx : x+1=L+t) (hy : y+t=L) :
    L+1  ≤  x+y := by omega

def seedState (b : Bool) : ℕ := if b then 924 else 28

def seedBusy : Bool → Bool → List (Fin 5)
  | false,false => [0,1,2,0,3,4,0,1,2,0,3,1,0,4,2,0,1,3,0,2,4,0,1,3,2,0,1,4,0,2,1,0,3]
  | false,true => [0,1,2,0,3,4,0,1,2,0,3,1,0,4,2,0,1,3,0,2,4,0,1,3,0,2,1,0,4,3,0,1,2,0]
  | true,false => [1,0,2,3,0,4,1,0,2,3,0,1,4,2,0,1,3,0,2,4,0,1,3,2,0,1,4,0,2,1,0,3]
  | true,true => [1,0,2,3,0,4,1,0,2,3,0,1,4,2,0,1,3,0,2,4,0,1,3,0,2,1,0,4,3,0,1,2,0]

def seedEnd (s t : Bool) : ℕ := (seedBusy s t).foldl (fun q i => step q i) (seedState s)

theorem seed_checked : ∀ s t : Bool,
    runBusy (seedState s) (seedBusy s t)=some (seedEnd s t) ∧
    hole (seedEnd s t)=seedState t ∧
    (seedBusy s t).length+1+phi (seedState s)=34+phi (seedState t) := by decide +kernel

theorem seed_legal (s t : Bool) :
    BusyRun (seedState s) (seedBusy s t) (seedEnd s t) ∧
      hole (seedEnd s t)=seedState t := by
  obtain ⟨hr,hh,hl⟩ := seed_checked s t
  exact ⟨runBusy_sound _ _ _ hr,hh⟩

def run (s : ℕ) : List (Option (Fin 5)) → Option ℕ
  | [] => some s
  | none::xs => run (hole s) xs
  | some i::xs => if cd s i=0 then run (step s i) xs else none

theorem run_append (s : ℕ) (xs ys : List (Option (Fin 5))) :
    run s (xs++ys) = (run s xs).bind (fun t => run t ys) := by
  induction xs generalizing s with
  | nil => rfl
  | cons x xs ih =>
    cases x with
    | none => simp [run,ih]
    | some i => by_cases h : cd s i=0 <;> simp [run,h,ih]

theorem run_busy_map (s : ℕ) (xs : List (Fin 5)) :
    run s (xs.map some)=runBusy s xs := by
  induction xs generalizing s with
  | nil => rfl
  | cons i xs ih => by_cases h : cd s i=0 <;> simp [run,runBusy,h,ih]

def seedWord (s t : Bool) : List (Option (Fin 5)) := (seedBusy s t).map some ++ [none]

theorem seedWord_run (s t : Bool) :
    run (seedState s) (seedWord s t)=some (seedState t) := by
  rw [seedWord,run_append,run_busy_map,(seed_checked s t).1]
  simp [run,(seed_checked s t).2.1]

def seedChain (s : Bool) : List Bool → List (Option (Fin 5))
  | [] => []
  | t::ts => seedWord s t++seedChain t ts

def endState (s : Bool) : List Bool → Bool
  | [] => s
  | t::ts => endState t ts

theorem seedChain_run (s : Bool) (ts : List Bool) :
    run (seedState s) (seedChain s ts)=some (seedState (endState s ts)) := by
  induction ts generalizing s with
  | nil => rfl
  | cons t ts ih => rw [seedChain,run_append,seedWord_run]; exact ih t

def period (i : Fin 5) : ℕ := i.val+3

theorem step_bound (s i : ℕ) (hs : s < 2520) : step s i < 2520 := by
  have ha : (if i=0 then 2 else cd s 0-1) < 3 := by simp [cd]; split <;> omega
  have hb : (if i=1 then 3 else cd s 1-1) < 4 := by simp [cd]; split <;> omega
  have hc : (if i=2 then 4 else cd s 2-1) < 5 := by simp [cd]; split <;> omega
  have hd : (if i=3 then 5 else cd s 3-1) < 6 := by simp [cd]; split <;> omega
  have he : (if i=4 then 6 else cd s 4-1) < 7 := by simp [cd]; split <;> omega
  unfold step encode
  omega

theorem step_cd (s : ℕ) (i j : Fin 5) :
    cd (step s i) j = if i=j then period i-1 else cd s j-1 := by
  have hb : (if i.val=1 then 3 else cd s 1-1) < 4 := by simp [cd]; split <;> omega
  have hc : (if i.val=2 then 4 else cd s 2-1) < 5 := by simp [cd]; split <;> omega
  have hd : (if i.val=3 then 5 else cd s 3-1) < 6 := by simp [cd]; split <;> omega
  have he : (if i.val=4 then 6 else cd s 4-1) < 7 := by simp [cd]; split <;> omega
  obtain ⟨h0,h1,h2,h3,h4⟩ := decode_encode
    (if i.val=0 then 2 else cd s 0-1) (if i.val=1 then 3 else cd s 1-1)
    (if i.val=2 then 4 else cd s 2-1) (if i.val=3 then 5 else cd s 3-1)
    (if i.val=4 then 6 else cd s 4-1) hb hc hd he
  have hval : i=j ↔ i.val=j.val := Fin.ext_iff
  simp only [step,period,hval]
  have hj : j.val=0 ∨ j.val=1 ∨ j.val=2 ∨ j.val=3 ∨ j.val=4 := by omega
  rcases hj with h | h | h | h | h <;> rw [h] <;>
    first | rw [h0] | rw [h1] | rw [h2] | rw [h3] | rw [h4]
  all_goals split <;> omega

def GapGood : List (Fin 5) → Prop
  | [] => True
  | i::xs => (∀ j : Fin xs.length, xs[j.val]?=some i → period i  ≤  j.val+1) ∧ GapGood xs

def Ready (s : ℕ) (xs : List (Fin 5)) : Prop :=
  ∀ (j : Fin xs.length) (i : Fin 5), xs[j.val]?=some i → cd s i  ≤  j.val

theorem ready_zero (xs : List (Fin 5)) : Ready 0 xs := by
  intro j i hi
  fin_cases i <;> simp [cd]

theorem good_gaps_run (s : ℕ) (xs : List (Fin 5)) (hs : s < 2520)
    (hr : Ready s xs) (hg : GapGood xs) : ∃ t, BusyRun s xs t := by
  induction xs generalizing s with
  | nil => exact ⟨s,BusyRun.nil _⟩
  | cons i xs ih =>
    have hzero : cd s i=0 := by
      have hh := hr ⟨0,by simp⟩ i (by simp)
      exact Nat.eq_zero_of_le_zero hh
    have hready : Ready (step s i) xs := by
      intro j g hj
      have hh := hr ⟨j.val+1,by simp⟩ g (by simpa using hj)
      change cd s g ≤ j.val+1 at hh
      rw [step_cd s i g]
      by_cases he : i=g
      · subst g
        rw [if_pos rfl]
        have hgap := hg.1 j hj
        omega
      · rw [if_neg he]
        omega
    obtain ⟨t,ht⟩ := ih _ (step_bound s i hs) hready hg.2
    exact ⟨t,BusyRun.cons hzero ht⟩

theorem exact_base_upper (xs : List (Fin 5)) (h : GapGood xs) : xs.length ≤ 34 := by
  obtain ⟨t,ht⟩ := good_gaps_run 0 xs (by decide) (ready_zero xs) h
  exact busy_maximum ht zero_safe

instance gapGoodDecidable (xs : List (Fin 5)) : Decidable (GapGood xs) := by
  induction xs with
  | nil => exact isTrue trivial
  | cons i xs ih => unfold GapGood; infer_instance

theorem exact_base_lower : GapGood longestWord ∧ longestWord.length=34 := by
  decide +kernel

end JalanPinwheel

#print axioms JalanPinwheel.safeB_correct
#print axioms JalanPinwheel.checkB_correct
#print axioms JalanPinwheel.checked_all
#print axioms JalanPinwheel.encode_decode
#print axioms JalanPinwheel.decode_encode
#print axioms JalanPinwheel.encode_step
#print axioms JalanPinwheel.local_certificate
#print axioms JalanPinwheel.zero_safe
#print axioms JalanPinwheel.zero_rank
#print axioms JalanPinwheel.busy_rank_bound
#print axioms JalanPinwheel.busy_maximum
#print axioms JalanPinwheel.postHole_safe
#print axioms JalanPinwheel.postHole_value
#print axioms JalanPinwheel.hole_interval
#print axioms JalanPinwheel.runBusy_sound
#print axioms JalanPinwheel.longest_exists
#print axioms JalanPinwheel.phi_le_one
#print axioms JalanPinwheel.hole_telescoping
#print axioms JalanPinwheel.gap_telescoping
#print axioms JalanPinwheel.tight_new_gap
#print axioms JalanPinwheel.at_most_two_filled
#print axioms JalanPinwheel.ternary_upper
#print axioms JalanPinwheel.tripling_lengths
#print axioms JalanPinwheel.tripling_boundary_gap
#print axioms JalanPinwheel.seed_checked
#print axioms JalanPinwheel.seed_legal
#print axioms JalanPinwheel.run_append
#print axioms JalanPinwheel.run_busy_map
#print axioms JalanPinwheel.seedWord_run
#print axioms JalanPinwheel.seedChain_run
#print axioms JalanPinwheel.step_bound
#print axioms JalanPinwheel.step_cd
#print axioms JalanPinwheel.ready_zero
#print axioms JalanPinwheel.good_gaps_run
#print axioms JalanPinwheel.exact_base_upper
#print axioms JalanPinwheel.exact_base_lower
