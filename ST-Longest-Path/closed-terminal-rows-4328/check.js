function calc(){
const n=7, w=[0],f=Array(n).fill(-1),l=Array(n).fill(-1);f[0]=0;
const adjacent=(i,j)=>(i+1)%7===j||(j+1)%7===i;
const require=(i,j)=>adjacent(i,j)&&!([0,1,2,3].includes((i+1)%7===j?i:j));
let words=0,bad=[];
function test(){words++;let all=Array.from({length:128},(_,m)=>w.filter((i,k)=>k===((m>>i&1)?l[i]:f[i])));for(let d=0;d<128;d++){let good=false;for(let m=0;m<128&&!good;m++){const a=all[m],p=[0,1,2,3,4,5,6],rt=i=>p[i]===i?i:rt(p[i]),b=m^d;for(let k=0;k<7;k++){const i=a[k],j=a[(k+1)%7];p[rt((i+1-(b>>i&1))%7)]=rt((j+(b>>j&1))%7);}good=p.every((_,i)=>rt(i)===rt(0));}if(!good)bad.push([[...w],d]);}}
function dfs(){let k=w.length;if(k===14){test();return;}for(let i=0;i<7;i++){if(l[i]>=0)continue;if(f[i]<0){f[i]=k;w.push(i);dfs();w.pop();f[i]=-1;continue}let ok=true;for(let j=0;j<7&&ok;j++)if(j!==i){let x=f[j]>f[i]&&f[j]<k, y=l[j]>f[i]&&l[j]<k;let z=x!==y;if((z&&!adjacent(i,j))||(!z&&require(i,j)))ok=false}if(ok){l[i]=k;w.push(i);dfs();w.pop();l[i]=-1;}}}
dfs();return {words,bad};
}
function testCycles(bad){
const E=Array.from({length:7},(_,i)=>[i,(i+1)%7]);let tested=0;
function check(A,D,paths,E2){let seen=0,S=A.map(i=>{const b=((D^seen)>>i)&1;seen|=1<<i;const[u,v]=E2[i];return [i,b?v:u,b?u:v];});
for(const C of paths){for(let m=0;m<1<<C.length;m++){let seen=[], seq=[];for(const [i,a,b] of S) if(C.includes(i)){const k=C.indexOf(i), j=seen[i]||0;seen[i]=j+1;if(j===(m>>k&1))seq.push([a,b]);}let P=[0,1,2,3,4,5,6];const rt=i=>P[i]===i?i:rt(P[i]);for(let k=0;k<seq.length;k++)P[rt(seq[k][1])]=rt(seq[(k+1)%seq.length][0]);if(seq.every(([a])=>rt(a)===rt(seq[0][0])))return true;}}
return false;}
for(const[w,d]of bad){const masks=[];for(let i=0;i<14;i++)for(let j=i+1;j<14;j++){let mask=0;for(let k=i;k<j;k++)mask^=1<<w[k];if(mask)masks.push([i,j,mask]);}for(let v=0;v<7;v++)for(let z=v+2;z<7;z++){if(v===0&&z===6)continue;const allow=(1<<((v+6)%7))|(1<<v)|(1<<(z-1))|(1<<z),E2=[...E,[v,z]];const P=[[7],[7]];for(let i=0;i<7;i++)P[Number(i<v||i>=z)].push(i);
for(const [i,j,c]of masks){if(c&~allow)continue;const a=[...w.slice(0,i),7,...w.slice(i,j),7,...w.slice(j)];for(let D of [d,d+128]){tested++;if(!check(a,D,P,E2))throw Error(JSON.stringify({w,d,v,z,i,j,D}));}}}}
return tested;}
const {words,bad}=calc();
const crossingCounts = Object.create(null);
for(const [word] of bad){
  let s="";
  for(let i=0;i<7;i++){
    const j=(i+1)%7, a=word.indexOf(i), b=word.lastIndexOf(i);
    s+=Number(word.slice(a+1,b).filter(x=>x===j).length===1);
  }
  crossingCounts[s]=(crossingCounts[s]||0)+1;
}
if(words!==9956 || bad.length!==32 || crossingCounts["1010111"]!==16 || crossingCounts["0101111"]!==16)throw Error("heptagon count");
const repairs=testCycles(bad);
if(repairs!==23328)throw Error("diagonal count");
console.log({words,orientations:128*words,obstructions:bad.length,crossingCounts,repairs});
