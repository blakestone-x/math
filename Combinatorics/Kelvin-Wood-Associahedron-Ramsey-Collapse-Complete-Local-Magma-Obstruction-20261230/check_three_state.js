// Exact finite all-3-state-table odd-cycle obstruction. No external dependencies.
let T=[[],[{s:"x",a:-1,b:-1,id:0}]],all=[T[1][0]],graph=[];
for(let n=2;n<=9;n++){
 let a=[];for(let i=1;i<n;i++)for(let x of T[i])for(let y of T[n-i]){let z={s:"("+x.s+y.s+")",a:x.id,b:y.id,id:all.length};a.push(z);all.push(z);}T.push(a);
}
const lookup=new Map(all.map(x=>[x.s,x.id]));
function rot(id){let t=all[id];if(t.a<0)return [];let a=all[t.a],b=all[t.b],r=[];
 if(a.a>=0)r.push(lookup.get("("+all[a.a].s+"("+all[a.b].s+b.s+"))"));
 if(b.a>=0)r.push(lookup.get("(("+a.s+all[b.a].s+")"+all[b.b].s+")"));
 for(let x of rot(t.a))r.push(lookup.get("("+all[x].s+b.s+")"));
 for(let x of rot(t.b))r.push(lookup.get("("+a.s+all[x].s+")"));
 return r;
}
for(let n=1;n<=9;n++){const base=T[n][0].id;graph[n]=T[n].map(t=>rot(t.id).map(x=>x-base));}
let survivors=Array.from({length:19683},(_,i)=>i),report=[];
for(let n=4;n<=9;n++){
 let next=[];
 for(let c of survivors){let v=c,Q=[];for(let i=0;i<9;i++){Q.push(v%3);v=Math.floor(v/3);}
 let N=T[n].at(-1).id+1,vals=new Uint8Array(N);
 for(let i=1;i<N;i++){let a=all[i];vals[i]=Q[3*vals[a.a]+vals[a.b]];}
 let t=T[n],base=t[0].id,colors=new Int8Array(t.length).fill(-1),ok=true;
 for(let i=0;i<t.length&&ok;i++)if(colors[i]<0){colors[i]=0;let qu=[i];for(let j=0;j<qu.length&&ok;j++){let x=qu[j];for(let y of graph[n][x])if(vals[base+x]===vals[base+y]){if(colors[y]===colors[x]){ok=false;break;}if(colors[y]<0){colors[y]=1-colors[x];qu.push(y);}}}}
 if(ok)next.push(c);
 }
 report.push({n,survivors:next.length,example:next.slice(0,10)});survivors=next;if(!survivors.length)break;
}
if(survivors.length!==0)throw Error("incomplete obstruction");
console.log(JSON.stringify(report));

