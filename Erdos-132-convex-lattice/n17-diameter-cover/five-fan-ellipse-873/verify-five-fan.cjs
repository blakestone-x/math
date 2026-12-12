'use strict';
const assert=(q,m)=>{if(!q)throw Error(m)};
function det(A) {
  A=A.map(row=>row.slice()); let prev=1n,sgn=1n;
  for(let k=0;k+1<A.length;k++){let i=k;while(i<A.length&&!A[i][k])i++;if(i===A.length)return 0n;if(i!==k){[A[i],A[k]]=[A[k],A[i]];sgn=-sgn;}
    const p=A[k][k];for(i=k+1;i<A.length;i++)for(let j=k+1;j<A.length;j++){const z=A[i][j]*p-A[i][k]*A[k][j];assert(z%prev===0n,'Bareiss division');A[i][j]=z/prev;}for(i=k+1;i<A.length;i++)A[i][k]=0n;prev=p;
  } return sgn*A.at(-1).at(-1);
}
function fit(z,R){let M=z.map(([x,y])=>[x*x,2n*x*y,y*y,x,y,1n]);
  let v=M[0].map((_,i)=>det(M.map(row=>row.filter((x,j)=>j!==i)))*(i%2?-1n:1n));if(v[0]<0n)v=v.map(x=>-x);
  const [a,b,c,d,e,f]=v,h=a*c-b*b,nx=b*e-c*d,ny=b*d-a*e,Q=c*d*d-2n*b*d*e+a*e*e-4n*h*f;
  if(a<=0n||h<=0n||Q<=0n)return null;
  const den=4n*h*h,r1=Q*c-8n*R*h*(nx-2n*R*h),r2=Q*a-8n*R*h*(ny-2n*R*h);
  return {v,h,nx,ny,Q,den,S:[Q*c,-Q*b,Q*a],r1,r2};
}
const sq=([x,y],[u,v]=[0n,0n])=>(x-u)**2n+(y-v)**2n;
const eq=([a,b],n,d)=>a*d===b*n;
const data=[[9n,25n],[49n,45n],[29n,5n],[29n,65n],[17n,5n]],pos=fit(data,25n);
assert(pos&&!pos.r1&&!pos.r2,'positive fixture');
let bad=data.slice();bad[4]=[17n,6n];let neg=fit(bad,25n);assert(neg&&neg.r1&&neg.r2,'negative fixture');
const points=[];for(let x=-65;x<=65;x++)for(let y=-65;y<=65;y++)if(x*x+y*y===4225)points.push([BigInt(x),BigInt(y)]);
let checked=0;
for(let j=0;j<360;j++){let q=Array.from({length:5},(_,i)=>points[(j+i*(1+(j%7)))%points.length]),U=[BigInt(j%23-11),BigInt(j%17-8)],V=[BigInt(j%19-9),BigInt(j%29-14)];
  if(U[0]*V[1]===U[1]*V[0])continue;
  const R=4225n,z=q.map(v=>[sq(v,U),sq(v,V)]),p=fit(z,R);assert(p&&!p.r1&&!p.r2,'valid sample output');
  const {h,nx,ny,S,den}=p;
  assert(nx===2n*h*(R+sq(U))&&ny===2n*h*(R+sq(V)),'center');
  assert(S[0]===den*4n*R*sq(U)&&S[2]===den*4n*R*sq(V)&&S[1]===den*4n*R*(U[0]*V[0]+U[1]*V[1]),'Gram');
  for(let i=0;i<5;i++)for(let k=0;k<i;k++){let dx=z[i][0]-z[k][0],dy=z[i][1]-z[k][1];
    assert(eq([R*den*(S[2]*dx*dx-2n*S[1]*dx*dy+S[0]*dy*dy),S[0]*S[2]-S[1]**2n],sq(q[i],q[k]),1n),'pair recovery');}
  checked++;
}
console.log('positive fixture and inconsistent-ellipse fixture passed');
console.log('integer circle sites',points.length,'configurations checked',checked,'pair distances checked',10*checked);
