import 'package:flutter/material.dart';

typedef Photo = ({
  String asset,
  String title,
  String description,
  IconData icon,
});

const photos = <Photo>[
  (
    asset: 'assets/images/lake.jpg',
    title: 'Горное озеро',
    description: 'Тихая вода, прохладный воздух и горы на горизонте.',
    icon: Icons.landscape_outlined,
  ),
  (
    asset: 'assets/images/forest.jpg',
    title: 'Зелёный лес',
    description: 'Солнечные лучи пробиваются сквозь густые кроны деревьев.',
    icon: Icons.forest_outlined,
  ),
  (
    asset: 'assets/images/desert.jpg',
    title: 'Скалы пустыни',
    description: 'Красные скалы и бескрайнее пространство пустыни.',
    icon: Icons.terrain_outlined,
  ),
  (
    asset: 'assets/images/ocean.jpg',
    title: 'Морской горизонт',
    description: 'Ритм волн и встреча двух оттенков синего.',
    icon: Icons.waves,
  ),
  (
    asset: 'assets/images/waterfall.jpg',
    title: 'Водопад',
    description: 'Поток воды среди скал и зелени.',
    icon: Icons.water_drop_outlined,
  ),
];
