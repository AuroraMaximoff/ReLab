import 'package:flutter_test/flutter_test.dart';
import 'package:projeto2/reservation_store.dart';

void main() {
  group("ReservationStore", () {
    test("lista de laboratórios não começa vazia", () {
      expect(ReservationStore.labs.isNotEmpty, true);
    });

    test("permite adicionar reserva em minhasReservas", () {
      ReservationStore.minhasReservas.clear();

      ReservationStore.minhasReservas.add({
        "lab": "Lab. Teste",
        "data": "Hoje",
        "turno": "Matutino",
        "horario": "08:00 às 10:40",
        "status": "Ativa",
      });

      expect(ReservationStore.minhasReservas.length, 1);
      expect(ReservationStore.minhasReservas.first["turno"], "Matutino");
    });

    test("permite remover reserva de minhasReservas", () {
      ReservationStore.minhasReservas.clear();

      final reserva = {
        "lab": "Lab. Teste",
        "data": "Hoje",
        "turno": "Noturno",
        "horario": "19:00 às 21:45",
        "status": "Ativa",
      };

      ReservationStore.minhasReservas.add(reserva);
      ReservationStore.minhasReservas.remove(reserva);

      expect(ReservationStore.minhasReservas.isEmpty, true);
    });
  });
}
