// 율린 공간활용 3D 프린팅 · B1 압축봉 클램프 선반 (욕실)
// 샤워부스 압축봉에 볼트 2개로 고정하는 선반. 벽에 구멍을 내지 않습니다. PETG 권장.
// 부품 2개: 선반(앞 클램프 포함) + 뒤 클램프. M4×20 볼트 2개, M4 너트 2개.

/* [압축봉] */
// 압축봉 지름 (mm): 22, 25, 32 등
pole_d = 25;

/* [선반] */
shelf_w = 180;
shelf_d = 110;
rim_h = 28;
clip_h = 46;

/* [출력] */
// both = 한 판에 두 부품, front/back = 따로, assembled = 조립 모습 (출력용 아님)
part = "both"; // [both, front, back, assembled]

/* [Hidden] */
$fn = 64;
wall = 2.4;
floor_t = 2.0;
bolt_d = 4.4;
nut_af = 7.0;
ri = pole_d / 2 + 0.2;
ro = ri + 4;
yc = -ro + 1;
lug = 11;

module rr(w, d, r) { translate([r, r]) offset(r = r) square([w - 2 * r, d - 2 * r]); }

module tray() {
  difference() {
    translate([-shelf_w / 2, 0, 0]) linear_extrude(rim_h) rr(shelf_w, shelf_d, 18);
    translate([-shelf_w / 2 + wall, wall, floor_t]) linear_extrude(rim_h) rr(shelf_w - 2 * wall, shelf_d - 2 * wall, 18 - wall);
    for (x = [-shelf_w / 2 + 16 : 14 : shelf_w / 2 - 16], y = [14 : 14 : shelf_d - 14])
      translate([x, y, -1]) cylinder(d = 6, h = floor_t + 2, $fn = 24);
  }
}

module lug_holes() {
  for (s = [-1, 1], z = [10, clip_h - 10])
    translate([s * (ro + lug / 2), 0, z]) rotate([90, 0, 0]) cylinder(d = bolt_d, h = 100, center = true, $fn = 24);
}

module half(front) {
  sy = front ? 1 : -1;
  difference() {
    union() {
      intersection() {
        cylinder(r = ro, h = clip_h);
        translate([-ro - 1, front ? 0.5 : -ro - 1, 0]) cube([2 * ro + 2, ro + 0.5, clip_h]);
      }
      for (s = [-1, 1]) translate([s > 0 ? ri + 1 : -ro - lug, front ? 0.5 : -6, 0]) cube([ro - ri - 1 + lug, 5.5, clip_h]);
    }
    translate([0, 0, -1]) cylinder(r = ri, h = clip_h + 2);
    lug_holes();
    if (!front)
      for (s = [-1, 1], z = [10, clip_h - 10])
        translate([s * (ro + lug / 2), -6 + 3.2, z]) rotate([90, 0, 0]) rotate([0, 0, 30]) cylinder(d = nut_af / cos(30) + 0.3, h = 4, $fn = 6);
  }
}

// 클램프 링과 선반 뒷벽 사이를 채우는 목 (선반 하중이 여기로 전달)
module neck() {
  difference() {
    translate([-14, yc + 0.5, 0]) cube([28, -yc - 0.5 + wall, rim_h]);
    translate([0, yc, -1]) cylinder(r = ri, h = rim_h + 2);
  }
}

module front_part() { union() { tray(); translate([0, yc, 0]) half(true); neck(); } }
module back_part() { translate([0, yc, 0]) half(false); }

if (part == "front" || part == "both" || part == "assembled") front_part();
if (part == "back") back_part();
if (part == "both") translate([0, -2 * ro - 14, 0]) back_part();
if (part == "assembled") back_part();
