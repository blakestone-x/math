# GAP 4.14 + SmallGrp. No use of the conjectured classification as a lower bound.
LoadPackage("transgrp");;
if LoadPackage("smallgrp") <> true then Error("SmallGrp required"); fi;
Growth := function(n)
 local p,a,bound,id,G,els,sz,orders,mx,ms,lb,cd,cyc,xmax,xx,A,H,J,
       k,r,s,om,hit,two,miss,counters,all,
       over,meas,model,ee;
 p:=FactorsInt(n)[1]; a:=Length(FactorsInt(n));
 bound:=QuoInt(a,2);
 if p>2 then bound:=(p-2)*bound+1-(a mod 2); fi;
 counters:=[0,0,0,0,0,0,0,0];
 for id in [1..NumberSmallGroups(n)] do
  G:=SmallGroup(n,id);
  if IsCyclic(G) or (n=8 and id=4) then continue; fi;
  counters[1]:=counters[1]+1;
  # Recognize the three examples independently of delta.
  model:=(n=8 and IsAbelian(G) and Exponent(G)=4)
    or (n=32 and not IsAbelian(G) and Exponent(G)=16 and Size(Centre(G))=8)
    or (n=81 and not IsAbelian(G) and Exponent(G)=27 and Size(Centre(G))=9);
  els:=ConjugacyClasses(G); sz:=List(els,Size);
  orders:=List(els,C->Order(Representative(C)));
  ms:=List([1..Length(sz)],i->orders[i]*n/sz[i]);
  mx:=Maximum(Maximum(ms),n*Size(Centre(G)));
  lb:=Sum(Filtered([1..Length(sz)],i->ms[i]<mx),i->sz[i]/Phi(orders[i]));
  if not IsInt(lb) then Error("nonintegral cyclic bound"); fi;
  # Order 128 uses the cheaper rejection first. All other orders get a full test.
  if n=128 and lb>=a+Maximum(bound,5) then
   if model then Error("lost candidate"); fi;
   counters[2]:=counters[2]+1;
   continue;
  fi;
  all:=Concatenation(List(ConjugacyClassesSubgroups(G),AsList));
  meas:=List(all,U->Size(U)*Size(Centralizer(G,U))); mx:=Maximum(meas);
  cd:=all{Filtered([1..Length(meas)],i->meas[i]=mx)};
  om:=all{Filtered([1..Length(meas)],i->meas[i]<mx)};
  if Length(om)<a+bound or ((Length(om)=a+4)<>model) then
   Error("global gap ",[n,id,Length(om),bound]);
  fi;
  if model then
   counters[3]:=counters[3]+1;
   Print("excess-four ",n," ",id," ",Length(om),"\n");
  fi;
  cyc:=Filtered(cd,IsCyclic);
  if Length(cyc)<2 then continue; fi;
  xmax:=Maximum(List(cyc,Size));
  if p=2 and xmax=4 then continue; fi;
  xx:=Filtered(cyc,U->Size(U)=xmax);
  cyc:=Filtered(all,IsCyclic);
  for A in Filtered(cyc,V->ForAny(xx,X->IsSubgroup(V,X)) and
    not ForAny(cyc,Y->Size(Y)>Size(V) and IsSubgroup(Y,V))) do
   counters[4]:=counters[4]+1;
   ee:=Length(FactorsInt(Size(A))); r:=Length(FactorsInt(mx))-2*ee;
   k:=Length(FactorsInt(mx))-a;
   s:=Number(om,U->IsSubgroup(A,U))-k;
   if s<0 or r<0 then Error("measure"); fi;
   over:=Filtered(all,U->IsSubgroup(U,A));
   two:=[];
   for H in over do
    for J in Filtered(over,U->Size(U)*p=Size(H) and IsSubgroup(H,U)) do
     counters[5]:=counters[5]+1;
     miss:=Filtered(om,U->IsSubgroup(H,U) and not IsSubgroup(J,U));
     if Length(miss)<p then Error("step ",[n,id]); fi;
     if J=A and Length(miss)+s<p*k then Error("first ",[n,id]); fi;
     if p=2 and Length(miss)=2 then
      if ForAny(cd,U->IsCyclic(U) and IsSubgroup(H,U) and not IsSubgroup(J,U)) then
       if k<>1 or not ForAll(miss,U->Size(U)=2) then Error("involution ",[n,id]); fi;
       if ForAny(two,z->IsSubgroup(J,z[2]) or IsSubgroup(z[1],H)) then
        Error("two comparable pairs ",[n,id]);
       fi;
       Add(two,[J,H]); counters[6]:=counters[6]+1;
      else
       if 2*(Length(FactorsInt(Size(J)))-ee)+1>r then Error("large step"); fi;
       counters[7]:=counters[7]+1;
      fi;
     fi;
     if p=2 and r=0 and s=0 and Size(J)=2*Size(A) and H in cd and J in cd then
      counters[8]:=counters[8]+1;
      if Length(miss)<4 then Error("second centralizer ",[n,id]); fi;
     fi;
    od;
   od;
  od;
 od;
 Print(n); for hit in counters do Print(" ",hit); od; Print("\n");
end;;
for n in [4,8,9,16,25,27,32,49,64,81,121,125,128,169,243] do Growth(n); od;
QUIT;
