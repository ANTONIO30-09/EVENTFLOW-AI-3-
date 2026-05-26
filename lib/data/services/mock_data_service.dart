import '../models/guest_model.dart';
import '../models/scan_item_model.dart';

class MockDataService {
  static List<Guest> getGuestsForEvent(String eventId) {
    if (eventId == '1') {
      return [
        Guest(
          id: 'g1',
          name: 'Maria Gonzales',
          table: 'Mesa 1',
          group: 'Vip',
          companions: 1,
          hasCheckedIn: true,
          checkInTime: '19:45:05',
        ),
        Guest(
          id: 'g2',
          name: 'Juan Rodriguez',
          table: 'Mesa 4',
          group: 'Familia Novia',
          companions: 0,
          hasCheckedIn: false,
        ),
        Guest(
          id: 'g3',
          name: 'Ana Maria',
          table: 'Mesa 4',
          group: 'Familia Novia',
          companions: 1,
          hasCheckedIn: false,
        ),
        Guest(
          id: 'g4',
          name: 'Jose Luis',
          table: 'Mesa 6',
          group: 'Trabajo Esposo',
          companions: 2,
          hasCheckedIn: false,
        ),
        Guest(
          id: 'g5',
          name: 'Leonardo Barrientos',
          table: 'Mesa 1',
          group: 'Vip',
          companions: 0,
          hasCheckedIn: false,
        ),
        Guest(
          id: 'g6',
          name: 'Elisabeth Martinez',
          table: 'Mesa 2',
          group: 'Familia Esposo',
          companions: 1,
          hasCheckedIn: false,
        ),
      ];
    }
    return [];
  }

  static List<ScanItem> getRecentScans() {
    return [
      ScanItem(
        id: 's1',
        name: 'Mesa redonda 100',
        location: 'Ubicación Zona A',
        scannedAt: DateTime.now().subtract(const Duration(minutes: 5)),
      ),
      ScanItem(
        id: 's2',
        name: 'Silla plegable 50',
        location: 'Ubicación Zona B',
        scannedAt: DateTime.now().subtract(const Duration(minutes: 12)),
      ),
      ScanItem(
        id: 's3',
        name: 'Mesa rectangular 6',
        location: 'Ubicación Zona A',
        scannedAt: DateTime.now().subtract(const Duration(minutes: 25)),
      ),
    ];
  }
}