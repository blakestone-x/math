const gcd=(a,b)=>{while(b)[a,b]=[b,a%b];return Math.abs(a)};
let n=0,pos=0,neg=0,dup=0,groups=0;
for(let A=1;A<=4;A++)for(let B=1;B<=12;B++)for(let C=1;C<=4;C++){
 let R=(A+C)*((A+B)**2+(B+C)**2), seen=new Set();
 for(let k=1;k<=25;k++)for(let u=1;u<=25;u++){if(gcd(k,u)!==1)continue;n++;
 let P=u*(A*k*k+(A-B)*k*u+(A+C)*u*u),D=k*(k*k+2*k*u+2*u*u),h=gcd(P,D);
 if(R%h!==0)throw Error("resultant");
 if(P<=0){neg++;continue;}pos++;
 let a=P/h,d=D/h,v=k+u;
 if(-a*v**3+(a+A*d)*v*v*u-(a+(A+B)*d)*v*u*u+(a+(A+B+C)*d)*u**3!==0)throw Error("root");
 let key=a+":"+d;if(seen.has(key))dup++;seen.add(key);
 }groups++;
}
if(groups!==192||n!==76608||pos!==64201||neg!==12407||dup!==7)throw Error("counts");
console.log({groups,n,pos,neg,dup});