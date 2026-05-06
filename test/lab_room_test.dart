import 'package:flutter_test/flutter_test.dart';
import 'package:projeto2/lab_room.dart';

void main() {
  group("LabRoom", () {
    test("status começa como Livre", () {
      final lab = LabRoom(
        name: "Lab Teste",
        capacity: "Cap. 30",
        block: "Bloco A",
        icon: "💻",
      );

      expect(lab.status, "Livre");
    });

    test("status fica Parcial quando matutino está reservado", () {
      final lab = LabRoom(
        name: "Lab Teste",
        capacity: "Cap. 30",
        block: "Bloco A",
        icon: "💻",
        matutinoReservado: true,
      );

      expect(lab.status, "Parcial");
    });

    test("status fica Parcial quando noturno está reservado", () {
      final lab = LabRoom(
        name: "Lab Teste",
        capacity: "Cap. 30",
        block: "Bloco A",
        icon: "💻",
        noturnoReservado: true,
      );

      expect(lab.status, "Parcial");
    });

    test("status fica Ocupado quando os dois turnos estão reservados", () {
      final lab = LabRoom(
        name: "Lab Teste",
        capacity: "Cap. 30",
        block: "Bloco A",
        icon: "💻",
        matutinoReservado: true,
        noturnoReservado: true,
      );

      expect(lab.status, "Ocupado");
    });
  });
}