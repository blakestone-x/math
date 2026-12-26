// Exact BigInt checker: fixed lossy charge, full-recharge AbS W[1] reduction.
"use strict";
function modGroups(ls,target) {
  ls=ls.map(xs=>[...new Set(xs.map(String))].map(BigInt).sort((a,b)=>a<b?-1:a>b?1:0));
  if(ls.some(xs=>!xs.length))return null;
  const min=ls.reduce((x,ys)=>x+ys[0],0n), A=target-min;
  ls=ls.map(xs=>xs.map(x=>x-xs[0]));
  const D=ls.reduce((x,ys)=>x+ys[ys.length-1],0n);
  if(A<0n||A>D)return null;
  const K=BigInt(1+Math.max(...ls.map(x=>x.length)));
  let H=D+1n, A2=A, out=[],W=[];
  for(let i=0;i<ls.length;i++){
    let a=ls[i],len=a.length;
    out.push(a.map((x,s)=>x+H*BigInt(s)));
    out.push(a.map((_,s)=>H*BigInt(s)));
    W.push(2n*H,2n*H);
    A2+=H*BigInt(len-1);H*=K;
  }
  return {out,W,A2,ls,A};
}
function construct(p){
  const {out,W,A2}=p;
  const gaps=out.map(a=>a.slice(1).map((x,j)=>x-a[j]));
  const m=out.length,D=gaps.flat().reduce((x,y)=>x+y,0n),
    G=gaps.reduce((z,a,i)=>z+a.reduce((x,d)=>x+W[i]-d,0n),0n),
    H=G+1n,B=H+D+1n,S=out.reduce((z,a)=>z+a.length,0),L=S+4,T=S+L+2;
  const F=Array(T+1).fill(0n),jobs=[];
  let r=2;
  for(let i=0;i<m;i++){
    const q=out[i].length;
    jobs.push({r,d:r+L+q-2,len:L,e:W[i]});
    for(let t=r+q-1;t<=r+L-1;t++)F[t]+=W[i];
    for(let j=0;j<q-1;j++){
      const x=2n*(W[i]-gaps[i][j]);F[r+j]+=x;F[r+L+j]+=x;
    }
    r+=q;
  }
  F[S+3]+=2n*B;
  jobs.push({r:1,d:1,len:1,e:H},{r:S+2,d:S+2,len:1,e:H+A2},{r:S+4,d:S+4,len:1,e:H},{r:T,d:T,len:1,e:H+D-A2});
  return {...p,jobs,F,B,T,S,m,D,G,H};
}
function feasible(p,ix){
  const load=Array(p.T+1).fill(0n);
  if(new Set(p.jobs.map(j=>j.r)).size!==p.jobs.length||new Set(p.jobs.map(j=>j.d)).size!==p.jobs.length)throw Error("distinctness failed");
  for(let i=0;i<p.jobs.length;i++){
    let j=p.jobs[i],s=j.r+(i<p.m?ix[i]:0);
    for(let t=s;t<s+j.len;t++)load[t]+=j.e;
  }
  let b=2n*p.B; // double scale to represent all possible half-integer net charges
  for(let t=1;t<=p.T;t++){
    let net=p.F[t]-load[t];let d=net<0n?2n*net:net;
    b+=d<2n*p.B?d:2n*p.B;if(b>2n*p.B)b=2n*p.B;if(b<0n)return false;
  }
  return true;
}
function vectors(ls,cb,i=0,a=[]){if(i===ls.length){cb(a.slice());return}for(let j=0;j<ls[i].length;j++){a.push(j);vectors(ls,cb,i+1,a);a.pop()}}
function run(){
 let st=0x95388acd;function rnd(n){st=(Math.imul(st,1664525)+1013904223)>>>0;return st%n}
 let instances=0,schedules=0,yes=0;
 for(let z=0;z<350;z++){
   let m=1+rnd(4),ls=[];
   for(let i=0;i<m;i++){let q=1+rnd(3),a=[],v=BigInt(rnd(20));for(let j=0;j<q;j++){a.push(v);v+=BigInt(1+rnd(8))*(z%19===0?10n**40n:1n)}ls.push(a)}
   const target=z%2===0?ls.reduce((s,a)=>s+a[rnd(a.length)],0n):BigInt(rnd(80));
   let p=modGroups(ls,target);
   if(p===null){if(ls.length>0){vectors(ls,ix=>{if(ix.reduce((s,j,i)=>s+ls[i][j],0n)===target)throw Error("wrong no")})} continue}
   p=construct(p);instances++;
   vectors(p.out,ix=>{
     let actual=ix.reduce((s,j,i)=>s+p.out[i][j],0n), expected=actual===p.A2;
     let orig=0n,comp=true;for(let i=0;i<p.ls.length;i++){orig+=p.ls[i][ix[2*i]];comp&&=ix[2*i]+ix[2*i+1]===p.ls[i].length-1}
     if(expected!==(orig===p.A&&comp)||expected!==feasible(p,ix))throw Error("wrong reduction");
     schedules++;if(expected)yes++;
   })
 }
 return {instances,schedules,yes,seed:"0x95388acd",status:"PASS"}
}

console.log(run());
