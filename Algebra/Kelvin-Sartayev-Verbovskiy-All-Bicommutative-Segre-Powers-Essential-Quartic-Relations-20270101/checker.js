// Exact combinatorial checker for m-fold Bicom white/Segre powers.
// Tree basis: unordered labeled rooted binary trees, canonically ordered by
// least leaf; each vertex carries the m-bit side of its first child.
"use strict";
function check(m){
  const t=2**m,q=t/2,all=t-1,cache=new Map();
  const leaf=i=>({i,min:i,key:""+i});
  function node(a,b,s){
    if(a.min>b.min){[a,b]=[b,a];s^=all;}
    return {a,b,s,min:a.min,key:"("+a.key+":"+s+":"+b.key+")"};
  }
  function trees(mask){
    if(cache.has(mask))return cache.get(mask);
    const low=mask&-mask, out=[];
    if(mask===low)out.push(leaf(Math.log2(low)));
    else for(let left=(mask-1)&mask;left;left=(left-1)&mask){
      if(!(left&low)||left===mask)continue;
      const right=mask^left;
      for(const a of trees(left))for(const b of trees(right))for(let s=0;s<t;s++)out.push(node(a,b,s));
    }
    cache.set(mask,out);return out;
  }
  function assignment(T,n){
    const f=Array(n);
    function visit(v,typ){if(v.i!==undefined)f[v.i]=typ;else{visit(v.a,v.s);visit(v.b,v.s^all);}}
    visit(T,-1);return f.join(",");
  }
  const T3=trees(7),groups=new Map();
  for(const T of T3){const a=assignment(T,3);if(!groups.has(a))groups.set(a,[]);groups.get(a).push(T);}
  const T4=trees(15),idx=new Map(T4.map((v,i)=>[v.key,i])),p=T4.map((_,i)=>i);
  function find(x){while(p[x]!==x){p[x]=p[p[x]];x=p[x];}return x;}
  let moves=0;
  function union(a,b){a=find(a);b=find(b);if(a!==b)p[a]=b;}
  function sub(v,S){return v.i!==undefined?S[v.i]:node(sub(v.a,S),sub(v.b,S),v.s);}
  function rebuild(T,path,repl){
    if(path.length===0)return repl;
    let [d,...rest]=path;
    return d===0?node(rebuild(T.a,rest,repl),T.b,T.s):node(T.a,rebuild(T.b,rest,repl),T.s);
  }
  function visit(T,v,path,i){
    if(v.i!==undefined)return;
    for(const d of [0,1]){
      const child=d===0?v.a:v.b, other=d===0?v.b:v.a;
      if(child.i===undefined){
        const triples=[[child.a,child.s],[child.b,child.s^all],[other,d===0?(v.s^all):v.s]].sort((a,b)=>a[0].min-b[0].min);
        const f=triples.map(a=>a[1]).join(","),S=triples.map(a=>a[0]);
        if(!groups.has(f))throw Error("missing cubic fiber");
        for(const alt of groups.get(f)){
          const U=rebuild(T,path,sub(alt,S)), j=idx.get(U.key);
          if(j===undefined||assignment(T,4)!==assignment(U,4))throw Error("bad substitution");
          union(i,j);moves++;
        }
      }
    }
    visit(T,v.a,[...path,0],i);visit(T,v.b,[...path,1],i);
  }
  for(let i=0;i<T4.length;i++)visit(T4[i],T4[i],[],i);
  const fiber=new Map();
  for(let i=0;i<T4.length;i++){let f=assignment(T4[i],4);if(!fiber.has(f))fiber.set(f,new Set());fiber.get(f).add(find(i));}
  let essential=0,mismatch=0,caseCounts={};
  for(const [f,S] of fiber){
    const v=f.split(",").map(Number), c=new Map();
    for(const x of v){let k=Math.min(x,x^all);if(!c.has(k))c.set(k,[]);c.get(k).push(x);}
    const arrays=[...c.values()],pair=a=>new Set(a).size===2;
    const paired=arrays.filter(pair);
    let cls,expected;
    if(paired.length===2){cls="two-pairs";expected=t-1;}
    else if(paired[0].length===4){
      const n=v.filter(x=>x===v[0]).length;
      if(n===2){cls="single-type-2+2";expected=2*(t-2);}
      else{cls="single-type-3+1";expected=0;}
    } else if(paired[0].length===3){cls="triple-outsider";expected=2;}
    else if(arrays.length===2){cls="pair-two-same-outsiders";expected=0;}
    else {cls="pair-two-distinct-outsiders";expected=1;}
    let e=S.size-1;essential+=e;if(e!==expected)mismatch++;
    if(!caseCounts[cls])caseCounts[cls]=[0,0];caseCounts[cls][0]++;caseCounts[cls][1]+=e;
  }
  const n3=T3.length-groups.size, pred=12*q*(q-1)*(6*q+1);
  if(n3!==6*q||essential!==pred||mismatch)throw Error("formula failure");
  return {m,q,cubicTrees:T3.length,cubicImage:groups.size,cubicKernel:n3,quarticTrees:T4.length,quarticImage:fiber.size,moves,essentialQuartic:essential,predicted:pred,mismatch,caseCounts};
}
function choose(n,k){if(k<0||k>n)return 0n;let r=1n;for(let i=1;i<=k;i++)r=r*BigInt(n-i+1)/BigInt(i);return r;}
function fact(n){let r=1n;for(let i=2;i<=n;i++)r*=BigInt(i);return r;}
function S(n,k){if(n===0)return k===0?1n:0n;if(k<=0||k>n)return 0n;return S(n-1,k-1)+BigInt(k)*S(n-1,k);}
function assignmentCheck(m,n){
  const t=2**m,q=t/2,all=t-1;let image=0,bad=0,full=0;
  const f=Array(n);
  function go(i,mask){
    if(i===n){let hit=false;for(let j=0;j<t;j++)if((mask&(1<<j))&&(mask&(1<<(j^all))))hit=true;
      if(hit)image++;else bad++;
      let ok=true;for(let j=0;j<m;j++)if(f.every(x=>(x&(1<<j))===(f[0]&(1<<j))))ok=false;
      if(ok)full++;return;}
    for(let j=0;j<t;j++){f[i]=j;go(i+1,mask|(1<<j));}
  }
  go(0,0);let pred=BigInt(t)**BigInt(n), b=0n;
  for(let j=0;j<=Math.min(q,n);j++)b+=choose(q,j)*2n**BigInt(j)*fact(j)*S(n,j);
  pred-=b;
  if(BigInt(image)!==pred||BigInt(full)!==(2n**BigInt(n)-2n)**BigInt(m))throw Error("dimension failure");
  return {m,n,image,bad,full,predicted:String(pred)};
}
for(let m=1;m<=4;m++)console.log(JSON.stringify(check(m)));
for(let m=1;m<=3;m++)for(let n=2;n<=6;n++)console.log(JSON.stringify(assignmentCheck(m,n)));

