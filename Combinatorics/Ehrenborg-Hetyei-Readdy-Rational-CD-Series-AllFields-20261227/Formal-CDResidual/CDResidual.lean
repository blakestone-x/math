import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Prod
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.Data.List.Induction
import Mathlib.Tactic

set_option linter.unnecessarySeqFocus false

namespace CDResidual
noncomputable section

variable {F : Type*} [Field F]

/-- false=x or C; true=y or D; same Boolean type, separate alphabet roles. -/
abbrev Series (F : Type*) := List Bool→F

def res (z : Bool) (S : Series F) : Series F := fun w=>S (z::w)

def prependY (S : Series F) : Series F
  | true::w => S w
  | _ => 0

def decD (S : Series F) : Series F := res false (res true S)
def decC (S : Series F) : Series F := res false S-prependY (decD S)

/-- Coefficient-level proper substitution C↦x, D↦xy+yx−2yy.
    Recursion is on the actual output word, hence finite for every coefficient. -/
def encode : List Bool→Series F→F
  | [], G => G []
  | false::[], G => G [false]
  | true::[], _ => 0
  | false::false::w, G => encode (false::w) (res false G)
  | false::true::w, G => encode (true::w) (res false G)+encode w (res true G)
  | true::false::w, G => encode w (res true G)
  | true::true::w, G => -2*encode w (res true G)

def psi (G : Series F) : Series F := fun w=>encode w G

theorem psi_constant (G : Series F) : psi G []=G [] := rfl

theorem psi_d (G : Series F) : decD (psi G)=psi (res true G) := by rfl

theorem psi_c (G : Series F) : decC (psi G)=psi (res false G) := by
  funext w
  cases w with
  | nil => simp [decC,decD,res,prependY,psi,encode]
  | cons z w =>
    cases z <;> simp [decC,decD,res,prependY,psi,encode]

def decodeStep : Bool → Series F → Series F
  | false => decC
  | true => decD

theorem psi_step (G : Series F) (z : Bool) :
    decodeStep z (psi G)=psi (res z G) := by
  cases z
  · exact psi_c G
  · exact psi_d G

def iterRes : List Bool→Series F→Series F
  | [],S=>S
  | z::w,S=>iterRes w (res z S)

def iterDec : List Bool→Series F→Series F
  | [],S=>S
  | z::w,S=>iterDec w (decodeStep z S)

omit [Field F] in
theorem iterRes_eval (p w : List Bool) (S : Series F) : iterRes p S w=S (p++w) := by
  induction p generalizing S with
  | nil => rfl
  | cons z p ih => simp [iterRes,ih,res]

theorem iterDec_psi (p : List Bool) (G : Series F) :
    iterDec p (psi G)=psi (iterRes p G) := by
  induction p generalizing G with
  | nil => rfl
  | cons z p ih => simp [iterDec,iterRes,psi_step,ih]

def decode (S : Series F) : Series F := fun p=>iterDec p S []

theorem decode_psi (G : Series F) : decode (psi G)=G := by
  funext p
  simp [decode,iterDec_psi,psi_constant,iterRes_eval]

theorem psi_injective : Function.Injective (psi (F:=F)) :=
  Function.LeftInverse.injective decode_psi

/- Linear recognition by arbitrary finite-dimensional row state space. -/
variable {V : Type*} [AddCommGroup V] [Module F V]

structure Rep (F V : Type*) [Field F] [AddCommGroup V] [Module F V] where
  init : V
  step : Bool→V→ₗ[F] V
  out : V→ₗ[F] F

def run (R : Rep F V) : List Bool→V→V
  | [], v=>v
  | z::w,v=>run R w (R.step z v)

def stateSeries (R : Rep F V) (v : V) : Series F := fun w => R.out (run R w v)

def recognized (R : Rep F V) : Series F := stateSeries R R.init

theorem run_add (R : Rep F V) (w : List Bool) (u v : V) :
    run R w (u+v)=run R w u+run R w v := by
  induction w generalizing u v with
  | nil => rfl
  | cons z w ih => simp [run,map_add,ih]

theorem run_neg (R : Rep F V) (w : List Bool) (v : V) :
    run R w (-v)= -run R w v := by
  induction w generalizing v with
  | nil => rfl
  | cons z w ih => simp [run,map_neg,ih]

theorem run_zero (R : Rep F V) (w : List Bool) :
    run R w 0=0 := by
  induction w with
  | nil => rfl
  | cons z w ih => simp [run,ih]

theorem state_add (R : Rep F V) (u v : V) :
    stateSeries R (u+v)=stateSeries R u+stateSeries R v := by
  funext w
  simp [stateSeries,run_add]

theorem state_neg (R : Rep F V) (v : V) :
    stateSeries R (-v)= -stateSeries R v := by
  funext w
  simp [stateSeries,run_neg]

theorem state_zero (R : Rep F V) : stateSeries R 0=0 := by
  funext w
  simp [stateSeries,run_zero]

theorem state_res (R : Rep F V) (z : Bool) (v : V) :
    res z (stateSeries R v)=stateSeries R (R.step z v) := rfl

def pairSeries (R : Rep F V) (v : V×V) : Series F :=
  stateSeries R v.1+prependY (stateSeries R v.2)

def xMap (R : Rep F V) : V×V→ₗ[F] V := (R.step false).comp (LinearMap.fst F V V)
def yMap (R : Rep F V) : V×V→ₗ[F] V :=
  (R.step true).comp (LinearMap.fst F V V)+LinearMap.snd F V V

def dMap (R : Rep F V) : V×V→ₗ[F] V×V :=
  ((R.step false).comp (yMap R)).prod 0

def cMap (R : Rep F V) : V×V→ₗ[F] V×V :=
  (xMap R).prod (-((R.step false).comp (yMap R)))

def decoderRep (R : Rep F V) : Rep F (V×V) where
  init := (R.init,0)
  step z := if z then dMap R else cMap R
  out := R.out.comp (LinearMap.fst F V V)

theorem prependY_add (S T : Series F) : prependY (S+T)=prependY S+prependY T := by
  funext w
  cases w with
  | nil => simp [prependY]
  | cons z w => cases z <;> simp [prependY]

theorem prependY_neg (S : Series F) : prependY (-S)= -prependY S := by
  funext w
  cases w with
  | nil => simp [prependY]
  | cons z w => cases z <;> simp [prependY]

theorem prependY_zero : prependY (0:Series F)=0 := by
  funext w
  cases w with
  | nil => rfl
  | cons z w => cases z <;> rfl

theorem pair_res_x (R : Rep F V) (v : V×V) :
    res false (pairSeries R v)=stateSeries R (R.step false v.1) := by
  funext w
  simp [pairSeries,res,prependY,stateSeries,run]

theorem pair_res_y (R : Rep F V) (v : V×V) :
    res true (pairSeries R v)=stateSeries R (R.step true v.1+v.2) := by
  funext w
  simp [pairSeries,res,prependY,stateSeries,run,run_add]

theorem pair_decD (R : Rep F V) (v : V×V) :
    decD (pairSeries R v)=pairSeries R (dMap R v) := by
  unfold decD
  rw [pair_res_y,state_res]
  simp [pairSeries,dMap,yMap,state_zero,prependY_zero]

theorem pair_decC (R : Rep F V) (v : V×V) :
    decC (pairSeries R v)=pairSeries R (cMap R v) := by
  unfold decC
  rw [pair_res_x,pair_decD]
  simp [pairSeries,cMap,dMap,xMap,yMap,state_zero,prependY_zero,sub_eq_add_neg]
  rw [←prependY_neg,←state_neg]
  congr 2
  abel

theorem pair_step (R : Rep F V) (z : Bool) (v : V×V) :
    decodeStep z (pairSeries R v)=pairSeries R ((decoderRep R).step z v) := by
  cases z
  · exact pair_decC R v
  · exact pair_decD R v

theorem pair_constant (R : Rep F V) (v : V×V) :
    pairSeries R v []=(decoderRep R).out v := by
  simp [pairSeries,decoderRep,stateSeries,run,prependY]

theorem pair_initial (R : Rep F V) :
    pairSeries R (decoderRep R).init=recognized R := by
  simp [pairSeries,decoderRep,recognized,state_zero,prependY_zero]

theorem decoder_run (R : Rep F V) (w : List Bool) (v : V×V) :
    iterDec w (pairSeries R v)=pairSeries R (run (decoderRep R) w v) := by
  induction w generalizing v with
  | nil => rfl
  | cons z w ih =>
    simp only [iterDec,pair_step,ih,run]

theorem decoder_recognizes (R : Rep F V) :
    recognized (decoderRep R)=decode (recognized R) := by
  funext w
  rw [show recognized R=pairSeries R (decoderRep R).init by exact (pair_initial R).symm]
  simp [recognized,stateSeries,decode,decoder_run,pair_constant]

theorem decoder_correct (R : Rep F V) (G : Series F)
    (h : recognized R=psi G) :
    recognized (decoderRep R)=G := by
  rw [decoder_recognizes,h,decode_psi]

theorem decoder_dimension [FiniteDimensional F V] :
    Module.finrank F (V×V)=2*Module.finrank F V := by
  rw [Module.finrank_prod,two_mul]


def prependX (S : Series F) : Series F
  | false::w => S w
  | _ => 0

theorem res_psi_x (G : Series F) :
    res false (psi G)=psi (res false G)+prependY (psi (res true G)) := by
  funext w
  cases w with
  | nil => simp [res,psi,encode,prependY]
  | cons z w => cases z <;> simp [res,psi,encode,prependY]

theorem res_psi_y (G : Series F) :
    res true (psi G)=prependX (psi (res true G))+(-2:F) • prependY (psi (res true G)) := by
  funext w
  cases w with
  | nil => simp [res,psi,encode,prependX,prependY]
  | cons z w => cases z <;> simp [res,psi,encode,prependX,prependY,smul_eq_mul]

theorem encode_add (w : List Bool) (G H : Series F) :
    encode w (G+H)=encode w G+encode w H := by
  induction w using List.twoStepInduction generalizing G H with
  | nil => rfl
  | singleton z => cases z <;> simp [encode]
  | cons_cons x y w ih ih' =>
    have hr z : res z (G+H)=res z G+res z H := rfl
    cases x <;> cases y <;> simp [encode,hr,ih,ih'] <;> ring

theorem encode_smul (w : List Bool) (a : F) (G : Series F) :
    encode w (a • G)=a*encode w G := by
  induction w using List.twoStepInduction generalizing G with
  | nil => rfl
  | singleton z => cases z <;> simp [encode,smul_eq_mul]
  | cons_cons x y w ih ih' =>
    have hr z : res z (a • G)=a • res z G := rfl
    cases x <;> cases y <;> simp [encode,hr,ih,ih'] <;> ring

theorem psi_add (G H : Series F) : psi (G+H)=psi G+psi H := by
  funext w
  exact encode_add w G H

theorem psi_smul (a : F) (G : Series F) : psi (a • G)=a • psi G := by
  funext w
  exact encode_smul w a G

theorem psi_neg (G : Series F) : psi (-G)= -psi G := by
  simpa using psi_smul (-1:F) G

theorem psi_zero : psi (0:Series F)=0 := by
  simpa using psi_smul (0:F) (0:Series F)

theorem run_smul (R : Rep F V) (w : List Bool) (a : F) (v : V) :
    run R w (a • v)=a • run R w v := by
  induction w generalizing v with
  | nil => rfl
  | cons z w ih => simp [run,map_smul,ih]

theorem state_smul (R : Rep F V) (a : F) (v : V) :
    stateSeries R (a • v)=a • stateSeries R v := by
  funext w
  simp [stateSeries,run_smul]

def baseProj : V×V×V→ₗ[F] V := LinearMap.fst F V (V×V)
def xProj : V×V×V→ₗ[F] V := (LinearMap.fst F V V).comp (LinearMap.snd F V (V×V))
def yProj : V×V×V→ₗ[F] V := (LinearMap.snd F V V).comp (LinearMap.snd F V (V×V))

def encX (R : Rep F V) : V×V×V→ₗ[F] V×V×V :=
  (((R.step false).comp baseProj)+((R.step true).comp yProj)).prod (baseProj.prod 0)
def encY (R : Rep F V) : V×V×V→ₗ[F] V×V×V :=
  (((R.step true).comp xProj)+(-2:F) • ((R.step true).comp yProj)).prod (LinearMap.prod 0 baseProj)

def encoderRep (R : Rep F V) : Rep F (V×V×V) where
  init := (R.init,0,0)
  step z := if z then encY R else encX R
  out := R.out.comp baseProj

def tripleSeries (R : Rep F V) (v : V×V×V) : Series F :=
  psi (stateSeries R v.1)+prependY (psi (stateSeries R (R.step true v.2.1)))+
    prependX (psi (stateSeries R (R.step true v.2.2)))+
    (-2:F) • prependY (psi (stateSeries R (R.step true v.2.2)))

theorem triple_step (R : Rep F V) (z : Bool) (v : V×V×V) :
    res z (tripleSeries R v)=tripleSeries R ((encoderRep R).step z v) := by
  have hψX := res_psi_x (stateSeries R v.1)
  have hψY := res_psi_y (stateSeries R v.1)
  cases z
  · funext w
    have hh := congrFun hψX w
    simp only [res] at hh
    change _ = _
    simp [res,tripleSeries,encoderRep,encX,baseProj,yProj,state_add,state_zero,
      psi_add,psi_zero,prependY,prependX,smul_eq_mul] at *
    rw [hh]
    simp only [state_res]
    cases w with
    | nil => simp
    | cons z w => cases z <;> simp <;> ring
  · funext w
    have hh := congrFun hψY w
    simp only [res] at hh
    simp [res,tripleSeries,encoderRep,encY,baseProj,xProj,yProj,state_add,state_zero,state_neg,state_smul,
      psi_add,psi_neg,psi_smul,psi_zero,prependY,prependX,smul_eq_mul] at *
    rw [hh]
    simp only [state_res]
    cases w with
    | nil => simp
    | cons z w => cases z <;> (simp; ring)

theorem triple_constant (R : Rep F V) (v : V×V×V) :
    tripleSeries R v []=(encoderRep R).out v := by
  simp [tripleSeries,encoderRep,baseProj,prependY,prependX,psi_constant,stateSeries,run]

theorem triple_initial (R : Rep F V) :
    tripleSeries R (encoderRep R).init=psi (recognized R) := by
  funext w
  cases w with
  | nil => simp [tripleSeries,encoderRep,prependX,prependY,recognized]
  | cons z w =>
    cases z <;> simp [tripleSeries,encoderRep,prependX,prependY,recognized,state_zero,psi_zero]

theorem encoder_run (R : Rep F V) (w : List Bool) (v : V×V×V) :
    iterRes w (tripleSeries R v)=tripleSeries R (run (encoderRep R) w v) := by
  induction w generalizing v with
  | nil => rfl
  | cons z w ih => simp only [iterRes,triple_step,ih,run]

theorem encoder_correct (R : Rep F V) :
    recognized (encoderRep R)=psi (recognized R) := by
  funext w
  have h := congrFun (encoder_run R w (encoderRep R).init) []
  rw [triple_initial,iterRes_eval,List.append_nil,triple_constant] at h
  exact h.symm

theorem encoder_dimension [FiniteDimensional F V] :
    Module.finrank F (V×V×V)=3*Module.finrank F V := by
  rw [Module.finrank_prod,Module.finrank_prod]
  omega

theorem membership_iff (R : Rep F V) :
    (∃ G, recognized R=psi G) ↔
      recognized (encoderRep (decoderRep R))=recognized R := by
  constructor
  · rintro ⟨G,h⟩
    rw [encoder_correct,decoder_correct R G h,←h]
  · intro h
    exact ⟨recognized (decoderRep R),h.symm.trans (encoder_correct _)⟩


theorem run_append (R : Rep F V) (p q : List Bool) (v : V) :
    run R (p++q) v=run R q (run R p v) := by
  induction p generalizing v with
  | nil => rfl
  | cons z p ih => simp [run,ih]

def reached (R : Rep F V) (n : ℕ) : Set V :=
  { v | ∃ w : List Bool, w.length≤n ∧ run R w R.init=v }

def reachSpan (R : Rep F V) (n : ℕ) : Submodule F V :=
  Submodule.span F (reached R n)

theorem run_mem_reach (R : Rep F V) (n : ℕ) (w : List Bool) (h : w.length≤n) :
    run R w R.init ∈ reachSpan R n :=
  Submodule.subset_span ⟨w,h,rfl⟩

theorem reachable_init (R : Rep F V) (n : ℕ) : R.init∈reachSpan R n := by
  exact run_mem_reach R n [] (by simp)

theorem reach_mono (R : Rep F V) {n k : ℕ} (h : n≤k) : reachSpan R n≤reachSpan R k := by
  apply Submodule.span_mono
  rintro v ⟨w,hw,rfl⟩
  exact ⟨w,hw.trans h,rfl⟩

theorem reach_step (R : Rep F V) (n : ℕ) (z : Bool) (v : V)
    (hv : v∈reachSpan R n) : R.step z v∈reachSpan R (n+1) := by
  have hle : reachSpan R n≤(reachSpan R (n+1)).comap (R.step z) := by
    apply Submodule.span_le.mpr
    rintro v ⟨w,hw,rfl⟩
    change R.step z (run R w R.init) ∈ reachSpan R (n+1)
    rw [←show run R [z] (run R w R.init)=R.step z (run R w R.init) by rfl,←run_append]
    apply run_mem_reach
    simp
    omega
  exact hle hv

theorem stabilized (R : Rep F V) (n : ℕ) (h : reachSpan R n=reachSpan R (n+1))
    (w : List Bool) : run R w R.init∈reachSpan R n := by
  have hinv : ∀ z v, v∈reachSpan R n→R.step z v∈reachSpan R n := by
    intro z v hv
    rw [h]
    exact reach_step R n z v hv
  induction w using List.reverseRecOn with
  | nil => exact reachable_init R n
  | append_singleton w z ih =>
    rw [run_append]
    exact hinv z _ ih

theorem stabilizes_before (R : Rep F V) [FiniteDimensional F V] (hinit : R.init≠0) :
    ∃ n<Module.finrank F V, reachSpan R n=reachSpan R (n+1) := by
  by_contra h
  push Not at h
  have hzero : 0<Module.finrank F (reachSpan R 0) := by
    by_contra! hz
    have hh := (Submodule.finrank_eq_zero.mp (Nat.eq_zero_of_le_zero hz))
    have hi := reachable_init R 0
    rw [hh] at hi
    exact hinit ((Submodule.mem_bot F).mp hi)
  have hbound (n : ℕ) (hn : n≤Module.finrank F V) :
      n+1≤Module.finrank F (reachSpan R n) := by
    induction n with
    | zero => omega
    | succ n ih =>
      have hlt : reachSpan R n<reachSpan R (n+1) :=
        lt_of_le_of_ne (reach_mono R (by omega)) (h n (by omega))
      have hf := Submodule.finrank_lt_finrank_of_lt hlt
      have hh := ih (by omega)
      omega
  have hfinal := hbound (Module.finrank F V) le_rfl
  have htop := Submodule.finrank_le (reachSpan R (Module.finrank F V))
  omega

theorem zero_test (R : Rep F V) [FiniteDimensional F V]
    (h : ∀ w : List Bool, w.length<Module.finrank F V → recognized R w=0) :
    recognized R=0 := by
  by_cases hi : R.init=0
  · simp [recognized,hi,state_zero]
  · obtain ⟨n,hn,he⟩ := stabilizes_before R hi
    have hz : reachSpan R n≤LinearMap.ker R.out := by
      apply Submodule.span_le.mpr
      rintro v ⟨w,hw,rfl⟩
      exact (LinearMap.mem_ker).mpr (h w (by omega))
    funext w
    exact (LinearMap.mem_ker).mp (hz (stabilized R n he w))

theorem finite_distinguishing_word (R : Rep F V) [FiniteDimensional F V] (h : recognized R≠0) :
    ∃ w : List Bool, w.length<Module.finrank F V ∧ recognized R w≠0 := by
  by_contra hh
  push Not at hh
  exact h (zero_test R hh)


variable {W : Type*} [AddCommGroup W] [Module F W]

def differenceRep (R : Rep F V) (T : Rep F W) : Rep F (V×W) where
  init := (R.init,T.init)
  step z := ((R.step z).comp (LinearMap.fst F V W)).prod ((T.step z).comp (LinearMap.snd F V W))
  out := R.out.comp (LinearMap.fst F V W)-T.out.comp (LinearMap.snd F V W)

theorem difference_run (R : Rep F V) (T : Rep F W) (w : List Bool) (v : V×W) :
    run (differenceRep R T) w v=(run R w v.1,run T w v.2) := by
  induction w generalizing v with
  | nil => rfl
  | cons z w ih =>
    simp only [run]
    rw [ih]
    rfl

theorem difference_recognizes (R : Rep F V) (T : Rep F W) :
    recognized (differenceRep R T)=recognized R-recognized T := by
  funext w
  change (differenceRep R T).out (run (differenceRep R T) w (R.init,T.init)) = _
  rw [difference_run]
  rfl

theorem difference_dimension [FiniteDimensional F V] [FiniteDimensional F W] :
    Module.finrank F (V×W)=Module.finrank F V+Module.finrank F W := Module.finrank_prod

theorem finite_equality (R : Rep F V) (T : Rep F W)
    [FiniteDimensional F V] [FiniteDimensional F W] :
    recognized R=recognized T ↔
      ∀ w : List Bool, w.length<Module.finrank F V+Module.finrank F W →
        recognized R w=recognized T w := by
  constructor
  · intro h w _
    rw [h]
  · intro h
    have hz : recognized (differenceRep R T)=0 := by
      apply zero_test
      intro w hw
      rw [difference_dimension] at hw
      rw [difference_recognizes]
      exact sub_eq_zero.mpr (h w hw)
    rw [difference_recognizes] at hz
    exact sub_eq_zero.mp hz

theorem membership_finite (R : Rep F V) [FiniteDimensional F V] :
    (∃ G, recognized R=psi G) ↔
      ∀ w : List Bool, w.length<7*Module.finrank F V →
        recognized (encoderRep (decoderRep R)) w=recognized R w := by
  rw [membership_iff,finite_equality]
  rw [encoder_dimension,decoder_dimension]
  have he : 3*(2*Module.finrank F V)+Module.finrank F V=7*Module.finrank F V := by omega
  rw [he]

/-- Coefficient linear alphabet change. For old a=false,b=true,
    x=a+b,y=a, so a=y,b=x−y. -/
def abRes : Bool→Series F→Series F
  | false,S => res true S
  | true,S => res false S-res true S

def xyRes : Bool→Series F→Series F
  | false,S => res false S+res true S
  | true,S => res false S

def abRead : List Bool→Series F→F
  | [], S=>S []
  | z::w,S=>abRead w (abRes z S)

def xyRead : List Bool→Series F→F
  | [],S=>S []
  | z::w,S=>xyRead w (xyRes z S)

def abToXY (S : Series F) : Series F := fun w=>abRead w S
def xyToAB (S : Series F) : Series F := fun w=>xyRead w S

theorem abRes_add (z : Bool) (S T : Series F) :
    abRes z (S+T)=abRes z S+abRes z T := by
  funext w
  cases z <;> simp [abRes,res] <;> ring

theorem abRes_sub (z : Bool) (S T : Series F) :
    abRes z (S-T)=abRes z S-abRes z T := by
  funext w
  cases z <;> simp [abRes,res] <;> ring

theorem xyRes_add (z : Bool) (S T : Series F) :
    xyRes z (S+T)=xyRes z S+xyRes z T := by
  funext w
  cases z <;> simp [xyRes,res] <;> ring

theorem xyRes_sub (z : Bool) (S T : Series F) :
    xyRes z (S-T)=xyRes z S-xyRes z T := by
  funext w
  cases z <;> simp [xyRes,res] <;> ring

theorem abToXY_add (S T : Series F) : abToXY (S+T)=abToXY S+abToXY T := by
  funext w
  induction w generalizing S T with
  | nil => rfl
  | cons z w ih =>
    change abToXY (abRes z (S+T)) w=abToXY (abRes z S) w+abToXY (abRes z T) w
    rw [abRes_add,ih]
    rfl
theorem abToXY_sub (S T : Series F) : abToXY (S-T)=abToXY S-abToXY T := by
  funext w
  induction w generalizing S T with
  | nil => rfl
  | cons z w ih =>
    change abToXY (abRes z (S-T)) w=abToXY (abRes z S) w-abToXY (abRes z T) w
    rw [abRes_sub,ih]
    rfl

theorem xyToAB_add (S T : Series F) : xyToAB (S+T)=xyToAB S+xyToAB T := by
  funext w
  induction w generalizing S T with
  | nil => rfl
  | cons z w ih =>
    change xyToAB (xyRes z (S+T)) w=xyToAB (xyRes z S) w+xyToAB (xyRes z T) w
    rw [xyRes_add,ih]
    rfl

theorem xyToAB_sub (S T : Series F) : xyToAB (S-T)=xyToAB S-xyToAB T := by
  funext w
  induction w generalizing S T with
  | nil => rfl
  | cons z w ih =>
    change xyToAB (xyRes z (S-T)) w=xyToAB (xyRes z S) w-xyToAB (xyRes z T) w
    rw [xyRes_sub,ih]
    rfl

theorem ab_res_transform (z : Bool) (S : Series F) : res z (abToXY S)=abToXY (abRes z S) := rfl
theorem xy_res_transform (z : Bool) (S : Series F) : res z (xyToAB S)=xyToAB (xyRes z S) := rfl

theorem ab_xy_inverse (S : Series F) : abToXY (xyToAB S)=S := by
  funext w
  induction w generalizing S with
  | nil => rfl
  | cons z w ih =>
    change abToXY (abRes z (xyToAB S)) w=S (z::w)
    cases z
    · simp only [abRes,xy_res_transform,xyRes,ih]
      rfl
    · simp only [abRes,xy_res_transform,xyRes,←xyToAB_sub,add_sub_cancel_left,ih]
      rfl

theorem xy_ab_inverse (S : Series F) : xyToAB (abToXY S)=S := by
  funext w
  induction w generalizing S with
  | nil => rfl
  | cons z w ih =>
    change xyToAB (xyRes z (abToXY S)) w=S (z::w)
    cases z
    · simp only [xyRes,ab_res_transform,abRes,←abToXY_add,ih]
      simp [res]
    · simp only [xyRes,ab_res_transform,abRes,ih]
      rfl

def abRep (R : Rep F V) : Rep F V where
  init := R.init
  step z := if z then R.step false-R.step true else R.step true
  out := R.out

def xyRep (R : Rep F V) : Rep F V where
  init := R.init
  step z := if z then R.step false else R.step false+R.step true
  out := R.out

theorem ab_state (R : Rep F V) (v : V) :
    stateSeries (abRep R) v=abToXY (stateSeries R v) := by
  funext w
  induction w generalizing v with
  | nil => rfl
  | cons z w ih =>
    change stateSeries (abRep R) ((abRep R).step z v) w =
      abToXY (abRes z (stateSeries R v)) w
    rw [ih]
    cases z
    · simp [abRep,abRes,state_res]
    · simp [abRep,abRes,state_res,sub_eq_add_neg,state_add,state_neg]

theorem xy_state (R : Rep F V) (v : V) :
    stateSeries (xyRep R) v=xyToAB (stateSeries R v) := by
  funext w
  induction w generalizing v with
  | nil => rfl
  | cons z w ih =>
    change stateSeries (xyRep R) ((xyRep R).step z v) w =
      xyToAB (xyRes z (stateSeries R v)) w
    rw [ih]
    cases z
    · simp [xyRep,xyRes,state_res,state_add]
    · simp [xyRep,xyRes,state_res]

theorem ab_recognizes (R : Rep F V) : recognized (abRep R)=abToXY (recognized R) :=
  ab_state R R.init

theorem xy_recognizes (R : Rep F V) : recognized (xyRep R)=xyToAB (recognized R) :=
  xy_state R R.init

/-- Source-variable substitution c=a+b, d=ab+ba, expressed by the coefficient
    alphabet change of the proper parser. -/
def sourcePsi (G : Series F) : Series F := xyToAB (psi G)

theorem source_decode (R : Rep F V) (G : Series F)
    (h : recognized R=sourcePsi G) : recognized (decoderRep (abRep R))=G := by
  apply decoder_correct
  rw [ab_recognizes,h,sourcePsi,ab_xy_inverse]

theorem source_encode (R : Rep F V) :
    recognized (xyRep (encoderRep R))=sourcePsi (recognized R) := by
  rw [xy_recognizes,encoder_correct]
  rfl

theorem source_psi_injective : Function.Injective (sourcePsi (F:=F)) := by
  intro G H h
  apply psi_injective
  have hh := congrArg abToXY h
  simpa [sourcePsi,ab_xy_inverse] using hh

theorem source_membership_finite (R : Rep F V) [FiniteDimensional F V] :
    (∃ G, recognized R=sourcePsi G) ↔
      ∀ w : List Bool, w.length<7*Module.finrank F V →
      recognized (encoderRep (decoderRep (abRep R))) w=recognized (abRep R) w := by
  rw [←membership_finite (abRep R)]
  constructor
  · rintro ⟨G,h⟩
    exact ⟨G,by rw [ab_recognizes,h,sourcePsi,ab_xy_inverse]⟩
  · rintro ⟨G,h⟩
    refine ⟨G,?_⟩
    rw [ab_recognizes] at h
    have hh := congrArg xyToAB h
    simpa [sourcePsi,xy_ab_inverse] using hh


theorem xyRes_smul (z : Bool) (a : F) (S : Series F) :
    xyRes z (a • S)=a • xyRes z S := by
  funext w
  cases z <;> simp [xyRes,res,smul_eq_mul] <;> ring

theorem xyToAB_smul (a : F) (S : Series F) : xyToAB (a • S)=a • xyToAB S := by
  funext w
  induction w generalizing S with
  | nil => rfl
  | cons z w ih =>
    change xyToAB (xyRes z (a • S)) w=a*xyToAB (xyRes z S) w
    rw [xyRes_smul,ih]
    rfl

theorem xyToAB_zero : xyToAB (0:Series F)=0 := by
  simpa using xyToAB_smul (0:F) (0:Series F)

theorem xy_prependX (S : Series F) :
    xyToAB (prependX S)=prependX (xyToAB S)+prependY (xyToAB S) := by
  have hx : res false (prependX S)=S := rfl
  have hy : res true (prependX S)=0 := rfl
  funext w
  cases w with
  | nil => simp [xyToAB,xyRead,prependX,prependY]
  | cons z w =>
    change xyToAB (xyRes z (prependX S)) w=_
    cases z <;> simp [xyRes,hx,hy,prependX,prependY]

theorem xy_prependY (S : Series F) :
    xyToAB (prependY S)=prependX (xyToAB S) := by
  have hx : res false (prependY S)=0 := rfl
  have hy : res true (prependY S)=S := rfl
  funext w
  cases w with
  | nil => simp [xyToAB,xyRead,prependX,prependY]
  | cons z w =>
    change xyToAB (xyRes z (prependY S)) w=_
    cases z <;> simp [xyRes,hx,hy,prependX,xyToAB_zero]

theorem source_res_a (G : Series F) :
    res false (sourcePsi G)=sourcePsi (res false G)+prependY (sourcePsi (res true G)) := by
  simp only [sourcePsi,xy_res_transform,xyRes,res_psi_x,res_psi_y,xyToAB_add,xyToAB_smul,
    xy_prependX,xy_prependY]
  funext w
  simp [smul_eq_mul]
  ring

theorem source_res_b (G : Series F) :
    res true (sourcePsi G)=sourcePsi (res false G)+prependX (sourcePsi (res true G)) := by
  simp only [sourcePsi,xy_res_transform,xyRes,res_psi_x,xyToAB_add,xy_prependY]

/-- Direct finite coefficient parser for c=a+b and d=ab+ba:
    each C consumes any one letter; each D consumes two unequal letters. -/
def sourceEncode : List Bool→Series F→F
  | [],G => G []
  | [_],G => G [false]
  | x::y::w,G => sourceEncode (y::w) (res false G)+
      if x≠y then sourceEncode w (res true G) else 0

theorem source_parser (G : Series F) (w : List Bool) :
    sourcePsi G w=sourceEncode w G := by
  induction w using List.twoStepInduction generalizing G with
  | nil => rfl
  | singleton z =>
    cases z
    · have hh := congrFun (source_res_a G) []
      simpa [res,sourceEncode,prependY,sourcePsi,xyToAB,xyRead,psi,encode] using hh
    · have hh := congrFun (source_res_b G) []
      simpa [res,sourceEncode,prependX,sourcePsi,xyToAB,xyRead,psi,encode] using hh
  | cons_cons x y w ih ih' =>
    cases x
    · have hh := congrFun (source_res_a G) (y::w)
      simp only [res] at hh
      rw [hh]
      cases y <;> simp [sourceEncode,prependY,ih,ih']
    · have hh := congrFun (source_res_b G) (y::w)
      simp only [res] at hh
      rw [hh]
      cases y <;> simp [sourceEncode,prependX,ih,ih']

/-- Full recognizable-series intersection, over any field and any finite state
    space. The rational/recognizable equivalence is classical external prior. -/
theorem source_recognizable_equivalence (G : Series F)
    (R : Rep F V) (h : recognized R=sourcePsi G) :
    recognized (decoderRep (abRep R))=G ∧
    recognized (xyRep (encoderRep (decoderRep (abRep R))))=sourcePsi G :=
  ⟨source_decode R G h,by rw [source_encode,source_decode R G h]⟩

end
end CDResidual

#print axioms CDResidual.psi_constant
#print axioms CDResidual.psi_d
#print axioms CDResidual.psi_c
#print axioms CDResidual.psi_step
#print axioms CDResidual.iterRes_eval
#print axioms CDResidual.iterDec_psi
#print axioms CDResidual.decode_psi
#print axioms CDResidual.psi_injective
#print axioms CDResidual.run_add
#print axioms CDResidual.run_neg
#print axioms CDResidual.run_zero
#print axioms CDResidual.state_add
#print axioms CDResidual.state_neg
#print axioms CDResidual.state_zero
#print axioms CDResidual.state_res
#print axioms CDResidual.prependY_add
#print axioms CDResidual.prependY_neg
#print axioms CDResidual.prependY_zero
#print axioms CDResidual.pair_res_x
#print axioms CDResidual.pair_res_y
#print axioms CDResidual.pair_decD
#print axioms CDResidual.pair_decC
#print axioms CDResidual.pair_step
#print axioms CDResidual.pair_constant
#print axioms CDResidual.pair_initial
#print axioms CDResidual.decoder_run
#print axioms CDResidual.decoder_recognizes
#print axioms CDResidual.decoder_correct
#print axioms CDResidual.decoder_dimension
#print axioms CDResidual.res_psi_x
#print axioms CDResidual.res_psi_y
#print axioms CDResidual.encode_add
#print axioms CDResidual.encode_smul
#print axioms CDResidual.psi_add
#print axioms CDResidual.psi_smul
#print axioms CDResidual.psi_neg
#print axioms CDResidual.psi_zero
#print axioms CDResidual.run_smul
#print axioms CDResidual.state_smul
#print axioms CDResidual.triple_step
#print axioms CDResidual.triple_constant
#print axioms CDResidual.triple_initial
#print axioms CDResidual.encoder_run
#print axioms CDResidual.encoder_correct
#print axioms CDResidual.encoder_dimension
#print axioms CDResidual.membership_iff
#print axioms CDResidual.run_append
#print axioms CDResidual.run_mem_reach
#print axioms CDResidual.reachable_init
#print axioms CDResidual.reach_mono
#print axioms CDResidual.reach_step
#print axioms CDResidual.stabilized
#print axioms CDResidual.stabilizes_before
#print axioms CDResidual.zero_test
#print axioms CDResidual.finite_distinguishing_word
#print axioms CDResidual.difference_run
#print axioms CDResidual.difference_recognizes
#print axioms CDResidual.difference_dimension
#print axioms CDResidual.finite_equality
#print axioms CDResidual.membership_finite
#print axioms CDResidual.abRes_add
#print axioms CDResidual.abRes_sub
#print axioms CDResidual.xyRes_add
#print axioms CDResidual.xyRes_sub
#print axioms CDResidual.abToXY_add
#print axioms CDResidual.abToXY_sub
#print axioms CDResidual.xyToAB_add
#print axioms CDResidual.xyToAB_sub
#print axioms CDResidual.ab_res_transform
#print axioms CDResidual.xy_res_transform
#print axioms CDResidual.ab_xy_inverse
#print axioms CDResidual.xy_ab_inverse
#print axioms CDResidual.ab_state
#print axioms CDResidual.xy_state
#print axioms CDResidual.ab_recognizes
#print axioms CDResidual.xy_recognizes
#print axioms CDResidual.source_decode
#print axioms CDResidual.source_encode
#print axioms CDResidual.source_psi_injective
#print axioms CDResidual.source_membership_finite
#print axioms CDResidual.xyRes_smul
#print axioms CDResidual.xyToAB_smul
#print axioms CDResidual.xyToAB_zero
#print axioms CDResidual.xy_prependX
#print axioms CDResidual.xy_prependY
#print axioms CDResidual.source_res_a
#print axioms CDResidual.source_res_b
#print axioms CDResidual.source_parser
#print axioms CDResidual.source_recognizable_equivalence
