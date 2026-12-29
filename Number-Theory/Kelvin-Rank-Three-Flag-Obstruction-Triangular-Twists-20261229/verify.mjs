function group(a,b,c){
 const enc=(x,y,z)=>(x*b+y)*c+z,dec=g=>[Math.floor(g/(b*c)),Math.floor(g/c)%b,g%c],mod=(x,n)=>(x%n+n)%n;
 const sum=(x,y)=>{let p=dec(x),q=dec(y);return enc((p[0]+q[0])%a,(p[1]+q[1])%b,(p[2]+q[2])%c)};
 const neg=g=>{let x=dec(g);return enc(mod(-x[0],a),mod(-x[1],b),mod(-x[2],c))};
 function sums(seq){let S=new Set([0]);for(let g of seq){if(S.has(neg(g)))throw Error("nontrivial zero");let T=new Set(S);for(let h of S)T.add(sum(h,g));S=T}return S}
 return {enc,dec,sums,size:a*b*c};
}
let C=group(4,4,4);let example=[[1,0,0],[0,1,0],[0,0,1],[2,0,1],[0,2,1],[3,0,1],[0,3,1],[1,1,3]].map(t=>C.enc(...t));
let S=C.sums(example),holes=[];for(let g=0;g<C.size;g++)if(!S.has(g))holes.push(C.dec(g));if(JSON.stringify(holes)!=="[[0,3,0],[3,0,0]]")throw Error("C4 holes");
let state=72139;const rnd=n=>{state=(Math.imul(state,1664525)+1013904223)>>>0;return (state>>>16)%n};
let cases=[];
for(let [a,b,c] of [[2,2,2],[2,4,8],[4,4,8],[4,8,16]]){
 let G=group(a,b,c),evaluated=0,withHoles=0;
 for(let trial=0;trial<160;trial++){
   let U=Array.from({length:a-1},()=>rnd(c)),V=Array.from({length:b-1},()=>rnd(c)),T=Array.from({length:b-1},()=>rnd(a));
   if(trial%3===0)U.fill(rnd(c));
   let epsX=(U.every(u=>u===U[0])?U[0]:U.reduce((x,y)=>x+y,0))%2;
   let W=V.map((v,i)=>((v-epsX*T[i])%2+2)%2),epsY=(W.every(v=>v===W[0])?W[0]:W.reduce((x,y)=>x+y,0))%2;
   let seq=[...U.map(u=>G.enc(1,0,u)),...V.map((v,i)=>G.enc(T[i],1,v)),...(c>=4&&trial%5===0?[...Array(c-3).fill(G.enc(0,0,1)),G.enc(0,0,2)]:Array(c-2).fill(G.enc(0,0,1)))];let set=G.sums(seq);if(set.size<G.size)withHoles++;
   for(let g=0;g<G.size;g++)if(!set.has(g)){let [x,y,z]=G.dec(g);if((epsX*x+epsY*y+z)%2!==1)throw Error("parity failed");}evaluated++;
 }
 cases.push({a,b,c,evaluated,withHoles});
}
const result={C4_squarefree_omissions:holes,twisted_cases:cases,all_pass:true};
console.log(JSON.stringify(result,null,2));
