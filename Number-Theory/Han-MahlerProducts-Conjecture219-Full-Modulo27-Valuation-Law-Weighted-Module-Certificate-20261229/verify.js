#!/usr/bin/env node
"use strict";
const assert=require("node:assert/strict");
// Exact finite certificate for Han Conj.2.19. No floating arithmetic.
// All modular arrays implement the explicitly proved Cartier representation.
const makeLambda=(()=>{
function make(R){
const p=3,modulus=p**R,mulmod=x=>(x%modulus+modulus)%modulus,M=p**(R-1);
const poly=(arr)=>new Map(arr.map(([i,j,c])=>[i*128+j,mulmod(c)])),add=(A,B)=>{let C=new Map(A);for(const [k,v]of B)C.set(k,mulmod((C.get(k)||0)+v));return C},mul=(A,B)=>{let C=new Map();for(const [i,a] of A)for(const [j,b]of B){let k=i+j;C.set(k,mulmod((C.get(k)||0)+a*b))}return new Map([...C].filter(x=>x[1]))},pow=(A,n)=>{let C=poly([[0,0,1]]);while(n--)C=mul(C,A);return C};
const T=poly([[0,0,1],[0,2,1],[0,3,-1]]),Q=add(poly([[0,0,1],[2,0,1]]),poly([...T].map(([k,c])=>[1,k,-c]))),P=add(poly([[0,0,-2]]),poly([...T].map(([k,c])=>[1,k,c]))),U=mul(P,pow(Q,M-1)),Q2=pow(Q,2*M);
const DY=2*M,DZ=3*M,L=4,G=5,N=(DY+1)*(DZ+1)*G,dim=2*N,ix=(i,j,t)=>((i*(DZ+1)+j)*G+t),rho=[1,-1,0,0,1,3,2];
const edge=Array.from({length:3},()=>Array.from({length:3},()=>Array.from({length:N},()=>[])));
for(let i=0;i<=DY;i++)for(let j=0;j<=DZ;j++)for(const [z,c] of Q2){let I=i+Math.floor(z/128),J=j+z%128,a=I%3,b=J%3,io=Math.floor(I/3),jo=Math.floor(J/3);if(io>DY||jo>DZ)throw Error('bounds');for(let t=0;t<G;t++)for(let l=0;l<rho.length;l++){let v=b+t-L-l;if(v%3)continue;let tp=v/3+L;if(tp<0||tp>=G)throw Error('g bounds');let val=mulmod(c*rho[l]);if(val)edge[a][b][ix(i,j,t)].push([ix(io,jo,tp),val]);}}
function transition(x,d){let y=new Uint8Array(dim);for(let c=0;c<2;c++){let a=(2*d+c)%3,c2=Math.floor((2*d+c)/3),base=c*N,base2=c2*N;for(let i=0;i<N;i++)if(x[base+i])for(let b=0;b<3;b++)for(const [j,v]of edge[a][b][i])y[base2+j]=mulmod(y[base2+j]+x[base+i]*v);}return y}
let x0=new Uint8Array(dim);for(const [z,c]of U)x0[ix(Math.floor(z/128),z%128,2)]=c;
const out=x=>mulmod(-transition(transition(x,0),0)[ix(0,0,4)]);
function value(k){let x=x0;while(k){let d=k%3;k=Math.floor(k/3);x=transition(x,d)}return out(x)}
return {modulus,dim,transition,x0,out,value};}

return make;})();
function makeCross(){
const P=3, MOD=9, M=3, mod=x=>(x%9+9)%9,md3=x=>(x%3+3)%3;
const poly=arr=>new Map(arr.map(([i,j,k,c])=>[i*16384+j*256+k,mod(c)])), add=(A,B,s=1)=>{let C=new Map(A);for(const [k,v]of B)C.set(k,mod((C.get(k)||0)+s*v));return new Map([...C].filter(x=>x[1]))},mul=(A,B)=>{let C=new Map();for(const [i,a]of A)for(const [j,b]of B){let k=i+j;C.set(k,mod((C.get(k)||0)+a*b))}return new Map([...C].filter(x=>x[1]))},pow=(A,n)=>{let C=poly([[0,0,0,1]]);while(n--)C=mul(C,A);return C};
const T=poly([[0,0,0,1],[0,0,2,1],[0,0,3,-1]]), shift=(A,Y,Z)=>new Map([...A].map(([k,v])=>[k+Y*16384+Z*256,v])),QY=add(poly([[0,0,0,1],[2,0,0,1]]),shift(T,1,0),-1),QZ=add(poly([[0,0,0,1],[0,2,0,1]]),shift(T,0,1),-1),Q=mul(QY,QZ),Q2=pow(Q,6),Qinit=pow(Q,2),QP=add(poly([[0,0,0,-2]]),shift(T,0,1));
function pmul(a,b){if(!a.length||!b.length)return [];let v=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)v[i+j]+=a[i]*b[j];return v.map(md3)}
function padd(a,b){return Array.from({length:Math.max(a.length,b.length)},(_,i)=>md3((a[i]??0)+(b[i]??0)))}
const digits=[[1,1,1],[2,2],[2,2],[0,2],[1,1],[0,2],[2,2],[2,2],[2,2,2]],Dg=i=>digits[i===0?0:1+(i-1)%8],qs=[[1]];let p0=[],p1=[1];for(let j=0;j<17;j++){let p2=padd(pmul(p1,Dg(j)),p0);p0=p1;p1=p2;qs.push(p1)}
function basis(l,j){if(j===0)return qs[8*l];if(j===1)return [0,...qs[8*l]];return qs[8*l+j-1]}

const cons=[[[0,1]],[[2,1],[3,-1]],[[4,1],[5,-1]],[[6,1],[4,1]],[[8,1],[7,1]]],U=[];
for(const c of cons){let R=[];for(let e=0;e<3;e++){let L=[];for(let l=0;l<=1;l++){let p=new Map();for(const [j,sc]of c)p=add(p,poly(basis(l,j).map((x,i)=>[i,x]).filter(([i])=>i%3===e).map(([i,x])=>[0,0,(i-e)/3,x*sc])));L.push(p)}let num=add(L[0],shift(add(L[1],mul(T,L[0]),-1),1,0));R.push(mul(mul(num,QP),Qinit))}U.push(R)}
let DZ=18;for(const R of U)for(const a of R)for(const k of a.keys())DZ=Math.max(DZ,k%256);const DY=6,DZ2=6,G=5,N=7*7*(DZ+1)*G,L=4,ix=(y,z,h,t)=>(((y*7+z)*(DZ+1)+h)*G+t),decode=i=>{let t=i%G;i=Math.floor(i/G);let h=i%(DZ+1);i=Math.floor(i/(DZ+1));return [Math.floor(i/7),i%7,h,t]},rho=[1,-1,0,0,1,3,2];
const mon=Array.from({length:3},()=>Array.from({length:3},()=>[]));for(const [k,c]of Q2){let y=Math.floor(k/16384),z=Math.floor(k/256)%64,h=k%256;mon[y%3][z%3].push([y,z,h,c])}
const cache=Array.from({length:9},()=>new Map());
function edges(i,d,e){let C=cache[d*3+e],x=C.get(i);if(x)return x;let [y,z,h,t]=decode(i),R=new Map();for(const [a,b,c,w]of mon[(d-y%3+3)%3][(e-z%3+3)%3]){let Y=Math.floor((y+a)/3),Z=Math.floor((z+b)/3),H=Math.floor((h+c)/3),digit=(h+c)%3;if(Y>6||Z>6||H>DZ)throw Error('bounds');for(let j=0;j<rho.length;j++){let v=digit+t-L-j;if(v%3)continue;let tp=v/3+L;if(tp<0||tp>=G)throw Error('g bounds');let val=mod(w*rho[j]),idx=ix(Y,Z,H,tp);if(val)R.set(idx,mod((R.get(idx)||0)+val));}}x=[...R].filter(z=>z[1]);C.set(i,x);return x}
function transition(w,d,e){let v=new Uint8Array(N);for(let i=0;i<N;i++)if(w[i])for(const [j,s]of edges(i,d,e))v[j]=mod(v[j]+s*w[i]);return v}
function initial(c){let w=new Uint8Array(N);for(let e=0;e<3;e++)for(const [k,v]of U[c][e])for(let j=0;j<rho.length;j++){let s=e-1-j;if(s%3)continue;let tp=s/3+4;if(tp<0||tp>=G)throw Error('g init');let i=ix(Math.floor(k/16384),Math.floor(k/256)%64,k%256,tp);w[i]=mod(w[i]+v*rho[j]);}return w}
const target=ix(0,0,0,4),memo=Array.from({length:4},()=>new Map());
function dual(i,t){if(t===0)return i===target?1:0;if(memo[t].has(i))return memo[t].get(i);let s=0;for(const [j,v]of edges(i,0,0))s+=v*dual(j,t-1);s=mod(s);memo[t].set(i,s);return s}
function output(w){let s=0;for(let i=0;i<N;i++)if(w[i])s+=w[i]*dual(i,2);return mod(s)}
function value(c,l,k){let w=initial(c);while(l||k){w=transition(w,l%3,k%3);l=Math.floor(l/3);k=Math.floor(k/3)}return output(w)}

return {N,DZ,initial,transition,output,value};}

// Verify the reduced base-three quadratic continued fraction directly.
function verifyCF(){
 const mod=x=>(x%3+3)%3;
 function trim(a){a=a.map(mod);while(a.length&&!a.at(-1))a.pop();return a;}
 function add(a,b,s=1){return trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0)+s*(b[i]??0)));}
 function mul(a,b){if(!a.length||!b.length)return [];let c=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c);}
 function div(a,b){a=trim(a);let q=[];while(a.length>=b.length){let d=a.length-b.length,v=mod(a.at(-1)*b.at(-1));q[d]=v;a=add(a,Array(d).fill(0).concat(b.map(c=>v*c)),-1);}return [trim(Array.from({length:q.length},(_,i)=>q[i]??0)),a];}
 const D=[0,0,2,0,1,0,0,2,1],sqrt=[1,2,1,1,1];
 assert(add(D,mul(sqrt,sqrt),-1).length<=4);
 let P=[],Q=[0,0,1],seen=new Map(),digits=[],pre,period;
 for(let i=0;i<100;i++){let key=JSON.stringify([P,Q]);if(seen.has(key)){pre=seen.get(key);period=i-pre;break;}seen.set(key,i);let a=div(add(P,sqrt),Q)[0];digits.push(a);let P2=add(mul(a,Q),P,-1),[Q2,rem]=div(add(D,mul(P2,P2),-1),Q);assert.equal(rem.length,0);P=P2;Q=Q2;}
 assert.equal(pre,1);assert.equal(period,8);
 assert.deepEqual(digits,[[1,1,1],[2,2],[2,2],[0,2],[1,1],[0,2],[2,2],[2,2],[2,2,2]]);
 function MM(A,B){return A.map(row=>[0,1].map(j=>add(mul(row[0],B[0][j]),mul(row[1],B[1][j]))));}
 let M=[[[1],[]],[[],[1]]];
 for(let i=1;i<=8;i++)M=MM([[digits[i],[1]],[[1],[]]],M);
 const T=[1,0,0,0,0,0,1,0,0,2];assert.deepEqual(add(M[0][0],M[1][1]),T);
 assert.deepEqual(add(mul(M[0][0],M[1][1]),mul(M[0][1],M[1][0]),-1),[1]);
 let Q0=[],Q1=[1],sums=[];
 for(let i=0;i<16;i++){let a=digits[i===0?0:1+(i-1)%8],q=add(mul(a,Q1),Q0);Q0=Q1;Q1=q;if((i+1)%8===0)sums.push(q);}
 assert.deepEqual(sums[0],T.map(x=>mod(-x)));
 assert.deepEqual(sums[1],add(mul(T,sums[0]),[1],-1));
 console.log("CF preperiod 1, period 8, trace 1+z^6-z^9, q8/q16 checked");
}

// Reachable module closure over Z/3 or Z/9. Each inserted row is a unit
// multiple of a remainder after subtracting stored rows in the same state.
// Every seed and every transition of every inserted row is reduced exactly.
// A pivot of valuation one is retained over Z/9, with its annihilator row
// queued. A unit can replace such a pivot; the old row is then reinserted.
// The historical queue retains ALL inserted rows, including replaced ones.
// Hence exhaustion certifies a spanning forward-invariant module, and
// zero output on each accepting-state row proves equality for every word.
function closeModule({N,modulus,states,seeds,alphabet,step,output,accept}){
 const mod=x=>(x%modulus+modulus)%modulus;
 const inv=x=>{for(let i=1;i<modulus;i++)if(mod(x*i)===1)return i;throw Error("not unit");};
 let B=Array.from({length:states},()=>Array(N)),Q=[],inserted=Array(states).fill(0),swaps=0,ann=0;
 function insert(w,state){
  for(let i=0;i<N;i++)if(w[i]){
   let a=w[i],old=B[state][i];
   if(old&&(old.w[i]===1||a%3===0)){
    let c=old.w[i]===1?a:a/3;
    for(const j of old.idx)w[j]=mod(w[j]-c*old.w[j]);
    continue;
   }
   let f=a%3?inv(a):a===6?2:1,idx=[];
   for(let j=i;j<N;j++)if(w[j]){w[j]=mod(w[j]*f);if(w[j])idx.push(j);}
   let o={w,idx};B[state][i]=o;Q.push([o,state]);inserted[state]++;
   if(accept(state))assert.equal(output(w,state),0,"nonzero discrepancy");
   if(old){swaps++;insert(old.w.slice(),state);}
   if(w[i]===3){ann++;insert(w.map(z=>mod(3*z)),state);}
   return;
  }
 }
 for(const [w,s]of seeds)insert(w,s);
 for(let at=0;at<Q.length;at++){
  const [o,s]=Q[at];for(const a of alphabet){const [w,s2]=step(o.w,s,a);insert(w,s2);}
 }
 return {inserted,total:Q.length,swaps,ann};
}
function certifyLambda3(){
 const A=makeLambda(1),D=A.dim,out=[];
 for(let d=0;d<3;d++){
  let start=new Uint8Array(D+1);start.set(A.transition(A.x0,d));start[D]=1;
  let result=closeModule({N:D+1,modulus:3,states:1,seeds:[[start,0]],alphabet:[0,1,2],accept:()=>true,
   output:w=>(A.out(w.slice(0,D))+d*w[D])%3,
   step:(w,s,a)=>{let y=new Uint8Array(D+1);y.set(A.transition(w.slice(0,D),a));y[D]=w[D];return [y,0];}});
  out.push(result.total);
 }
 assert.deepEqual(out,[8,14,14]);console.log("lambda/3 mod3 = -k; reachable modules",out);
}
function certifyLambda9(){
 const A=makeLambda(2),D=A.dim,N=D+4,mod=x=>(x%9+9)%9;
 let start=new Uint8Array(N);start.set(A.transition(A.x0,0));start[D]=1;
 const tab=[[1,2,3],[1,3,2],[2,2,2],[3,3,3]];
 let result=closeModule({N,modulus:9,states:1,seeds:[[start,0]],alphabet:[0,1,2],accept:()=>true,
 output:w=>mod(A.out(w.slice(0,D))-3*w[D+2]-6*w[D+3]),
 step:(w,s,a)=>{let y=new Uint8Array(N);y.set(A.transition(w.slice(0,D),a));for(let k=0;k<4;k++)y[D+tab[k][a]]=mod(y[D+tab[k][a]]+w[D+k]);return[y,0];}});
 console.log("lambda/3 mod9 on 3|k; module",JSON.stringify(result));
}
function certifyCross(){
 const A=makeCross(),N=A.N,seeds=[];
 // first low digit of k must be zero; l digit unrestricted.
 for(let c=0;c<5;c++)for(let l=0;l<3;l++)seeds.push([A.transition(A.initial(c),l,0),l===0?1:2]);
 const alphabet=[];for(let l=0;l<3;l++)for(let k=0;k<3;k++)alphabet.push([l,k]);
 const result=closeModule({N,modulus:9,states:3,seeds,alphabet,accept:s=>s===0,output:w=>A.output(w),
 step:(w,s,[l,k])=>[A.transition(w,l,k),l<k?0:l>k?2:s]});
 console.log("five cross identities mod9 on 0<=l<k, 3|k; module",JSON.stringify(result));
}
verifyCF();certifyLambda3();certifyLambda9();certifyCross();
console.log("Exact module certificate PASSED");

