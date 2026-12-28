function check(r,m,noncyclic=false){
const plus=(x,j)=>noncyclic?(x^j):((x+j+r)%r), minus=(x,j)=>noncyclic?(x^j):((x-j+r)%r);
const n=r*m+1;let E=[],adj=new Map(),cw=[];
function rec(a,mask){if(a.length===n-1){if(a[0]!==Math.min(...a.slice(0,r)))return;
let p=a.slice(0,-r),s=a.slice(r),j=s.slice(0,r).indexOf(Math.min(...s.slice(0,r)));
let rot=(v,j)=>v.map((_,i)=>v[i-i%r+plus(i%r,j)]);
let from=p.join(','),to=rot(s,j).join(','),e=E.length;
E.push({a,from,to,j}); if(!adj.has(from))adj.set(from,[]);adj.get(from).push(e);return;}
for(let v=0;v<n;v++) if(!(mask>>v&1))rec([...a,v],mask|1<<v);
}rec([],0);
let vstack=[E[0].from],estack=[],tour=[];
while(vstack.length){let v=vstack.at(-1),ls=adj.get(v);if(ls&&ls.length){let e=ls.pop();estack.push(e);vstack.push(E[e].to)}else{vstack.pop();if(estack.length)tour.push(estack.pop())}}
tour.reverse();
if(tour.length!==E.length)throw Error("not all quotient edges");
let rot=(v,j)=>v.map((_,i)=>v[i-i%r+plus(i%r,j)]),cur=E[tour[0]].from,rotidx=0,cols=[],vol=0;
for(let id of tour){let e=E[id];if(e.from!==cur)throw Error("not Euler");
let a=rot(e.a,rotidx);cols.push(a.slice(0,r));rotidx=minus(rotidx,e.j);vol=plus(vol,e.j);cur=e.to}
if(cur!==E[tour[0]].from||rotidx!==0)throw Error("not lifted closed");
let seen=new Set();
for(let c=0;c<cols.length;c++)for(let j=0;j<r;j++){
let w=[];for(let x=0;x<m;x++)for(let y=0;y<r;y++)w.push(cols[(c+x)%cols.length][plus(y,j)]);
if(new Set(w).size!==n-1)throw Error("repeat within window");
let k=w.join(',');if(seen.has(k))throw Error("duplicate window");seen.add(k);
}
let fact=1;for(let i=1;i<=n;i++)fact*=i;if(seen.size!==fact)throw Error("missing");
return {r,m,n,noncyclic,quotientEdges:E.length,vertices:adj.size,voltage:vol,windows:seen.size};
}
console.log(JSON.stringify(check(4,2,true),null,2));
