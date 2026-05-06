class LabRoom {
  final String name;
  final String capacity;
  final String block;
  final String icon;

  bool matutinoReservado;
  bool noturnoReservado;

  LabRoom({
    required this.name,
    required this.capacity,
    required this.block,
    required this.icon,
    this.matutinoReservado = false,
    this.noturnoReservado = false,
  });

  String get status {
    if (matutinoReservado && noturnoReservado) return "Ocupado";
    if (matutinoReservado || noturnoReservado) return "Parcial";
    return "Livre";
  }
}