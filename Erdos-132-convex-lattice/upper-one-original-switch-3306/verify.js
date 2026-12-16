"use strict";
const Q=(n,d=1)=>[BigInt(n),BigInt(d)],add=([a,b],[c,d])=>[a*d+b*c,b*d],
 sub=([a,b],[c,d])=>[a*d-b*c,b*d],mul=([a,b],[c,d])=>[a*c,b*d],
 div=([a,b],[c,d])=>[a*d,b*c],gt=([a,b],[c,d])=>a*d>c*b;
const sin=x=>sub(x,div(mul(mul(x,x),x),Q(6)));
const cos=x=>sub(Q(1),div(mul(x,x),Q(2)));
const chk=(x,k)=>{if(!x)throw Error(k);};
function verify(){
 const k=Q(51,2500), C=[Q(81,100),Q(83,100),Q(869,1000),Q(887,1000)];
 chk(gt(div(sin(sub(Q(61,100),Q(11,21))),Q(4)),k),"gap 61/100");
 chk(gt(cos(Q(61,100)),C[0]),"cos first");
 chk(gt(mul(div(C[0],Q(2)),sin(sub(Q(29,50),Q(11,21)))),k),"gap 29/50");
 chk(gt(cos(Q(29,50)),C[1]),"cos second");
 const bmax=c=>div(Q(1),mul(mul(Q(2),c),add(Q(1),div(c,Q(2)))));
 chk(gt(sin(Q(89,200)),bmax(C[1])),"gap 89/200");
 chk(gt(mul(C[1],mul(sin(Q(89,200)),sin(Q(13,200)))),k),"total 51/100");
 chk(gt(cos(Q(51,100)),C[2]),"cos third");
 chk(gt(sin(Q(83,200)),bmax(C[2])),"gap 83/200");
 chk(gt(mul(C[2],mul(sin(Q(83,200)),sin(Q(3,50)))),k),"total 19/40");
 chk(gt(cos(Q(19,40)),C[3]),"cos final");
 const a=sub(div(Q(2),C[3]),div(add(Q(1),C[3]),Q(2)));
 chk(gt(mul(Q(2),C[3]),mul(a,a)),"XYXY strict sign");
 const rows=[];
 for(const n of [25,26])for(let R=8;R<=n;R++)for(let h=4;h<=n;h++)for(let B=2;B<h;B++){
  const e=n-R-4*h+1+2*B;
  if(e<0)continue;
  const k=Math.min(e,h-B+1,Math.floor((e+2)/2));
  if(k+2>R-4){chk(R===8&&k===3&&B===h-2,"residual scope");rows.push([n,R,h,B,e,k].join(" "));}
 }
 return "Strict rational gap bounds checked.\nn R h B max_e max_k\n"+rows.join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(verify().trimEnd());
