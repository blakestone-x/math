// Exact complete enumeration of length-seven sequences missing the multiplicity hypothesis in C2 x C6.
const N=12,n=6,L=7,elts=[];
function gcd(a,b){while(b)[a,b]=[b,a%b];return a;}
for(let x=0;x<2;x++)for(let y=0;y<6;y++){if(!x&&!y)continue;const o1=2/gcd(2,x),o2=6/gcd(6,y),o=o1*o2/gcd(o1,o2);elts.push({x,y,o,w:n/o,cap:o===6?1:7});}
let cnt=0,eligible=0,solutions=[],S=[];
function enumerate(i,remaining){if(i===elts.length){if(remaining)return;cnt++;let good=true;for(let mask=1;mask<128;mask++){let x=0,y=0,w=0;for(let j=0;j<7;j++)if(mask>>j&1){x+=S[j].x;y+=S[j].y;w+=S[j].w;}if(x%2===0&&y%6===0&&w<=6){good=false;break;}}if(good){const order2=S.filter(g=>g.o===2),order3=S.filter(g=>g.o===3),order6=S.filter(g=>g.o===6);
if(order2.length!==3||order3.length!==2||order6.length!==2||new Set(order2.map(g=>g.x+','+g.y)).size!==3||new Set([...order3,...order6].map(g=>g.y%3)).size!==1||new Set(order6.map(g=>g.x+','+(g.y%2))).size!==2)throw Error('classification');solutions.push(S.map(g=>[g.x,g.y]));}return;}let e=elts[i];for(let j=0;j<=Math.min(e.cap,remaining);j++){for(let z=0;z<j;z++)S.push(e);enumerate(i+1,remaining-j);S.length-=j;}}
enumerate(0,L);
console.log(JSON.stringify({candidateMultisets:cnt,solutions:solutions.length,solutionsPositions:solutions}));
