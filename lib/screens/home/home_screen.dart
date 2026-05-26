// lib/screens/home/home_screen.dart
import 'package:flutter/material.dart';
import 'package:eventflow_ai/core/constants/app_colors.dart';
import 'package:eventflow_ai/data/models/event_model.dart';
import 'package:eventflow_ai/widgets/event_card.dart';
import 'package:eventflow_ai/screens/home/event_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final String userRole;
  const HomeScreen({super.key, required this.userName, required this.userRole});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Event> allEvents = const [
    Event(
      id: '1',
      title: 'Boda Señor Alberto Gonzales',
      dateTime: '19:00',
      location: 'Salón Principal',
      guests: 100,
      status: 'En curso',
      isEnCurso: true,
    ),
    Event(
      id: '2',
      title: '15 Años Joven Celeste García',
      dateTime: 'Domingo 26 Abr 20:00',
      location: 'Salón Principal',
      guests: 45,
      status: 'Próximo',
      isEnCurso: false,
    ),
    Event(
      id: '3',
      title: 'Evento Empresarial ELFEC',
      dateTime: 'Martes 28 Abr 21:00',
      location: 'Salón Principal',
      guests: 120,
      status: 'Próximo',
      isEnCurso: false,
    ),
    Event(
      id: '4',
      title: 'Graduación Joven Eric Morales',
      dateTime: 'Sábado 2 May 19:00',
      location: 'Salón Principal',
      guests: 50,
      status: 'Próximo',
      isEnCurso: false,
    ),
  ];

  late List<Event> filteredEvents;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredEvents = List.from(allEvents);
    _searchController.addListener(_filterEvents);
  }

  void _filterEvents() {
    final query = _searchController.text.toLowerCase().trim();
    setState(() {
      if (query.isEmpty) {
        filteredEvents = List.from(allEvents);
      } else {
        filteredEvents = allEvents.where((event) => event.title.toLowerCase().contains(query)).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final Event? currentEvent = filteredEvents.where((e) => e.isEnCurso).isNotEmpty
        ? filteredEvents.firstWhere((e) => e.isEnCurso)
        : null;
    final List<Event> upcomingEvents = filteredEvents.where((e) => !e.isEnCurso).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Bienvenido.', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              Text(widget.userName, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, height: 1.1)),
              Text(widget.userRole, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey)),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(40)),
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    hintText: 'Buscar Evento',
                    hintStyle: TextStyle(color: Colors.white70),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                    prefixIcon: Icon(Icons.search, color: Colors.white70),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Expanded(
                child: filteredEvents.isEmpty
                    ? const Center(child: Text('No se encontraron eventos'))
                    : ListView(
                        children: [
                          const Text('Hoy - Viernes 24 Abril', style: TextStyle(color: Colors.black38, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 10),
                          if (currentEvent != null)
                            EventCard(
                              title: currentEvent.title,
                              time: currentEvent.dateTime,
                              location: currentEvent.location,
                              guests: currentEvent.guests,
                              status: currentEvent.status,
                              isEnCurso: currentEvent.isEnCurso,
                              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EventDetailScreen(eventId: currentEvent.id))),
                            ),
                          if (currentEvent != null) const SizedBox(height: 25),
                          if (upcomingEvents.isNotEmpty) const Text('Próximos Eventos', style: TextStyle(color: Colors.black38, fontWeight: FontWeight.bold)),
                          if (upcomingEvents.isNotEmpty) const SizedBox(height: 10),
                          ...upcomingEvents.map((e) => Padding(
                                padding: const EdgeInsets.only(bottom: 15),
                                child: EventCard(
                                  title: e.title,
                                  time: e.dateTime,
                                  location: e.location,
                                  guests: e.guests,
                                  status: e.status,
                                  isEnCurso: e.isEnCurso,
                                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EventDetailScreen(eventId: e.id))),
                                ),
                              )),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(context),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return Container(
      height: 80,
      decoration: const BoxDecoration(border: Border(top: BorderSide(color: Colors.black12))),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        _buildNavItem('Eventos', true, () {}),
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