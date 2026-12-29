'use strict';
function assert(x){if(!x)throw Error("FAIL")}
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a), mod=(a,b)=>(a%b+b)%b;
function pf(n){let A=[];for(let p=2;p*p<=n;p++)if(n%p===0){A.push(p);n/=p;if(n%p===0)return null}if(n>1)A.push(n);return A}
function reduce(a,b,c,D){for(let i=0;i<100;i++){b=mod(b+a,2*a)-a;if(b===-a)b=a;c=(b*b-D)/(4*a);assert(Number.isInteger(c));if(a>c){[a,c]=[c,a];b=-b;continue}if(a===c&&b<0)b=-b;return [a,b,c].join(",")}throw Error("reduction")}
let models=0, orders=0, ideals=0, repeated=0, high=0,plotkin=0, sums={};
for(let m=2;m<=120;m++){let ps=pf(m);if(!ps)continue;models++;let highPred=0,highActual=0,totalExcess=0;
for(let t=1;t*t<=3*m*m;t++)if(gcd(t,m)===1)highPred++;
for(let D=1-4*m*m;D<0;D++){if(![0,1].includes(mod(D,4)))continue;if(ps.some(p=>D%(p*p)===0&&[0,1].includes(mod(D/(p*p),4))))continue;
let classes=new Map();for(let b=0;b<2*m;b++)if((b*b-D)%(4*m)===0){let c=(b*b-D)/(4*m);assert(gcd(gcd(m,b),c)===1);let k=reduce(m,b,c,D);if(!classes.has(k))classes.set(k,[]);classes.get(k).push(b);ideals++}
if(!classes.size)continue;orders++;let ex=0, pairs=0;
for(let A of classes.values()){let r=A.length;if(r>1){repeated++;ex+=r-1;pairs++;let k=r*(r-1)/2,z=Math.floor(r*r/4),s=ps.filter(p=>mod(D,p)!==0).reduce((a,p)=>a*p,1);assert(BigInt(1-D)**BigInt(k)<=4n**BigInt(k)*BigInt(s)**BigInt(2*z));plotkin++;
if(-D>=m*m){assert(r===2);assert(mod(A[0]+A[1],2*m)===0)}}
}
totalExcess+=ex;
if(-D>=m*m){let T=4*m*m+D,t=Math.floor(Math.sqrt(T));let yes=t>0&&t*t===T&&gcd(t,m)===1;assert((ex>0)===yes);if(yes){assert(ex===1&&pairs===1);highActual++;high++}}
}
assert(highActual===highPred);if([2,3,6,10,30].includes(m))sums[m]=totalExcess/2
}
assert(JSON.stringify(sums)===JSON.stringify({2:1,3:2.5,6:3.5,10:7.5,30:18}));
console.log({models,orders,ideals,repeated,high,plotkin,sums});
