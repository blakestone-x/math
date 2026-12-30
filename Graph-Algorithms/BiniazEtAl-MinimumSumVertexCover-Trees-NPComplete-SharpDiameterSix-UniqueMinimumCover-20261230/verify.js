const assert=require('assert');
const F=A=>A.slice().sort((a,b)=>b-a).reduce((z,d,i)=>z+(i+1)*d,0);
let seed=979182;
function rand(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function profile(a,b,mask){const D=[a];for(let i=0;i<b.length;i++){if(mask>>i&1){D[0]++;D.push(b[i]);}else D.push(b[i]+1);}return D;}
let brute=0;
for(let k=0;k<400;k++){
 const t=1+rand(8),a=rand(7),b=[rand(7)];for(let i=1;i<t;i++)b.push(b[i-1]+rand(2));
 const outside=Array.from({length:rand(10)},()=>rand(15)),best=Math.min(F([...outside,...profile(a,b,0)]),F([...outside,...profile(a,b,(1<<t)-1)]));
 for(let mask=0;mask<1<<t;mask++){assert(F([...outside,...profile(a,b,mask)])>=best);brute++;}
}
console.log('PASS extreme star gadget all orientations:',brute);
function addH(H,d,count=1){for(let i=1;i<=d;i++)H[i]+=count;}
function FH(H){return H.reduce((z,x)=>z+x*(x+1)/2,0)}
function dot(A,B){return A.reduce((z,x,i)=>z+x*B[i],0)}
let xcases=0,choices=0;
for(let s of [3,6,9])for(let k=0;k<150;k++){
 const q=s/3,univ=Array.from({length:s},(_,i)=>i),p=e=>s+3+2*e,r=e=>p(e)+1,t=4*s;
 const subsets=[];for(let i=0;i<s;i++)for(let j=i+1;j<s;j++)for(let l=j+1;l<s;l++)subsets.push([i,j,l]);
 let M=1+rand(8),S=Array.from({length:M},()=>subsets[rand(subsets.length)]);
 let A=Array(t+3).fill(0),D=A.slice();for(let j=3;j<=t+2;j++)D[j]=j>=s+3&&j<=3*s+2?-1:1;
 assert.equal(dot(D,D),4*s);
 const ls=S.map(Si=>{let leaves=[];for(let e of univ){leaves.push(p(e)-1,Si.includes(e)?r(e)-1:p(e)-1,r(e)-1,r(e)-1);}return leaves;});
 for(let b of ls){addH(A,2);for(let x of b)addH(A,x+1);}
 let L=Math.max(...univ.map(e=>A[p(e)]-A[r(e)]));
 let stars=[];for(let e of univ){let c=L-(A[p(e)]-A[r(e)]);addH(A,p(e),c);stars.push([p(e),c]);}
 let dif=dot(A,D)+3*L+q*dot(D,D);if(dif>0){addH(A,4*s+1,dif);stars.push([4*s+1,dif]);}else if(dif<0){addH(A,3,-dif);stars.push([3,-dif]);}
 assert.equal(dot(A,D)+3*L,-q*dot(D,D));assert(univ.every(e=>A[p(e)]-A[r(e)]===L));
 assert(ls.every(b=>b.every(x=>x>=2))&&stars.every(([d,c])=>d>=2&&c>=0));
 const B=FH(A)-2*s*q*q+s,m=A.reduce((z,v)=>z+v,0),hub=4*s+5+M+stars.reduce((z,[j,c])=>z+c,0);
 let yes=false,found=false;
 for(let mask=0;mask<1<<M;mask++){
  let C=Array(s).fill(0),H=Array(t+3).fill(0),z=0;
  for(let [j,c] of stars)addH(H,j,c);
  for(let i=0;i<M;i++){
   let sel=(mask>>i&1)!==0;
   if(sel){z++;S[i].forEach(e=>C[e]++);}
   addH(H,sel?t+2:2);for(let b of ls[i])addH(H,b+(sel?0:1));
  }
  assert.equal(H.reduce((z,v)=>z+v,0),m);
  assert.equal(FH(H),FH(A)-2*s*q*q+2*s*(z-q)**2+C.reduce((z,v)=>z+v*v,0));
  let HH=Array(hub+1).fill(0);for(let i=1;i<H.length;i++)HH[i]=H[i];addH(HH,hub);
  assert.equal(FH(HH),FH(H)+m+hub);
  if(z===q&&C.every(v=>v===1))yes=true;
  if(FH(H)<=B)found=true;
  choices++;
 }
 assert.equal(yes,found);xcases++;
}
console.log('PASS X3C exact formula, threshold and hub shifts:',xcases,'cases;',choices,'switch assignments');
function prufer(n,code){
 let Q=[];for(let i=0;i<n-2;i++){Q.push(code%n);code=Math.floor(code/n);}
 let d=Array(n).fill(1);for(let v of Q)d[v]++;
 let E=[];for(let v of Q){let u=d.indexOf(1);E.push([u,v]);d[u]--;d[v]--;}
 let a=d.indexOf(1),b=d.lastIndexOf(1);E.push([a,b]);return E;
}
function bruteTree(n,E){let best=Infinity;for(let z=0;z<1<<E.length;z++){let a=Array(n).fill(0);E.forEach(([u,v],i)=>a[z>>i&1?u:v]++);best=Math.min(best,F(a));}return best;}
function diamCenters(n,E){let A=Array.from({length:n},()=>[]);for(let [u,v] of E){A[u].push(v);A[v].push(u);}
 let ecc=[];for(let i=0;i<n;i++){let d=Array(n).fill(-1);d[i]=0;let Q=[i];for(let u of Q)for(let v of A[u])if(d[v]<0){d[v]=d[u]+1;Q.push(v);}ecc.push(Math.max(...d));}
 let mn=Math.min(...ecc);return {diam:Math.max(...ecc),centers:ecc.map((d,i)=>d===mn?i:-1).filter(i=>i>=0),A};}
function side(A,u,other){let a=0,B=[];for(let v of A[u])if(v!==other){if(A[v].length===1)a++;else{assert(A[v].filter(x=>x!==u).every(x=>A[x].length===1));B.push(A[v].length-1);}}
 B.sort((a,b)=>a-b);return {a,B};}
function exactBoundary(n,E,C,A){let L=side(A,C[0],C[1]??-1),best=Infinity;
 if(C.length===1){for(let j=0;j<=L.B.length;j++)best=Math.min(best,F(profile(L.a,L.B,(1<<j)-1)));return best;}
 let R=side(A,C[1],C[0]);
 for(let o=0;o<2;o++)for(let i=0;i<=L.B.length;i++)for(let j=0;j<=R.B.length;j++)best=Math.min(best,F([...profile(L.a+o,L.B,(1<<i)-1),...profile(R.a+1-o,R.B,(1<<j)-1)]));
 return best;
}
let trees=0;
for(let n=3;n<=7;n++)for(let code=0;code<n**(n-2);code++){
 let E=prufer(n,code),{diam,centers,A}=diamCenters(n,E);if(diam<=5){assert.equal(exactBoundary(n,E,centers,A),bruteTree(n,E));trees++;}
}
console.log('PASS all labelled trees n=3..7, diameter <=5:',trees);
