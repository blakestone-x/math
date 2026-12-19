"use strict";
const assert=(b,m)=>{if(!b)throw Error(m);};
function scan(k,n,f,w=[]){if(!n){f(w);return;}for(let x=0;x<k;x++){w.push(x);scan(k,n-1,f,w);w.pop();}}
function avoid(w,p){outer:for(let i=0;i+p.length<=w.length;i++){for(let j=0;j<p.length;j++)if(w[i+j]!==p[j])continue outer;return false;}return true;}
let holes=0, substitutions=0, corners=0, records=0, ksets=0;
for(let k=4;k<=6;k++)for(let n=1;n<=6;n++)for(let r=1;r<=k;r++){
  const p=Array.from({length:r},(_,i)=>i);
  scan(k,n-1,w=>{
    for(let at=0;at<n;at++){
      const allowed=[];
      for(let x=0;x<k;x++){
        const u=w.slice(0,at).concat(x,w.slice(at));
        if(avoid(u,p))allowed.push(x);
        substitutions++;
      }
      if(!allowed.length)continue;
      assert(allowed.length>=k-2,"at most two excluded");
      for(let x=r;x<k;x++)assert(allowed.includes(x),"all protected values allowed");
      holes++;
    }
  });
}
for(let k=4;k<=5;k++)for(let m=0;m<=6;m++){
  for(let a=0;a<=m;a++)for(let b=a;b<=m;b++){
    // Use j=0,j+1=1; early pattern excludes 1, late excludes 0, middle excludes both.
    let trials=0n, bad=0n;
    scan(k,m,w=>{
      if(!avoid(w.slice(0,a),[0,2])||!avoid(w.slice(a,b),[2,3])||!avoid(w.slice(b),[1,2]))return;
      trials++;
      if(w.slice(0,a).includes(1)||w.slice(b).includes(0))return;
      let saw1=false;
      for(let i=a;i<b;i++){if(w[i]===0&&saw1)return;if(w[i]===1)saw1=true;}
      bad++;
    });
    const K=BigInt(k), M=BigInt(b-a), q=K-1n;
    if(m)assert(bad * K**BigInt(m) * (K-2n)<=trials*(q**BigInt(m)*(K-2n)+M*K*q**BigInt(m-1)),"regional probability");
    else assert(bad===trials,"empty regions");
    corners++;
  }
}
for(let k=2;k<=4;k++)for(let m=1;m<=7;m++){
  const hist=new Map();
  scan(k,m,w=>{
    const pi=[];
    for(let j=0;j<k;j++)for(let i=0;i<m;i++)if(w[i]===j)pi.push(i);
    const desc=pi.slice(1).filter((v,j)=>pi[j]>v).length;
    let good=true;
    for(let j=0;j<k-1;j++){const right=w.lastIndexOf(j),left=w.indexOf(j+1);if(left<0||right<=left)good=false;}
    assert(good===(desc===k-1),"good iff maximal");
    const key=pi.join(",");
    const cell=hist.get(key)??[0,desc];
    cell[0]++;hist.set(key,cell);records++;
  });
  for(const [count,desc] of hist.values())assert(desc===k-1?count===1:count>=k,"max/nonmax multiplicity");
  ksets++;
}
let singleton=0;
for(let k=4n;k<=16n;k++)for(let m=0;m<=40;m++)for(let b=0;b<=5;b++){
  // Exact tests on a family of nondecreasing H, including one flat suffix factor.
  let H=0n,D=0n,Q=0n,R=0n;
  for(let i=0;i<=m;i++){
    const h=BigInt(m-i+1)**BigInt(b), q=(k-1n)**BigInt(i)*k**BigInt(m-i);
    H+=h;D+=h*q;Q+=q;
    R+=h*(k-2n)**BigInt(i)*(k-1n)**BigInt(m-i);
  }
  assert(H*Q<=BigInt(m+1)*D,"Chebyshev average");
  assert(R*k**BigInt(m)<=D*(k-1n)**BigInt(m),"discarded branch dominance");
  singleton++;
}
console.log({holes,substitutions,corners,records,ksets,singleton});