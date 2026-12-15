"use strict";
function check(){
const A=(c,msg)=>{if(!c)throw Error(msg);};
// sqrt(3)*5/108 > 0.080; the arcsine derivative allowance < 1.003.
A(75n*1000n**2n > 80n**2n*108n**2n,"sigma floor");
A(168n*1003n**2n>169n*1000n**2n,"arcsine");
// sqrt(0.08/1.08) > 0.272; 2.828 < 2*sqrt(2).
A(80n*1000n**2n>272n**2n*1080n,"rho floor");
A(2828n**2n<8n*1000n**2n,"wrap coefficient");
// Six equal turns cost less than 0.396 each, while five original
// successive leaf gaps on a radius-D circle cost more than 0.405.
A(22n*1000000n < 7n*(6n*396n*1000n+2828n*272n),"equal turn cap");
A(25n*1000n**2n>405n*54n*1143n,"five leaf gaps");
const B=1000000n;
function sqrtfloor(a){let lo=0n,hi=B+1n;while(hi-lo>1n){const s=(hi+lo)/2n;if(s*s<=a)lo=s;else hi=s;}return lo;}
const checked=[];
for(const g of [3n,4n,5n]){
 let min=1000000000n,where=-1n;
 for(let i=80n;i<143n;i++){
  const r=sqrtfloor((B*B*i)/(1000n+i));
  const T=1000000n-1003n*(g-1n)*(i+1n);
  const H=1000n*(1001n+i);
  if(!(T>0n && T*B>=r*H)) throw Error("turn domain");
  const den=1000n*B*B*H*T;
  const num=2828n*r*B*H*T+1000n*B*B*g*T*T+1000n*(6n-g)*r*r*H*H;
  if(!(7n*num>22n*den)) throw Error("miss");
  const f=1000000n*num/den;
  if(f<min){min=f;where=i;}
 }
 checked.push([String(g),String(min),String(where)]);
}
return checked;
}
for(const row of check()) console.log(row.join("\t"));
