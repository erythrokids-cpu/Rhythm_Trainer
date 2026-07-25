class PerformanceModel {
  final String id;

  final String rhythmPatternId;

  final String name;

  /// Смещение каждого события относительно базового рисунка.
  /// Значения задаются в долях цикла.
  final List<double> phaseOffsets;

  const PerformanceModel({
    required this.id,
    required this.rhythmPatternId,
    required this.name,
    required this.phaseOffsets,
  });
}