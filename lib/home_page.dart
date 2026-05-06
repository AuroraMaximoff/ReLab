import 'package:flutter/material.dart';
import 'lab_room.dart';
import 'reservation_store.dart';
import 'nova_reserva_page.dart';
import 'minhas_reservas_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String filtro = "Todos";
  String busca = "";

  Color bg = Color(0xFF140022);
  Color card = Color(0xFF271238);
  Color purple = Color(0xFF7C3AED);

  List<LabRoom> get labsFiltrados {
    return ReservationStore.labs.where((lab) {
      final matchBusca = lab.name.toLowerCase().contains(busca.toLowerCase());

      if (filtro == "Disponíveis") {
        return matchBusca && lab.status == "Livre";
      }

      if (filtro == "Ocupados") {
        return matchBusca && lab.status == "Ocupado";
      }

      return matchBusca;
    }).toList();
  }

  Color statusColor(String status) {
    if (status == "Livre") return Colors.tealAccent;
    if (status == "Ocupado") return Colors.redAccent;
    return Colors.orangeAccent;
  }

  @override
  Widget build(BuildContext context) {
    final livres =
        ReservationStore.labs.where((lab) => lab.status == "Livre").length;
    final ocupados =
        ReservationStore.labs.where((lab) => lab.status == "Ocupado").length;
    final parcial =
        ReservationStore.labs.where((lab) => lab.status == "Parcial").length;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: Color(0xFF2A0755),
        title: Text(
          "Laboratórios",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MinhasReservasPage()),
              );
              setState(() {});
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  _filterButton("Todos"),
                  _filterButton("Disponíveis"),
                  _filterButton("Ocupados"),
                ],
              ),

              SizedBox(height: 16),

              TextField(
                onChanged: (value) {
                  setState(() {
                    busca = value;
                  });
                },
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Buscar sala...",
                  hintStyle: TextStyle(color: Colors.white54),
                  prefixIcon: Icon(Icons.search, color: Colors.purpleAccent),
                  filled: true,
                  fillColor: card,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(color: Colors.white24),
                  ),
                ),
              ),

              SizedBox(height: 16),

              Row(
                children: [
                  _infoBox("$livres", "Livres", Colors.tealAccent),
                  _infoBox("$ocupados", "Ocupados", Colors.redAccent),
                  _infoBox("$parcial", "Parcial", Colors.orangeAccent),
                ],
              ),

              SizedBox(height: 16),

              Expanded(
                child: ListView.builder(
                  itemCount: labsFiltrados.length,
                  itemBuilder: (context, index) {
                    return _labCard(labsFiltrados[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _filterButton(String text) {
    final selected = filtro == text;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            filtro = text;
          });
        },
        child: Container(
          margin: EdgeInsets.only(right: 8),
          padding: EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: selected ? purple : card,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                color: selected ? Colors.white : Colors.white54,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoBox(String number, String label, Color color) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(right: 8),
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          children: [
            Text(
              number,
              style: TextStyle(
                color: color,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }

  Widget _labCard(LabRoom lab) {
    return GestureDetector(
      onTap: () async {
        if (lab.status != "Ocupado") {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => NovaReservaPage(lab: lab),
            ),
          );
          setState(() {});
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Esse laboratório está ocupado nos dois turnos."),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 14),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: statusColor(lab.status).withOpacity(0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Text(
                  lab.icon,
                  style: TextStyle(fontSize: 24),
                ),
              ),
            ),

            SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lab.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "${lab.capacity} • ${lab.block}",
                    style: TextStyle(
                      color: Colors.white54,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Manhã: ${lab.matutinoReservado ? "Reservado" : "Livre"} • Noite: ${lab.noturnoReservado ? "Reservado" : "Livre"}",
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: statusColor(lab.status)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                lab.status,
                style: TextStyle(
                  color: statusColor(lab.status),
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}