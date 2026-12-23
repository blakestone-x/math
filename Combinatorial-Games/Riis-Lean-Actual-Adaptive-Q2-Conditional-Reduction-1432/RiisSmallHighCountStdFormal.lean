import RiisRootStdNumericFormal
namespace RiisSmallHighCountStd
open RiisRootStd
set_option maxHeartbeats 20000000
set_option maxRecDepth 100000

def expand (s:State):List Desc :=
  (if s.req=[] then [⟨[],emptyState⟩] else []) ++ (tops s).flatMap (fun C=>desc C s.req)
def reqCheck (s:State) (P:List Comp):Bool := s.req.all (fun C=>P.contains C)
def lists : Nat→State→List (List Comp)
  | 0,s => if s.req=[] then [[]] else []
  | k+1,s => if s.l=0 then if s.req=[] then [[]] else []
      else ((expand s).flatMap fun d=>(lists k d.child).map fun Q=>d.block++Q).filter (reqCheck s)
def fixedProfiles (C:Comp):List (List Comp):=(desc C []).flatMap fun d=>(lists (len C) d.child).map fun Q=>d.block++Q

def fullGate (C:Comp) (P Q:List Comp):Bool :=
  let cap:=C.1
  let n:=len C
  decide (absI (scaledMean cap Q-scaledMean cap P)*16^n > 2*(n:Int)*15^cap*(scaledMean cap P+scaledMean cap Q-2*scaledWeight cap C))
def exactGate (C:Comp) (P Q:List Comp):Bool :=
  let cap:=C.1
  let n:=len C
  decide (absI (scaledMean cap Q-scaledMean cap P)*16^n > 2*(n:Int)*15^cap*I_S cap n P Q)
def pairGate (C:Comp) (P Q:List Comp):Bool:=decide (P=Q) || fullGate C P Q || exactGate C P Q
def rowCheck (C:Comp):Bool:=let R:=fixedProfiles C;R.all (fun P=>R.all (fun Q=>pairGate C P Q))
def nCheck (n:Nat):Bool:=(List.range n).all fun o=>if 4≤o then rowCheck (n-o,o) else true
end RiisSmallHighCountStd
