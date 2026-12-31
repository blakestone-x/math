function* rgs(n,a=[0]) {if(a.length===n){if(Math.max(...a)>0) yield a;return;}for(let c=0;c<=Math.max(...a)+1;c++)yield* rgs(n,[...a,c]);}
function* multis(p,d,i=0,a=[]){if(!d){yield a;return;}for(let h=i;h<p.length;h++)yield* multis(p,d-1,h,[...a,p[h]]);}
let colors=0,raw=0,admiss=0,distinct=0,atoms=[0,0,0,0,0,0],comparisons=0;
for(let n=2;n<=6;n++){let es=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)es.push([i,j]);for(const c of rgs(n)){
colors++;let sets=[new Map()],pred=new Set();
for(let d=1;d<=5;d++){let S=new Map();for(const A of multis(es,d)){raw++;let ct=Array(n).fill(0),v=Array(2*n).fill(0);for(const [i,j] of A){ct[c[i]]++;ct[c[j]]++;v[i]++;v[n+j]++;}if(ct.some(z=>z>d))continue;admiss++;const key=v.join(',');S.set(key,v);
let mono=A.map(([i,j])=>c[i]===c[j]);let ordered=[...A].sort((x,y)=>x[0]-y[0]);let sep=ordered.every(([i,j],k)=>k===0||ordered[k-1][1]<i);
let yes=d===1&&!mono[0]||d===2&&sep&&(mono[0]&&A[1].every(i=>c[i]!==c[A[0][0]])||mono[1]&&A[0].every(i=>c[i]!==c[A[1][0]]))||d===3&&sep&&mono.every(Boolean)&&new Set(A.map(([i])=>c[i])).size===3;
if(yes)pred.add(key);
}
sets.push(S);distinct+=S.size;
for(const [key,v] of S){let dec=false;for(let s=1;s<=Math.floor(d/2)&&!dec;s++)for(const u of sets[s].values()){comparisons++;let w=v.map((x,i)=>x-u[i]);if(w.every(x=>x>=0)&&sets[d-s].has(w.join(','))){dec=true;break;}}
if(!dec) atoms[d]++;if((!dec)!==pred.has(key))throw Error(JSON.stringify({n,c,d,v,dec}));}
}
}}
console.log({colors,raw,admiss,distinct,atoms,comparisons});
