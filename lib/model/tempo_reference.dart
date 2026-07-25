enum TempoReference {
  whole(1.0),
  half(2.0),
  quarter(4.0),
  eighth(8.0),
  sixteenth(16.0);

  /// Сколько таких длительностей содержится в целой ноте.
  final double unitsPerWholeNote;

  const TempoReference(this.unitsPerWholeNote);
}