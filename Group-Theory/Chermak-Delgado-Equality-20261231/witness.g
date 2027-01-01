# Check a counterexample to deleting internal maximality from Lemma 3.4.
if LoadPackage("smallgrp") <> true then Error("SmallGrp is required"); fi;
Witness := function()
  local G,Z,E,x,y,X,Y,A;
  G:=SmallGroup(32,15);
  Z:=Centre(G);
  E:=Filtered(Elements(G),x->Order(x)=8);
  for x in E do
    for y in E do
      if x^4<>y^4 or x*y*x^-1<>y^3 or Order(x*y)<>8 then continue; fi;
      X:=Group(x); Y:=Group(y);
      if Size(Intersection(X,Y))<>2 then continue; fi;
      A:=Group(x^2,y);
      if Size(G)<>32 or Size(Z)<>4 or Size(Intersection(X,Z))<>4 or
         Size(Intersection(Y,Z))<>2 or Size(A)<>16 or not IsAbelian(A) or
         Size(A)*Size(Centralizer(G,A))<>256 then Error("witness check"); fi;
      Print("SmallGroup(32,15)  8 8 8  2  4 2  128 256\n");
      return;
    od;
  od;
  Error("no witness");
end;;
Witness();
QUIT;
