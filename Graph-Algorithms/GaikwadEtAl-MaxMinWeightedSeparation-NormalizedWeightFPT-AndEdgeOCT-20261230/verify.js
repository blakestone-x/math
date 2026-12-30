"use strict";
const assert=require("assert");
let seed=20261230;
function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return Math.floor(seed*n/2**32);}
function adj(n,E){let A=Array.from({length:n},()=>[]);for(let [u,v] of E){A[u].push(v);A[v].push(u);}return A;}
function color(A,removed=0){let n=A.length,c=Array(n).fill(-1);for(let v=0;v<n;v++)if(!(removed>>v&1)&&c[v]<0){c[v]=0;let Q=[v];for(let k=0;k<Q.length;k++){let u=Q[k];for(let w of A[u])if(!(removed>>w&1)){if(c[w]===c[u])return null;if(c[w]<0){c[w]=1-c[u];Q.push(w);}}}}return c;}
function separated(A,S,s,t){let Q=[s],seen=1<<s;for(let k=0;k<Q.length;k++)for(let v of A[Q[k]])if(!(S>>v&1)&&!(seen>>v&1)){if(v===t)return false;seen|=1<<v;Q.push(v);}return true;}
function minSets(n,ok,allow=(1<<n)-1){let valid=new Uint8Array(1<<n),out=[];for(let S=0;S<1<<n;S++)if((S&~allow)===0)valid[S]=Number(ok(S));for(let S=0;S<1<<n;S++)if(valid[S]){let minimal=true;for(let i=0;i<n;i++)if(S>>i&1&&valid[S^(1<<i)]){minimal=false;break;}if(minimal)out.push(S);}return out;}
function wt(S,w){return w.reduce((s,x,i)=>s+(S>>i&1?x:0),0);}
function best(sets,w){return Math.max(-Infinity,...sets.map(S=>wt(S,w)));}
let cloneTests=0,edgeTests=0,parityTests=0,sepTests=0,sourceGraphs=0;
for(let n=1;n<=5;n++){
 const pool=[];for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)pool.push([u,v]);
 for(let mask=0;mask<1<<pool.length;mask++){
  const E=pool.filter((_,i)=>mask>>i&1),A=adj(n,E);sourceGraphs++;
  // Exact parity gadget for every candidate set C with bipartite complement.
  for(let C=0;C<1<<n;C++){
    const chi=color(A,C);if(!chi)continue;
    const B=E.filter(([u,v])=>(C>>u&1)&&(C>>v&1)),seen=new Set();let N=n;
    for(let v=0;v<n;v++)if(!(C>>v&1)&&!seen.has(v)){
      const Q=[v];seen.add(v);for(let k=0;k<Q.length;k++)for(let u of A[Q[k]])if(!(C>>u&1)&&!seen.has(u)){seen.add(u);Q.push(u);}
      const par=new Map();for(let u of Q)for(let x of A[u])if(C>>x&1)par.set(x,(par.get(x)||0)|(1<<chi[u]));
      const a=N++;
      for(let [x,bits] of par){if(bits&1)B.push([x,a]);if(bits&2){const b=N++;B.push([x,b],[b,a]);}}
    }
    const P=adj(N,B);
    // n<=5, number of aux vertices small; removed mask only original C subset.
    for(let S=C;;S=(S-1)&C){assert.equal(!!color(A,S),!!color(P,S));parityTests++;if(!S)break;}
  }
  if(n<=4){
    // 3-subdivision transfer: compare exact maximum minimal edge OCT against vertex optimum.
    const w=E.map(()=>rnd(5)),Ev=[],av=Array(n).fill(Infinity);let N=n;
    E.forEach(([u,v],i)=>{av[u]=Math.min(av[u],w[i]);av[v]=Math.min(av[v],w[i]);const p=N++,q=N++;Ev.push([u,p],[p,q],[q,v]);av[p]=av[q]=w[i];});
    for(let v=0;v<n;v++)if(!Number.isFinite(av[v]))av[v]=1;
    const Esets=minSets(E.length,F=>!!color(adj(n,E.filter((e,i)=>!(F>>i&1)))));
    const H=adj(N,Ev),Vsets=minSets(N,S=>!!color(H,S));
    assert.equal(best(Esets,w),best(Vsets,av));edgeTests++;
    // Positive integer false twin transfer, OCT.
    const a=Array.from({length:n},()=>1+rnd(3)),fib=[];let K=0;
    for(let v=0;v<n;v++)fib.push(Array.from({length:a[v]},()=>K++));
    const Co=E.flatMap(([u,v])=>fib[u].flatMap(x=>fib[v].map(y=>[x,y]))),HA=adj(K,Co),ms=minSets(K,S=>!!color(HA,S));
    const ori=minSets(n,S=>!!color(A,S)),project=ms.map(S=>{let T=0;for(let v=0;v<n;v++){const t=fib[v].map(x=>!!(S>>x&1));assert(t.every(x=>x===t[0]));if(t[0])T|=1<<v;}return T;}).sort((a,b)=>a-b);
    assert.deepEqual(project,ori.sort((a,b)=>a-b));cloneTests++;
    if(n>=2)for(let s=0;s<n;s++)for(let t=s+1;t<n;t++){
      const w2=Array.from({length:n},(_,i)=>i===s||i===t?1:1+rnd(3));let J=0;
      const F=w2.map(x=>Array.from({length:x},()=>J++));
      const HE=E.flatMap(([u,v])=>F[u].flatMap(x=>F[v].map(y=>[x,y]))),HB=adj(J,HE);
      const base=minSets(n,S=>separated(A,S,s,t),((1<<n)-1)^((1<<s)|(1<<t)));
      const ext=minSets(J,S=>separated(HB,S,F[s][0],F[t][0]),((1<<J)-1)^((1<<F[s][0])|(1<<F[t][0])));
      const p=ext.map(S=>{let V=0;for(let i=0;i<n;i++){const m=F[i].map(x=>!!(S>>x&1));assert(m.every(b=>b===m[0]));if(m[0])V|=1<<i;}return V;}).sort((a,b)=>a-b);
      assert.deepEqual(p,base.sort((a,b)=>a-b));sepTests++;
    }
  }
 }
}
console.log("PASS all labeled simple graphs of orders 1..5:",sourceGraphs);
console.log("PASS exact parity-completion deletion equivalences:",parityTests);
console.log("PASS weighted edge/vertex subdivision optimum comparisons:",edgeTests);
console.log("PASS minimal-OCT twin bijections:",cloneTests);
console.log("PASS minimal-st-separator twin bijections:",sepTests);
