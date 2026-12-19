"use strict";
let seed=391505;
function rand(n) { seed=(Math.imul(seed,1664525)+1013904223)>>>0; return seed%n; }
const words=(k,n,f,a=[])=>{if(n===0){f(a);return;}for(let x=0;x<k;x++){a.push(x);words(k,n-1,f,a);a.pop();}};
const tuples=(m,n,f,a=[],lo=0)=>{if(n===0){f(a);return;}for(let x=lo;x<=m;x++){a.push(x);tuples(m,n-1,f,a,x);a.pop();}};
function expected(k,m,levels) {
  let a=Array(m+1).fill(0n);a[0]=1n;let L=1;
  for(const lev of levels) {
    if(new Set(lev).size!==lev.length){L++; continue;}
    const r=lev.length;
    for(let n=1;n<=m;n++) a[n]+=BigInt(k)*a[n-1]-(n>=r?a[n-r]:0n);
  }
  while(L--)for(let n=1;n<=m;n++)a[n]+=BigInt(k)*a[n-1];
  return a[m];
}
function representation(k,levels,word,cuts) {
  const staged=Array.from({length:k},()=>[]), gaps=[[]], starts=[];let val=0;
  for(let j=0,idx=0;j<=word.length;j++) {
    while(idx<levels.length&&cuts[idx]===j){
      const lev=levels[idx++], visible=new Set(lev).size!==lev.length;
      const band=Array.from({length:k},()=>[]);if(visible)starts.push(val);
      for(const x of lev){band[x].push(++val);if(!visible)gaps.at(-1).push(x);}
      for(let x=0;x<k;x++)staged[x].push(...band[x].reverse());
      if(visible)gaps.push([]);
    }
    if(j<word.length){staged[word[j]].push(++val);gaps.at(-1).push(word[j]);}
  }
  return { perm:staged.flat(),enc:gaps.map(g=>g.join("")).join("|"),starts };
}
function inv(k,levels,perm) {
  const dec=Array.from({length:k},()=>[]), stage=[];let at=0;
  const labels=Array(perm.length+1);
  function next(){while(at+1<perm.length&&perm[at]<perm[at+1])at++;if(at+1>=perm.length)throw Error("next");}
  for(let j=0;j<k;j++){
    const prev=at;
    for(let i=0;i<levels.length;i++){
      const len=levels[i].filter(x=>x===j).length;
      if(len<2)continue;
      next();
      const start=at; for(let h=0;h<len-1;h++,at++)if(perm[at]<=perm[at+1])throw Error("block");
      const offset=levels[i].findLastIndex(x=>x===j);
      dec[j].push([i,perm[start]-offset-1]);
    }
    if(j<k-1)next();else at=perm.length-1;
    for(let h=prev;h<=at;h++)labels[perm[h]]=j;
    at++;
  }
  const starts=new Map();
  for(const d of dec)for(const [i,s] of d){if(starts.has(i)&&starts.get(i)!==s)throw Error("start");starts.set(i,s);}
  let v=1,gaps=[""];
  for(const [i,s] of Array.from(starts).sort((a,b)=>a[0]-b[0])){
    while(v<=s)gaps[gaps.length-1]+=labels[v++];
    v+=levels[i].length;gaps.push("");
  }
  while(v<=perm.length)gaps[gaps.length-1]+=labels[v++];
  return gaps.join("|");
}
let fixtures=0,records=0,encodings=0,maximal=0,phaseChecks=0,patternChecks=0;
for(let k=2;k<=4;k++)for(let trial=0;trial<350;trial++){
  const m=rand(5), d=rand(6), levels=[];
  for(let i=0;i<d;i++){
    let t=1+rand(k), lev=[];
    for(let j=0;j<t;j++){
      let x=rand(k);
      while(lev.includes(x))x=(x+1)%k;
      lev.push(x);
    }
    if(rand(3)===0){let x=lev[rand(lev.length)];lev.splice(rand(lev.length+1),0,x);if(rand(3)===0)lev.push(x);}
    levels.push(lev);
  }
  const all=new Map(), good=new Map(), outs=new Set();
  let B=levels.reduce((n,x)=>n+x.length-new Set(x).size,0);
  tuples(m,d,cuts=>words(k,m,w=>{
    const r=representation(k,levels,w,cuts), p=r.perm.join(","),last=all.get(r.enc);
    if(last!==undefined&&last!==p)throw Error("ambiguous encoding");
    all.set(r.enc,p);outs.add(p);records++;
    const desc=r.perm.reduce((c,v,i)=>c+(i>0&&r.perm[i-1]>v),0);
    if(desc===B+k-1){
      if(good.has(p)&&good.get(p)!==r.enc)throw Error("collision");
      good.set(p,r.enc);
      if(inv(k,levels,r.perm)!==r.enc)throw Error("decoder");
    }
  }));
  if(BigInt(all.size)!==expected(k,m,levels))throw Error("coefficient");
  if(good.size>outs.size||outs.size>all.size)throw Error("bounds");
  fixtures++;encodings+=all.size;maximal+=good.size;
}
function choose(a,b){if(a<b||b<0)return 0n;let c=1n;for(let j=1;j<=b;j++)c=c*BigInt(a-j+1)/BigInt(j);return c;}
for(let k=2;k<=7;k++)for(let m=0;m<=28;m++)for(let D=1;D<=12;D++)for(let L=0;L<=5;L++){
  let count=0n;
  for(let j=0;j<=m;j++)count+=BigInt(k)**BigInt(m-j)*BigInt(k-1)**BigInt(j)*choose(D+j-1,j)*choose(L+m-j,L);
  if(count!==expected(k,m,Array.from({length:D},()=>[0]).concat(Array.from({length:L},()=>[0,0]))))throw Error("negative binomial");
  phaseChecks++;
}
for(let k=2;k<=4;k++)for(let r=1;r<=k;r++)for(let m=0;m<=7;m++){
  const pattern=Array.from({length:r},(_,j)=>j).join("");let c=0n;
  words(k,m,w=>{if(!w.join("").includes(pattern))c++;});
  let a=Array(m+1).fill(0n);a[0]=1n;
  for(let i=1;i<=m;i++)a[i]=BigInt(k)*a[i-1]-(i>=r?a[i-r]:0n);
  if(c!==a[m])throw Error("avoiding prefix");
  patternChecks++;
}
console.log({fixtures,records,encodings,maximal,phaseChecks,patternChecks});