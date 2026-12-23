# GAP 4.x + SmallGrp. Independent exact-screen proposal, not replayed here.
# Scope only the 6,...,6,3,2,1 block-size partition below order 288.
# The structural proof establishes the theorem independently of this script.
# Run: gap -q sun_trade_screen.g
LoadPackage("smallgrp");;

SunTradeHasSylowTower := function(G)
  local p,P;
  if Size(G)=1 then return true; fi;
  for p in Set(FactorsInt(Size(G))) do
    P:=SylowSubgroup(G,p);
    if IsNormal(G,P) and SunTradeHasSylowTower(FactorGroup(G,P)) then
      return true;
    fi;
  od;
  return false;
end;;

SunTradeUniquePrimeSubgroup := function(G,p)
  local P;
  P:=SylowSubgroup(G,p);
  return Number(Elements(P),a->Order(a)=p)=p-1;
end;;

SunTradePrimeOrderSubgroups := function(G,p)
  local a,U,S;
  S:=[];
  for a in Elements(G) do
    if Order(a)=p then
      U:=Subgroup(G,[a]);
      if not U in S then Add(S,U); fi;
    fi;
  od;
  return S;
end;;

SunTradeAllSixSubgroups := function(G,S2,S3)
  local P,T,U,S;
  S:=[];
  for P in S2 do
    for T in S3 do
      U:=Subgroup(G,Concatenation(GeneratorsOfGroup(P),GeneratorsOfGroup(T)));
      if Size(U)=6 and not U in S then Add(S,U); fi;
    od;
  od;
  return S;
end;;

# All left cosets of all supplied subgroups, as sorted integer labels.
SunTradeAllCosetLabels := function(G,els,subs)
  local U,C,A,out;
  out:=[];
  for U in subs do
    for C in LeftCosets(G,U) do
      A:=Set(List(AsList(C),a->Position(els,a)));
      AddSet(out,A);
    od;
  od;
  return out;
end;;

SunTradeIndicator := function(n,A,F)
  local v,i;
  v:=List([1..n],i->Zero(F));
  for i in A do v[i]:=One(F); od;
  return v;
end;;

SunTradeReduceVector := function(v,rows,piv)
  local i,u;
  u:=ShallowCopy(v);
  for i in [1..Length(rows)] do
    if not IsZero(u[piv[i]]) then
      u:=u-u[piv[i]]*rows[i];
    fi;
  od;
  return u;
end;;

SunTradeSpanData := function(n,cosets,F)
  local rows,piv,C,u,j;
  rows:=[];piv:=[];
  for C in cosets do
    u:=SunTradeReduceVector(SunTradeIndicator(n,C,F),rows,piv);
    j:=PositionProperty(u,a->not IsZero(a));
    if j<>fail then
      Add(rows,u[j]^-1*u); Add(piv,j);
    fi;
  od;
  return rec(rows:=rows,piv:=piv,field:=F);
end;;

SunTradeResidual := function(n,A,B)
  return SunTradeReduceVector(SunTradeIndicator(n,A,B.field),B.rows,B.piv);
end;;

# A necessary condition for an exact trade is that the missing singleton
# can be normalized to identity and that full-minus-singleton-minus-pair-
# minus-triple is in the ordinary six-coset span over BOTH GF(2), GF(3).
# This relaxation ignores nonnegativity and disjointness of ordinary cosets,
# so a failure is rigorous, but a surviving pair is not a witness.
SunTradeModularScreen := function(G)
  local n,els,id,S2,S3,S6,C2,C3,C6,B2,B3,target2,target3,
        ts,keys,T,A,need,pos;
  n:=Size(G); els:=Elements(G); id:=Position(els,One(G));
  S2:=SunTradePrimeOrderSubgroups(G,2);S3:=SunTradePrimeOrderSubgroups(G,3);
  # Any order-six group has order-3 and order-2 Sylows generating it.
  S6:=SunTradeAllSixSubgroups(G,S2,S3);
  C2:=Filtered(SunTradeAllCosetLabels(G,els,S2),A->not id in A);
  C3:=Filtered(SunTradeAllCosetLabels(G,els,S3),A->not id in A);
  C6:=SunTradeAllCosetLabels(G,els,S6);
  B2:=SunTradeSpanData(n,C6,GF(2));B3:=SunTradeSpanData(n,C6,GF(3));
  target2:=SunTradeResidual(n,Difference([1..n],[id]),B2);
  target3:=SunTradeResidual(n,Difference([1..n],[id]),B3);
  ts:=List(C3,T->[[SunTradeResidual(n,T,B2),SunTradeResidual(n,T,B3)],T]);
  Sort(ts);keys:=List(ts,x->x[1]);
  for A in C2 do
    need:=[target2-SunTradeResidual(n,A,B2),target3-SunTradeResidual(n,A,B3)];
    pos:=PositionSorted(keys,need);
    while pos<=Length(keys) and keys[pos]=need do
      if IsEmpty(Intersection(A,ts[pos][2])) then
        return rec(excluded:=false,rank2:=Length(B2.rows),
                   rank3:=Length(B3.rows),pair:=A,triple:=ts[pos][2]);
      fi;
      pos:=pos+1;
    od;
  od;
  return rec(excluded:=true,rank2:=Length(B2.rows),rank3:=Length(B3.rows));
end;;

# These companion results are exact theorem citations, not computations:
# an S4 quotient requires order >=288 for this trade pattern;
# an S3 x A4 quotient requires order >=432.
SunTradeCompanionQuotient := function(G)
  local N,Q,t;
  for N in NormalSubgroups(G) do
    if Size(G)/Size(N)=24 then
      Q:=FactorGroup(G,N);
      if IsomorphismGroups(Q,SymmetricGroup(4))<>fail then return "S4"; fi;
    elif Size(G)/Size(N)=72 then
      Q:=FactorGroup(G,N);t:=DirectProduct(SymmetricGroup(3),AlternatingGroup(4));
      if IsomorphismGroups(Q,t)<>fail then return "S3xA4"; fi;
    fi;
  od;
  return fail;
end;;

counts:=rec(total:=0,sylow:=0,tower:=0,linear:=0,companion:=0,unresolved:=0);;
for n in [6,12..282] do
  for i in [1..NumberSmallGroups(n)] do
    G:=SmallGroup(n,i);
    counts.total:=counts.total+1;
    # The unique-order-p obstruction was proved for p-solvable groups;
    # we use the sufficient, exactly testable solvable case here.
    if IsSolvableGroup(G) and
       (SunTradeUniquePrimeSubgroup(G,2) or SunTradeUniquePrimeSubgroup(G,3)) then
      counts.sylow:=counts.sylow+1;
    elif SunTradeHasSylowTower(G) then
      counts.tower:=counts.tower+1;
    else
      result:=SunTradeModularScreen(G);
      if result.excluded then
        counts.linear:=counts.linear+1;
        Print("LINEAR ",[n,i]," ranks ",[result.rank2,result.rank3],"\n");
      else
        quotient:=SunTradeCompanionQuotient(G);
        if quotient<>fail then
          counts.companion:=counts.companion+1;
          Print("COMPANION ",[n,i]," quotient ",quotient,"\n");
        else
          counts.unresolved:=counts.unresolved+1;
          Print("UNRESOLVED ",[n,i]," ranks ",[result.rank2,result.rank3],
                " residual pair/triple ",result.pair," ",result.triple,"\n");
        fi;
      fi;
    fi;
  od;
  Print("PROGRESS order ",n," ",counts,"\n");
od;
Print("FINAL ",counts,"\n");
if counts.unresolved=0 then
  Print("ALL EXCLUDED by the stated exact tests and companion theorems.\n");
else
  Print("SCREEN INCOMPLETE: do not interpret surviving residuals as partitions.\n");
fi;
QUIT_GAP(0);

