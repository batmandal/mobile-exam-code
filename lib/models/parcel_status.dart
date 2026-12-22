enum ParcelStatus {
  registered('Бүртгүүлсэн'),
  atWarehouse('Агуулахад ирсэн'),
  inTransit('Тээвэрлэж байна'),
  arrivedInUb('УБ-д ирсэн'),
  delivered('Олгосон');

  const ParcelStatus(this.label);

  final String label;

  ParcelStatus? get next {
    final nextIndex = index + 1;
    return nextIndex < values.length ? values[nextIndex] : null;
  }
}
