# Independent minimum test. To split the calculation use RangeMin(n,lo,hi).
LoadPackage("transgrp");;
if LoadPackage("smallgrp")<>true then Error("SmallGrp is required"); fi;
RangeMin:=function(n,lo,hi)
 local p,a,goal,id,G,Z,s,el,x,d,r,lb,cl,ms,k,b,cy,om,ns,answers;
 p:=FactorsInt(n)[1]; a:=Length(FactorsInt(n));
 if n<>p^a or a<2 then Error("expected prime power with exponent >= 2");fi;
 goal:=(p+1)*(a-2);
 if a=2 then goal:=p+2;elif n=8 then goal:=1;fi;
 ns:=[0,0,0,0,0]; answers:=[];
 for id in [lo..hi] do
  G:=SmallGroup(n,id);
  if IsCyclic(G) then ns[1]:=ns[1]+1; continue; fi;
  Z:=Centre(G); s:=Size(Z); lb:=0;
  # The maximum exceeds or equals n*s. Cheap strict failures suffice.
  # Each cyclic subgroup contributes 1 in total over its generators.
  for x in AsList(G) do
   d:=Order(x);
   if d<s or (d=s and not x in Z) then lb:=lb+1/Phi(d);fi;
   if lb>goal then break; fi;
  od;
  if lb>goal then ns[2]:=ns[2]+1;continue;fi;
  cl:=ConjugacyClasses(G); k:=List(cl,Size);
  r:=List(cl,C->Order(Representative(C)));
  ms:=List([1..Length(k)],i->n*r[i]/k[i]);
  b:=Maximum(Maximum(ms),n*s);
  lb:=Sum(Filtered([1..Length(k)],i->ms[i]<b),i->k[i]/Phi(r[i]));
  if not IsInt(lb) then Error("fractional cyclic count"); fi;
  if lb>goal then ns[3]:=ns[3]+1;continue; fi;
  cl:=ConjugacyClassesSubgroups(G);k:=List(cl,Size);
  ms:=List(cl,C->Size(Representative(C))*Size(Centralizer(G,Representative(C))));
  om:=Sum(k{Filtered([1..Length(k)],i->ms[i]<Maximum(ms))});
  if om<goal then Error("below prediction ",[n,id,om]);fi;
  if om>goal then ns[4]:=ns[4]+1;continue;fi;
  if n=8 then
   if id<>4 then Error("not quaternion");fi;
  elif a>2 then
   if IsAbelian(G) or Exponent(G)<>n/p or s<>n/p^2 then Error("unexpected tie ",[n,id]);fi;
  fi;
  ns[5]:=ns[5]+1;Add(answers,id);
 od;
 if Sum(ns)<>hi-lo+1 then Error("wrong count");fi;
 Print(n," ",lo," ",hi," ",goal);
 for el in ns do Print(" ",el);od;
 for el in answers do Print(" ",el);od;
 Print("\n");
end;;
if not IsBound(PartsOnly) then
 for n in [4,8,9,16,25,27,32,49,64,81,121,125,128,169,243,256,343,625,729,1331] do
  RangeMin(n,1,NumberSmallGroups(n));
 od;
fi;
