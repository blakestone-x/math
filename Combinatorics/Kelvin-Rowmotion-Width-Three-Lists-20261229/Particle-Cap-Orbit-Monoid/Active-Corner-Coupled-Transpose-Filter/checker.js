'use strict';
const calc=(a,b,c,hook)=>{let vis=new Set,res=[];let enc=(i,j,l)=>((i*(b+1)+j)*(c+1)+l);let size=(i,j,l)=>hook?+(i>j)+ +(j>0&&(j>1||l===0)) + +(l>0):+(i>j)+ +(j>l)+ +(l>0);for(let i=0;i<=a;i++)for(let j=0;j<=Math.min(i,b);j++)for(let l=0;l<=(hook?(j?c:0):Math.min(j,c));l++){let x=i,y=j,z=l,id=enc(x,y,z);if(vis.has(id))continue;let v=[0,0,0,0],states=[];while(!vis.has(id)){vis.add(id);v[size(x,y,z)]++;states.push([x,y,z]);let p=x<a?x+1:0,q=x>y&&y<b?y+1:0,r=z<c&&(hook?y>0:y>z)?z+1:0;[x,y,z]=[Math.max(p,q,hook?+(r>0):r),Math.max(q,hook?+(r>0):r),r];id=enc(x,y,z)}res.push(v)}return res};
function rows(B){let [a,b,c,h]=B;return h?[a,b,...Array(c).fill(1)]:[a,b,c]}
function tr(s){return Array.from({length:s[0]},(_,j)=>s.filter(x=>x>j).length)}
function caps(s){let r=s.slice().reverse(),k=r.length;return r.map((x,i)=>[i+1,x]).filter(([i,x])=>i===k||r[i]>x)}
function oneFeas(C,L,M){let k=C.at(-1)[0],t=k*L-M, [j,a]=C.at(-1);for(let z=1;z<=Math.min(Math.floor(M/a),Math.floor(t/j));z++){let m=M-a*z,d=t-j*z;if(C.length===1){if(m===0&&d===0)return true;continue}let [i,b]=C[0];if(C.length===2){if(m%b===0&&i*(m/b)===d)return true;continue}let [h,c]=C[1],D=i*c-h*b;if(D!==0){let x=(d*c-h*m)/D,y=(i*m-b*d)/D;if(Number.isInteger(x)&&Number.isInteger(y)&&x>=0&&y>=0)return true;}else{if(d*b!==m*i)continue;for(let x=0;x<=m/b;x++)if((m-b*x)%c===0)return true;}}return false}
function compatible(B,obs){let R=rows(B),Cs=[caps(R),caps(tr(R))];return obs.every(([L,M])=>Cs.every(C=>oneFeas(C,L,M)))}
const stats=s=>calc(...s).map(u=>[u.reduce((x,y)=>x+y),u[1]+2*u[2]+3*u[3]]);
let selfShapes=0,selfOrbits=0;for(let a=3;a<=20;a++)for(let b=2;b<=a;b++)for(let c=1;c<=20;c++)for(let hook of [0,1]){if(!hook&&c>b)continue;if(hook&&(c<2||a<4||b===2&&a<c+2))continue;let B=[a,b,c,hook],obs=stats(B);if(!compatible(B,obs))throw new Error('self feasibility failure '+B);selfShapes++;selfOrbits+=obs.length;}
console.log({selfShapes,selfOrbits});
let count=0,pairs=0,unit=0,sep=0,unsep=[],types=[0,0,0],sepTypes=[0,0,0];
for(let n=6;n<=180;n++){let maps=new Map;for(let c=1;c<=n;c++)for(let b=2;b<=(n-c)/2;b++){let a=n-b-c;if(a<3)continue;let Q=a*b-b*(b+1)/2;for(let hook of [0,1]){if(!hook&&c>b)continue;if(hook&&(c<2||a<4||b===2&&a<c+2))continue;let [K,T]=hook?[Q+c*(n-c-2),c*(Q-a+1)]:[Q+c*(n-c)-c*(c+1),c*(6*Q-3*a*(c+1)+(c+1)*(c+2))/6];let key=[K,T].join(",");if(!maps.has(key))maps.set(key,[]);maps.get(key).push([a,b,c,hook]);count++}}
for(let v of maps.values())if(v.length>1)for(let i=0;i<v.length;i++)for(let j=i+1;j<v.length;j++){let type=v[i][3]+v[j][3];types[type]++;pairs++;if(type===0&&v[i][1]===v[j][1]&&Math.abs(v[i][0]-v[j][0])===1){unit++;continue}let A=stats(v[i]);if(!compatible(v[j],A)){sep++;sepTypes[type]++;continue}let B=stats(v[j]);if(!compatible(v[i],B)){sep++;sepTypes[type]++}else unsep.push([v[i],v[j]])}
if(n%25===0)console.log({n,count,pairs,unit,sep,types,sepTypes,unsep:unsep.length});}
console.log({count,pairs,unit,sep,types,sepTypes,unsep});
