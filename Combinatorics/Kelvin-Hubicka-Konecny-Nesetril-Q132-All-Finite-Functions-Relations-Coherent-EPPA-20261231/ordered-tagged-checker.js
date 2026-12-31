// Exact finite diagnostic of ordered tagged closure valuation maps.
const assert=(v,m)=>{if(!v)throw Error(m)};
const m=2,n=2,S=1<<m, P=S*n, pairs=Array.from({length:P},(_,j)=>[j>>1,j&1]);
const items=[],idx=new Map,add=(type,vs)=>{let id=items.length,U=vs.reduce((a,v)=>a|pairs[v][0],0);items.push({type,vs,U});idx.set(type+":"+vs.join(","),id)};
for(let a=0;a<P;a++)add(0,[a]);
for(let a=0;a<P;a++)for(let b=0;b<P;b++)add(1,[a,b]);
for(let a=0;a<P;a++)for(let b=0;b<P;b++)for(let c=0;c<P;c++)add(2,[a,b,c]);
const perms=[[0,1],[1,0]],trans=(T,s)=>Array.from({length:m},(_,i)=>i).reduce((a,i)=>a|((T>>i&1)<<s[i]),0);
const sub=(T,D)=>(T&~D)===0, first=T=>T&1?0:1;
const rng=(seed,i)=>{let z=(seed+Math.imul(i+1,0x9e3779b1))|0;z^=z>>>16;z=Math.imul(z,0x85ebca6b);z^=z>>>13;return(z^(z>>>16))&1};
const totals={fixtures:0,patterns:0,legalMaps:0,transportChecks:0,composablePairs:0,coordinateChecks:0};
for(let fixture=0;fixture<5;fixture++){
 const mult=fixture===0?[2,2,2,2]:fixture===1?[0,2,2,1]:fixture===2?[1,1,1,2]:fixture===3?[2,1,1,0]:[1,2,0,2];
 const valid=v=>pairs[v][1]<mult[pairs[v][0]];
 const c=items.map((z,j)=>z.type===0?+valid(z.vs[0]):!z.vs.every(valid)?0:fixture<3?+(z.vs[0]===z.vs[z.vs.length-1]):rng(fixture*19,j));
 const maps=[];
 for(let D=0;D<S;D++)for(let E=0;E<S;E++)for(let s of perms){
 if(trans(D,s)!==E)continue;
 // Full sigma is ordered complement matching, as well as partial map on D.
 const outD=[0,1].filter(i=>!(D>>i&1)),outE=[0,1].filter(i=>!(E>>i&1));
 if(!outD.every((i,j)=>s[i]===outE[j]))continue;
 const inside=Array.from({length:S},(_,T)=>T).filter(T=>sub(T,D));
 if(!inside.every(T=>mult[T]===mult[trans(T,s)]))continue;
 const choices=inside.filter(T=>mult[T]===2);
 for(let z=0;z<1<<choices.length;z++){
 const tag=Array(S).fill(0);choices.forEach((T,j)=>tag[T]=z>>j&1);
 const vmap=pairs.map(([T,j])=>2*trans(T,s)+(j^tag[T]));
 const im=items.map(x=>idx.get(x.type+":"+x.vs.map(v=>vmap[v]).join(",")));
 if(!items.every((x,j)=>!sub(x.U,D)||c[j]===c[im[j]]))continue;
 maps.push({D,E,s,tag,im,vmap})
 }}
 const tau=(D,j,i)=>!sub(items[j].U,D)&&first(items[j].U&~D)===i?c[j]:0;
 const F=(f,chi)=>{let out=Array.from({length:m},()=>Array(items.length).fill(0));
 for(let i=0;i<m;i++)for(let j=0;j<items.length;j++)if(items[j].U>>i&1){let ii=f.s[i],jj=f.im[j];out[ii][jj]=chi[i][j]^tau(f.D,j,i)^tau(f.E,jj,ii)}return out};
 const color=(chi,j)=>Array.from({length:m},(_,i)=>i).reduce((a,i)=>a^((items[j].U>>i&1)?chi[i][j]:0),c[j]);
 for(const f of maps){const chi=Array.from({length:m},(_,i)=>items.map((_,j)=>rng(123+fixture*37+11*i,j)));const out=F(f,chi);
 for(let j=0;j<items.length;j++){assert(color(chi,j)===color(out,f.im[j]),"color transport");totals.transportChecks++}}
 for(const f of maps)for(const g of maps)if(f.E===g.D){
 const comp=maps.find(h=>h.D===f.D&&h.E===g.E&&h.vmap.every((v,j)=>v===g.vmap[f.vmap[j]])&&h.s.every((v,i)=>v===g.s[f.s[i]]));
 assert(comp,"coherent underlying");
 const chi=Array.from({length:m},(_,i)=>items.map((_,j)=>rng(414+fixture+13*i,j)));
 const x=F(comp,chi),y=F(g,F(f,chi));
 for(let i=0;i<m;i++)for(let j=0;j<items.length;j++)if(items[j].U>>i&1){assert(x[i][j]===y[i][j],"coherent valuation");totals.coordinateChecks++}
 totals.composablePairs++;
 }
 totals.fixtures++;totals.patterns+=items.length;totals.legalMaps+=maps.length;
}
console.log(JSON.stringify(totals));
