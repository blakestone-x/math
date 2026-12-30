// Exact structural cross-check, q<=3, entries 0,1,2.
// Maximal SCC comparisons for q<=3 reduce to integer comparison or one quadratic vs integer.
function pop(x){let c=0;while(x){x&=x-1;c++}return c}
function vertices(x,q){return Array.from({length:q},(_,i)=>i).filter(i=>x>>i&1)}
function gcd(a,b){while(b){[a,b]=[b,a%b]}return Math.abs(a)}
function reach(mask,rows,q){let old=-1;while(mask!==old){old=mask;for(let i of vertices(mask,q))mask|=rows[i]}return mask}
function next(mask,rows,q){let x=0;for(let i of vertices(mask,q))x|=rows[i];return x}
function period(C,a,q){let v=vertices(C,q),dist=Array(q).fill(-1);dist[v[0]]=0;let s=[v[0]];for(let i=0;i<s.length;i++){let x=s[i];for(let y of v)if(a[x][y]&&dist[y]<0){dist[y]=dist[x]+1;s.push(y)}}let g=0;for(let x of v)for(let y of v)if(a[x][y])g=gcd(g,dist[x]+1-dist[y]);return g}
function classify(a,q){
let rows=a.map(row=>row.reduce((m,v,i)=>m|(v?1<<i:0),0)),Cs=[],rem=(1<<q)-1;
while(rem){let s=vertices(rem,q)[0],r=reach(1<<s,rows,q),C=0;for(let j of vertices(r,q))if(reach(1<<j,rows,q)>>s&1)C|=1<<j;Cs.push(C);rem^=C}
let big=Cs.find(c=>pop(c)>1),max=0;
let single=Cs.filter(c=>pop(c)===1),vmax=single.reduce((m,c)=>Math.max(m,a[vertices(c,q)[0]][vertices(c,q)[0]]),0);
if(!big){for(let c of single)if(a[vertices(c,q)[0]][vertices(c,q)[0]]===vmax)max|=c;if(vmax===0)return null}
else if(pop(big)===q)max=big;
else {let [i,j]=vertices(big,q),tr=a[i][i]+a[j][j],disc=(a[i][i]-a[j][j])**2+4*a[i][j]*a[j][i],k=2*vmax-tr;
let cmp=k<0?1:Math.sign(disc-k*k);
if(cmp>=0)max|=big;if(cmp<=0)for(let c of single)if(a[vertices(c,q)[0]][vertices(c,q)[0]]===vmax)max|=c}
let d=1;for(let c of Cs)if((c&max)===c){let p=period(c,a,q);d=d*p/gcd(d,p)}
return{rows,max,d}
}
let counts=[0,0,0,0];
for(let q=1;q<=3;q++){let all=(1<<q)-1;for(let code=0;code<3**(q*q);code++){let z=code,a=Array.from({length:q},()=>Array.from({length:q},()=>{let x=z%3;z=(z-x)/3;return x}));let c=classify(a,q);if(!c)continue;let {rows,max,d}=c;
for(let u=1;u<=all;u++)if(reach(u,rows,q)===all)for(let v=1;v<=all;v++){if(vertices(all,q).some(i=>!(reach(1<<i,rows,q)&v)))continue;
let m=u,seen=new Set,positive=true;while(!seen.has(m)){seen.add(m);if(!(m&v)){positive=false;break}m=next(m,rows,q)}if(!positive)continue;counts[0]++;
// Independent explicit BFS over vertex,residue,flag.
let arr=vertices(u,q).map(i=>[i,0,(max>>i)&1]),vis=new Set,got=0;
for(let h=0;h<arr.length;h++){let [i,r,b]=arr[h],key=i+q*(r+d*b);if(vis.has(key))continue;vis.add(key);if(b&&(v>>i&1))got|=1<<r;for(let j of vertices(rows[i],q))arr.push([j,(r+1)%d,b|((max>>j)&1)])}
let pass=got===(1<<d)-1;counts[pass?1:2]++;
// Deterministic Boolean iteration on augmented reachable masks, track periodic sequence.
let un=u&~max,hit=u&max,idx=0,hist=[],when=new Map;
while(!when.has(un+all*0+(hit<<q))){when.set(un+(hit<<q),idx++);hist.push(!!(hit&v));let nu=next(un,rows,q);hit=next(hit,rows,q)|(nu&max);un=nu&~max}
let st=when.get(un+(hit<<q)),tail=hist.slice(st);if(tail.every(Boolean)!==pass)throw Error(JSON.stringify({q,code,u,v,d,got,tail}));counts[3]+=hist.length;
}}}
console.log({allPositive:counts[0],allResidues:counts[1],missingResidue:counts[2],augmentedTimeStates:counts[3]})