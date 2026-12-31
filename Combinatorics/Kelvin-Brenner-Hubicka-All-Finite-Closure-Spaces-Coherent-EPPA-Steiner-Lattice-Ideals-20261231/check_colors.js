'use strict';
const A=(x,m)=>{if(!x)throw Error(m)};
const bits=x=>[0,1].filter(i=>x&(1<<i));const subset=(u,v)=>(u&v)===u;
function* perms(a){if(!a.length){yield[];return}for(let i=0;i<a.length;i++)for(let b of perms(a.slice(0,i).concat(a.slice(i+1))))yield[a[i],...b]}
let colorings=0,partialMaps=0,admissibleTests=0,coherencePairs=0,pointChecks=0,byMod={};
for(let q=2;q<=4;q++){
 const mod=x=>(x%q+q)%q;let J=[];
 for(let i=0;i<2;i++)for(let a=0;a<q;a++)for(let b=0;b<q;b++)J.push({i,v:[a,b]});
 let idx=(i,v)=>i*q*q+v[0]*q+v[1];
 let supports=[[],...J.map((_,i)=>[i])];for(let i=0;i<q*q;i++)for(let j=q*q;j<2*q*q;j++)supports.push([i,j]);
 for(let c0=0;c0<q;c0++)for(let c1=0;c1<q;c1++)for(let c2=0;c2<q;c2++)for(let c3=0;c3<q;c3++){
  colorings++;byMod[q]=(byMod[q]||0)+1;let c=[c0,c1,c2,c3];
  const color=S=>{let T=S.reduce((u,i)=>u|(1<<J[i].i),0);return mod(c[T]+S.reduce((u,i)=>u+J[i].v[T===3?1:0],0))};
  const tau=(z,P,sign)=>{let {i,v}=z;v=v.slice();for(let T=1;T<=3;T++)if((T&(1<<i))&&!subset(T,P)&&i===bits(T&~P)[0])v[T===3?1:0]=mod(v[T===3?1:0]+sign*c[T]);return {i,v}};
  let maps=[];
  for(let D=0;D<4;D++)for(let E=0;E<4;E++){let di=bits(D),ei=bits(E);if(di.length!==ei.length)continue;for(let pe of perms(ei)){
   let f=[-1,-1];di.forEach((i,j)=>f[i]=pe[j]);let im=T=>bits(T).reduce((z,i)=>z|(1<<f[i]),0);
   if(![0,1,2,3].filter(T=>subset(T,D)).every(T=>c[T]===c[im(T)]))continue;
   partialMaps++;let sig=f.slice(),dc=bits(3^D),ec=bits(3^E);dc.forEach((i,j)=>sig[i]=ec[j]);let map=J.map(z=>{let t=tau(z,D,1),w=tau({i:sig[t.i],v:t.v},E,-1);return idx(w.i,w.v)});
   A(new Set(map).size===J.length,'not permutation');for(let i of di)A(map[idx(i,[0,0])]===idx(f[i],[0,0]),'not extend');
   for(let S of supports){A(color(S)===color(S.map(i=>map[i])),'not color preserving');admissibleTests++}
   maps.push({D,E,f,map});
  }}
  let keys=new Map(maps.map(z=>[z.D+';'+z.E+';'+z.f.join(','),z]));
  for(let h of maps)for(let g of maps){if(h.E!==g.D)continue;let f=h.f.map(i=>i<0?-1:g.f[i]),z=keys.get(h.D+';'+g.E+';'+f.join(','));A(z,'composition missing');coherencePairs++;for(let i=0;i<J.length;i++){A(z.map[i]===g.map[h.map[i]],'not coherent');pointChecks++}}
 }
}
console.log(JSON.stringify({colorings,byMod,partialMaps,admissibleTests,coherencePairs,pointChecks,pass:true}));

