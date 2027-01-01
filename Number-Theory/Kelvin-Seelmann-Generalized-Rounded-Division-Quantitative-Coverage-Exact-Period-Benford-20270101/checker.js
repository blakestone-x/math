"use strict";
function gcd(u,v){while(v){let t=u%v;u=v;v=t}return u}
function val(n){const m=new Map();for(let p=2;p*p<=n;p++)while(n%p===0){m.set(p,(m.get(p)||0)+1);n/=p}if(n>1)m.set(n,1);return m}
function common(a,b){let A=val(a),B=val(b);if(A.size!==B.size)return null;let u=0,v=0;for(const [p,x] of A){let y=B.get(p);if(!y)return null;if(!u){const g=gcd(x,y);u=x/g;v=y/g;}if(x*v!==y*u)return null;}let d=1;for(const [p,x] of A){if(x%u)throw Error("common root");d*=p**(x/u)}if(d**u!==a||d**v!==b||gcd(u,v)!==1)throw Error("factorization");return {d,u,v}}
let pairs=0,comm=0,indep=0,commSteps=0,commPeriods=0,seqTerms=0,endpointChecks=0,ancestorChecks=0,blockChecks=0,maxCoverage=0,maxValueBits=0,mostSlow=null;
const N=64;
for(let a=2;a<=16;a++)for(let b=2;b<=16;b++){
 pairs++;let rel=common(a,b),A=BigInt(a),B=BigInt(b);
 if(rel){comm++;const {u,v}=rel,P=u+v;let e=0,seen=new Set([0]),es=[0],xs=[],ks=[],lastUp=-1,divs=0;
   for(let j=1;j<=12*P;j++){let y=Math.max(0,e-u),next;if(!seen.has(y)){next=y;divs++}else{next=e+v;xs.push(e);if(lastUp>=0)ks.push(divs);lastUp=j;divs=0}if(seen.has(next))throw Error("repeat comm");seen.add(next);e=next;es.push(e);commSteps++;}
   let h=es.slice(0,P).sort((x,y)=>x-y);if(h.some((x,i)=>x!==i))throw Error("first period");for(let j=0;j+P<es.length;j++){if(es[j+P]!==es[j]+P)throw Error("period");commPeriods++}
   for(let i=0;i<xs.length;i++){let want=i===0?0:i<u?(i*v)%u:i===u?u:xs[i-u-1]+u+v;if(xs[i]!==want)throw Error("endpoint recurrence")}
   // Verify first three periods separately in the actual integer recurrence, not merely exponents.
   let x=1n,actual=new Set([x]),d=BigInt(rel.d);for(let j=1;j<3*P;j++){let y=(x+A-1n)/A;x=actual.has(y)?B*x:y;if(actual.has(x)||x!==d**BigInt(es[j]))throw Error("actual comm recurrence");actual.add(x)}
 }else{
   indep++;let x=1n,seen=new Set([x]),remaining=N-1,steps=0,lastEndpoint=null,divs=0,multiplications=0,start=0n;
   for(;;){if(steps>300000)throw Error("coverage cap "+a+","+b);
      let y=(x+A-1n)/A,next;
      if(seen.has(y)){endpointChecks++;let d=x;while(d>1n){if(!seen.has(d))throw Error("ancestor prefix missing");ancestorChecks++;d=(d+A-1n)/A}if(!seen.has(1n))throw Error("one");
        if(lastEndpoint!==null){const den=A**BigInt(divs);if((B*lastEndpoint+den-1n)/den!==x)throw Error("rounded block");blockChecks++;}
        lastEndpoint=x;divs=0;multiplications++;if(remaining===0)break;
        next=B*x;
      }else{next=y;divs++;}
      if(seen.has(next))throw Error("repeat independent "+a+","+b);seen.add(next);x=next;steps++;if(x<=BigInt(N)&&x>1n){remaining--; if(remaining===0){seqTerms+=steps+1;if(steps+1>maxCoverage){maxCoverage=steps+1;mostSlow=[a,b]};}}
      const bits=x.toString(2).length;if(bits>maxValueBits)maxValueBits=bits;
      // If final target hit is immediately followed by no division, next loop still verifies endpoint.
   }
 }
}
console.log(JSON.stringify({PASS:true,pairs,comm,indep,commSteps,commPeriods,seqTerms,endpointChecks,ancestorChecks,blockChecks,maxCoverage,mostSlow,maxValueBits,N}));
