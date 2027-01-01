# Test the equal-order factor lemma on ordered generator pairs.
# GAP 4.14 with SmallGrp. No isomorphism or conjugacy sampling within a group.
if LoadPackage("smallgrp") <> true then Error("SmallGrp is required"); fi;
TestProducts := function(n)
  local p,id,G,z,els,cand,x,y,A,B,d,inter,cnt,cd,classes,passed,j,hit;
  p:=FactorsInt(n)[1];
  cnt:=[0,0,0,0,0,0,0];
  for id in [1..NumberSmallGroups(n)] do
    G:=SmallGroup(n,id);
    cnt[1]:=cnt[1]+1;
    # A cyclic group has no distinct cyclic factors of equal order.
    if IsCyclic(G) then continue; fi;
    z:=Centre(G);
    els:=Elements(G);
    cand:=Filtered(els,t->Order(t)^2>n);
    if IsEmpty(cand) then continue; fi;
    cd:=fail;
    for x in cand do
      d:=Order(x);
      A:=Group(x);
      for y in cand do
        if Order(y)<>d or y in A then continue; fi;
        B:=Group(y);
        inter:=Size(Intersection(A,B));
        if inter*n<>d^2 then continue; fi;
        cnt[2]:=cnt[2]+1;
        if cd=fail then
          classes:=ConjugacyClassesSubgroups(G);
          cd:=ForAll(classes,c->Size(Representative(c))*Size(Centralizer(G,Representative(c)))<=n*Size(z));
        fi;
        if cd then
          cnt[3]:=cnt[3]+1;
          if Size(Intersection(A,z))<>Size(Intersection(B,z)) then
            Error("unequal central intersections ",[n,id]);
          fi;
        fi;
        passed:=true;
        for j in [1..p-1] do
          if Order(x*y^j)>d then Error("power bound ",[n,id]); fi;
          if Order(x*y^j)<>d then passed:=false; fi;
        od;
        if passed then
          cnt[4]:=cnt[4]+1;
          if cd then
            cnt[5]:=cnt[5]+1;
            if not (n=8 and id=4 and d=4) then Error("exception ",[n,id]); fi;
          else
            cnt[6]:=cnt[6]+1;
            if Size(Intersection(A,z))<>Size(Intersection(B,z)) then
              cnt[7]:=cnt[7]+1;
            fi;
          fi;
        fi;
      od;
    od;
  od;
  Print(n);
  for hit in cnt do Print(" ",hit); od;
  Print("\n");
end;;
for n in [4,8,9,16,25,27,32,49,64,81,121,125,128,169,243] do TestProducts(n); od;
QUIT;
