"use strict";
const m=(x,p)=>(x%p+p)%p;
for(const [a,i] of [[2,0],[2,1],[7,7],[7,8]]){
 const [c1,c2,c3,c4,c5]=[
  a*(8+7*i*(i+1))-a*a*(5*i+7)*5-8*a**3,
  5*a*a+4*a**4,3*a**3+3*a**5,5*a**4,6*a**5
 ].map(x=>m(x,9));
 const t=c1%3;
 const b0=m(c1*t+c2*t*t+c3*t**3+c4*t**4+c5*t**5,9),
       b1=m(c1+2*c2*t+3*c3*t*t+4*c4*t**3+5*c5*t**4,9),
       b2=m(c2+3*c3*t+6*c4*t*t+10*c5*t**3,9);
 if(b0||b1||b2||!t)throw Error("unexpected jet");
 console.log(JSON.stringify({a,i,t,b0,b1,b2}));
}
