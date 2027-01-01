# Check the two generator images and both halves used at e=3 in Section 3.
LoadPackage("smallgrp");;
CheckImages := function()
  local H,w,x,b,u,d,i,s,j,y2,img,xh,count;
  H:=SmallGroup(16,6); count:=0;
  for x in Filtered(AsList(H),x->Order(x)=8) do
    w:=x^4;
    for b in Filtered(AsList(H),b->Order(b)=2 and b<>w) do
      if b*x*b<>x*w then Error("wrong action"); fi;
      for u in [1,5] do
        if (x^u*b)^u<>x*b then Error("missing factor"); fi;
        for d in [0,1] do
          if (((x^u*b)^u*(b*w^d)=x*w)<>(d=1)) then Error("second image"); fi;
        od;
        for s in [0..3] do
          y2:=x^(2*s)*b;
          for i in [1,3,5,7] do
            for j in [0,1] do
              xh:=x^i*b^j;
              img:=(x^u*b)^i*(b*w)^j;
              if xh*img*y2<>x^(1+u+2*s) then Error("square"); fi;
              count:=count+1;
            od;
          od;
        od;
      od;
    od;
  od;
  Print("half-coset square identities ",count,"\n");
end;;
CheckImages();
QUIT;
