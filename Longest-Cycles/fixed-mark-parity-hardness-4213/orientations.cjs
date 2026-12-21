'use strict';
const check=(x)=>{if(!x)throw Error('assertion')};
let seed=10155,orientations=0,replays=0,unsat=0,vertices=0;
const R=n=>((seed=Math.imul(seed,1664525)+1013904223|0)>>>7)%n;
function build(formula,n,limited){
  const all=[],G=[],vs=[],cs=[],pairs=[],component=new Map(),mk=(name,z,ci)=>{const v={name,z,ci};component.set(name,ci);return v};let ctr=0;
  function append(edges,u,v,occ){
   const l='p'+ctr++;component.set(l,u.ci);edges.push({u,v,l,occ});
   return l;
  }
  function group(k,wanted,addEdges){
   const ci=G.length,U=Array.from({length:k},(_,i)=>mk('s'+ci+':'+i,i%2===0,ci)),E=[],aux=[];
   const info=addEdges(U,E);
   for(let i=0;i<k;i++){const u=U[i],base=u.z?0:1^(E.filter(e=>e.u===u||e.v===u).length%2);
    if(base===wanted[i])continue;const v=mk('a'+ci+':'+i,u.z,ci);aux.push(v);for(let p=0;p<(u.z?3:2);p++)append(E,u,v,-1);}
   all.push(...U,...aux);G.push(E);
   if(limited)check(U.length+aux.length<=8&&E.length<=14);
   return info;
  }
  const occ=Array.from({length:n},()=>[]);
  formula.forEach((cl,i)=>cl.forEach(([x,sign],j)=>occ[x].push([3*i+j,sign])));
  const Vleaf=[],Cleaf=[];
  for(const arr of occ){
   const k=Math.max(4,arr.length+arr.length%2),sigma=Array.from({length:k},(_,i)=>arr[i]?.[1]??0);
   const info=group(k,sigma.map((s,i)=>s^sigma[(i+k-1)%k]),(U,E)=>{
    const entries=[];
    for(let i=0;i<k;i++){const o=arr[i]?.[0]??-1;const leaf=append(E,U[i],U[(i+1)%k],o);if(o>=0){Vleaf[o]=leaf;entries.push(o);}}
    return entries;
   });vs.push(info);
  }
  formula.forEach((cl,i)=>{cs.push(group(2,[1,1],(U,E)=>cl.map((_,j)=>{const o=3*i+j;Cleaf[o]=append(E,U[0],U[1],o);return o;})));});
  for(let i=0;i<Vleaf.length;i++)pairs.push([Vleaf[i],Cleaf[i]]);
  const ofPairs=new Set(pairs.flat());const tokens=[...pairs,...all.map(v=>[v.name]),...G.flatMap(E=>E.filter(e=>!ofPairs.has(e.l)).map(e=>[e.l]))];
  const N=tokens.length+1,aux=Array.from({length:N},(_,i)=>{
   const ci=G.length,u=mk('U'+i,false,ci),v=mk('V'+i,false,ci),E=[];
   for(let j=0;j<4;j++)append(E,u,v,-1);G.push(E);all.push(u,v);return {u,v,E};});
  const path=tokens.flatMap((tok,i)=>[aux[i].E[0].l,...tok]);path.push(aux.at(-1).E[0].l);
  aux.forEach(({u,v},i)=>{const e=aux[(i+1)%N].E;path.push(e[1].l,u.name,e[2].l,v.name,e[3].l);});
  check(new Set(path).size===path.length&&path.length===component.size);
  const S=new Set(all.map(v=>v.name)),L=new Set(G.flatMap(E=>E.filter(e=>e.u.z||e.v.z).map(e=>e.l)));
  let conflicts=0;
  for(let i=1;i<path.length;i++){const [u,v]=[path[i-1],path[i]];check(!(S.has(u)&&S.has(v)));if(S.has(u)||S.has(v))check(component.get(u)!==component.get(v));if(L.has(u)&&L.has(v)){check(pairs.some(a=>a[0]===u&&a[1]===v));conflicts++;}}
  check(conflicts===pairs.length);vertices+=path.length;
  for(const E of G){const num=new Map();for(const {u,v} of E)for(const w of [u,v])num.set(w,(num.get(w)??0)+1);for(const [,d]of num)check(d>=2&&d<=6);}
  function options(E){
   const U=[...new Set(E.flatMap(e=>[e.u,e.v]))];let target=0;U.forEach((u,i)=>{if(!u.z)target|=1<<i});
   const indices=E.map(e=>[U.indexOf(e.u),U.indexOf(e.v)]),set=new Set();
   function rec(i,f,out){
    if(i===E.length){orientations++;if(f===target)set.add(out);return;}
    const {u,v,occ}=E[i],ind=indices[i];
    rec(i+1,f^(1<<ind[0]),u.z&&!v.z&&occ>=0?out|(1<<occ):out);
    rec(i+1,f^(1<<ind[1]),v.z&&!u.z&&occ>=0?out|(1<<occ):out);
   }
   rec(0,0,0);return [...set];
  }
  const V=G.slice(0,n).map(options),C=G.slice(n,n+formula.length).map(options);
  function possible(i,forbidden){if(i===n)return C.every(list=>list.some(x=>!(x&forbidden)));return V[i].some(x=>possible(i+1,x|forbidden));}
  const ok=possible(0,0);let sat=false;
  for(let t=0;t<1<<n;t++)if(formula.every(cl=>cl.some(([x,sign])=>(t>>x&1)===sign)))sat=true;
  check(ok===sat);if(!ok)unsat++;replays++;
}
for(let it=0;it<84;it++){
 const n=3+R(4),count=2+R(5),uses=Array(n).fill(0),formula=[];
 for(let j=0;j<count;j++){const pool=[...uses.keys()].filter(i=>uses[i]<4);if(pool.length<3)break;const cl=[];for(let l=0;l<3;l++){const x=pool.splice(R(pool.length),1)[0];uses[x]++;cl.push([x,R(2)]);}formula.push(cl);}
 build(formula,n,true);
}
console.log({replays,unsat,vertices,orientations});
