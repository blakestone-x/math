// Exact 11-vertex connected 4-regular positive-graph classification.
// Input: Meringer GENREG shortcode file https://www.mathe2.uni-bayreuth.de/markus/REGGRAPHS/SCD/11_4_3.scd
const B64="AAIDBAUDBAUEBQYGBwgJCgsJCgsKCwsKBwcICQoLCQoLCgsLCwgJCggJCwoLCgsLCAYGBwgHCQoLCQoLCgsLDAkKCAkLCgsKCwsOCQoLCQoLCwsJBwYIBwkKCwkKCwoLCwwICQkKCwoLCgsLDAkKCAkLCgsKCwsOCQoLCQoLCwsKCAkHCAkKCwoLCgsLDgoJCwoLCgsLDwoLCQsKCwsNCgsKCwkKCwoLDAgJCggKCwsKCwsNCgsICgsJCgsLDwkKCwkKCwsSCgsKCwcGBwYHCAkICQoLCgsKCwsOCgkLCgsKCwsPCgsJCwoLCw0KCwoLCQoLCgsKCAYJCggJCwoLCgsLCwcICQoJCwoLCgsLDAkHCgsJCgsKCwsNCAkKCwoLCgsLDgoJCwoLCgsLDwoLCQsKCwsNCQoICwoLCgsLDwoLCQoLCwsNCgsKCwkKCwoLCwkKBwgJCwoLCgsLDgkICwoLCgsLDwoLCQoLCwsOCwgJCgsKCwsQCwkKCgsLDwkKCQoLCwsQCwkKCwoLDQkKCAkLCgsLCw4LCAkKCgsLCxELCgsKCxAKCwoLCgsPCQoLCQoLCwkICQoLBwgJCAoLCgsLEAoLCQoLCxIKCwoLDwoJCwkKCwsTCwoLEgoLCgsNCAkKCAoLCwoLBgYEBwgGBwgJCgkLCgsKCwsMCQcKCwkKCwoLCw0ICgkLCgsKCwsPCgsJCwoLCw0JCgoLCQoLCwsNCgsKCwkKCwoLCwkKCQoICQsKCwsLDgsICQoKCwsLDwkKCwkKCwsKCQoLCQoLCQoLCQoLBwUGBQcICQoICQsKCwoLCw4JCgsJCgsLCwkHCAcICQoJCwoLCgsLDAkICgkLCgsKCwsPCgsJCwoLCw0KCwgKCQsKCwsPCgsJCgsKCwgHBQcICQoLCQoJCgsLCwoICQcICgkLCgsKCwsNCQoICwoLCgsLDwoLCQoLCwsNCgsKCwkKCwoLDAkKCwgKCwoLCgsJBgcICQgKCQsKCwoLCw0KCwgKCQsKCwsKCAcJCAoJCwoLCgsLDwoLCQsKCwsNCQoICwoLCgsLDwoLCQoLCwsNCgsKCwkKCwoLCwgJBwoJCwoLCgsLDQkKCAoLCwoLCw8JCgsKCwsLDQoLCAkKCwoLCw8JCgsJCgsLEgoLCgsLCQoJCggJCwoLCwsOCwgJCgoLCwsRCwoLCgsQCgsKCwoLDwkKCwkKCwsJBwgGCQgKCgsJCwoLCw0JCgoLCQoLCwsNCgsKCwkKCwoLCwgJCAkKCgsLCgsLDQkKCwkKCgsLCxAKCwkKCwsSCgsKCwsJCgcICQsKCwoLCw4JCgsJCgsLCw8LCwkKCwoLDQgJCgkLCgsLCw8LCQoKCwsLEQsKCwoLEAoLCQoLCxMLCgsSCgsKCw0JCgsICwkKCwsTCwoLEAkLCQoLCwkICQgJBwoLCgsKCwoLDAoHCAkKCwsKCwsPCgkLCwoLCw8LCQoLCgsLEQsKCgsLEAoLCQoLCw4JCgkLCgsLCxAKCwkLCwsPCwkLCgsKCxAKCwkKCwsTCwoLDgoLCQsJCgsLEwsKCw0ICQoJCgsLCwsPCwgKCwoLCxAJCgsKCwsTCwoLDgoLCAkLCgsLEAkKCwsKCw0JCgsJCgsJCwsLCgsHCAkICgsKCwsQCgsJCgsLEgoLCgsPCggJCwoLCxELCQoLCxAJCwkKCwsTCwoLEgoLCgsOCgsICQkKCwsSCgsKCw0ICQoICQoLCwsSCwoLCxEKCwkLCxMLCgsOCgsICQoJCwsTCwoLBwcIBwgGCQoJCgkLCgsLCw8LCQoKCwsLCwcJCgkKCwsJCgsLCwkKCwkKCwkKCQsLCgkGBwoICQsKCwoLCw8KCwkLCgsLDwsLCQoKCwsOCgsLCQoLCgsMCAkICgoLCwoLCw4KCwoLCQoLCxIKCwoLDQoICwoLCQoLCw4JCgoLCQsLCw8LCAoLCgsLEQsKCgsLEAoLCQoLCxMLCgsSCgsKCw4KCwkKCQsLCxELCQsKCxIKCwoLEAoLCQsKCwwKCwoLCAoJCwoLCwcICggJCgsLCgsLDgkKCwsJCgsLEwsKCwwKCwgJCgoJCwsLEQsKCwoLDwoLCgkLCgsLCAkKCAkKCgsLCwsQCwoLCgsLDwoLCQsLCgsRCgsJCwsTCwoLDAoLCAoLCgsJCgsOCQoLCgsJCgsJCQoGBwgJCgkLCgsLCw8LCQoKCwsLEQsKCwoLEAoLCgsKCw0JCAoICwsKCwsQCQsKCwsLEAoLCQsLCw8LCAoLCgsLEQsKCgsLEAkKCgsLCxELCgsKCxAKCwkKCwsTCwoLEgoLCgsNCwgLCAkKCgsLEAkKCQoLCxMLCgsOCQsICQoLCgsRCgkKCwsTCwoLEgoLCgsQCQoJCgsLCwcICQcICgsLCgsLDwkKCwoLCwsQCwoKCwsLEQsKCwoLDwoLCwkKCwsTCwoLEgoLCgsOCQoLCQsKCwsRCgsKCwsNCwcICwkKCgsLDwkLCQoLCgsRCgkKCwsTCwoLEgoLCgsOCQoLCQoJCwsMCQsHCQsICgsKCxEKCQoLCw8KCwgJCgsLEwsKCxEJCQoLCw4ICgsICQsKCxIKCQsLEwsKCxEJCgkLCwUGBwgJBQYHCAkKCwoLCgsKCw0KCQsKCwkKCwsTCwoLDAoLCAkKCwoLCgsPCgkLCQoLCxMLCgsSCgsKCwsIBwkKCwoLCgsKCw0KCQoJCwoLCwsPCwkKCgsLCxELCgsKCxAKCwoLCgsMCgsHCQoLCgsKCw8KCQsJCwoLEgoLCgsOCQoICQoLCwsRCgsLCgsQCQoLCgsLCwoICwcLCQoJCgsLDgkLCAkKCgsLEgsKCgsRCgsKCgsJBgcIBgkKCwkKCgsLCxAKCwoLCgsNCgsJCgsKCwoLDwoJCwoLCgsMCAkKCQoKCwsLCw8KCwoLCwoLDQoLCQoKCwsKCwwJCgsJCgoLCgsLCwoGCAoLCQsKCwoLDAgJCwgLCQsKCgsNCgsICwkLCgoLCggKBwkLCQsICgsKCxEKCwoLCgQGBwgGBwgGCQoHCQoLCwkKCwsJCQYICgcJCwsKCQsKCw==";
const codec="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
const data=[];for(let i=0;i<B64.length;i+=4){
 let a=codec.indexOf(B64[i]),b=codec.indexOf(B64[i+1]),c=codec.indexOf(B64[i+2]),d=codec.indexOf(B64[i+3]);
 data.push((a<<2)|(b>>4));if(c>=0)data.push(((b&15)<<4)|(c>>2));if(d>=0)data.push(((c&3)<<6)|d);
}
const n=11,ALL=(1<<n)-1;
function assert(z,m){if(!z)throw Error(m);}
function pc(x){let s=0;while(x){x&=x-1;s++}return s}
function bits(x){let a=[];for(let i=0;i<n;i++)if(x>>i&1)a.push(i);return a}
function comps(g,m){let out=[];while(m){let q=m&-m,seen=0;while(q){let b=q&-q;q^=b;if(seen&b)continue;seen|=b;q|=g[31-Math.clz32(b)]&m&~seen}m&=~seen;out.push(seen)}return out}
const Gs=[];let prefix=[],ptr=0;
while(ptr<data.length){
 let c=data[ptr++];assert(c<=22&&c<=prefix.length&&ptr+22-c<=data.length,"shortcode prefix");
 prefix=prefix.slice(0,c).concat(data.slice(ptr,ptr+22-c));ptr+=22-c;
 let d=Array(n).fill(0),g=Array(n).fill(0),u=0;
 for(let vv of prefix){while(u<n&&d[u]===4)u++;let v=vv-1;assert(u<v&&v<n&&d[v]<4&&!(g[u]>>v&1),"shortcode edge");d[u]++;d[v]++;g[u]|=1<<v;g[v]|=1<<u}
 assert(d.every(x=>x===4)&&comps(g,ALL).length===1,"not connected regular");Gs.push(g);
}
assert(Gs.length===265,"GENREG graph count");
function indep(g,m){return bits(m).every(v=>!(g[v]&m))}
function iso(g,A,B,colors){let a=bits(A),b=bits(B);if(a.length!==b.length)return null;
 let map=Array(n).fill(-1),used=0,ord=a.map(v=>[v,b.filter(w=>colors[v]===colors[w]&&pc(g[v]&A)===pc(g[w]&B))]).sort((x,y)=>x[1].length-y[1].length);
 function rec(i){if(i===ord.length)return true;let[v,L]=ord[i];for(let w of L)if(!(used>>w&1)){let ok=true;for(let j=0;j<i;j++){let u=ord[j][0];if(((g[v]>>u)&1)!==((g[w]>>map[u])&1)){ok=false;break}}if(ok){map[v]=w;used|=1<<w;if(rec(i+1))return true;used^=1<<w;map[v]=-1}}return false}
 return rec(0)?map:null;
}
function pairing(g,mask,col){let cs=comps(g,mask),used=Array(cs.length).fill(false),maps=[];
 for(let i=0;i<cs.length;i++)if(!used[i]){let found=-1,m=null;for(let j=i+1;j<cs.length;j++)if(!used[j]){m=iso(g,cs[i],cs[j],col);if(m){found=j;break}}
 if(found<0)return null;used[i]=used[found]=true;maps.push(m)}
 return maps;
}
function stable(g){for(let I=0;I<=ALL;I++)if(pc(I)%2===1&&indep(g,I)){let maps=pairing(g,ALL^I,g.map(x=>x&I));if(maps){let phi=Array.from({length:n},(_,i)=>i),A=0,B=0;for(let m of maps)for(let i=0;i<n;i++)if(m[i]>=0){assert(phi[i]===i&&phi[m[i]]===m[i],"overlap");phi[i]=m[i];phi[m[i]]=i;A|=1<<i;B|=1<<m[i];}
 assert((A&B)===0&&(A|B|I)===ALL&&indep(g,I),"stable coverage");
 for(let i=0;i<n;i++){assert(phi[phi[i]]===i,"not involution");if(A>>i&1)assert(!(g[i]&B),"crossing");for(let j=0;j<n;j++)assert(((g[i]>>j)&1)===((g[phi[i]]>>phi[j])&1),"not automorphism");}
 return {I,phi,A,B};}}
 return null;
}
function refine(g,col){while(true){let p=new Map,nn=col.map((c,v)=>{let counts=Array(Math.max(...col)+1).fill(0);for(let w of bits(g[v]))counts[col[w]]++;let key=c+"|"+counts.join(",");if(!p.has(key))p.set(key,p.size);return p.get(key)});if(p.size===new Set(col).size)return nn;col=nn}}
function classifySeed(g,I){let col=g.map((_,v)=>(I>>v)&1),k,A,D,O,individualizations=[];
 while(true){col=refine(g,col);k=Math.max(...col)+1;A=Array(k).fill(0);col.forEach((c,v)=>A[c]|=1<<v);
 D=A.map(m=>A.map(z=>pc(g[bits(m)[0]]&z)));
 for(let a=0;a<k;a++)for(let b=a;b<k;b++){let e=pc(A[a])*D[a][b]/(a===b?2:1);if(e%2)return {type:"odd-block",a,b,e,individualizations};}
 O=A.reduce((s,m,a)=>s|(D[a].some(d=>d%2)?m:0),0);
 if(!pairing(g,O,col))return {type:"odd-colored-component",O,individualizations};
 // Only use a complete odd-cardinality anchor; enough for this dataset.
 let target=-1,anchor=-1;
 for(let a=0;a<k&&target<0;a++)if(pc(A[a])>1&&pc(A[a])%2===1)for(let b=0;b<k;b++)if(a!==b&&D[b][a]===pc(A[a])){target=a;anchor=b;break}
 if(target<0)break;
 individualizations.push({target:A[target],anchor:A[anchor]});let id=k;col=col.map(c=>c===target?id++:c);
 }
 if(pc(I)===4){
   assert(k===3&&A.includes(I)&&A.some(m=>pc(m)===6)&&A.some(m=>pc(m)===1),"unknown alpha4 pattern");
   let J=bits(A.find(m=>pc(m)===6)),B=bits(I),E=[],S=B.map(v=>J.map((w,i)=>g[v]>>w&1?i:-1).filter(x=>x>=0));
   for(let a=0;a<6;a++)for(let b=a+1;b<6;b++)if(g[J[a]]>>J[b]&1)E.push([a,b]);
   assert(E.length===6&&S.every(s=>s.length===3),"wrong tensor pattern");
   let ek=new Map(E.map((e,i)=>[e.join(","),i])),sk=new Map([...new Set(S.map(s=>s.join(",")))].map((s,i)=>[s,i]));
   let parityMasks=[];
   for(let z=0;z<6**6;z++){let x=[],q=z;for(let j=0;j<6;j++){x.push(q%6);q=(q/6)|0}let ep=0,sp=0,ok=true;
     for(let[a,b] of E){let e=ek.get([x[a],x[b]].sort((a,b)=>a-b).join(","));if(e===undefined){ok=false;break}ep^=1<<e}if(!ok)continue;
     for(let s of S){let e=sk.get(s.map(v=>x[v]).sort((a,b)=>a-b).join(","));if(e===undefined){ok=false;break}sp^=1<<e}if(ok)parityMasks.push(ep|(sp<<6));
   }
   assert(parityMasks.length>0,"identity absent");
   if(!parityMasks.includes(0)){let witness=-1,value=0;for(let m=0;m<(1<<(6+sk.size));m++){let s=parityMasks.reduce((a,v)=>a+(pc(m&v)%2?-1:1),0);if(s<0){witness=m;value=s;break}}
     assert(witness>=0,"sign average witness missing");return {type:"tensor-sign",E,S,signMask:witness,value,maps:parityMasks.length};
   }
   const candidates=[{W:[0,-2,-2,1],F:[1,-2,-1,1]},{W:[0,-2,-2,-1],F:[2,-1,1,1]}];
   for(let {W,F} of candidates){let v=0;for(let m=0;m<64;m++){let term=1;for(let[a,b]of E)term*=W[2*((m>>a)&1)+((m>>b)&1)];for(let s of S)term*=F[s.reduce((q,a)=>q+((m>>a)&1),0)];v+=term}
      if(v<0)return {type:"tensor-two-label",E,S,W,F,value:v};}
   throw Error("unsolved alpha4");
 }
 assert(pc(I)===5&&k===4,"unknown alpha5 pattern");
 // A: size4 internal matching; B: size4 independent in complement of seed; C singleton; D size2.
 let im=A.find(m=>pc(m)===4&&pc(g[bits(m)[0]]&m)===1),bm=A.find(m=>pc(m)===4&&pc(g[bits(m)[0]]&m)===0);
 assert(im&&bm&&im!==bm,"missing matching or independent class");
 let J=bits(im),B=bits(bm),D2=A.find(m=>pc(m)===2);assert(D2&&bits(D2).every(v=>(g[v]&bm)===bm),"missing D join");
 let E=[],S=J.map(v=>B.map((w,i)=>g[v]>>w&1?i:-1).filter(x=>x>=0));for(let a=0;a<4;a++)for(let b=a+1;b<4;b++)if(g[J[a]]>>J[b]&1)E.push([a,b]);
 assert(E.length===2&&S.every(s=>s.length===2),"wrong pair tensor shape");
 // Pair type = number of 1s (00,01,11); arbitrary symmetric 3x3 tensor on pair types.
 const Fcands=[{F:[0,0,1,0,-1,0,1,0,0],useD:false},{F:[0,1,0,1,0,-1,0,-1,0],useD:true}];
 for(let {F,useD} of Fcands){let v=0;for(let m=0;m<16;m++){if(useD&&pc(m)%2)continue;let z=1;for(let[a,b]of E){let u=S[a].reduce((s,j)=>s+((m>>j)&1),0),w=S[b].reduce((s,j)=>s+((m>>j)&1),0);z*=F[3*u+w]}v+=z}if(v<0)return {type:"pair-tensor",E,S,F,useD,value:v}}
 throw Error("unsolved alpha5");
}
let stableCases=[],rejects=[],counts={};
for(let id=0;id<Gs.length;id++){let g=Gs[id],s=stable(g);if(s){stableCases.push({id,...s});continue}
 let alpha=0,Is=[];for(let I=1;I<=ALL;I++)if(pc(I)>=alpha&&indep(g,I)){if(pc(I)>alpha){alpha=pc(I);Is=[]}Is.push(I)}
 for(let I of Is){let c=classifySeed(g,I);counts[c.type]=(counts[c.type]||0)+1;rejects.push({id,I,...c})}
}
assert(stableCases.length+new Set(rejects.map(x=>x.id)).size===265,"coverage");
console.log(JSON.stringify({graphs:Gs.length,stableCases,counts,rejectedGraphs:new Set(rejects.map(x=>x.id)).size,totalSeedCertificates:rejects.length,individualizationSeeds:rejects.filter(x=>x.individualizations&&x.individualizations.length),nontrivial:rejects.filter(x=>x.type.startsWith("tensor")||x.type==="pair-tensor"),rejects}));

