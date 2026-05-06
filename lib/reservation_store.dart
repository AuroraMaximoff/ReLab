import 'lab_room.dart';

class ReservationStore {
  static List<LabRoom> labs = [
    LabRoom(
      name: "Lab. Química 01",
      capacity: "Cap. 30",
      block: "Bloco A",
      icon: "🧪",
    ),
    LabRoom(
      name: "Lab. Informática 02",
      capacity: "Cap. 40",
      block: "Bloco B",
      icon: "💻",
      matutinoReservado: true,
    ),
    LabRoom(
      name: "Lab. Biologia 03",
      capacity: "Cap. 25",
      block: "Bloco C",
      icon: "🧬",
      noturnoReservado: true,
    ),
    LabRoom(
      name: "Lab. Eletrônica 04",
      capacity: "Cap. 20",
      block: "Bloco A",
      icon: "🔌",
    ),
    LabRoom(
      name: "Lab. Física 05",
      capacity: "Cap. 35",
      block: "Bloco D",
      icon: "⚛️",
      matutinoReservado: true,
      noturnoReservado: true,
    ),
  ];

  static List<Map<String, String>> minhasReservas = [];

  static List<Map<String, String>> historico = [
    {
      "lab": "Lab. Informática 02",
      "data": "Ontem",
      "turno": "Matutino",
      "horario": "08:00 às 10:40",
      "status": "Concluído",
    }
  ];
}