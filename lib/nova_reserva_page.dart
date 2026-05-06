import 'package:flutter/material.dart';
import 'lab_room.dart';
import 'reservation_store.dart';
import 'custom_button.dart';

class NovaReservaPage extends StatefulWidget {
  final LabRoom lab;

  NovaReservaPage({required this.lab});

  @override
  State<NovaReservaPage> createState() => _NovaReservaPageState();
}

class _NovaReservaPageState extends State<NovaReservaPage> {
  String turnoSelecionado = "";
  String horarioSelecionado = "";

  final observacaoController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (!widget.lab.matutinoReservado) {
      turnoSelecionado = "Matutino";
      horarioSelecionado = "08:00 às 10:40";
    } else if (!widget.lab.noturnoReservado) {
      turnoSelecionado = "Noturno";
      horarioSelecionado = "19:00 às 21:45";
    }
  }

  bool turnoReservado(String turno) {
    if (turno == "Matutino") {
      return widget.lab.matutinoReservado;
    }

    return widget.lab.noturnoReservado;
  }

  void selecionarTurno(String turno, String horario) {
    if (turnoReservado(turno)) return;

    setState(() {
      turnoSelecionado = turno;
      horarioSelecionado = horario;
    });
  }

  @override
  Widget build(BuildContext context) {
    final laboratorioTotalmenteOcupado =
        widget.lab.matutinoReservado && widget.lab.noturnoReservado;

    return Scaffold(
      backgroundColor: Color(0xFF140022),
      appBar: AppBar(
        backgroundColor: Color(0xFF2A0755),
        title: Text(
          "Nova Reserva",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Sala selecionada", style: _labelStyle()),
                SizedBox(height: 8),

                Container(
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Color(0xFF2A1040),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.purpleAccent),
                  ),
                  child: Row(
                    children: [
                      Text(widget.lab.icon, style: TextStyle(fontSize: 26)),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.lab.name,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                            Text(
                              "Capacidade: ${widget.lab.capacity.replaceAll("Cap. ", "")} pessoas",
                              style: TextStyle(color: Colors.white60),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 22),

                Text("Selecione o turno", style: _labelStyle()),
                SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(
                      child: _turnoButton(
                        "Matutino",
                        "08:00 às 10:40",
                        Icons.wb_sunny_outlined,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: _turnoButton(
                        "Noturno",
                        "19:00 às 21:45",
                        Icons.nightlight_round,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 22),

                Text("Data", style: _labelStyle()),
                SizedBox(height: 8),
                _fieldBox("Hoje", Icons.calendar_month),

                SizedBox(height: 22),

                Text("Horário reservado", style: _labelStyle()),
                SizedBox(height: 8),

                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color(0xFF2A1040),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.purpleAccent),
                  ),
                  child: Column(
                    children: [
                      Text(
                        turnoSelecionado.isEmpty
                            ? "Nenhum turno disponível"
                            : turnoSelecionado,
                        style: TextStyle(
                          color: Colors.purpleAccent,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        horarioSelecionado.isEmpty
                            ? "Laboratório ocupado nos dois turnos"
                            : horarioSelecionado,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 22),

                Text("Observação (opcional)", style: _labelStyle()),
                SizedBox(height: 8),

                TextField(
                  controller: observacaoController,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Ex: Aula prática, revisão, projeto...",
                    hintStyle: TextStyle(color: Colors.white54),
                    filled: true,
                    fillColor: Color(0xFF2A1040),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                SizedBox(height: 40),

                GlowButton(
                  text: laboratorioTotalmenteOcupado
                      ? "Laboratório indisponível"
                      : "Confirmar Reserva",
                  onPressed: () {
                    if (laboratorioTotalmenteOcupado ||
                        turnoSelecionado.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Esse laboratório já está ocupado."),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    if (turnoSelecionado == "Matutino") {
                      widget.lab.matutinoReservado = true;
                    } else {
                      widget.lab.noturnoReservado = true;
                    }

                    ReservationStore.minhasReservas.add({
                      "lab": widget.lab.name,
                      "data": "Hoje",
                      "turno": turnoSelecionado,
                      "horario": horarioSelecionado,
                      "status": "Ativa",
                      "observacao": observacaoController.text,
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Reserva confirmada com sucesso!"),
                        backgroundColor: Colors.deepPurple,
                      ),
                    );

                    Navigator.pop(context);
                  },
                ),

                SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _turnoButton(String turno, String horario, IconData icon) {
    final selected = turnoSelecionado == turno;
    final reservado = turnoReservado(turno);

    return GestureDetector(
      onTap: reservado ? null : () => selecionarTurno(turno, horario),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: reservado
              ? Colors.redAccent.withOpacity(0.15)
              : selected
              ? Colors.deepPurple
              : Color(0xFF2A1040),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: reservado
                ? Colors.redAccent
                : selected
                ? Colors.purpleAccent
                : Colors.white24,
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Icon(
              reservado ? Icons.lock : icon,
              color: reservado
                  ? Colors.redAccent
                  : selected
                  ? Colors.white
                  : Colors.white54,
              size: 28,
            ),
            SizedBox(height: 8),
            Text(
              turno,
              style: TextStyle(
                color: reservado
                    ? Colors.redAccent
                    : selected
                    ? Colors.white
                    : Colors.white70,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),
            Text(
              reservado ? "Reservado" : horario,
              style: TextStyle(
                color: reservado
                    ? Colors.redAccent
                    : selected
                    ? Colors.white70
                    : Colors.white38,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fieldBox(String text, IconData icon) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Color(0xFF2A1040),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Icon(icon, color: Colors.purpleAccent),
        ],
      ),
    );
  }

  TextStyle _labelStyle() {
    return TextStyle(
      color: Colors.white60,
      fontWeight: FontWeight.bold,
    );
  }
}