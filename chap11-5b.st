| sketch a b c d e f x y z A B C D E F G o1 o2 o O T Y Z P conic pointOfPapposBlock harmonicPointBlock pointOfPapposForPencilsBlock e1 f1 g1 e2 f2 g2 |
sketch _ DrGeoSketch new.

harmonicPointBlock _ [ :points :lines |
	| pt1 pt2 pt3 base pt1Line1 pt1Line2 pt3Line IP IR IS IQ pt2Line1 pt2Line2 pt4Line |
	pt1 _ points at:1.
	pt2 _ points at:2.
	pt3 _ points at:3.
	base _ lines at:1.
	pt1Line1 _ lines at:2.
	pt1Line2 _ lines at:3.
	pt3Line _ lines at:4.
	
	IP _ sketch intersectionOf:pt3Line and:pt1Line1.
	IP hide.
       IR _ sketch intersectionOf:pt3Line and:pt1Line2.
	IR hide.
       pt2Line1 _ sketch line:pt2 to:IP.
	pt2Line1 hide.
       IS _ sketch intersectionOf:pt1Line2 and:pt2Line1.
	IS hide.
       pt2Line2 _ sketch line:pt2 to:IR.
	pt2Line2 hide.
       IQ _ sketch intersectionOf:pt2Line2 and:pt1Line1.
	IQ hide.
       pt4Line _ sketch line:IS to:IQ.
	pt4Line hide.
       sketch intersectionOf: pt4Line and:base.
	].

pointOfPapposForPencilsBlock _ [ :array1 :array2 |
	|
	pap1 pap2 
	pt3pt1 pt4pt1 pt5pt1
	pt3pt2 pt4pt2 pt5pt2
	pt4pt1pt5pt2
	pt5pt1pt4pt2
	pt3pt1pt5pt2
	pt5pt1pt3pt2
	|
	pt3pt1 _ array1 at:1.
	pt4pt1 _ array1 at:2.
	pt5pt1 _ array1 at:3.
	pt3pt2 _ array2 at:1.
	pt4pt2 _ array2 at:2.
	pt5pt2 _ array2 at:3.
	
	pt4pt1pt5pt2 _ sketch intersectionOf:pt4pt1 and:pt5pt2.
pt5pt1pt4pt2 _ sketch intersectionOf:pt5pt1 and:pt4pt2.
pt3pt1pt5pt2 _ sketch intersectionOf:pt3pt1 and:pt5pt2.
pt5pt1pt3pt2 _ sketch intersectionOf:pt5pt1 and:pt3pt2.
pap1 _ sketch line:pt4pt1pt5pt2 to:pt5pt1pt4pt2.
pt4pt1pt5pt2 hide.
pt5pt1pt4pt2 hide.
pt3pt1pt5pt2 hide.
pt5pt1pt3pt2 hide.
pap1 hide.
pap2 _ sketch line:pt3pt1pt5pt2 to:pt5pt1pt3pt2.
pap2 hide.
sketch intersectionOf:pap1 and:pap2.
	].

pointOfPapposBlock _ [ :centers :points |
		|
	pt1 pt2 pt3 pt4 pt5
	pt3pt1 pt4pt1 pt5pt1
	pt3pt2 pt4pt2 pt5pt2
	|
	pt1 _ centers at:1.
	pt2 _ centers at:2.
	pt3 _ points at:1.
	pt4 _ points at:2.
	pt5 _ points at:3.
	pt3pt1 _ sketch line:pt3 to:pt1.
	pt3pt1 hide.
	pt4pt1 _ sketch line:pt4 to:pt1.
	pt4pt1 hide.
	pt5pt1 _ sketch line:pt5 to:pt1.
	pt5pt1 hide.
	pt3pt2 _ sketch line:pt3 to:pt2.
	pt3pt2 hide.
	pt4pt2 _ sketch line:pt4 to:pt2.
	pt4pt2 hide.
	pt5pt2 _ sketch line:pt5 to:pt2.
	pt5pt2 hide.
	pointOfPapposForPencilsBlock value:{ pt3pt1. pt4pt1. pt5pt1 } value:{ pt3pt2. pt4pt2. pt5pt2 }
	].

o1 _ sketch point:(-3@3).
o1 cross.o1 name:'o'.
o2 _ sketch point:(3@1).
o2 cross.
o _ sketch line:o1 to:o2.

A _ sketch point:(0@1).
A cross.A name:'A'.
B _ sketch point:(-2@-3).
B cross.B name:'B'.
C _ sketch point:(2@-3).
C cross.C name:'C'.
D _ sketch point:(0@-2).
D cross.D name:'D'.
a _ sketch line:A to:C.
b _ sketch line:C to:B.
c _ sketch line:C to:D.
d _ sketch line:D to:B.
e _ sketch line:A to:B.
f _ sketch line:A to:D.
E _ sketch intersectionOf:e and:c.
E color:Color green.E name:'E'.
F _ sketch intersectionOf:a and:d.
F color:Color green.F name:'F'.
G _ sketch intersectionOf:f and:b.
G color:Color green.G name:'G'.
x _ sketch line:E to:F.
y _ sketch line:F to:G.
z _ sketch line:E to:G.
x color:Color green.
y color:Color green.
z color:Color green.

O _ OrderedCollection new.

O add:(sketch intersectionOf:a and:o).
O add:(sketch intersectionOf:b and:o).
O add:(sketch intersectionOf:c and:o).
O add:(sketch intersectionOf:d and:o).
O add:(sketch intersectionOf:e and:o).
O add:(sketch intersectionOf:f and:o).

(O at:1) name:'a'.
(O at:2) name:'b'.
(O at:3) name:'c'.
(O at:4) name:'d'.
(O at:5) name:'e'.
(O at:6) name:'f'.

Y _ harmonicPointBlock value:{ A.C.(O at:1) } value:{a.e.f.o }.
Y name:'Y'.
Y color:Color green.
Z _ harmonicPointBlock value:{ C.B.(O at:2) } value:{b.a.c.o }.
Z name:'Z'.
Z color:Color green.

conic _ OrderedCollection new.
conic add:E.
conic add:F.
conic add:G.
conic add:Y.
conic add:Z.

e1 _ sketch line:Y to:E.e1 hide.
f1 _ sketch line:Y to:F.f1 hide.
g1 _ sketch line:Y to:G.g1 hide.
e2 _ sketch line:Z to:E.e2 hide.
f2 _ sketch line:Z to:F.f2 hide.
g2 _ sketch line:Z to:G.g2 hide.

P _ pointOfPapposForPencilsBlock value:{ e1. f1. g1 } value:{ e2. f2. g2. }.
P name:'P'.

-3.75 to: 3.75 by:0.25 do: [ :i |
	| X xc1 p |
X _ sketch point:(i@-3.5).
X cross.
x _ sketch line:X to:Y.
xc1 _ sketch intersectionOf:x and:g2.
xc1 hide.
p _ sketch line:P to:xc1.
p hide.
X _ sketch intersectionOf:p and:g1.
X hide.
p _ sketch line:Z to:X.
p hide.
X _ sketch intersectionOf:x and:p.
X color:(Color green).
conic add:X.
].

T _ harmonicPointBlock value:{ C.D.(O at:3) } value:{c.a.b.o }.
T color:(Color green).

T _ harmonicPointBlock value:{ B.D.(O at:4) } value:{d.b.e.o }.
T color:(Color green).

T _ harmonicPointBlock value:{ A.B.(O at:5) } value:{e.a.f.o }.
T color:(Color green).

T _ harmonicPointBlock value:{ A.D.(O at:6) } value:{f.a.e.o }.
T color:(Color green).
