# Direct subgroup census for the constructions in the spectrum theorem.
# The arithmetic progression proof is symbolic. These are independent tests.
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
Check15(QuaternionGroup(8),1,5);
Check15(ActionGroup15(4,4,3),10,5);
for row in [[3,3,1,4],[2,4,1,6],[3,4,1,8],[3,3,2,14],[3,4,2,22],
            [7,3,2,26],[3,3,4,34],[3,6,2,38],[3,7,2,46],[2,4,5,50],
            [7,5,2,58],[3,9,2,62]] do
 Check15(MGroup15(row[1],row[2],row[3]),row[4],row[1]+3);
od;
for a in [1..5] do
 Check15(ActionGroup15(3,2^a,-1),2*a+3,1);
 Check15(ActionGroup15(9,2^a,-1),3*a+12,1);
 Check15(ActionGroup15(49,2^a,-1),3*a+56,1);
 if a>=2 then Check15(ActionGroup15(25,2^a,7),3*a+58,1);fi;
od;
for t in [1..3] do
 Check15(ActionGroup15(289,2^t,PowerModInt(110,2^(3-t),289)),307*t+2,1);
od;
Print("All direct counts agree.\n");
QUIT;
