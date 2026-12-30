// Supplementary finite check of the m=1 mod4 regular-fibre construction.
// Run: node checker.js
function wcycles(m){let l=(m-1)/2, Q=[];for(let j=0;j<l;j++){let p=[m-1,j];for(let i=1;i<l;i++){p.push((j-i+2*l)%(2*l),(j+i)%(2*l));}p.push((j-l+2*l)%(2*l));Q.push(p);}return Q;}
let cases=0,edgeChecks=0,cycleVertexChecks=0,orbitChecks=0;
for(let m of [5,9,13,17])for(let seed=0;seed<3;seed++){
 let n=4*m, E=new Map(), J=[], orbit=new Map(),deg=Array(n).fill(0);
 let ek=(u,v)=>`${Math.min(u,v)},${Math.max(u,v)}`, fk=(x,y)=>`${Math.min(x,y)},${Math.max(x,y)}`;
 function add(u,v){const e=ek(u,v);E.set(e,(E.get(e)||0)+1);}
 let qs=wcycles(m);for(let j=0;j<qs.length;j++){let Q=qs[j],T=[],S=[];for(let i=0;i<m;i++){let c=i===m-1?3:(i%2)+1,s=(i*7+j*3+seed)%4;T[i]=[s,s^c];S[i]=[0,1,2,3].filter(t=>!T[i].includes(t));}
 for(let i=0;i<m;i++){let h=(i+1)%m,x=Q[i],y=Q[h],P=S[h].slice();if((i+j+seed)%2)P.reverse();let used=[];for(let z=0;z<2;z++){let u=4*x+T[i][z],v=4*y+P[z];J.push([u,v]);deg[u]++;deg[v]++;used.push(T[i][z]^P[z]);}if(used[0]===used[1]||orbit.has(fk(x,y)))throw Error("orbit");orbit.set(fk(x,y),[0,1,2,3].filter(t=>!used.includes(t)));orbitChecks++;}}
 if(deg.some(d=>d!==(m-1)/2))throw Error("degree");for(let a=0;a<4;a++)for(const[u,v]of J)add(u^a,v^a);
 let P=[0];for(let i=1;i<=(m-1)/2;i++)P.push(m-i,i);const seen=new Set(),colors=[];for(let i=0;i<m-1;i++){let d=Math.abs(P[i]-P[i+1]);d=Math.min(d,m-d);colors.push(seen.has(d)?1:0);seen.add(d);}
 for(let h=0;h<m;h++){let p=P.map(x=>(x+h)%m),edges=[];for(let i=0;i<m-1;i++){let x=p[i],y=p[i+1],d=orbit.get(fk(x,y))[colors[i]];for(let a=0;a<4;a++)edges.push([4*x+a,4*y+(a^d)]);}for(let [x,d]of [[p[0],2],[p[m-1],3]])for(let a=0;a<4;a++)if(a<(a^d))edges.push([4*x+a,4*x+(a^d)]);
 let adj=Array.from({length:n},()=>[]);for(let [u,v]of edges){adj[u].push(v);adj[v].push(u);add(u,v)}if(adj.some(a=>a.length!==2))throw Error("cycle deg");let vis=new Set([0]),old=0,cur=adj[0][0];while(cur!==0){if(vis.has(cur))throw Error("nonHamilton");vis.add(cur);let next=adj[cur].find(x=>x!==old);old=cur;cur=next;}if(vis.size!==n)throw Error("nonHamilton");cycleVertexChecks+=vis.size;}
 for(let u=0;u<n;u++)for(let v=u+1;v<n;v++){let excluded=(u>>>2)===(v>>>2)&&(u^v)===1;if((E.get(ek(u,v))||0)!==(excluded?0:1))throw Error(JSON.stringify({m,u,v,excluded,k:E.get(ek(u,v))}));edgeChecks++;}
 cases++;
}
console.log(JSON.stringify({cases,edgeChecks,cycleVertexChecks,orbitChecks}));

