function nfa(q, E,I,F){
 let adj=Array.from({length:q},()=>[[],[]]);for(let [i,x,j]of E)adj[i][x].push(j);
 let mask=a=>a.reduce((m,x)=>m|(1<<x),0),im=mask(I),fm=mask(F),seen=new Set([im]),que=[[im,""]];let rej=null;for(let k=0;k<que.length;k++){let [m,w]=que[k];if(!(m&fm)){rej=w;break}for(let x=0;x<2;x++){let z=0;for(let i=0;i<q;i++)if(m&(1<<i))for(let j of adj[i][x])z|=1<<j;if(!seen.has(z)){seen.add(z);que.push([z,w+x])}}}
 return rej
}
function transform(q,E,I,F){let s=q,t=q+1;let out=[...E,[s,1,t],[t,0,t],[t,1,t],...I.map(j=>[s,0,j])];let finals=[...F,s,t];let fw=new Set([s]),bw=new Set(finals);for(let k=0;k<q+2;k++)for(let [i,x,j]of out){if(fw.has(i))fw.add(j);if(bw.has(j))bw.add(i)}let alive=new Set([...fw].filter(x=>bw.has(x)));return {E:out.filter(([i,x,j])=>alive.has(i)&&alive.has(j)),I:[s],F:finals.filter(x=>alive.has(x)),A:q+2,V:q+2}}
function expand(g){let p=[...g.E,[g.A,0,g.A],[g.A,1,g.A],...g.I.map(j=>[g.A,2,j]),...g.F.map(i=>[i,2,g.A])];let E=[],v=g.V+1;for(let [i,x,j]of p){if(x===0)E.push([i,0,j]);else {E.push([i,1,v],[v,x===1?0:1,j]);v++}}return E}
function supports(E,w,j){let f=E.map((e,i)=>e[1]===+w[0]?[i]:[]);let b=E.map((e,i)=>e[1]===+w[w.length-1]?[i]:[]);for(let k=1;k<=j;k++){let fn=E.map(()=>[]);for(let l=0;l<E.length;l++)if(E[l][1]===+w[k]){let set=new Set;for(let h=0;h<E.length;h++)if(E[h][2]===E[l][0])for(let a of f[h])set.add(a);fn[l]=[...set]}f=fn}
for(let k=w.length-2;k>=j;k--){let bn=E.map(()=>[]);for(let l=0;l<E.length;l++)if(E[l][1]===+w[k]){let set=new Set;for(let h=0;h<E.length;h++)if(E[l][2]===E[h][0])for(let a of b[h])set.add(a);bn[l]=[...set]}b=bn}
let A=new Set,mid=E.map((e,l)=>{let a=new Set;for(let x of f[l])for(let y of b[l]){let k=x*E.length+y;a.add(k);A.add(k)}return a});return {size:A.size,one:mid.some(a=>a.size===A.size),two:mid.some((a,i)=>mid.slice(i+1).some(b=>new Set([...a,...b]).size===A.size))}}
let seed=18241,rnd=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed/4294967296};let check={univ:0,non:0,paths:0};const enc=s=>[...s].map(x=>x==="0"?"0":x==="1"?"10":"11").join("");
for(let t=0;t<120;t++){
 let q=(t<8)?1:2,E=[],I=[],F=[];for(let i=0;i<q;i++){if(rnd()<.7)I.push(i);if(rnd()<.7)F.push(i);for(let j=0;j<q;j++)for(let x=0;x<2;x++)if(rnd()<.55)E.push([i,x,j])}
 if(!I.length)I.push(0);let rej=nfa(q,E,I,F);let g=transform(q,E,I,F),K=expand(g);
 if(rej!==null){check.non++;let w="0"+rej,V="0"+enc("##"+w+"#"),J=5;let s=supports(K,V,J);if(!s.size||!s.one)throw Error("bad nonuniversality witness "+JSON.stringify({q,E,I,F,rej,V,J,s}));for(let L=3;L<Math.min(w.length,7);L++)for(let i=0;i<2**L;i++)for(let j=1;j<L-1;j++){let a=supports(K,i.toString(2).padStart(L,"0"),j);check.paths++;if(a.size&&a.one)throw Error("short depth")}
 }else {check.univ++;let V="0"+enc("0#0#0"),J=4;let s=supports(K,V,J);if(!s.size||s.one||!s.two)throw Error("bad universal witness "+JSON.stringify({V,J,s}));for(let L=3;L<=6;L++)for(let i=0;i<2**L;i++)for(let j=1;j<L-1;j++){let a=supports(K,i.toString(2).padStart(L,"0"),j);check.paths++;if(!a.size||a.one)throw Error("bad universal short")}}
}
console.log(check);