function check(){
const key=x=>x.slice().sort((a,b)=>a-b).join(","), sortF=F=>F.map(key).sort().join(";"), inter=(a,b)=>a.filter(x=>b.includes(x)), uniq=a=>[...new Set(a)];
function bd(d){return Array.from({length:d+2},(_,i)=>Array.from({length:d+2},(_,j)=>j).filter(x=>x!==i))}
function cross(d){return Array.from({length:1<<(d+1)},(_,i)=>Array.from({length:d+1},(_,j)=>2*j+((i>>j)&1)))}
function stack(F,j,v){let U=F[j];return F.filter((_,i)=>i!==j).concat(U.map(u=>U.filter(x=>x!==u).concat(v)))}
function cliques(F){let r=F[0].length,adj=F.map((a,i)=>F.flatMap((b,j)=>j>i&&inter(a,b).length===r-1?[j]:[])),out=[];
function go(C,V){if(C.length>=2)out.push(C);for(let i=0;i<V.length;i++)go([...C,V[i]],V.slice(i+1).filter(w=>adj[V[i]].includes(w)))}go([],F.map((_,i)=>i));return out}
function remove(F,v){let G=F.filter(f=>f.includes(v)),U=uniq(G.flat());U=U.filter(x=>x!==v);if(F.some(f=>key(f)===key(U)))return null;return F.filter(f=>!f.includes(v)).concat([U])}
let cases=0,Cs=0,Rpairs=0,exceptions=0,normal=0;
for(let d=2;d<=5;d++)for(let base=0;base<2;base++)for(let t=0;t<15;t++){let F=base?cross(d):bd(d);let next=Math.max(...F.flat())+1;
for(let z=0;z<t%6;z++){let j=(t*17+z*z*23+z*d*7)%F.length;F=stack(F,j,next++)}
let r=d+1,C=cliques(F);cases++;Cs+=C.length;
for(let c of C){let S=c.map(i=>F[i]).reduce(inter),U=uniq(c.flatMap(i=>F[i])).filter(x=>!S.includes(x));if(S.length!==r+1-c.length||U.length!==c.length)throw Error("scope");
let full=F.filter(f=>S.every(x=>f.includes(x))).map(f=>key(f.filter(x=>!S.includes(x)))).sort(),expected=U.map(u=>key(U.filter(x=>x!==u))).sort();if(full.join(";")!==expected.join(";"))throw Error("link")}
let R=C.filter(c=>c.length===r).map(c=>{let a=c.map(i=>F[i]).reduce(inter)[0];return a}).filter(v=>remove(F,v)!==null);
for(let i=0;i<R.length;i++)for(let j=i+1;j<R.length;j++){let v=R[i],w=R[j],a=remove(F,v),b=remove(F,w);if(F.some(f=>f.includes(v)&&f.includes(w)))throw Error("adjacent");Rpairs++;let ab=remove(a,w),ba=remove(b,v);if(!ab||!ba){if(ab||ba||a.length!==r+1||b.length!==r+1)throw Error("exception");exceptions++}else if(sortF(ab)!==sortF(ba))throw Error("commute")}
}
for(let d=2;d<=5;d++){let F=cross(d),r=d+1,U=F[0],V=F.at(-1),v=2*r,w=v+1;F=stack(F,0,v);let id=F.findIndex(f=>key(f)===key(V));F=stack(F,id,w);let G=F.map(f=>f.map(x=>x===w?v:x));for(let i=0;i<F.length;i++)for(let j=i+1;j<F.length;j++)if((inter(F[i],F[j]).length===d)!==(inter(G[i],G[j]).length===d))throw Error("FR changed");let ridges=new Map();for(let f of G)for(let x of f){let k=key(f.filter(y=>y!==x));ridges.set(k,(ridges.get(k)||0)+1)}if([...ridges.values()].some(x=>x!==2))throw Error("bad weak");if(G.filter(f=>f.includes(v)).length!==2*r)throw Error("link");normal++}
return {cases,Cs,Rpairs,exceptions,weakCounterexamples:normal}}

console.log(check());
