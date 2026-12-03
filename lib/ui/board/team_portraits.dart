import 'package:flutter/material.dart';

import '../../game.dart';

const _redPortraits = [
  (path: 'assets/teams/red/portrait.png', alignment: Alignment(0.18, -0.55)),
  (path: 'assets/teams/red/portrait-2.png', alignment: Alignment(0.07, 0.44)),
  (path: 'assets/teams/red/portrait-3.png', alignment: Alignment(0, -0.45)),
  (path: 'assets/teams/red/portrait-4.png', alignment: Alignment(0, 0.32)),
  (path: 'assets/teams/red/portrait-5.png', alignment: Alignment(-0.14, -0.5)),
  (path: 'assets/teams/red/portrait-6.png', alignment: Alignment(-0.07, -0.57)),
  (path: 'assets/teams/red/portrait-7.png', alignment: Alignment(0.02, -0.62)),
  (path: 'assets/teams/red/portrait-8.png', alignment: Alignment(0.04, -0.92)),
  (path: 'assets/teams/red/portrait-9.png', alignment: Alignment(-0.08, -0.68)),
];

const _bluePortraits = [
  (path: 'assets/teams/blue/portrait.png', alignment: Alignment(-0.22, -0.57)),
  (path: 'assets/teams/blue/portrait-2.png', alignment: Alignment(0, -0.6)),
  (path: 'assets/teams/blue/portrait-3.png', alignment: Alignment(0.25, -0.36)),
  (path: 'assets/teams/blue/portrait-4.png', alignment: Alignment(0.8, -0.65)),
  (path: 'assets/teams/blue/portrait-5.png', alignment: Alignment(-0.07, -0.6)),
  (
    path: 'assets/teams/blue/portrait-6.png',
    alignment: Alignment(-0.32, -0.52),
  ),
  (
    path: 'assets/teams/blue/portrait-7.png',
    alignment: Alignment(-0.06, -0.08),
  ),
  (path: 'assets/teams/blue/portrait-8.png', alignment: Alignment(0, -0.89)),
  (path: 'assets/teams/blue/portrait-9.png', alignment: Alignment(0, -0.67)),
];

const _neutralPortraits = [
  (
    path: 'assets/teams/neutral/portrait-1.png',
    alignment: Alignment(0.05, -0.7),
  ),
  (
    path: 'assets/teams/neutral/portrait-2.png',
    alignment: Alignment(-0.17, -0.55),
  ),
  (
    path: 'assets/teams/neutral/portrait-3.png',
    alignment: Alignment(-0.09, -0.8),
  ),
  (
    path: 'assets/teams/neutral/portrait-4.png',
    alignment: Alignment(-0.27, -0.7),
  ),
  (path: 'assets/teams/neutral/portrait-5.png', alignment: Alignment(0, -0.55)),
  (
    path: 'assets/teams/neutral/portrait-6.png',
    alignment: Alignment(-0.04, -0.75),
  ),
  (
    path: 'assets/teams/neutral/portrait-7.png',
    alignment: Alignment(-0.38, -0.64),
  ),
  (
    path: 'assets/teams/neutral/portrait-8.png',
    alignment: Alignment(-0.35, -0.65),
  ),
];

List<({String path, Alignment alignment})> portraitsFor(Faction faction) =>
    switch (faction) {
      Faction.red => _redPortraits,
      Faction.blue => _bluePortraits,
      Faction.neutral => _neutralPortraits,
      Faction.trap => const [
        (
          path: 'assets/teams/death/portrait.png',
          alignment: Alignment(0, -0.4),
        ),
      ],
    };
