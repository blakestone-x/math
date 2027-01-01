# Check each part of the partition by <X,z>. Use all cyclic maximizers
# of largest order in the indicated range. No Frattini or power formulas.
LoadPackage("transgrp");;
if LoadPackage("smallgrp")<>true then Error("SmallGrp is required");fi;
TestParts:=function(n)
 local p,a,id,G,cl,s,mm,gs,e,r,l,L,X,x,Y,y,K,keys,i,N,T,S,t,stats,j;
 p:=FactorsInt(n)[1];a:=Length(FactorsInt(n));stats:=[0,0,0,0,0];
 for id in [1..NumberSmallGroups(n)] do
  G:=SmallGroup(n,id);
  if Exponent(G)>=n/p or Exponent(G)<p^2 or (p=2 and Exponent(G)<8) then continue;fi;
  cl:=ConjugacyClasses(G);
  s:=Maximum(List(cl,C->Order(Representative(C))*n/Size(C)));
  if s<n*Size(Centre(G)) then continue;fi;
  gs:=Filtered(cl,C->Order(Representative(C))*n/Size(C)=s);
  if Sum(gs,C->Size(C)/Phi(Order(Representative(C))))<2 then continue;fi;
  e:=LogInt(Maximum(List(gs,C->Order(Representative(C)))),p);
  if e<2 or (p=2 and e<3) then continue;fi;
  mm:=Maximum(List(ConjugacyClassesSubgroups(G),function(c)
    local U; U:=Representative(c);return Size(U)*Size(Centralizer(G,U));end));
  if mm<>s then continue;fi;
  stats[1]:=stats[1]+1;
  r:=LogInt(s,p)-2*e; l:=Maximum(0,QuoInt(r-1,2));L:=l;
  if p=2 and r=2 then L:=1;fi;
  for x in Set(Filtered(AsList(G),x->Order(x)=p^e and Order(x)*Size(Centralizer(G,x))=s),x->Subgroup(G,[x])) do
   X:=x; stats[2]:=stats[2]+1;keys:=[];N:=[];T:=[];S:=[];
   for y in AsList(G) do
    if y in X then continue;fi;
    K:=ClosureGroup(X,y); i:=Position(keys,K);
    if i=fail then Add(keys,K); i:=Length(keys);N[i]:=0;T[i]:=0;S[i]:=0;fi;
    N[i]:=N[i]+1;
    if Order(y)*Size(Centralizer(G,y))<s then
     T[i]:=T[i]+1/Phi(Order(y));
    else S[i]:=S[i]+1;fi;
   od;
   for j in [1..Length(keys)] do
    stats[3]:=stats[3]+1;
    if not IsInt(T[j]) or T[j]*Phi(p^(e+L))<N[j] then Error("count ",[n,id,j]);fi;
    if S[j]>0 then
     stats[4]:=stats[4]+1;
     t:=LogInt(Index(keys[j],X),p);
     if N[j]<>p^e*Phi(p^t) or t>=e then Error("partition");fi;
     if t>=2 then stats[5]:=stats[5]+1;fi;
    fi;
   od;
  od;
 od;
 Print(n);for i in stats do Print(" ",i);od;Print("\n");
end;;
for n in [16,27,32,64,81,125,128,243] do TestParts(n);od;
