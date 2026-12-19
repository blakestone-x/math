"use strict";
function check(b,a,d){
 const dot=(v,w)=>v[0]*w[0]+v[1]*w[1],det=(v,w)=>v[0]*w[1]-v[1]*w[0];
 const p=[a,d],mod=(x,m)=>(x%m+m)%m;
 let v=null,w=null;
 for(let x=0;x<=b;x++)for(let y=-b;y<=b;y++)if((x||y>0)&&mod(dot(p,[x,y]),b)===0&&(!v||x*x+y*y<dot(v,v)))v=[x,y];
 for(let x=-b;x<=b&&!w;x++)for(let y=-b;y<=b&&!w;y++)if(det(v,[x,y])===b&&mod(dot(p,[x,y]),b)===0)w=[x,y];
 const q=Math.floor(dot(v,w)/dot(v,v)+.5);
 w=w.map((x,i)=>x-q*v[i]);
 const T=([x,y])=>{const z=-(a*x+d*y)/b;return [-x-y-z,x,y,z];}, V=T(v);
 let tested=0,high=0,zero=0,axes=0;
 for(let H=1;H<=2*b;H++){
  const G=Array.from({length:b*H+1},()=>new Map());
  for(let x=0;x<=H;x++)for(let y=0;y<=H-x;y++)for(let z=0;z<=H-x-y;z++){
   const X=[H-x-y-z,x,y,z], mask=X.reduce((s,t,i)=>s|(t>0?1<<i:0),0);
   G[a*x+d*y+b*z].set(mask,X);
  }
  for(const g of G){
   const todo=[...g];if(todo.length<2)continue;
   const reps=[];
   while(todo.length){
     const [m,X]=todo.pop();reps.push(X);
     let mask=m,change=true;
     while(change){change=false;for(let i=todo.length-1;i>=0;i--)if(todo[i][0]&mask){mask|=todo[i][0];todo.splice(i,1);change=true;}}
   }
   for(let j=1;j<reps.length;j++){
     tested++;
     let U=reps[j].map((x,i)=>x-reps[0][i]);if(U.some(x=>x===0)){zero++;continue;}
     let m=det(v,[U[1],U[2]])/b,n=det([U[1],U[2]],w)/b;
     if(m<0){m=-m;n=-n;U=U.map(x=>-x);}
     if(m===1&&!U.some((x,i)=>Math.abs(x)<=Math.abs(V[i]))){
       const C=U.map((x,i)=>x>0?V[i]:null).filter(x=>x!==null),D=U.map((x,i)=>x<0?V[i]:null).filter(x=>x!==null);
       const split=L=>L.some(x=>x>0)&&L.some(x=>x<0);
       if(!(split(C)&&split(D))){
         if(!((V[1]===0||V[2]===0)&&(C.join()==='0'||D.join()==='0')))throw Error('bad singleton');
         axes++;
       }
     }
     if(m>=2){
       high++;let i=1;while(i<m&&mod(i*n,m)!==1)i++;
       if(i===m)throw Error('inverse absent');
       i=Math.min(i,m-i);
       const S=V.filter((x,k)=>Math.abs(x)>=i*Math.abs(U[k]));
       if(!(S.some(x=>x>0)&&S.some(x=>x<0)))throw Error('opposite failures absent');
     }
   }
  }
 }
 if(zero>4)throw Error('missing-coordinate count');
 return [tested,high,zero,axes];
}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a;}
let curves=0,r=[0,0,0,0];
for(let b=3;b<=17;b++)for(let a=1;a<b;a++)for(let d=a+1;d<b;d++){
 if(gcd(gcd(a,d),b)!==1)continue;
 curves++;check(b,a,d).forEach((x,i)=>{r[i]+=x;});
}
console.log({curves,edges:r[0],higherTransverse:r[1],zeroCoordinate:r[2],axisSingleton:r[3]});
