// Independent d=3 exact Sanyal obstruction diagnostic, no dependencies.
const V=[],E=new Set(),id=v=>V.push(v)-1,key=(a,b)=>[Math.min(a,b),Math.max(a,b)].join(",");
let S={};for(let i=0;i<3;i++)for(let g of [0,1<<i])S[[i,g]]=id({orbit:`s${i}`,lab:1<<i,g,fac:-1});
for(const T of [3,5,6])for(let i=0;i<3;i++)if(T&(1<<i))for(let g=0;g<8;g++)if((g&T)===g){let v=id({orbit:`p${T}-${i}`,lab:T,g,fac:-1});E.add(key(S[[i,g&(1<<i)]],v))}
for(let f=0;f<3;f++)for(let g=0;g<8;g++)id({orbit:`D${f}`,lab:7,g,fac:f});
const lookup=new Map(V.map((v,i)=>[`${v.orbit}/${v.g}`,i]));const act=(v,h)=>lookup.get(`${V[v].orbit}/${V[v].g^(h&V[v].lab)}`);
const F=[[],[],[]];for(let i=0;i<V.length;i++)F[0].push([i]);function face(a){let B=a.filter(i=>V[i].fac<0),D=a.filter(i=>V[i].fac>=0);return B.length<=2&&(B.length<2||E.has(key(...B)))&&new Set(D.map(i=>V[i].fac)).size===D.length}
for(let i=0;i<V.length;i++)for(let j=i+1;j<V.length;j++){if(face([i,j]))F[1].push([i,j]);for(let k=j+1;k<V.length;k++)if(face([i,j,k]))F[2].push([i,j,k])}
function rank(k){let lo=F[k-1],hi=F[k],ix=new Map(lo.map((a,i)=>[a.join(","),i])),piv=new Map();for(let a of hi){let x=0n;for(let j=0;j<a.length;j++)x^=1n<<BigInt(ix.get(a.filter((_,l)=>j!==l).join(",")));while(x){let p=x.toString(2).length-1;if(piv.has(p))x^=piv.get(p);else{piv.set(p,x);break}}}return piv.size}
let counts=F.map(a=>a.length),r1=rank(1),r2=rank(2),fixed=[];let checks=0;for(let h=0;h<8;h++){let c=[0,0,0];for(let k=0;k<3;k++)for(let a of F[k]){let b=a.map(v=>act(v,h));if(!face(b))throw Error("action");const set=a.every(v=>b.includes(v)),point=a.every((v,i)=>v===b[i]);if(set!==point)throw Error("inversion");if(set)c[k]++;checks++}fixed.push({h,c})}
console.log(JSON.stringify({counts,ranks:[r1,r2],betti:[counts[0]-r1-1,counts[1]-r1-r2,counts[2]-r2],fixed,checks}));