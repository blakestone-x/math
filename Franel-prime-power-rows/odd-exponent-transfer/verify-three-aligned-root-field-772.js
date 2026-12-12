"use strict";
function mod(x,m){return (x%m+m)%m}
function inv(x,m){let a=mod(x,m),b=m,s=1n,t=0n;while(b){let d=a/b;[a,b]=[b,a-d*b];[s,t]=[t,s-d*t]}if(a!==1n)throw Error("nonunit");return mod(s,m)}
const mod9=n=>(n%9+9)%9;
const quad={1:[0,2,3,6,7],2:[],4:[5,7],5:[1,3],7:[],8:[1,2,5,6,8]};
const hidden={1:[],2:[0,1],4:[],5:[],7:[7,8],8:[]};
const counts={cubic:0,quadratic:0,deferred:0}, seen=new Set();
function label(co,a,i){
 const t=co[0]%3;if(t!==1&&t!==2)throw Error("linear digit");
 const F=mod9(co.reduce((s,c,j)=>s+c*t**(j+1),0));
 const J=mod9(co.reduce((s,c,j)=>s+(j+1)*c*t**j,0));
 if(F%3||J%3)throw Error("first jet");
 const x=mod9(a),y=mod9(i),kind=F?"cubic":J?"quadratic":"deferred";
 const wanted=quad[x].includes(y)?"quadratic":hidden[x].includes(y)?"deferred":"cubic";
 if(kind!==wanted)throw Error("census mismatch");
 if(kind==="quadratic" && (J/3*t)%3!==([1,8].includes(x)?2:1))throw Error("wrong quadratic field");
 const k=x+":"+y;if(!seen.has(k)){seen.add(k);counts[kind]++;}
}
function compute(q,a){
 const pw=Array.from({length:4*q+55},(_,i)=>3n**BigInt(i));
 const prec=3*q+3,M=pw[prec],V=pw[prec+q+10],S=pw[3*q-1],P=3**q,U=P/3;
 const li=[null];
 function unitInv(d){return inv(BigInt(d),V);}
 for(let j=1;j<=prec+q+10;j++){let n=j,v=0;while(n%3===0){n/=3;v++}li[j]=[v,pw[v],inv(BigInt(n),M)]}
 function log(y,v0){let s=0n,yp=1n;for(let j=1;j<li.length&&j*v0<prec+q+10;j++){const [v,d,c]=li[j];yp=yp*y%V;if(j*v0-v>=prec)continue;s+=BigInt(j%2?1:-1)*(yp/d%M)*c;}return mod(s,M);}
 function pow(x,e){let y=1n;while(e){if(e%2)y=y*x%M;x=x*x%M;e=Math.floor(e/2);}return y;}

const logR=BigInt(a*(P-U))*log(V-3n,1);let w=0n,d=mod(-logR,M),out=[];
for(let i=0;i<a;i++){
 const g=Array(8).fill(0n);
 for(let k=i*P;k<(i+1)*P;k++){
  if(k%P){let u=k,v=q;while(u%3===0){u/=3;v--;}const y=mod(-BigInt(a)*pw[v]*unitInv(u),V);if(k%3)d=mod(d+log(y,v),M);else w=mod(w+log(y,v),M);}
  let sign=k%2?-1n:1n;if(i%2)sign=-sign;const b=w+d;
  let bpow=1n,wpow=1n;
  for(let j=1;j<=7;j++){bpow=bpow*b%M;wpow=wpow*w%M;g[j]+=sign*(bpow-wpow);}
 }
 const kt=g.slice(1).map((v,j)=>{const fac=[1,2,6,24,120,720,5040][j],fac3=j>=5?9:j>=2?3:1,scale=S*BigInt(fac3);v=mod(v,M);if(v%scale)throw Error("bound");return Number(mod(v/scale*inv(BigInt(fac/fac3),M),9n));});
 const expected=[a*(8+7*i*(i+1))-5*a*a*(5*i+7)-8*a**3,5*a*a+4*a**4,3*a**3*(1+a*a),5*a**4,6*a**5,0,0].map(n=>(n%9+9)%9);
 if(kt.join()!==expected.join())throw Error(JSON.stringify({a,i,q,kt,expected}));if(a%3)label(kt,a,i);out.push(kt);
}
return out.length;
}
let checked=0;
for(let q=3;q<=6;q++)for(let a=1;a<=17;a++)checked+=compute(q,a);
if(seen.size!==54||counts.cubic!==36||counts.quadratic!==14||counts.deferred!==4)throw Error("census coverage");
console.log(JSON.stringify({checked,depths:[3,4,5,6],maxMultiplier:17,unitResiduePairs:seen.size,counts}));
