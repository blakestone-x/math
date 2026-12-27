from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor,white
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.styles import ParagraphStyle
from reportlab.platypus import Paragraph
from xml.sax.saxutils import escape
from math import sqrt
from heat import incidence

for short,name in {'R':'artifacts/lato/Lato_400Regular','B':'artifacts/lato/Lato_700Bold','S':'artifacts/merriweather/Merriweather_700Bold','I':'artifacts/merriweather/Merriweather_400Regular_Italic','M':'dejavu/DejaVuSans','D':'dejavu/DejaVuSansMono'}.items():
    pdfmetrics.registerFont(TTFont(short,'/usr/share/fonts/truetype/'+name+'.ttf'))
pdfmetrics.registerFontFamily('R',normal='R',bold='B',italic='R',boldItalic='B')
c=canvas.Canvas('Discovery-notes.pdf',pagesize=(612,792))
c.setTitle('What perfect sensors can miss | Four research directions')
c.setAuthor('AI-assisted research notes • 27 December 2026')
navy='#112E40'; teal='#006E68'; red='#AB451D'; mid='#415E6B'; light='#DBE6E6'; light2='#F0F6F5'; faint='#C6D7D9'
X=44; W=524
def paint(col): c.setFillColor(HexColor(col))
def line(x,y,x1,y1,col=light,w=.8):
    c.setStrokeColor(HexColor(col));c.setLineWidth(w);c.line(x,y,x1,y1)
def rect(x,y,w,h,col):
    paint(col);c.rect(x,y,w,h,fill=1,stroke=0)
def dot(x,y,r,col):
    paint(col);c.circle(x,y,r,stroke=0,fill=1)
def txt(x,y,s,font='R',size=11,col=navy,align='left'):
    paint(col); c.setFont(font,size)
    {'left':c.drawString,'right':c.drawRightString,'center':c.drawCentredString}[align](x,y,s)
    length=pdfmetrics.stringWidth(s,font,size)
    if align=='left' and x+length>588:print('OVERFLOW',s,x+length)
def header(pg,category,title):
    global y,num
    num=pg
    txt(X,751,'RESEARCH NOTES    /    '+category,'B',9.1,teal)
    txt(568,751,'27  DECEMBER  2026','B',9,mid,'right')
    line(X,740,568,740,navy,1)
    size=25
    while pdfmetrics.stringWidth(title,'S',size)>W:size-=.4
    txt(X,699,title,'S',size)
    y=684
def para(s,size=11.7,lead=16.2,space=9,wd=W,x=X,col=navy,font='R'):
    global y
    s=''.join('<font name="M">'+v+'</font>' if v in 'Θδεθᐟᵀᵢ′→' else v for v in s)
    if num in (2,4):
        size=min(size,11.15)
        lead=min(lead,14.9)
        space=min(space,7)
    style=ParagraphStyle('a',fontName=font,fontSize=size,leading=lead,textColor=HexColor(col))
    p=Paragraph(s,style); _,h=p.wrap(wd,760);y-=h
    p.drawOn(c,x,y); y-=space
def sub(s,space=4):
    global y
    y-=space+14;txt(X,y,s,'B',14.1,teal);y-=7
def eq(s,size=13.6):
    global y
    if pdfmetrics.stringWidth(s,'M',size)>W:print('wide',s)
    y-=size+5
    txt(306,y,s,'M',size,teal,'center');y-=13
def footer(refs=[]):
    global y
    print(num,'last',round(y,1),'min',59+12*len(refs))
    for i,(title,url) in enumerate(refs):
        vy=58+12*(len(refs)-1-i)
        txt(X,vy,title,'B',9.1,teal)
        c.linkURL(url,(X,vy-3,X+pdfmetrics.stringWidth(title,'B',9.1),vy+10),relative=0)
    line(X,45,568,45)
    txt(X,27,'AI-assisted working draft     /     Priority and external review pending','R',9,mid)
    txt(568,27,str(num).zfill(2)+'    /    07','B',9,mid,'right')
    c.showPage()
def gap(amt):
    global y
    y-=amt
def banner(a,b):
    global y
    rect(X,y-67,W,65,light2)
    txt(X+13,y-24,a,'B',12.6,teal)
    txt(X+13,y-47,b,'M',12.4,navy)
    y-=77
header(1,'INVERSE HEAT FLOW','What perfect sensors can miss')
para('Six sensors agree throughout every heating test. When the sensors add no heat, one network’s peak temperature rise is 25% larger.',15,20,13,col=mid)
para('Consider four hidden heat sources and six measured sites. All ten have unit heat capacity. A source generates one unit of power and connects to three measured sites by unit conductances. The three sites marked C also conduct to a zero-temperature bath with conductance 4 each. All temperatures start at zero.')
sub('Two wirings with identical readings')
para('Each row is a hidden source. Each large colored dot is a connection. The wiring uses a classical Pasch trade. The numbers give steady temperature rises with no extra sensor heat.',11.1,15.2,6)
top=y
for hot in [False,True]:
    x=44+270*hot
    rect(x,top-169,254,165,light2)
    txt(x+12,top-23,'B    /    Higher peak' if hot else 'A    /    Lower peak','B',11.4,navy)
    for i in range(6):
        txt(x+46+24*i,top-43,('H' if i<3 else 'C')+str((i%3)+1),'B',9.6,red if i<3 else teal,'center')
    txt(x+230,top-43,'Rise','B',9.6,mid,'center')
    for i,row in enumerate(incidence(3,hot)):
        z=top-61-21*i
        txt(x+12,z-3.7,'S'+str(i+1),'B',9.5,mid)
        for j in range(6):dot(x+46+24*j,z,5.1 if j in row else 1.9,(red if j<3 else teal) if j in row else faint)
        txt(x+230,z-4,(['4/3']*3+['2/3'],['5/3']+['1']*3)[hot][i],'B',11.4,red if hot and not i else navy,'center')
    line(x+12,top-136,x+242,top-136,faint)
    txt(x+12,top-156,'Peak rise','B',10,mid);txt(x+230,top-156,'5/3' if hot else '4/3','B',12,red if hot else navy,'center')
gap(180)
para('<b>What the sensors see.</b> H1, H2 and H3 each read 4/3. C1, C2 and C3 each read 1/3. Only in B does one source connect to all three H sites. It reaches 5/3. The peak rises differ by a factor of 5/4, even though the entire measured time series agrees.',11.7)
sub('One extra measurement settles this case')
para('Any one peak estimate from the six sensors must have relative error at least 1/9 on one of these networks. Equating the two relative errors gives the best compromise, 40/27. Yet one steady reading at <b>any</b> hidden source distinguishes A from B, even without a source label. The two lists of source temperatures are disjoint, with minimum separation 1/3.')
para('<b>Status.</b> Pages 2–3 give a proposed sharp theorem for this ideal model. Pages 4–7 explore rigid clusters, crystal chains and unreliable sensors. Exact computations check examples. The literature review is selective and none of the proposed results has external peer review.',10.8,14.8,3,col=mid)
footer([('Design theory   /   Opposite Pasch configurations and pair counts, JCMCC 96 (2016), p. 24','https://combinatorialpress.com/article/jcmcc/Volume%20096/vol-096-paper%203.pdf#page=2'),('Background   /   Inverse problems for discrete heat equations and random walks, SIAM Journal on Discrete Mathematics','https://doi.org/10.1137/21M1439936'),('Application   /   Machine learning-driven hotspot localization in microelectronics, Int. J. Heat and Mass Transfer (2026)','https://www.sciencedirect.com/science/article/pii/S001793102500986X')])

header(2,'INVERSE HEAT FLOW','How large can the hidden gap be?')
para('Take two bipartite networks, each with H hidden nodes, identical labeled meters and identical meter-to-bath links. Each hidden node connects to d distinct meters, d ≥ 2. Capacities and node-to-node conductances are one. Every component has a path to the zero-temperature bath. Each hidden node generates one unit of power. Extra meter powers may be any nonnegative piecewise continuous functions, identical across the two networks.')
para('<b>Observational equivalence</b> means that, starting from zero, every such test gives the same meter histories. For any test, let M and P be the smaller and larger of the two maximum temperature rises over all nodes up through time T &gt; 0. For equivalent networks we propose')
eq('P / M  ≤  1 + (1 − 2/d) (1 − exp(−dT)).',15)
para('At steady state with constant inputs the sharp supremum is 2 − 2/d. In either bound, the factor 2/d can be replaced by the larger of 2/d and 2/(1 + √H). Sharpness of the size refinement is only claimed for H = (d − 1)².')
sub('Why the sensors agree')
para('Write B for the binary incidence matrix, one row per hidden node. Let D be the diagonal matrix of column sums, G the diagonal matrix of bath conductances, x the hidden temperatures, y the meter temperatures and u the extra powers. The equations are')
eq('x′ = 1 − d x + B y,        y′ = u − (D + G)y + Bᵀx.',12.8)
para('Subtracting the zero-input experiment isolates the linear input response. In Laplace frequency s &gt; 0, eliminating x gives the inverse transfer matrix')
eq('s I + D + G − BᵀB / (s + d).')
para('Unit step tests at individual meters determine this transfer. The matrix is invertible by positive definiteness of the shifted grounded Laplacian. Equality for all s forces equality of the Gram matrices BᵀB. Conversely, the Gram matrix gives D on its diagonal and also fixes the hidden-source term Bᵀ1 / [s(s + d)]. Thus it determines all meter histories.')
sub('The overlap argument')
para('If P occurs at a meter, P = M. Otherwise let S be the d neighbors of a node attaining P at time t. Every pair in S also belongs to a common row in the cooler system by Gram equality. Let k be the largest overlap of any cooler row with S. Thus k is at least 2. Compare the two hidden temperatures at t. Their common source and shared neighbors cancel. Each unmatched hot-side meter contributes at most M(1 − exp(−dt))/d, by integrating the first equation. All discarded terms are nonnegative by positivity of heat flow. This gives the bound with k in place of 2. At equilibrium use M/d instead.',11.2,15.1,7)
para('For the size bound, let r count neighbors in S in each row. The sum of (r − k/2)² is identical in both networks by Gram equality and the shared row count. It is at most Hk²/4 on the cooler side and at least (d − k/2)² on the hotter side. Hence k ≥ 2d/(1 + √H).',11.2,15.1,3)
footer()
header(3,'INVERSE HEAT FLOW','A family that approaches the bound')
para('For each integer d at least 3, take d pairs of meters (Hᵢ, Cᵢ). Only C meters connect to the bath, each by conductance g &gt; 0. A hidden node carries a subset of the indices 1 through d. It connects to Hᵢ for each index in that subset and to Cᵢ for every other index.')
sub('Two lists of hidden nodes')
para('<b>Network A.</b> Use all two-element subsets once, then add empty subsets until there are (d − 1)² rows. <b>Network B.</b> Use the full subset once and d − 2 copies of each singleton. The total row count is again (d − 1)². Repeated rows represent distinct physical nodes.')
para('In both lists every index appears d − 1 times, and every pair appears together once. The C columns complement the H columns, so all pair and single counts agree. This proves equality of the entire Gram matrix. The size correction on page 2 also shows that at least (d − 1)² hidden nodes are needed to approach the degree bound for fixed d.')
sub('Steady heating')
para('With no extra meter power, symmetry and total heat balance give each C meter the rise b = (d − 1)²/(dg). If each H meter reads b + z, a row with r selected indices has rise b + (1 + rz)/d. In A every H meter touches only pair rows. Its balance gives z = (1 + 2z)/d, so z = 1/(d − 2). The full row in B adds 1/d to the peak.')
eq('M = b + 1/(d − 2),      P = M + 1/d,      P/M → 2 − 2/d   as g → ∞.',12.3)
sub('Sharpness on a fixed time interval')
para('Set a = 1 − exp(−dT) and m = a/(d − 2a). First clamp the C meters to zero. In A prescribe the same H temperature y(t) = m min(t/ε, 1), with 0 &lt; ε &lt; min(T, m/(1 + 2m)). The pair-row temperature w solves w′ = 1 + 2y − dw with w(0) = 0. During the ramp w ≤ (1 + 2m)t ≤ y. Afterward w ≤ (1 + 2m)a/d = m. Thus the required extra power y′ + (d − 1)(y − w) per H meter is nonnegative. C meters need no input.')
para('In the clamped limit, Gram equality on the H columns gives the same y in B. A peaks at m. As ε tends to zero, the full row of B at T tends to (1 + dm)a/d. Dividing by m yields the claimed factor. For fixed ε apply those same powers with finite g. The largest temperature is bounded by T times the largest generation rate, independently of g. Each C temperature is then O(1/g) by its scalar equation. The remaining linear equations converge uniformly to the clamped solution by integration. Let g tend to infinity first, then ε to zero.',11.25,15.25)
para('<b>Limits.</b> This is a supremum with no common power cap. For d = 2 the Gram matrix already determines every row up to reordering. Unknown capacities, hidden-to-hidden links and unequal heat generation require separate analysis.',10.9,14.6,3,col=mid)
footer([('Related engineering question   /   Schulz, Strössner and Grötzbach, Identifiability of Cauer thermal networks','https://erickschulz.dev/publications/src/data/publications/identifiability-cauer-thermal-networks/')])

header(4,'SPHERE RIGIDITY','How few contacts can lock a cluster?')
para('Take n identical balls of diameter one in free three-dimensional space. Every touching pair must remain in contact. A cluster is rigid if any sufficiently small allowed deformation is a rigid motion. A contact counts once per pair. Define E(n,D) as the minimum number of contacts beyond n among rigid clusters of center diameter at most D.')
banner('For large n and D at least 100 times the cube root of n','E(n, D) = Θ(max{√n, n/D})')
para('With no diameter limit the excess is of order √n. Restricting the diameter to a sufficiently large constant times the cube root of n raises that order to n<super>2/3</super>. Kusner’s shell with straight columns already gives asymptotically one contact per ball, as reported by Holmes-Cerfon. The question here concerns the excess and its dependence on diameter.')
sub('Compress the straight chains')
para('Write m = n + e for the contact count and h for the actual center diameter. For n at least 4 the contact graph is connected with minimum degree two. Otherwise a component or a leaf can move while preserving its contacts. Any degree-two ball must lie midway between its neighbors. Otherwise it can swivel on their circle of intersection. This changes a distance to another center unless all other centers lie on the axis. In that case both extreme centers on the line must touch the swiveling ball by the degree bound, yet they are at least two units apart.')
para('Suppress all degree-two vertices. The remaining b branches have degree at least three, so b ≤ 2e by summing degree minus two. Straight chains cannot close into cycles. Each compressed link has endpoint distance equal to its count of original edges. There are b + e ≤ 3e links. A diameter endpoint must be a branch, since a strict midpoint cannot maximize distance.')
sub('Why a gap in the frame would permit motion')
para('Project onto a diameter. Suppose the projections of the s length-one links miss part of that interval. Choose a cut in the gap avoiding all branch projections. Translate the branches on one side slightly toward the other along the axis. Every crossing link gets strictly shorter and contains at least two edges. Align its first k − 2 edges with the new chord, where k is its original length. The last two can tilt symmetrically to span the remainder. Their tilt tends to zero with the translation. Links on one side translate intact. All noncontacts have positive slack, so the motions coexist for small translations. The diameter pair gets closer. This contradicts rigidity.')
para('Thus s ≥ h. Summing all link lengths gives the two estimates below. They imply the lower bound, since every link also has length at most D.',11.5,15.4,2)
eq('n + e ≤ s + (3e − s)h ≤ (3e + 1)h − h² ≤ (3e + 1)²/4.',12.6)
footer([('Prior construction   /   M. Holmes-Cerfon, Enumerating rigid sphere packings, p. 5 and reference 47','https://arxiv.org/pdf/1407.3285#page=5'),('Definitions and numerical catalogue   /   University of British Columbia, Sphere packing data','https://personal.math.ubc.ca/~holmescerfon/packings.html')])

header(5,'SPHERE RIGIDITY','A frame that locks long rows')
para('Use a basis a, b, c of unit vectors at pairwise angles of 60 degrees. The squared norm of an integer triple (x, y, z) is [x² + y² + z² + (x + y + z)²]/2, a positive integer off the origin. Thus distinct lattice sites cannot overlap. Exactly twelve differences have unit length.')
sub('Build the rigid frame')
para('An a-beam of length L is the union of tetrahedra ia + {0, a, b, c} for i = 0 through L − 1. Bridge consecutive tetrahedra with the regular octahedron ia + {a, b, c, a + b, a + c, b + c} for i = 0 through L − 2. These convex triangulated polyhedra are rigid by Cauchy rigidity, since sufficiently close realizations retain their faces. Consecutive pieces share triangular faces. Permute coordinates to get b- and c-beams.')
top=y
for q in range(0,17):
    for xx in range(q+1):
        yy=q-xx
        if min(xx,yy)>1 and q%2:continue
        px=145+5.5*(xx-yy); py=top-9-q*7
        if min(xx,yy)>1:line(px-11,py,px+11,py,faint,.8)
for q in range(17):
    for xx in range(q+1):
        yy=q-xx
        if min(xx,yy)>1 and q%2:continue
        dot(145+5.5*(xx-yy),top-9-q*7,3.25 if min(xx,yy)<2 else 2.75,navy if min(xx,yy)<2 else red)
y=top-4
para('<b>One sheet at z = 0.</b> Two beams start at the same tetrahedron. Blue shows their base sites. Other beam sites lie one layer above. Orange rows run along x + y = 4, 6, … up to L. Each row uses every point with x and y positive. Both endpoints lie on the beams. Equality in the triangle inequality locks every interior ball between them. Here L = 16.',11.15,15.7,3,wd=291,x=274)
y=top-145
sub('Meet both size constraints')
para('Choose L = floor(min(D/10, √n)) and H = ceil(6n/L²). For large n, L grows and H ≤ L. At heights z = 0, 2, …, 2(H − 1) place the two length-L beams above. Join their initial tetrahedra with a c-beam of length 2H + 1. Since each beam has a bounded number of sites per unit length, the frame has O(LH) = O(n/L) sites. The rows add capacity H(floor(L/2) − 1)², which exceeds n for large L by summing 1, 3, 5, … per sheet.')
para('Add full rows until the next would overshoot. Fill the remaining r ≤ L − 4 sites at (i + 1, 1, −1), i = 2 through r + 1. Each completes a tetrahedron on (i, 1, 0), (i + 1, 0, 0), (i + 1, 1, 0). The sum of coordinate spans is at most 2L + 2H + 2 ≤ D. Distinct rows have no inter-row contacts by the norm formula. Among its newly added sites each row has fewer internal contacts than new sites. All other contacts involve frame or filler sites, each of degree at most twelve. Thus e = O(n/L) as claimed.')
para('<b>Finite check.</b> The program generated two 100,000-ball clusters. One has 161,704 contacts and diameter at most 648. The other has 215,684 contacts and diameter at most 356. These examples establish feasibility only.',11.2,15,8)
para('<b>Physical caveat.</b> Exact rigidity can coexist with large motion under small tolerances. A straight k-link chain can move its jth center transversely by min(j, k − j)√(2δ + δ²) with fixed endpoints and lengths in [1, 1 + δ], provided its interior has degree two and δ is sufficiently small for that cluster.',10.8,14.6,3,col=mid)
footer([('Related AI work on density   /   Model-Based and Sample-Efficient AI-Assisted Math Discovery in Sphere Packing','https://arxiv.org/abs/2512.04829')])
header(6,'CRYSTAL CHAINS','Two measurements, six ambiguities')
para('Place two species at equally spaced sites on an infinite line, repeating a binary word. Give each species its own positive mass and each neighboring pair type its own positive spring constant. Can two different words have both identical ideal diffraction intensities and identical vibration frequencies at every Bloch phase, for every choice of those parameters?')
sub('A first pair at length 18')
para('Colored sites represent species 1. Small grey sites represent species 0. Each line shows a full repeat. Neither translation nor reversal takes one row to the other.',11.2,15.2,5)
for i,word in enumerate(('000110100110101101','011010110100110100')):
    z=y-16-33*i
    txt(X,z-3.7,['I','II'][i],'B',11,mid)
    line(83,z,542,z,faint,1.2)
    for j,val in enumerate(word):
        xx=83+j*27
        dot(xx,z,9 if int(val) else 6,teal if int(val) else faint)
        txt(xx,z-3,val,'B',8.8,'#FFFFFF' if int(val) else navy,'center')
gap(71)
para('For a row, count cyclic pairs of ones at offsets 0 through 9. Both give (9, 3, 4, 5, 3, 5, 5, 5, 4, 4). Symmetry supplies the remaining offsets. Expanding the squared Fourier amplitude now gives the same kinematic Bragg intensities for any two fixed scattering weights.')
sub('Why the vibrations agree')
para('Use blocks A = 0 and B = 01101. The rows are AABABB and BBABAA. Both blocks start with 0, so even the outgoing spring of each block is fixed. With squared frequency t, mass m, outgoing stiffness k and state given by displacement and incoming spring tension, one site has transfer matrix')
eq('T = [[1 − mt/k,  1/k],  [−mt,  1]],      det T = 1.',12.8)
para('Let X and Y be the two block transfers. Expanding X² = tr(X)X − I and likewise for Y, cyclicity gives tr(X²YXY²) = tr(Y²XYX²). Thus the cell traces coincide. A Bloch phase θ requires trace 2 cos θ. This is an application of a classical trace identity.')
sub('Testing the limits')
para('With species labels fixed, exhaustive rotation and reflection reduction leaves 9,211 classes at lengths 1–17. At one exact parameter choice, traces differ within every length. A universal match would need equal trace polynomials, since at phase π/2 the roots with multiplicity fix the polynomial up to scale and its constant term is 2. At length 18 there are 7,685 classes. All six candidate pairs pass the block proof and diffraction test.')
para('A count of 0111 at offsets 0, 3, 8, 12, summed over starts and both directions, separates all six pairs. Adding uniform second-neighbor springs also breaks every identity at one exact test setting. This leaves a concrete question. Do universal pairs survive longer-range coupling at any length?',11.2,15.1,3,col=mid)
footer([('Background   /   Can one hear the shape of a crystal? Physical Review Research 6, 043124 (2024)','https://doi.org/10.1103/PhysRevResearch.6.043124'),('Trace identity   /   Decision problems, complexity, traces, and representations, Lemma 4.2','https://arxiv.org/pdf/1312.1261#page=12')])

header(7,'NETWORK MONITORING','When should the sensors move?')
para('Place two sensors on distinct vertices of a tree. Each independently fails with probability q. Mark the surviving sensors and their neighbors. Whenever a marked vertex has exactly one unmarked neighbor, mark it too. Repeat until no new vertex can be marked. This abstract model of grid observability is called fragile power domination.')
sub('An eleven-vertex example')
para('A central junction C connects to two branch vertices A and B, each with two leaves. A four-edge path also starts at C. With rising failure probability the best placement changes twice, even though the tree stays the same.')
top=y
pos=[(122,top-65),(87,top-30),(87,top-100),(53,top-12),(53,top-48),(53,top-82),(53,top-118)]+[(122+28*j,top-65) for j in range(1,5)]
for i,j in [(0,1),(0,2),(1,3),(1,4),(2,5),(2,6),(0,7),(7,8),(8,9),(9,10)]:line(*pos[i],*pos[j],mid,1.45)
for i,(px,py) in enumerate(pos):
    dot(px,py,10 if i<3 else 5.5,teal if i<3 else red if i>6 else faint)
    if i<3:txt(px,py-3.5,'CAB'[i],'B',10,'#FFFFFF','center')
for i,row in enumerate([('Failure rate q','Best pair','Score'),('Below 2/5','A and B','11 − 3q'),('2/5 to 2/3','C and A or B','9 + 2q'),('Above 2/3','C and a path site','7 + 5q')]):
    yy=top-21-27*i
    for xx,v in zip((267,366,507),row):txt(xx,yy,v,'B' if not i else 'R',10.7,teal if not i else navy)
    line(267,yy-8,568,yy-8)
gap(137)
para('For 0 &lt; q &lt; 1, divide expected coverage by 1 − q to obtain the score shown. Neighboring choices tie at each boundary. The four orange path sites are interchangeable. Exhaustive checks include all 55 pairs.',10.8,14.8,10,col=mid)
sub('How often can the global optimum change?')
para('Let c be coverage when both sensors work and s the sum of the two single-sensor coverages. The normalized score is c + (s − c)q. Count the positive-length intervals on which the best score is a single line. The proposed maximum over trees of at most n vertices is Θ(n<super>2/5</super>), even when the degree is at most three.')
para('The argument compresses paths into arms. It bounds the sum of the magnitudes of distinct slopes by a constant times n. Distinct rational switch points force that sum to grow at least as the number of intervals raised to 5/2. A chain of branching examples realizes matching growth. The full proof is in the companion archive.')
sub('Checks and next questions')
para('The checker enumerated 2,232 unlabeled trees of maximum degree at most three with 2–15 vertices. The first trees with two, three and four intervals had 9, 11 and 15 vertices. A constructed 709-vertex tree has six intervals across all 250,986 pairs. With three sensors the normalized scores can be quadratic. Which bound replaces the two-sensor law?',11.4,15.7,3)
footer([('Model   /   Bjorkman, Brennan, Flagg and Koch, Power domination with random sensor failure (2023)','https://arxiv.org/abs/2312.12259'),('Further results   /   Bjorkman, English, Koch and Verga, On Fragile Power Domination (2025)','https://arxiv.org/abs/2507.14620')])
c.save()
