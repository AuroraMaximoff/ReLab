import 'package:flutter/material.dart';
import 'reservation_store.dart';

class MinhasReservasPage extends StatefulWidget {
  @override
  State<MinhasReservasPage> createState() => _MinhasReservasPageState();
}

class _MinhasReservasPageState extends State<MinhasReservasPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF140022),
      appBar: AppBar(
        backgroundColor: Color(0xFF2A0755),
        title: Text(
          "Minhas Reservas",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Icon(Icons.notifications_none),
          SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionTitle(
                  "ATIVAS",
                  "${ReservationStore.minhasReservas.length} reservas",
                ),

                SizedBox(height: 10),

                if (ReservationStore.minhasReservas.isEmpty)
                  Text(
                    "Nenhuma reserva ativa.",
                    style: TextStyle(color: Colors.white54),
                  )
                else
                  ...ReservationStore.minhasReservas.map((reserva) {
                    return _activeCard(reserva);
                  }).toList(),

                SizedBox(height: 24),

                _sectionTitle("HISTÓRICO", "Ver tudo"),

                SizedBox(height: 10),

                ...ReservationStore.historico.map((reserva) {
                  return _historyCard(reserva);
                }).toList(),

                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String left, String right) {
    return Row(
      children: [
        Expanded(
          child: Text(
            left,
            style: TextStyle(
              color: Colors.white54,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Text(
          right,
          style: TextStyle(
            color: Colors.purpleAccent,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _activeCard(Map<String, String> reserva) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF271238),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.purpleAccent.withOpacity(0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.circle, color: Colors.greenAccent, size: 10),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  reserva["lab"]!,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 8),

          Text(
            "📅 ${reserva["data"]}, ${reserva["turno"]}",
            style: TextStyle(color: Colors.white60),
          ),
          Text(
            "⏰ ${reserva["horario"]}",
            style: TextStyle(color: Colors.white60),
          ),
          Text(
            "👤 Reservado por: você",
            style: TextStyle(color: Colors.white60),
          ),

          if (reserva["observacao"] != null &&
              reserva["observacao"]!.isNotEmpty)
            Text(
              "📝 ${reserva["observacao"]}",
              style: TextStyle(color: Colors.white60),
            ),

          SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _smallButton(
                  "Cancelar",
                  Colors.redAccent.withOpacity(0.15),
                  Colors.redAccent,
                      () {
                    setState(() {
                      final lab = ReservationStore.labs.firstWhere(
                            (item) => item.name == reserva["lab"],
                      );

                      if (reserva["turno"] == "Matutino") {
                        lab.matutinoReservado = false;
                      } else {
                        lab.noturnoReservado = false;
                      }

                      ReservationStore.minhasReservas.remove(reserva);
                    });
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _historyCard(Map<String, String> reserva) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF271238),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(Icons.circle, color: Colors.redAccent, size: 10),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              reserva["lab"]!,
              style: TextStyle(
                color: Colors.white54,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallButton(
      String text,
      Color bg,
      Color color,
      VoidCallback onTap,
      ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.7)),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}