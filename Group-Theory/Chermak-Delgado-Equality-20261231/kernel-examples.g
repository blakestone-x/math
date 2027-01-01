# Examples of the center condition and the quaternion exception. Count
# actual subgroups, not just their conjugacy classes.
LoadPackage("transgrp");;
if LoadPackage("smallgrp")<>true then Error("SmallGrp is required");fi;
Probe:=function(G,expected)
 local cl,ms,top,cd,nil,N,M,Z,cx,cyc,om,loc,X,idx,gap,localClasses,localScores,internal;
 if IsNilpotentGroup(G) then Error("expected nonnilpotent G");fi;
 cl:=ConjugacyClassesSubgroups(G);
 ms:=List(cl,function(C)
   local H;H:=Representative(C);return Size(H)*Size(Centralizer(G,H));
 end);
 top:=Maximum(ms);
 cd:=Filtered([1..Length(cl)],i->ms[i]=top);
 nil:=Filtered(cd,i->IsNilpotentGroup(Representative(cl[i])));
 if nil=[] then Error("No nilpotent maximizer");fi;
 N:=Representative(cl[First(nil,i->ForAll(nil,j->Size(Representative(cl[i]))>=Size(Representative(cl[j]))))]);
 if not IsNormal(G,N) or not ForAll(nil,i->IsSubgroup(N,Representative(cl[i]))) then
   Error("Envelope");fi;
 if IdGroup(N)<>IdGroup(expected) then Error("kernel type");fi;
 M:=Intersection(Concatenation(List(cd,i->AsList(cl[i]))));
 Z:=Centre(N);
 idx:=Index(G,N);
 if not IsInt(idx/Index(Z,M)) then Error("center index");fi;
 cyc:=Sum(Filtered(cd,i->IsCyclic(Representative(cl[i]))),i->Size(cl[i]));
 cx:=Sum(Filtered(cl,C->not IsSubgroup(N,Representative(C)) and IsCyclic(Representative(C))),Size);
 om:=Filtered([1..Length(cl)],i->ms[i]<>top);
 loc:=Sum(Filtered(om,i->IsSubgroup(N,Representative(cl[i]))),i->Size(cl[i]));
 X:=Sum(om,i->Size(cl[i]))-loc-cx;
 gap:=cx+Length(DivisorsInt(Size(N)))-Length(DivisorsInt(Size(G)));
 if gap<1 or X<0 then Error("outside count");fi;
 localClasses:=ConjugacyClassesSubgroups(N);
 localScores:=List(localClasses,function(C)
   local H;H:=Representative(C);return Size(H)*Size(Centralizer(N,H));
 end);
 internal:=Sum(Filtered([1..Length(localClasses)],i->localScores[i]<>Maximum(localScores)),
   i->Size(localClasses[i]));
 Print(IdGroup(G)," ",Size(N)," ",idx," ",Size(Z)," ",Size(M)," ",cyc," ",loc," ",cx," ",X," ",gap," ",internal,"\n");
end;;
# The cyclic group of order three acts simultaneously on C9 by the
# fourth-power automorphism and on Q8 by permuting three order-four subgroups.
Qsmall:=QuaternionGroup(8);;
Csmall:=CyclicGroup(9);;
Nsmall:=DirectProduct(Csmall,Qsmall);;
a9:=Image(Embedding(Nsmall,1),GeneratorsOfGroup(Csmall)[1]);;
i8:=Image(Embedding(Nsmall,2),GeneratorsOfGroup(Qsmall)[1]);;
j8:=Image(Embedding(Nsmall,2),GeneratorsOfGroup(Qsmall)[2]);;
aut3:=GroupHomomorphismByImages(Nsmall,Nsmall,[a9,i8,j8],[a9^4,j8,i8*j8]);;
if not IsBijective(aut3) or Order(aut3)<>3 then Error("action");fi;
Tsmall:=CyclicGroup(3);;
act3:=GroupHomomorphismByImages(Tsmall,Group(aut3),GeneratorsOfGroup(Tsmall),[aut3]);;
Probe(SemidirectProduct(Tsmall,act3,Nsmall),Nsmall);
Probe(SL(2,3),CyclicGroup(2));
Probe(AlternatingGroup(5),TrivialGroup());
Probe(DirectProduct(QuaternionGroup(8),AlternatingGroup(5)),Qsmall);
QUIT;
