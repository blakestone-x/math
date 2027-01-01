// Finite diagnostics: actual factor uniqueness and exact power decomposition;
// finite outer-padding gap-lift tests. No claim to test infinite growth or height.
function tuple(w){let a=[],p=-1;for(let i=0;i<w.length;i++)if(w[i]==="x"){if(p>=0)a.push(i-p);p=i;}return a}
function xcount(w){return [...w].filter(c=>c==="x").length}
let blocks=0,high=0,power=0,orth=0,low=0,hiBound=0;
for(let t=2;t<=5;t++){let Ws=[],M=new Map();for(let i=0;i<6;i++){let b=2**(i+2),r=1+i%(t-1),a=Array.from({length:r-1},(_,j)=>2**(1+(j%Math.min(2,i+1))));let u="x"+a.map(d=>"y".repeat(d-1)+"x").join(""),gap="y".repeat(b-1);let N=3+i,w=gap+(u+gap).repeat(N);Ws.push({w,b,r,N,p:b+a.reduce((s,q)=>s+q,0)});blocks++;
 // Window scan of all factors up to 64, sufficient to test nontrivial overlapping low/high samples.
 for(let j=0;j<w.length;j++)for(let n=1;n<=Math.min(64,w.length-j);n++){let v=w.slice(j,j+n),q=M.get(v);if(!q){q=new Set();M.set(v,q)}q.add(i)}
 // Exact block nilpotence-index witnesses by explicit splitting of consecutive x occurrences.
 const xs=Array.from(w.matchAll(/x/g),x=>x.index);
 for(let h=1;h<=Math.floor(xs.length/t);h++){let end=xs[h*t-1]+1,start=xs[0];for(let k=0;k<h;k++){let next=k===h-1?end:xs[(k+1)*t];let seg=w.slice(start,next);if(xcount(seg)<t||Math.max(...tuple(seg))!==b)throw Error("power");start=next;}power++;}
}
for(let [v,I] of M){let r=xcount(v);if(r>=t){if(I.size!==1)throw Error("duplicate high component");let i=[...I][0];if(Math.max(...tuple(v))!==Ws[i].b)throw Error("max gap");high++;orth++;}else if(r>0){if(tuple(v).some(x=>x<2||(x&(x-1))!==0))throw Error("low gap");low++}}
for(let n=1;n<=64;n++){let c=Array(Ws.length).fill(0);for(let [v,I] of M)if(v.length===n&&xcount(v)>=t)c[[...I][0]]++;if(c.some((x,i)=>x>Ws[i].p))throw Error("period bound");hiBound++;}
}
function key(a){return a.join(",")}
let lifts=0,subtuples=0,markerUnique=0,liftPowers=0,G=new Map([["",[]]]);
for(let height=2;height<=5;height++){const old=new Set(G.keys()),oldVals=new Set([...G.values()].flat()),T=[],rank=new Map();let samples=[...G.values()].filter(a=>a.length<=3).slice(0,10);for(let i=0;i<samples.length;i++){let a=samples[i],b=100*height+i+1,N=3+i%4,r=a.length+1;if(oldVals.has(b))throw Error("not disjoint");let t=[];for(let j=0;j<N;j++){if(j)t.push(b);t.push(...a)}T.push({t,b,r,N});for(let l=0;l<t.length;l++)for(let u=l+1;u<=t.length;u++){let z=t.slice(l,u);G.set(key(z),z)}const hmax=r===1?Math.floor(N/2):N-1;const positions=t.map((a,j)=>a===b?j:-1).filter(j=>j>=0);for(let h=1;h<=hmax;h++){let edges=r===1?positions.filter((j,k)=>k%2===0).slice(0,h):positions.slice(0,h);if(edges.length!==h||edges.some((j,k)=>k&&j<=edges[k-1]+1))throw Error("component splitting");liftPowers++}}
for(let [k,a] of G){if(old.has(k))continue;const hits=T.filter(({t,b})=>a.includes(b)&&Array.from({length:t.length-a.length+1},(_,j)=>key(t.slice(j,j+a.length))).includes(k));if(hits.length!==1)throw Error("lift uniqueness");markerUnique++;subtuples++;}lifts++;
}
console.log(JSON.stringify({blocks,high,power,orth,low,hiBound,lifts,subtuples,markerUnique,liftPowers,mismatches:0}));