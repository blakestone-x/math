// Exact structural and finite-score diagnostics for planar adjacent swap rank-gap construction.
function build(n){let vars=Array.from({length:n},(_,i)=>({dep:[i],fn:b=>b[i]})),wires=[],gates=[],rows=Array.from({length:n},(_,i)=>i),labels=rows.slice(),pairs=new Set;
 const fresh=(deps,fn)=>{let j=vars.length;vars.push({dep:deps,fn});return j};
 for(let r=0;r<n;r++)for(let i=r%2;i+1<n;i+=2){let u=labels[i],v=labels[i+1],A=rows[i],B=rows[i+1];
  let a=fresh([u],x=>x[u]),b=fresh([v],x=>x[v]),s=fresh([u,v],x=>x[u]^x[v]),D=fresh([u,v],x=>x[u]&x[v]),e=fresh([v],x=>x[v]),f=fresh([u],x=>x[u]),E=fresh([u,v],x=>x[u]&(x[u]^x[v])),F=fresh([u,v],x=>x[v]&(x[u]^x[v]));
  wires.push([A,a,u],[B,b,v]);gates.push({a,b,s,D,e,f,E,F,u,v});rows[i]=e;rows[i+1]=f;labels[i]=v;labels[i+1]=u;
  let key=[u,v].sort((a,b)=>a-b).join(",");if(pairs.has(key))throw Error("repeat");pairs.add(key)
 }
 if(labels.some((a,i)=>a!==n-1-i)||pairs.size!==n*(n-1)/2)throw Error("reversal");
 return {vars,wires,gates};
}
function score(a,G,n){let P=0,V=0,Bad=0,mark=new Set;
 let s=a.slice(0,n).reduce((a,b)=>a+b,0);
 for(let [p,q,u]of G.wires){let z=(a[p]-a[q])**2;V+=z;if(z){mark.add(u);Bad++}}
 for(let g of G.gates){let {a:i,b:j,s:k,D,e,f,E,F,u,v}=g;
  P+=a[i]*a[j];let z=(a[i]+a[j]-a[k]-2*a[D])**2+(a[i]+a[k]-a[e]-2*a[E])**2+(a[j]+a[k]-a[f]-2*a[F])**2;
  V+=z;if(z){mark.add(u);mark.add(v);Bad++}
 }
 let clean=a.slice(0,n).filter((x,i)=>x===1&&!mark.has(i)).length;
 if(P<clean*(clean-1)/2||s-2*V>clean||s-P-2*V>1)throw Error("soundness invariant");
 return s-P-2*V
}
for(let n=2;n<=70;n++)build(n);
for(let a=0;a<=1;a++)for(let b=0;b<=1;b++)for(let c=0;c<=1;c++)for(let d=0;d<=1;d++){
 let z=a+b-c-2*d;if((z===0)!==(c===(a^b)&&d===(a&b)))throw Error("XOR");
}
let states=0;
for(let n=2;n<=8;n++){let G=build(n);for(let mask=0;mask<1<<n;mask++){let x=Array.from({length:n},(_,i)=>mask>>i&1),a=G.vars.map(y=>y.fn(x));let k=x.reduce((a,b)=>a+b,0);if(score(a,G,n)!==k-k*(k-1)/2)throw Error("lift");states++}}
let seed=12345;function rand(){seed=(1664525*seed+1013904223)>>>0;return seed}
for(let n of [3,5,9,17]){let G=build(n);for(let trial=0;trial<400;trial++){let x=Array.from({length:n},()=>rand()>>>25&1),a=G.vars.map(y=>y.fn(x));for(let j=0;j<1+rand()%12;j++)a[rand()%a.length]^=1;score(a,G,n)}}
let cylinders=0;
for(let t=2;t<=6;t++){let n=2*t+1,G=build(n),zero=Array(n).fill(0),A=[zero,...Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?1:0))].map(x=>G.vars.map(y=>y.fn(x)));
 for(let j=0;j<1000;j++){let I=[...new Set(Array.from({length:1+rand()%t},()=>rand()%G.vars.length))],pattern=I.map(()=>rand()>>>17&1),evalC=x=>I.every((k,i)=>x[k]===pattern[i])?1:0;
  let val=(2*t-n)*evalC(A[0])+A.slice(1).reduce((s,x)=>s+evalC(x),0);if(val<0)throw Error("cylinder");cylinders++}}
console.log("PASS",69,"reversal networks through n=70;",16,"XOR truth states;",states,"all canonical input states (n=2..8);",1600,"faulty assignments;",cylinders,"exact pseudo cylinders");
