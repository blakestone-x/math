'use strict';
// Exact necessary coarsest grid screen for the split dyadic Eisenstein case.
const assert=require('node:assert/strict');

const prod=[[0,0,0,0],[0,1,2,3],[0,2,3,1],[0,3,1,2]]; // 2^2=3, 2*3=1.
const pairs=[],components=[null,[],[],[]];
for(let a=0;a<16;++a)for(let b=0;b<a;++b){let p=prod[(a/4|0)^(b/4|0)][(a%4)^(b%4)];if(p)pairs.push([a,b,p]);}
for(let p=1;p<=3;++p){let used=0;for(let i=0;i<16;++i)if(!(used>>i&1)){let X=[i];for(let j=0;j<16;++j)if(prod[(i/4|0)^(j/4|0)][(i%4)^(j%4)]===p)X.push(j);for(let j of X)used|=1<<j;components[p].push(X);}}
const ch=n=>n*(n-1)/2, cap=[1,3,4,7,9,11,12,13,17];
let R=Array.from({length:18},()=>[]);for(let s=0;s<=17;s++)for(let a=0;a<=s;a++)for(let b=0;b<=s-a;b++)for(let c=0;c<=s-a-b;c++)R[s].push([a,b,c,s-a-b-c]);
const valid=Array.from({length:137},()=>Array.from({length:18},()=>[]));
for(let e=0;e<=136;e++)for(let m=5;m<18;m++)for(let k=0;k<=7;k++)for(let d=0;d<=1;d++){
 if(k+d>=8||m>cap[k+d]||e<18*k+4*d||e>18*k+6+4*d)continue;
 valid[e][m].push([k,d]);
}
let seen=0,caps=0,good=0;
const cases={},shapes={},EX={},survivors=[],x=[],cs=[0,0,0,0];
function go(i,ss,sq){
 if(i===4){
  if(!cs[1]&&!cs[2]&&!cs[3])return;
  // lexicographic maximum column-sum tuple modulo even permutations.
  if(!(cs[0]>=cs[1]&&cs[1]>=cs[2]&&cs[2]>=cs[3])&&!(cs[0]>cs[1]&&cs[1]>cs[3]&&cs[3]>cs[2]))return;
  seen++;
  const E=ss.reduce((s,a)=>s+ch(a),0)+cs.reduce((s,a)=>s+ch(a),0)-sq;
  let bound=valid[E][Math.max(ss[0],cs[0],cs[1],cs[2],cs[3])];if(!bound.length)return;
  caps++;const es=[0,0,0,0],lo=[0,0,0,0],mono=[true,true,true,true];
  for(let [i,j,r] of pairs){let a=x[i],b=x[j];if(!a||!b)continue;
   es[r]+=a*b;
   let m=Math.min(a,b),M=Math.max(a,b);
   lo[r]=Math.max(lo[r],m>=4&&M>=5||m>=2&&M>=9?3:m>=2&&M>=3?2:1);
  }
  for(let r=1;r<=3;r++)for(let g of components[r]){let z=g.map(i=>x[i]).filter(v=>v);
   if(z.length>=3||(z.length===2&&Math.min(...z)>=2))mono[r]=false;
  }
  for(let [k,d] of bound){
   let out=new Set;
   for(let r=d?0:1;r<=(d?0:3);r++){
    let l=[0,0,0,0],u=[0,0,0,0],ok=true;
    for(let j=1;j<=3;j++){
     if(!es[j]){if(j===r){ok=false;break;}continue;}
     l[j]=j===r?Math.max(lo[j]-1,es[j]>=4&&es[j]<=10&&mono[j]?0:1):Math.max(2,lo[j]);
     u[j]=(es[j]-(j===r?4:0))/18|0;
     if(u[j]<l[j]){ok=false;break;}
    }
    if(ok&&l.reduce((a,b)=>a+b,0)<=7-k&&u.reduce((a,b)=>a+b,0)>=7-k)out.add(r);
   }
   if(!out.size)continue;
   good++;
   survivors.push({x:x.slice(),E,es:es.slice(),ss,cs:cs.slice(),k,d,out:[...out]});
   let key=k+','+d+','+es.filter(Boolean).length;
   cases[key]=(cases[key]||0)+1;
   let shape=ss.join('.')+'|'+cs.slice().sort((a,b)=>b-a).join('.')+'|'+E+'|'+es.slice(1).sort((a,b)=>a-b).join('.');
   shapes[key]??={};shapes[key][shape]=(shapes[key][shape]||0)+1;
   EX[key]??={x:x.slice(),es,E,ss,cs:cs.slice(),out:[...out]};
  }
  return;
 }
 for(let rr of R[ss[i]]){
  let a=rr[0],b=rr[1],c=rr[2],d=rr[3];
  cs[0]+=a;cs[1]+=b;cs[2]+=c;cs[3]+=d;x.push(a,b,c,d);
  go(i+1,ss,sq+ch(a)+ch(b)+ch(c)+ch(d));
  x.length-=4;cs[0]-=a;cs[1]-=b;cs[2]-=c;cs[3]-=d;
 }
}
function part(rem,max,P){
 if(P.length===4){if(rem===0&&P[1]>0)go(0,P,0);return;}
 for(let n=Math.min(rem,max);n>=0;--n){if(rem-n>n*(3-P.length))break;part(rem-n,n,[...P,n]);}
}
part(17,13,[]);


assert.equal(seen,3561184);
assert.equal(caps,1786686);
assert.equal(good,34);
assert.deepEqual(cases,{'6,0,1':3,'5,0,1':13,'4,1,1':8,'4,0,2':3,'4,0,1':1,'3,1,1':1,'2,1,1':5});
const unresolved=[];
for(let z of survivors){
 const {k,d,es,x,ss,cs,out}=z,nr=es.filter(Boolean).length,M=Math.max(...ss,...cs);
 const weights=x.filter(Boolean).sort((a,b)=>b-a),E=es.slice(1).sort((a,b)=>a-b);
 if(k===6&&d===0){assert.equal(M,12);continue;}
 if(k===4&&d===0&&nr===2){
   assert.deepEqual(weights,[8,7,1,1]);
   assert.deepEqual(E,[0,8,56]);
   // Verify the 8-root-pair residue is one star of sizes 8×1 and
   // the 56-root-pair residue is the complete pair of sizes 8×7.
   let D=0,F=0;
   for(let [i,j,p] of pairs){
    if(!x[i]||!x[j])continue;
    if(p===out[0]){
       assert([x[i],x[j]].sort((a,b)=>a-b).join(',')==='1,8');D++;
    }else{
       assert([x[i],x[j]].sort((a,b)=>a-b).join(',')==='7,8');F++;
    }
   }
   assert.equal(D,1);assert.equal(F,1);continue;
 }
 if(k===4&&d===0&&nr===1){
   assert.deepEqual(weights,[8,8,1]);
   assert.deepEqual(ss,[9,8,0,0]);
   assert.deepEqual(cs.slice().sort((a,b)=>b-a),[9,8,0,0]);
   assert.equal(z.E,72);continue;
 }
 if(k===3&&d===1){
   assert.deepEqual(weights,[9,8]);
   assert.deepEqual(ss,[9,8,0,0]);
   assert.deepEqual(cs.slice().sort((a,b)=>b-a),[9,8,0,0]);
   continue;
 }
 if(k===2&&d===1){
   assert(weights[0]===7||weights.join(',')==='6,6,5');
   assert.equal(z.E,weights.reduce((s,v)=>s+ch(v),0)); // no shared row or column
   continue;
 }
 assert((k===5&&d===0)||(k===4&&d===1));
 assert.equal(nr,1);
 assert(ss[0]>0&&ss[1]>0&&!ss[2]&&!ss[3]);
 assert.equal(cs.filter(Boolean).length,2);
 unresolved.push(z);
}
assert.equal(unresolved.length,21);
const afterNoFive=unresolved.filter(z=>Math.max(...z.ss,...z.cs)<11);
assert.equal(afterNoFive.length,12);
console.log({seen,caps,good,cases,afterGeometry:unresolved.length,afterNoFiveCollinear:afterNoFive.length});
console.log({lastTwelve:afterNoFive.map(z=>({
 deeper:z.E,frequentDeeper:z.k,diameterDeeper:!!z.d,
 board:[z.x[0],z.x[1],z.x[4],z.x[5]]
}))});

// Exact real circumcenter candidates for the two triangular 9-point types.
const lattices=[
 [[0,0],[1,0],[0,1],[-1,1],[-1,0],[0,-1],[1,-1],[1,1],[-1,2]],
 [[0,0],[1,0],[0,1],[-1,1],[1,-1],[1,1],[-1,0],[2,-1],[0,2]]
];
const norm=(x,y)=>x*x+x*y+y*y;
function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a;}
function centers(P){
 const accepted=new Set;
 for(let i=0;i<P.length;++i)for(let j=0;j<i;++j)for(let k=0;k<j;++k){
   const a=P[i],b=P[j],c=P[k];
   let u=b[0]-a[0],v=b[1]-a[1],p=c[0]-a[0],q=c[1]-a[1];
   let A=2*u+v,B=u+2*v,C=2*p+q,D=p+2*q,den=A*D-B*C;
   if(!den)continue;
   let r=norm(...b)-norm(...a),s=norm(...c)-norm(...a);
   let x=r*D-B*s,y=A*s-r*C;
   if(den<0){x=-x;y=-y;den=-den;}
   let G=gcd(gcd(x,y),den);x/=G;y/=G;den/=G;
   let V=P.map(([a,b])=>norm(x-a*den,y-b*den)),H=den*den;
   if(new Set(V).size<=4&&!V.some(q=>q<=0||q>=7*H||[1,3,4].some(r=>q===r*H)))accepted.add([x,y,den].join(','));
 }
 return accepted.size;
}
assert.deepEqual(lattices.map(centers),[7,4]);
console.log({ninePointCircumcenterCaps:lattices.map(centers)});

const octagonBoards=afterNoFive.filter(z=>Math.max(...z.ss,...z.cs)===9).map(z=>[z.x[0],z.x[1],z.x[4],z.x[5]]).sort((a,b)=>a[0]-b[0]);
assert.deepEqual(octagonBoards,[[3,6,6,2],[7,2,2,6],[8,1,1,7]]);
console.log({octagonBoards});
