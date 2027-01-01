# All mixed orders through 255. The cyclic lower bound screens strict
# losers. Every possible tie gets a full subgroup measure calculation.
LoadPackage("transgrp");;
if LoadPackage("smallgrp")<>true then Error("SmallGrp is required");fi;
MixedMin:=function(n)
 local fac,choices,x,p,a,d,s,pred,best,win,num,id,G,cc,ms,value,fields,got,S,other,cyclicLower,goal,skips;
 fac:=Collected(FactorsInt(n));
 if Length(fac)<2 then return;fi;
 choices:=[];
 for x in fac do
  p:=x[1];a:=x[2];
  if a=1 then continue;fi;
  if a=2 then d:=p+2;s:=p+3;
  elif p^a=8 then d:=1;s:=6;
  else d:=(a-2)*(p+1);s:=(a-1)*(p+1)+2;fi;
  Add(choices,[d+(Length(DivisorsInt(n/p^a))-1)*s,p]);
 od;
 best:=infinity;win:=[];num:=0;skips:=0;
 if choices<>[] then goal:=Minimum(List(choices,x->x[1]));fi;
 for id in [1..NumberSmallGroups(n)] do
  G:=SmallGroup(n,id);
  if IsCyclic(G) or not IsNilpotentGroup(G) then continue;fi;
  num:=num+1;
  cc:=ConjugacyClasses(G);
  ms:=List(cc,C->n*Order(Representative(C))/Size(C));
  cyclicLower:=Sum(Filtered([1..Length(cc)],i->ms[i]<Maximum(Maximum(ms),n*Size(Centre(G)))),
    i->Size(cc[i])/Phi(Order(Representative(cc[i]))));
  if cyclicLower>goal then skips:=skips+1;continue;fi;
  cc:=ConjugacyClassesSubgroups(G);
  ms:=List(cc,function(C)
    local H;H:=Representative(C);return Size(H)*Size(Centralizer(G,H));
  end);
  value:=Sum(Filtered([1..Length(cc)],i->ms[i]<Maximum(ms)),i->Size(cc[i]));
  if value<best then best:=value;win:=[];fi;
  if value=best then Add(win,id);fi;
 od;
 if choices=[] then
  if num>0 then Error("squarefree");fi;
  Print(n," 0 - 0 0\n");return;
 fi;
 pred:=Minimum(List(choices,x->x[1]));
 fields:=Set(Filtered(choices,x->x[1]=pred),x->x[2]);
 if best<>pred or Length(win)<>Length(fields) then Error("minimum or ties ",n);fi;
 got:=[];
 for id in win do
  G:=SmallGroup(n,id);
  other:=Filtered(fac,x->not IsCyclic(SylowSubgroup(G,x[1])));
  if Length(other)<>1 then Error("multiple factors");fi;
  p:=other[1][1];a:=other[1][2];S:=SylowSubgroup(G,p);
  if a=2 then
   if not IsAbelian(S) then Error("square");fi;
  elif p^a=8 then
   if IdGroup(S)<>[8,4] then Error("order 8");fi;
  elif IsAbelian(S) or Exponent(S)<>p^(a-1) or Size(Centre(S))<>p^(a-2) then
   Error("unexpected Sylow group");
  fi;
  Add(got,p);
 od;
 if Set(got)<>fields then Error("wrong support");fi;
 Print(n," ",num," ",best," ",Length(win)," ",skips);
 for id in win do Print(" ",id);od;Print("\n");
end;;
for n in [2..255] do MixedMin(n);od;
