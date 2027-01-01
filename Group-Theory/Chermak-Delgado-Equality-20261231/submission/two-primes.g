# Independent counts for the fixed-primes note and four small instances of H_j.
if LoadPackage("smallgrp")<>true then Error("need SmallGrp");fi;
Print("GAP ",GAPInfo.Version,"  SmallGrp ",PackageInfo("smallgrp")[1].Version,"\n");
ActionGroup15:=function(m,n,r)
 local A,B,x,y,act,alpha;
 A:=CyclicGroup(m); B:=CyclicGroup(n);
 x:=MinimalGeneratingSet(A)[1]; y:=MinimalGeneratingSet(B)[1];
 alpha:=GroupHomomorphismByImages(A,A,[x],[x^r]);
 if not IsBijective(alpha) or n mod Order(alpha)<>0 then Error("wrong action");fi;
 act:=GroupHomomorphismByImages(B,Group(alpha),[y],[alpha]);
 return SemidirectProduct(B,act,A);
end;;
MGroup15:=function(p,a,d)
 local G,q;
 G:=ActionGroup15(p^(a-1),p,1+p^(a-2));
 if d=1 then return G;fi;
 if p=2 then q:=3;else q:=2;fi;
 return DirectProduct(G,CyclicGroup(q^(d-1)));
end;;
Check15:=function(G,k,c)
 local C,measures,top,good,total;
 if IsAbelian(G) or Length(Set(FactorsInt(Size(G))))>2 then Error("not a witness");fi;
 C:=ConjugacyClassesSubgroups(G);
 measures:=List(C,function(c)local H; H:=Representative(c);return Size(H)*Size(Centralizer(G,H));end);
 top:=Maximum(measures);
 total:=Sum(C,Size);
 good:=Sum(Filtered([1..Length(C)],i->measures[i]=top),i->Size(C[i]));
 if good<>c or total-good<>k then Error("wrong count ",[Size(G),total,good,k,c]);fi;
 Print([k,Size(G),total,good],"\n");
end;;
Print("[deficit, order, all subgroups, maximizers]\n");
Check15(ActionGroup15(81,9,10),26,23);
for i in [[160,58,11],[91,122,15],[254,250,15]] do Check15(SmallGroup(64,i[1]),i[2],i[3]);od;
for j in [2..5] do Check15(DirectProduct(MGroup15(3,j+1,1),CyclicGroup(3)),22*j,6);od;
QUIT;
