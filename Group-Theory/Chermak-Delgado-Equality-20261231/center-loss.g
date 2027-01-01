# Check the factors and measure every proposed maximizer in the full group.
# Exhaustiveness in the full group comes from the proof in center-loss.pdf.
AllCD:=function(G)
 local cc,f,top;
 cc:=ConjugacyClassesSubgroups(G);
 f:=function(c) local H;H:=Representative(c);return Size(H)*Size(Centralizer(G,H));end;
 top:=Maximum(List(cc,f));
 return [top,Sum(Filtered(cc,c->f(c)=top),Size)];
end;;
if AllCD(SymmetricGroup(4))<>[24,2] then Error("S4");fi;
LossCheck:=function(p,r)
 local m,n,s,off,blocks,a,t,pi,i,j,k,G,gen,P,cands,vals,v,top,F;
 if p=2 then s:=2;else s:=1;fi;
 m:=p^r;n:=m*p^s;off:=4*m;
 blocks:=List([0..m-1],i->[CycleFromList([4*i+1..4*i+4]),(1,2)^(CycleFromList([1..off])^(4*i))]);
 a:=CycleFromList([off+1..off+n]);
 pi:=Concatenation(List([0..off-1],i->1+((i+4) mod off)),
                   List([0..n-1],i->off+1+(((1+p^s)*i) mod n)));
 t:=PermList(pi)^-1;
 P:=Group(a,t);
 G:=Group(Concatenation(Concatenation(blocks),[a,t]));
 if Size(G)<>24^m*n*m or Size(P)<>n*m or Order(t)<>m or t*a*t^-1<>a^(1+p^s) then
   Error("presentation");fi;
 F:=AllCD(P);
 if F[1]<>n^2 then Error("factor bound");fi;
 top:=24^m*n^2;
 cands:=List([0..r],i->Group(a^(p^i)));
 Append(cands,List([0..r],i->Group(Concatenation(Concatenation(blocks),[a,t^(p^i)]))));
 for j in [1..2^m-2] do
   gen:=[a];
   for k in [1..m] do
     if QuoInt(j,2^(k-1)) mod 2=1 then Append(gen,blocks[k]);fi;
   od;
   Add(cands,Group(gen));
 od;
 if Length(cands)<>2^m+2*r then Error("candidate total");fi;
 vals:=List(cands,H->Size(H)*Size(Centralizer(G,H)));
 if Set(vals)<>[top] then Error("measure");fi;
 v:=List([0..r+s],i->Group(a^(p^i)));
 if Number(v,H->Size(H)*Size(Centralizer(G,H))<top)<>s then Error("inside");fi;
 Print(p," ",r," ",m," ",Size(G)," ",F[1]," ",F[2]," ",top," ",Length(vals)," ",s,"\n");
end;;
for exponent in [1..3] do LossCheck(2,exponent);od;
for exponent in [1..2] do LossCheck(3,exponent);od;
QUIT;
