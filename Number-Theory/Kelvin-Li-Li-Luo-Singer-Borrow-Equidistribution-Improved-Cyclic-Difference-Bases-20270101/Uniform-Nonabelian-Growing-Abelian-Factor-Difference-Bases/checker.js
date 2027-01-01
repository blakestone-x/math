// Exact finite diagnostics for the multiplicative fibre identities only.
// No empirical validation of the asymptotic statement is implied.
"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)};
const mod=(a,p)=>((a%p)+p)%p;
function H(p){
 const el=[];for(let a=0;a<p;a++)for(let b=0;b<p;b++)for(let c=0;c<p;c++)el.push([a,b,c]);
 const idx=([a,b,c])=>(a*p+b)*p+c;
 return {name:"Heisenberg_"+p,el,idx, mul:(x,y)=>idx([mod(x[0]+y[0],p),mod(x[1]+y[1],p),mod(x[2]+y[2]+x[0]*y[1],p)]),
 inv:x=>idx([mod(-x[0],p),mod(-x[1],p),mod(-x[2]+x[0]*x[1],p)]), pi:x=>x[0], q:p, qmul:(a,b)=>mod(a+b,p), qinv:a=>mod(-a,p), T:u=>idx([u,0,mod(u*u,p)])};
}
function M(p){
 const p2=p*p,el=[];for(let a=0;a<p2;a++)for(let b=0;b<p;b++)el.push([a,b]);
 const idx=([a,b])=>a*p+b, act=b=>mod(1+p*b,p2);
 return {name:"Nonsplit_"+p,el,idx,mul:(x,y)=>idx([mod(x[0]+act(x[1])*y[0],p2),mod(x[1]+y[1],p)]),
 inv:x=>idx([mod(-act(-x[1])*x[0],p2),mod(-x[1],p)]),pi:x=>mod(x[0],p),q:p,qmul:(a,b)=>mod(a+b,p),qinv:a=>mod(-a,p),T:u=>idx([mod(u+p*mod(u*u,p),p2),mod(u,p)])};
}
let pairs=0,fibreChecks=0,shiftChecks=0,invChecks=0,cycleChecks=0,groupCount=0,crossChecks=0,nonsplitChecks=0;
for(const p of [3,5,7])for(const G of [H(p),M(p)]){
 groupCount++; const n=G.el.length;
 const mul=(a,b)=>G.mul(G.el[a],G.el[b]), inv=a=>G.inv(G.el[a]), pi=a=>G.pi(G.el[a]), diff=(a,b)=>mul(a,inv(b));
 const W=G.el.map((_,i)=>i).filter(i=>pi(i)===0);
 if(G.name.startsWith('Nonsplit'))for(let x=0;x<n;x++)if(pi(x)!==0){let xp=0;for(let j=0;j<p;j++)xp=mul(xp,x);assert(xp!==0,'nonsplit quotient');nonsplitChecks++;}
 for(let x=0;x<n;x++){assert(mul(x,inv(x))===0 && mul(inv(x),x)===0,"inverse");invChecks++;}
 for(let x=0;x<n;x++)for(let y=0;y<n;y++){assert(pi(mul(x,y))===G.qmul(pi(x),pi(y)),"projection");pairs++;}
 // Nonhomomorphic sections; exact arbitrary child subset counts.
 const fixtures=[];
 for(let seed=0;seed<8;seed++){
   const A=W.filter((_,i)=>mod((i+1)*(seed+2)+i*i,11)<5);
   const B=W.filter((_,i)=>mod((i+3)*(seed+4)+2*i*i,13)<6);
   fixtures.push([A,B]);
 }
 const counts=(A,B)=>{const C=new Int32Array(n);for(const a of A)for(const b of B)C[diff(a,b)]++;return C;};
 for(const [A,B] of fixtures){
   const base=counts(A,B);
   for(let u=0;u<G.q;u++)for(let v=0;v<G.q;v++){
     const a=G.T(u),b=G.T(v);
     const actual=counts(A.map(x=>mul(a,x)),B.map(y=>mul(b,y)));
     for(let z=0;z<n;z++){
       const expect=pi(z)===G.qmul(u,G.qinv(v))?base[mul(mul(inv(a),z),b)]:0;
       assert(actual[z]===expect,"fibre count");fibreChecks++;
     }
   }
 }
 // Two complementary kernel subgroups give an exact external pair; lift by full quotient.
 const A=W.filter(x=>G.name.startsWith("Heisenberg")?G.el[x][2]===0:G.el[x][1]===0);
 const B=W.filter(x=>G.name.startsWith("Heisenberg")?G.el[x][1]===0:G.el[x][0]===0);
 const Da=[],Db=[];for(let u=0;u<G.q;u++){for(const x of A)Da.push(mul(G.T(u),x));for(const x of B)Db.push(mul(G.T(u),x));}
 let external=counts(Da,Db);for(const c of external){assert(c>=1,"external coverage");crossChecks++;}
 // All independent left shifts preserve exact count up to left/right target change.
 for(let a=0;a<n;a+=Math.max(1,Math.floor(n/17)))for(let b=0;b<n;b+=Math.max(1,Math.floor(n/19))){
    const c=counts(Da.map(x=>mul(a,x)),Db.map(y=>mul(b,y)));
    for(let z=0;z<n;z++){assert(c[z]===external[mul(mul(inv(a),z),b)],"left shifts");shiftChecks++;}
 }
 // Permutation edge cycle identity for every z and x, including loops.
 for(let z=0;z<n;z++){let seen=new Set();for(let x=0;x<n;x++){const y=mul(inv(z),x);assert(diff(x,y)===z,"row relation");seen.add(y);cycleChecks++;}assert(seen.size===n,"row bijective");}
}
console.log(JSON.stringify({groupCount,invChecks,pairs,fibreChecks,crossChecks,shiftChecks,cycleChecks,nonsplitChecks,status:"PASS"}));
