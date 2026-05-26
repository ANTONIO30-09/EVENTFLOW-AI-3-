import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../guests/guest_control_screen.dart';

class EventDetailScreen extends StatelessWidget {
  final String eventId;
  const EventDetailScreen({super.key, required this.eventId});

  EventDetail _getEventDetail(String id) {
    switch (id) {
      case '1':
        return EventDetail(
          id: id,
          title: 'Boda Señor Alberto Gonzales',
          subtitle: 'Boda Salón Principal',
          dateLocation: 'Hoy - Viernes 24 Abril - 19:00 Cochabamba',
          totalGuests: 100,
          arrivedGuests: 70,
          totalItems: 200,
          checkInProgress: 0.70,
          inventoryProgress: 0.90,
          assemblyProgress: 1.0,
        );
      case '2':
        return EventDetail(
          id: id,
          title: '15 Años Joven Celeste García',
          subtitle: 'Fiesta Salón Principal',
          dateLocation: 'Domingo 26 Abr - 20:00 Cochabamba',
          totalGuests: 45,
          arrivedGuests: 0,
          totalItems: 120,
          checkInProgress: 0.0,
          inventoryProgress: 0.50,
          assemblyProgress: 0.30,
        );
      case '3':
        return EventDetail(
          id: id,
          title: 'Evento Empresarial ELFEC',
          subtitle: 'Conferencia Salón Principal',
          dateLocation: 'Martes 28 Abr - 21:00 Cochabamba',
          totalGuests: 120,
          arrivedGuests: 0,
          totalItems: 350,
          checkInProgress: 0.0,
          inventoryProgress: 0.70,
          assemblyProgress: 0.60,
        );
      case '4':
        return EventDetail(
          id: id,
          title: 'Graduación Joven Eric Morales',
          subtitle: 'Ceremonia Salón Principal',
          dateLocation: 'Sábado 2 May - 19:00 Cochabamba',
          totalGuests: 50,
          arrivedGuests: 0,
          totalItems: 80,
          checkInProgress: 0.0,
          inventoryProgress: 0.20,
          assemblyProgress: 0.10,
        );
      default:
        return EventDetail(
          id: id,
          title: 'Evento sin título',
          subtitle: 'Detalle no disponible',
          dateLocation: 'Fecha por confirmar',
          totalGuests: 0,
          arrivedGuests: 0,
          totalItems: 0,
          checkInProgress: 0.0,
          inventoryProgress: 0.0,
          assemblyProgress: 0.0,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final event = _getEventDetail(eventId);

    // Manejo seguro de título en dos líneas (solo si contiene "Señor")
    String firstLine = event.title;
    String secondLine = '';
    if (event.title.contains('Señor')) {
      final parts = event.title.split('Señor');
      firstLine = parts[0].trim();       // "Boda"
      secondLine = 'Señor${parts[1]}'.trim(); // "Señor Alberto Gonzales"
    } else {
      // Para títulos sin "Señor", mostrar el título completo en una línea
      secondLine = '';
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: AppColors.textDark),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(event.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            Text(event.subtitle, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textMuted)),
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Text(event.dateLocation, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black26)),
              const SizedBox(height: 15),
              Center(
                child: Column(
                  children: [
                    Text(firstLine, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    if (secondLine.isNotEmpty)
                      Text(secondLine, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(child: _buildStatCard('${event.totalGuests}', 'Invitados')),
                  const SizedBox(width: 12),
                  Expanded(child: _buildStatCard('${event.arrivedGuests}', 'Llegaron')),
                  const SizedBox(width: 12),
                  Expanded(child: _buildStatCard('${event.totalItems}', 'Items')),
                ],
              ),
              const SizedBox(height: 40),
              const Text('PROGRESO DEL EVENTO', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: 0.5)),
              const SizedBox(height: 25),
              _buildProgressBar('Check-In', event.checkInProgress, '${(event.checkInProgress * 100).toInt()}%', const Color(0xFF0081C9)),
              const SizedBox(height: 20),
              _buildProgressBar('Inventario', event.inventoryProgress, '${(event.inventoryProgress * 100).toInt()}%', const Color(0xFF00C897)),
              const SizedBox(height: 20),
              _buildProgressBar('Montaje', event.assemblyProgress, '${(event.assemblyProgress * 100).toInt()}%', Colors.red),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => GuestControlScreen(eventId: event.id)),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: const Text('CONTROL DE INVITADOS', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(context),
    );
  }

  Widget _buildStatCard(String value, String label) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildProgressBar(String label, double value, String percent, Color color) {
    return Row(
      children: [
        SizedBox(width: 90, child: Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
        Expanded(
          child: Stack(
            alignment: Alignment.centerRight,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: value,
                  minHeight: 14,
                  backgroundColor: Colors.black12,
                  valueColor: AlwaysStoppedAnimation(color),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Text(
                  percent,
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return Container(
      height: 80,
      decoration: const BoxDecoration(border: Border(top: BorderSide(color: Colors.black12))),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        _buildNavItem('Eventos', true, () => Navigator.pop(context)),
        _buildNavItem('Inventario', false, () => Navigator.pushReplacementNamed(context, '/inventory')),
        _buildNavItem('Perfil', false, () => Navigator.pushReplacementNamed(context, '/profile')),
      ]),
    );
  }

  Widget _buildNavItem(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(width: 75, height: 12, decoration: BoxDecoration(color: isSelected ? Colors.black : Colors.grey.shade300, borderRadius: BorderRadius.circular(6))),
        const SizedBox(height: 4),
        Text(label.toUpperCase(), style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isSelected ? Colors.black : Colors.grey.shade400)),
      ]),
    );
  }
}

class EventDetail {
  final String id;
  final String title;
  final String subtitle;
  final String dateLocation;
  final int totalGuests;
  final int arrivedGuests;
  final int totalItems;
  final double checkInProgress;
  final double inventoryProgress;
  final double assemblyProgress;

  EventDetail({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.dateLocation,
    required this.totalGuests,
    required this.arrivedGuests,
    required this.totalItems,
    required this.checkInProgress,
    required this.inventoryProgress,
    required this.assemblyProgress,
  });
}