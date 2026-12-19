"use strict";
const A=[[-4n,4n,6n],[8n,2n,-2n],[2n,4n,-4n]];
const table=[
 [[1,-1,0,5,[4]],[-1,1,1,5,[1]]],
 [[-1,0,0,1,[]]],
 [[-1,1,-1,1,[]]],
 [[-1,0,-1,1,[]]],
 [[-3,-1,0,17,[10]],[-1,0,-3,17,[7]]],
 [[-1,0,2,1,[]]],
 [[-1,-1,-2,3,[1,2]],[0,-1,-3,3,[0]]],
 [[-1,0,-2,5,[1]],[-3,0,-1,5,[3]]],
 [[1,1,-3,7,[3]],[0,-5,-1,7,[1]]],
 [[0,-1,0,3,[0]],[-1,-1,-2,3,[1,2]]],
];
const abs=x=>x<0n?-x:x;
const gcd=(a,b)=>b===0n?abs(a):gcd(b,a%b);
const add=(p,q)=>Array.from({length:Math.max(p.length,q.length)},(_,i)=>(p[i]??0n)+(q[i]??0n));
const sc=(p,k)=>p.map(x=>x*k);
const sub=(p,q)=>add(p,sc(q,-1n));
const mul=(p,q)=>{const r=Array(p.length+q.length-1).fill(0n);p.forEach((x,i)=>q.forEach((y,j)=>r[i+j]+=x*y));return r;};
const ev=(p,x)=>p.reduceRight((s,a)=>s*x+a,0n);
const dot=(a,b)=>a.reduce((t,x,i)=>add(t,sc(x,b[i])),[0n]);
const det=M=>M.length===0?1n:M[0].reduce((s,v,j)=>s+BigInt((-1)**j)*v*det(M.slice(1).map(r=>r.filter((_,k)=>k!==j))),0n);
const det3=M=>M[0].reduce((s,v,j)=>add(s,sc(mul(v,sub(mul(M[1][(j+1)%3],M[2][(j+2)%3]),mul(M[1][(j+2)%3],M[2][(j+1)%3]))),1n)),[0n]);
const assert=(v,m)=>{if(!v)throw Error(m);};
const sgn=x=>x<0n?-1n:x>0n?1n:0n;
const satResidues=(v,p)=>Array.from({length:Number(p)},(_,m)=>BigInt(m)).filter(m=>v.every(u=>ev(u,m)%p===0n)).map(Number);
function factors(n){let f=[];for(let p=2n;p*p<=n;p++){if(n%p!==0n)continue;f.push(p);while(n%p===0n)n/=p;}if(n>1n)f.push(n);return f;}
const Z=[];
for(let a=-1n;a<=1n;a++)for(let b=-1n;b<=1n;b++)for(let c=-1n;c<=1n;c++){const z=[a,b,c];if((z.find(v=>v!==0n)??0n)>0n)Z.push(z);}
const vertices=[[1n,0n,0n],[0n,1n,0n],[1n,-1n,0n],[0n,0n,1n]];
const invNumer=A[0].map((_,j)=>A.map((_,i)=>BigInt((-1)**(i+j))*det(A.filter((_,k)=>k!==i).map(row=>row.filter((_,k)=>k!==j)))));
const invMax=invNumer.reduce((M,row)=>vertices.reduce((q,v)=>{const x=abs(dot(row.map(x=>[x]),v)[0]);return x>q?x:q;},M),0n);
assert(det(A)===280n&&invMax===40n,"inverse bound 1/7");

const gcdnum=(a,b)=>b===0?Math.abs(a):gcdnum(b,a%b);
const MAX=[18,18,46,94,170,252,336,448,590,730];
const all=[];
for(let ri=0;ri<10;ri++){
 const cand=[];
 for(let xi=-20;xi<=26;xi++)for(let yi=-15;yi<=15;yi++)for(let fi=-60;fi<=60;fi++){
 if((xi+yi)%2)continue;
 const [r,x,y,f,j,k]=[ri,xi,yi,fi,(yi+xi)/2,(yi-xi)/2].map(BigInt),G=2n*f+3n*x;
 const twice=2n*(16n*r*r+18n*r+4n)+3n*G*G-(10n+12n*r)*G+5n*x*x-8n*(r+1n)*x+8n*y*y+2n*y;
 assert(twice%2n===0n,"linear coefficient parity");
 if(twice>2n*BigInt(MAX[ri]))continue;
 const E=[[-f-2n*j+2n*k+r+1n,-f-4n*j+3n*k+3n*r+1n,k+r],[j-k,f+3n*j-3n*k-2n*r-1n,f],[-j+k+r,j,k]];
 const M=E.map((row,i)=>row.map((c,l)=>[c,A[i][l]]));
 const cross=M.map((_,i)=>sub(mul(M[(i+1)%3][1],M[(i+2)%3][2]),mul(M[(i+2)%3][1],M[(i+1)%3][2])));
 const D=det3(M);assert(D[1]===twice/2n,"linear formula");
 const [u,v,w]=cross, Q=[u,v,add(D,w),D];
 const leading=p=>p.reduceRight((a,v)=>a||v,0n);
 const [p1,p2]=leading(sub(v,u))>0n?[u,v]:[v,u];
 if(![p1,sub(p2,p1),sub(Q[2],p2),sc(w,-1n)].every(p=>leading(p)>0n))continue;
 const relation=[...M,M[2].map((p,j)=>sub(sc(p,-1n),[j===0?1n:0n])),M[0].map((p,j)=>sub(sc(add(p,M[1][j]),-1n),[j===0?-1n:0n]))];
 let short=false;
 for(const z of Z){const coord=relation.map(row=>dot(row,z)),o=coord.reduce((p,q)=>leading(q)>0n?add(p,q):p,[0n,0n]);
 if(leading(sub(o,[r,10n]))<0n){short=true;break;}}
 if(short)continue;
 let g=0n;
 for(let i=0;i<3;i++)for(let j=i+1;j<3;j++){const [c,b,a]=cross[i], [C,B,A]=cross[j];g=gcd(g,det([[a,b,c,0n],[0n,a,b,c],[A,B,C,0n],[0n,A,B,C]]));}
 if(g===0n){const [b,a,d]=cross[0];assert(d===0n&&a!==0n&&cross.every(p=>p.reduce((s,v,i)=>s+v*(-b)**BigInt(i)*a**BigInt(2-i),0n)===0n),"no common linear factor");continue;}
 const bad=factors(g).map(p=>[Number(p),satResidues(cross,p)]).filter(p=>p[1].length);
 if(bad.some(([p,S])=>S.length===p))continue;
 cand.push({f:fi,j:Number(j),k:Number(k),C:Number(D[1]),D:Number(D[0]),bad});
 }
 cand.sort((a,b)=>a.C-b.C||a.D-b.D);
 all.push(cand);
 const primes=[...new Set(cand.flatMap(c=>c.bad.map(z=>z[0])))];
 const mod=primes.reduce((s,p)=>s*p,1);const winners=new Map();
 for(let m=0;m<mod;m++){
 const w=cand.findIndex(c=>c.bad.every(([p,S])=>!S.includes(m%p)));
 assert(w>=0,"uncovered modulus");
 winners.set(w,(winners.get(w)??0)+1);
 }
 console.log(JSON.stringify({r:ri,n:cand.length,mod,winning:[...winners].sort((a,b)=>a[0]-b[0]).map(([i,count])=>({...cand[i],count}))}));
}
const P=62790;
const coeffs=Array.from({length:P},(_,H)=>{
 const r=H%10,m=(H-r)/10;
 const {C,D}=all[r].find(c=>c.bad.every(([p,S])=>!S.includes(m%p)));
 return [5*C-42*r*r-24*r,56*r*r*r+24*r*r-10*C*r+100*D].join(",");
});
for(let d=1;d<P;d++)if(P%d===0)
 assert(coeffs.some((c,H)=>c!==coeffs[(H+d)%P]),"smaller quasiperiod");
console.log("Exact least quasiperiod of the canonical minima: "+P);
const records=[];
const testedFamilies=new Set();
for(let m=0;m<=100;m++)for(let r=0;r<10;r++){
 const H=BigInt(10*m+r);if(H<=1)continue;
 const F=all[r].find(c=>c.bad.every(([p,S])=>!S.includes(m%p)));
 const [f,j,k,R]=[F.f,F.j,F.k,r].map(BigInt);
 const E=[[-f-2n*j+2n*k+R+1n,-f-4n*j+3n*k+3n*R+1n,k+R],[j-k,f+3n*j-3n*k-2n*R-1n,f],[-j+k+R,j,k]];
 const key=[r,f,j,k].join(",");
 if(!testedFamilies.has(key)){
    testedFamilies.add(key);
    const P=E.map((row,i)=>row.map((b,j)=>[b,A[i][j]]));
    const D=det3(P);
    const cross=P.map((_,i)=>sub(mul(P[(i+1)%3][1],P[(i+2)%3][2]),mul(P[(i+2)%3][1],P[(i+1)%3][2])));
    const [p,q,t]=cross;
    const good=p=>{let q=[0n];for(let i=p.length-1;i>=0;i--)q=add(mul(q,[100n,1n]),[p[i]]);return q[0]>0n&&q.every(x=>x>=0n);};
    const smallest=good(sub(q,p))?p:q, larger=smallest===p?q:p;
    assert([smallest,sub(larger,smallest),sub(add(D,t),larger),sc(t,-1n)].every(good),"tail order");
    const rel=[...P,P[2].map((p,j)=>add(sc(p,-1n),[j===0?-1n:0n])),P[0].map((p,j)=>add(sc(add(p,P[1][j]),-1n),[j===0?1n:0n]))];
    let eq=0;
    for(const z of Z){
      const term=rel.map(row=>dot(row,z));
      const sum=term.reduce((s,p)=>{
        if(!p[1])return p[0]>0n?add(s,p):s;
        assert(sgn(p[1])===sgn(ev(p,100n)),"tail sign");return p[1]>0n?add(s,p):s;
      },[0n,0n]);
      assert(sum[1]>=10n&&ev(sub(sum,[R,10n]),100n)>=0n,"tail collision");
      if(sum[0]===R&&sum[1]===10n)eq++;
    }
    assert(eq>=6,"tail contact equality");
    const pert2=rel.flat().reduce((s,u)=>s+abs(u[0]),0n);
    assert(1400n-pert2>=1000n+R,"tail inverse check");
 }
 const U=E.map((row,i)=>row.map((v,k)=>v+BigInt(m)*A[i][k]));
 const c=U.map((_,i)=>U[(i+1)%3][1]*U[(i+2)%3][2]-U[(i+1)%3][2]*U[(i+2)%3][1]);
 const D=det(U), marks=[0n,c[0],c[1],D+c[2],D].sort((a,b)=>a<b?-1:a>b?1:0);
 let fail="",tested=0;
 if(D<=0n||marks[0]!==0n||marks[4]!==D||marks.some((v,j)=>j&&v===marks[j-1]))fail="ordering";
 else if(gcd(c[0],gcd(c[1],c[2]))!==1n)fail="rank";
 else {
  const adj=U[0].map((_,j)=>U.map((_,i)=>BigInt((-1)**(i+j))*det(U.filter((_,k)=>k!==i).map(row=>row.filter((_,k)=>k!==j)))));
  const ext=adj.map(row=>row.reduce((a,x)=>a+abs(x),0n)*H/D);
  for(let a=-ext[0];a<=ext[0];a++)for(let b=-ext[1];b<=ext[1];b++)for(let c=-ext[2];c<=ext[2];c++){
   const z=[a,b,c];if((z.find(x=>x!==0n)??0n)<=0n)continue;tested++;
   const [x,y,w]=U.map(row=>row.reduce((s,p,i)=>s+p*z[i],0n));
   const q=[x,y,w,-w-a,-x-y+a].reduce((s,p)=>s+(p>0n?p:0n),0n);
   if(q<H)fail="collision "+z.join(",")+" at "+q;
  }
 }
 records.push({m,r,H:Number(H),F,D:Number(D),tested,marks:marks.map(Number),fail});
}

assert(testedFamilies.size===15,"expected 15 winning branch polynomials");
assert(records.filter(r=>r.fail).map(r=>r.H).join(",")==="4,5,8,14,15","unexpected finite failures");
console.log(JSON.stringify({cases:records.length,families:testedFamilies.size,totalVectors:records.reduce((s,r)=>s+r.tested,0),fail:records.filter(r=>r.fail).map(({H,fail})=>[H,fail])}));
