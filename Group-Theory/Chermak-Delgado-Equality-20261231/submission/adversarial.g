# Targeted tests of two proof steps. No assertions here enter the Lean proof.
if LoadPackage("smallgrp")<>true then Error("need SmallGrp"); fi;
Print("GAP ",GAPInfo.Version,"  SmallGrp ",PackageInfo("smallgrp")[1].Version,"\n");
# All ordered pairs. Test set-product coverage by exact intersection size.
TransferCheck:=function(G)
  local el,t,z,cy,cov,i,j,u,v,w,record;
  el:=AsSSortedList(G);
  cy:=List(el,x->Set(List([1..Order(x)],k->x^k)));
  t:=List(el,x->List(el,y->PositionSorted(el,x*y)));
  z:=Size(G);
  cov:=function(a,b)
    return Length(cy[a])*Length(cy[b])=z*Length(Intersection(cy[a],cy[b]));
  end;
  record:=[1,z*z,0,0,0];
  for i in [1..z] do
    if Length(cy[i])=z or Length(cy[i])^2<2*z then continue; fi;
    for j in [1..z] do
      if Length(cy[j])>Length(cy[i]) or Length(Intersection(cy[i],cy[j]))<2
         or not cov(i,j) then continue; fi;
      record[3]:=record[3]+1;
      u:=t[i][j]; v:=t[PositionSorted(el,el[i]^-1)][j];
      if Length(cy[i])>4 and Length(cy[i])=Length(cy[j])
         and Length(cy[i])=Length(cy[u]) and Length(Intersection(cy[i],cy[j]))=2
         and not cov(i,u) then record[4]:=record[4]+1; fi;
      if not cov(j,u) or not cov(j,v) then continue; fi;
      w:=List(cy[i],x->t[PositionSorted(el,x)][j]);
      if not ForAll(w,k->cov(i,k) and Length(cy[k])>=Length(cy[j])) then continue; fi;
      if Length(cy[i])<>4 or Length(cy[j])<>4 or Length(cy[u])<>4 or
         Length(Intersection(cy[i],cy[j]))<>2 or IdGroup(G)<>[8,4] then
         Error("transfer counterexample",IdGroup(G),i,j); fi;
      record[5]:=record[5]+1;
    od;
  od;
  return record;
end;;
Print("order [groups, pairs, initial, failed twist controls, all hypotheses]\n");
for n in [4,8,9,16,25,27,32,49,64,81,125,128] do
  Ntotal:=Sum([1..NumberSmallGroups(n)],i->TransferCheck(SmallGroup(n,i)));;
  Print(n," ",Ntotal,"\n");
od;
# A separate test of the local inequality, including the noncentral case.
Score:=function(G,U) return Size(U)*Size(Centralizer(G,U)); end;;
LocalProbe:=function(P,p)
  local sub,top,B,L,out,s,e,t,b,c,Y,h,vals,bad;
  vals:=[0,0,0,0];
  if IsCyclic(P) then return vals; fi;
  sub:=AllSubgroups(P);
  top:=Maximum(List(sub,U->Score(P,U)));
  bad:=Filtered(sub,U->Score(P,U)<top);
  for B in MaximalSubgroups(P) do
    b:=LogInt(Size(B),p);
    L:=P;
    out:=Filtered(sub,U->not IsSubgroup(B,U));
    s:=Length(out);
    e:=Number(bad,U->IsSubgroup(B,U));
    if s+e<b+2 then Error("internal/external balance"); fi;
    vals[1]:=vals[1]+1;
    c:=Filtered(out,IsCyclic);
    t:=LogInt(Maximum(List(c,Size)),p)-1;
    for Y in Filtered(c,U->Size(U)=p^(t+1)) do
      if IsSubgroup(Centre(L),Intersection(Y,B)) then h:=2;
      else h:=1; vals[3]:=vals[3]+1; fi;
      vals[2]:=vals[2]+1;
      if s+2*t+h<2*b+3 or e<2*t+h-(b+1) then Error("chain bound"); fi;
      if s+2*t+h=2*b+3 then vals[4]:=vals[4]+1; fi;
    od;
  od;
  return vals;
end;;
Print("order [index-p subgroups, largest Y choices, noncentral, tight chain]\n");
for n in [8,16,27,32,64,81,125] do
  Print(n," ",Sum([1..NumberSmallGroups(n)],
    i->LocalProbe(SmallGroup(n,i),FactorsInt(n)[1])),"\n");
od;
# Reconstruct the center-loss proof without reading any of its supplied subgroups.
MixedProbe:=function(G)
  local all,ms,top,cd,N,Z,small,pi,Q,p,P,B,b,R,L,S,V,E,els,seen,r,F,W,I,
        rest,inside,extra,target,subB,e,j,subR,weights,tests;
  all:=AllSubgroups(G);
  ms:=List(all,U->Score(G,U));
  top:=Maximum(ms);
  cd:=Filtered(all,U->Score(G,U)=top);
  N:=First(cd,U->IsNilpotentGroup(U) and
               ForAll(cd,H->not IsNilpotentGroup(H) or IsSubgroup(U,H)));
  if N=fail or not IsNormal(G,N) then Error("no envelope"); fi;
  Z:=Centre(N);
  small:=Intersection(cd);
  if IsSubgroup(small,Z) then Error("expected loss"); fi;
  pi:=NaturalHomomorphismByNormalSubgroup(G,N);
  Q:=Image(pi);
  tests:=0;
  for p in Set(FactorsInt(Index(Z,small))) do
    P:=SylowSubgroup(G,p);
    B:=Intersection(P,N);
    b:=LogInt(Size(B),p);
    R:=HallSubgroup(N,Filtered(Set(FactorsInt(Size(N))),q->q<>p));
    subB:=AllSubgroups(B);
    subR:=Filtered(AllSubgroups(R),IsCyclic);
    for L in Filtered(AllSubgroups(P),U->IsSubgroup(U,B) and Size(U)=p*Size(B)
                                      and not IsCyclic(U)) do
      tests:=tests+1;
      I:=Image(pi,L);
      if Size(I)<>p then Error("wrong image"); fi;
      S:=Filtered(AllSubgroups(P),U->not IsSubgroup(B,U)
                                     and (IsSubgroup(L,U) or not IsCyclic(U)));
      inside:=[];
      for F in subR do
        e:=0;
        for j in subB do
          W:=ClosureGroup(j,F);
          if Score(G,W)<top then Add(inside,W); e:=e+1; fi;
        od;
        if Length(S)+e<b+2 then Error("slice"); fi;
      od;
      seen:=[];
      for V in S do
        E:=Centralizer(R,V);
        extra:=0;
        for r in RightTransversal(R,E) do
          for F in Filtered(AllSubgroups(E),IsCyclic) do
            W:=ClosureGroup(V,F)^r;
            if Intersection(P,ClosureGroup(R,W))<>V or Score(G,W)>=top
               or IsSubgroup(N,W) or not IsNilpotentGroup(W)
               or (IsCyclic(W) and Image(pi,W)<>I) then Error("product"); fi;
            Add(seen,W);
            extra:=extra+1;
          od;
        od;
        if extra<Length(DivisorsInt(Size(R))) then Error("underweight"); fi;
      od;
      rest:=Filtered(all,U->IsCyclic(U) and not IsSubgroup(N,U) and Image(pi,U)<>I);
      if ForAny(rest,U->Score(G,U)>=top) then Error("outside maximizer"); fi;
      els:=Concatenation(inside,seen,rest);
      if Length(Set(els))<>Length(els) then Error("overlap"); fi;
      target:=Length(DivisorsInt(Size(G)));
      weights:=(b+2)*Length(DivisorsInt(Size(R)));
      if Length(inside)+Length(seen)<weights or Length(rest)+weights<target
         then Error("failed replacement"); fi;
      Print([Size(G),Size(N),p,Length(S),Length(inside),Length(seen),
             Length(rest),target,Length(all)-Length(cd)],"\n");
    od;
  od;
  if tests=0 then Error("missing extension"); fi;
end;;
Print("[G, N, p, s, internal, lifted, other cyclic, tau, deficit]\n");
MBase:=SmallGroup(216,39);;
MixedProbe(MBase);
MixedProbe(DirectProduct(MBase,CyclicGroup(5)));
MixedProbe(DirectProduct(MBase,CyclicGroup(3)));
MixedProbe(DirectProduct(MBase,SymmetricGroup(3)));
MixedProbe(DirectProduct(MBase,SmallGroup(21,1)));
QUIT;
