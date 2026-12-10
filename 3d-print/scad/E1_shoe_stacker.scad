// 율린 공간활용 3D 프린팅 · E1 신발 2단 슬롯
// 신발장 한 칸에 신발 한 짝을 위아래로 넣습니다.
// 위 선반과 뒷기둥은 속이 빈 상자(트러스) 단면이라 가볍고 덜 처집니다.
// 옆으로 눕혀 출력(단면이 바닥), 서포트 없음. 마름모 구멍은 위끝이 45°라 그대로 출력됩니다.
// 한 켤레 = 2개.

/* [크기] */
// 슬롯 길이 (mm). 220 베드는 210까지
L = 210;
// 위 선반 높이 (mm): 아래 신발 높이 + 여유
H = 120;
// 폭 = 출력 높이 (mm)
W = 100;
// 위 선반에 마름모 구멍 (무게 절감, 출력 시간은 늘어남)
windows = false;

/* [Hidden] */
box = 12;      // 선반·기둥 상자 깊이
sk = 1.3;      // 상자 겉판 (0.4 노즐 3줄)
wb = 1.0;      // 트러스 살
pl = 2.0;      // 바닥판 (신발장 바닥에 그대로 닿음)
lip = 7;       // 앞 턱 높이
xs = 8;        // 선반 앞끝
cx = L - box;  // 기둥 안쪽 면
g = 14;        // 모서리 보강 삼각형
$fn = 20;

module zig(a, b, lo, hi, n, vertical = false) {
  for (i = [0 : n - 1]) {
    p0 = a + i * (b - a) / n;
    p1 = a + (i + 1) * (b - a) / n;
    q0 = i % 2 == 0 ? lo : hi;
    q1 = i % 2 == 0 ? hi : lo;
    hull() {
      translate(vertical ? [q0, p0] : [p0, q0]) circle(d = wb);
      translate(vertical ? [q1, p1] : [p1, q1]) circle(d = wb);
    }
  }
}

module profile() {
  // 바닥판
  square([L, pl]);
  // 뒷기둥 상자
  translate([cx, 0]) square([sk, H]);
  translate([L - sk, 0]) square([sk, H]);
  zig(pl, H - box, cx + sk / 2, L - sk / 2, round((H - box - pl) / 20), true);
  // 위 선반 상자
  translate([xs, H - box]) square([cx - xs, sk]);
  translate([xs, H - sk]) square([L - xs, sk]);
  translate([xs, H - box]) square([2.4, box]);
  translate([xs, H]) square([2.4, lip]);
  zig(xs + 2.4, cx, H - box + sk / 2, H - sk / 2, round((cx - xs) / 24));
  // 모서리 보강
  polygon([[cx, pl], [cx, pl + g], [cx - g, pl]]);
  polygon([[cx, H - box], [cx, H - box - g], [cx - g, H - box]]);
}

// y 방향으로 뚫는 마름모 (x–z 평면, 위아래 끝이 45°)
module dia_y(x, z, d, y0, y1) {
  translate([x, (y0 + y1) / 2, z]) rotate([0, 45, 0])
    cube([d / sqrt(2), y1 - y0, d / sqrt(2)], center = true);
}

// 엇갈린 마름모 격자: x 범위, 대각선 d, 간격 p
module lattice(x0, x1, d, p, y0, y1) {
  rim = d / 2 + 6;
  for (i = [0 : floor((x1 - x0) / (p / 2))]) {
    x = x0 + i * p / 2;
    for (z = [rim + (i % 2) * p / 2 : p : W - rim + 0.01]) dia_y(x, z, d, y0, y1);
  }
}

difference() {
  linear_extrude(W) offset(r = 0.4) offset(delta = -0.4) profile();
  if (windows) {
    // 위 선반: 앞쪽 2/3만 (뿌리 쪽은 힘이 커서 그대로 둠)
    lattice(xs + 18, cx - 50, 20, 26, H - box - 1, H + 1);
  }
}
