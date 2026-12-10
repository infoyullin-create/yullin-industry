// 율린 공간활용 3D 프린팅 · P2 슬라이드 봉지 집게
// 봉지 입구를 막대에 한 번 감고 슬리브를 밀어 끼웁니다. 부품 2개, 서포트 없음.

/* [크기] */
// 집게 길이 (mm): 봉지 폭에 맞춤
L = 120;
// 막대-슬리브 끼움 여유 (mm). 헐거우면 줄이세요
fit = 0.25;

/* [출력] */
part = "both"; // [both, rod, sleeve, assembled]

/* [Hidden] */
$fn = 32;
rod = 7;
ch = rod + 2 * fit;
sw = ch + 2 * 2.4;
sh = ch + 2 + 2;
slot = 4.4;

module rod_part() {
  hull() {
    translate([2, 0, 0]) rotate([0, 90, 0]) linear_extrude(L - 4) translate([-rod / 2, 0]) offset(r = 1) offset(delta = -1) square(rod, center = true);
    translate([0, 0, 0.8]) rotate([0, 90, 0]) linear_extrude(L) translate([-rod / 2 + 0.8, 0]) offset(r = 1) offset(delta = -1) square(rod - 1.6, center = true);
  }
  difference() {
    translate([L - 1, -9, 0]) cube([20, 18, 3]);
    translate([L + 11, 0, -1]) cylinder(d = 8, h = 5);
  }
}

module sleeve2d() {
  difference() {
    translate([-sw / 2, 0]) offset(r = 1.5) offset(delta = -1.5) square([sw, sh]);
    translate([-ch / 2, 2]) square([ch, ch]);
    translate([-slot / 2, 2 + ch - 1]) square([slot, 10]);
  }
}
module sleeve_part() { translate([6, 0, 0]) rotate([90, 0, 90]) linear_extrude(L - 12) sleeve2d(); }

if (part == "rod" || part == "both") rod_part();
if (part == "sleeve") sleeve_part();
if (part == "both") translate([0, 22, 0]) sleeve_part();
if (part == "assembled") {
  rod_part();
  translate([0, 0, -2 - fit]) sleeve_part();
}
