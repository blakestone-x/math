# GAP 4.14.0 with SmallGrp and TransGrp. From this directory run gap -q -A -b -T --quitonbreak screen.g
LoadPackage("transgrp");;
if LoadPackage("smallgrp") <> true then Error("SmallGrp is required"); fi;
if not IsBound(START) then START := 1; fi;
if not IsBound(STOP) then STOP := 255; fi;
CheckDivisorRange := function(lo,hi)
  local n,id,G,cc,classes,ls,ms,nilflags,mx,delta,dnil,tau,r,ni,cy,exc,special,
        mixed,zgroup,third,sharp,almost,low,q8core,four,s,counts,part,j,flags,claim,om,subs,nilom,primes,els,orders,sz,lower,best,tested,full;
  for n in [lo..hi] do
    tested:=0; full:=0;
    counts:=List([1..16],i->0);
    primes:=Filtered(Set(FactorsInt(n)),IsPrimeInt);
    tau:=Length(DivisorsInt(n));
    mixed:=Length(primes)>=2;
    for id in [1..NumberSmallGroups(n)] do
      G:=SmallGroup(n,id);
      zgroup:=ForAll(primes,r->IsCyclic(SylowSubgroup(G,r)));
      # C2 x C2, dihedral of order eight, and modular of order sixteen.
      third:=(n=9 and not IsCyclic(G)) or
             (n=125 and not IsAbelian(G) and Exponent(G)=25);
      low:=(n=4 and not IsCyclic(G)) or (n=8 and IsDihedralGroup(G)) or
           (n=16 and not IsAbelian(G) and Size(Centre(G))=4 and Exponent(G)=8);
      # For each element conjugacy class the cyclic subgroup of its
      # representative has measure order * |G| / class size.
      # Divide the number of elements by phi(order) to count subgroups.
      els:=ConjugacyClasses(G);
      sz:=List(els,Size);
      orders:=List(els,C->Order(Representative(C)));
      ms:=List([1..Length(sz)],i->orders[i]*n/sz[i]);
      best:=Maximum(Maximum(ms),n*Size(Centre(G)));
      lower:=Sum(Filtered([1..Length(sz)],i->ms[i]<best),i->sz[i]/Phi(orders[i]));
      if not IsInt(lower) then Error("invalid cyclic count"); fi;
      if lower>=tau+4 and not zgroup then
        if third or low or IsCyclic(G) or (n=8 and id=4) or
           (n=27 and not IsAbelian(G) and Exponent(G)=9) then Error("invalid exclusion"); fi;
        if n mod 8 = 0 and n/8 > 1 and n mod 16 <> 0 and IsNilpotentGroup(G)
           and IdGroup(SylowSubgroup(G,2))=[8,4] then
          if IsPrimeInt(n/8) or (Length(FactorsInt(n/8))=2 and
              Length(Set(FactorsInt(n/8)))=1 and IsCyclic(SylowSubgroup(G,FactorsInt(n/8)[1]))) then
            Error("missed quaternion family");
          fi;
        fi;
        if IsNilpotentGroup(G) and
           ((n mod 8=0 and n mod 16<>0 and Length(DivisorsInt(n/8))=4 and
             IdGroup(SylowSubgroup(G,2))=[8,4] and
             ForAll(Filtered(primes,t->t<>2),t->IsCyclic(SylowSubgroup(G,t)))) or
            (n mod 4=0 and n mod 8<>0 and IsPrimeInt(n/4) and not IsCyclic(SylowSubgroup(G,2)))) then
          Error("missed excess-four family");
        fi;
        if n mod 6=0 and Set(FactorsInt(n/3))=[2] and IsNormal(G,SylowSubgroup(G,3))
           and IsCyclic(SylowSubgroup(G,2)) then Error("missed inversion family"); fi;
        tested:=tested+1;
        continue;
      fi;
      full:=full+1;
      classes:=ConjugacyClassesSubgroups(G);
      ls:=List(classes,Representative);
      cc:=List(classes,Size);
      ms:=List(ls,H->Size(H)*Size(Centralizer(G,H)));
      mx:=Maximum(ms);
      ni:=IsNilpotentGroup(G);
      cy:=IsCyclic(G);
      om:=Filtered([1..Length(ls)],j->ms[j]<mx);
      delta:=Sum(cc{om});
      if ni then dnil:=delta;
      else
        nilom:=Filtered(om,j->IsNilpotentGroup(ls[j]));
        dnil:=Sum(cc{nilom});
      fi;
      exc:=n=8 and id=4;
      q8core:=ni and n mod 8=0 and n mod 16<>0 and IdGroup(SylowSubgroup(G,2))=[8,4];
      s:=n/8;
      special:=q8core and IsPrimeInt(s);
      almost:=q8core and s>1 and Length(FactorsInt(s))=2 and Length(Set(FactorsInt(s)))=1 and IsCyclic(SylowSubgroup(G,FactorsInt(s)[1]));
      sharp:=not ni and n mod 6=0 and Set(FactorsInt(n/3))=[2] and
             IsNormal(G,SylowSubgroup(G,3)) and IsCyclic(SylowSubgroup(G,2));
      if dnil < lower then Error("lower bound failed"); fi;
      four:=(q8core and Length(DivisorsInt(s))=4 and
             ForAll(Filtered(primes,t->t<>2),t->IsCyclic(SylowSubgroup(G,t)))) or
             (ni and n mod 4=0 and n mod 8<>0 and IsPrimeInt(n/4) and not IsCyclic(SylowSubgroup(G,2)));
      claim:=(exc and delta=1 and dnil=1) or (not exc and dnil>=tau-1 and
            ((delta=tau-1)=(cy or special)) and
            ((delta=tau)=(n=27 and not IsAbelian(G) and Exponent(G)=9)) and
            (ni or (dnil>=tau and delta>=tau+1 and
                     ((dnil=tau)=sharp) and ((delta=tau+1)=sharp) and
                     (n*Size(Centre(G))<mx or dnil>=tau+3) and
                     (zgroup or dnil>=tau+2))) and
            (not zgroup or (Sum(cc)=delta+1 and
                (cy or (delta>=tau+1 and ((delta=tau+1)=(n mod 6=0 and Set(FactorsInt(n/3))=[2])))))) and
            ((delta=tau+2)=third) and
            (not ni or not mixed or (delta<>tau+2 and ((delta=tau+3)=four))) and
            ((delta=tau+1)=(low or sharp or almost)));
      if not claim then Error("counterexample ",[n,id]," delta=",delta," nil=",dnil); fi;
      flags:=[ni,cy,exc,special,almost,sharp,not ni and n*Size(Centre(G))=mx,
              delta=tau,ni and mixed and not cy and delta=tau+2,low,not ni and not zgroup,third];
      part:=Concatenation([1,Length(cc),Sum(cc),delta],List(flags,x->Position([false,true],x)-1));
      counts:=counts+part;
    od;
    Print(n," ",tested," ",full);
    for j in counts do Print(" ",j); od;
    Print("\n");
  od;
end;;
CheckDivisorRange(START,STOP);
QUIT;
