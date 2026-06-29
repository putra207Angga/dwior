import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dwior/infrastructure/theme/colors.dart';
import 'package:dwior/infrastructure/theme/widgets/pressable_scale.dart';
import 'package:dwior/domain/core/models/main.models.dart';
import 'package:dwior/infrastructure/theme/utils/responsive_helper.dart';
import 'package:intl/intl.dart';

class BookingController extends GetxController {
  final bookings = <Reservation>[].obs;
  final selectedDate = DateTime.now().obs;

  @override
  void onInit() {
    super.onInit();
    _loadBookings();
  }

  void _loadBookings() {
    // Mock data
    final now = DateTime.now();
    bookings.value = [
      Reservation(
        id: '1',
        customerName: 'Budi Santoso',
        phone: '08123456789',
        reservationTime: DateTime(now.year, now.month, now.day, 19, 0),
        partySize: 4,
        status: ReservationStatus.confirmed,
        notes: 'Booking Unit A-01',
      ),
      Reservation(
        id: '2',
        customerName: 'Siti Nurhaliza',
        phone: '08198765432',
        reservationTime: DateTime(now.year, now.month, now.day, 20, 30),
        partySize: 2,
        status: ReservationStatus.confirmed,
      ),
    ];
  }

  List<Reservation> get todayBookings {
    return bookings.where((r) => r.isToday).toList();
  }

  List<Reservation> get upcomingBookings {
    return bookings.where((r) => r.isUpcoming).toList();
  }
}

class BookingScreen extends GetView<BookingController> {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<BookingController>()) {
      Get.put(BookingController());
    }

    final isMobile = ResponsiveHelper.isMobile(context);

    return Scaffold(
      backgroundColor: POSColors.background,
      body: Padding(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: POSColors.accentGradient,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.event_note_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Pemesanan & Booking',
                        style: TextStyle(
                          fontSize: isMobile ? 20 : 24,
                          fontWeight: FontWeight.bold,
                          color: POSColors.textPrimary,
                        ),
                      ),
                      Text(
                        'Kelola reservasi, janji temu, dan booking pelanggan',
                        style: TextStyle(
                          color: POSColors.textSecondary,
                          fontSize: isMobile ? 12 : 14,
                        ),
                      ),
                    ],
                  ),
                ),
                PressableScale(
                  onTap: () => _showNewBookingDialog(),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 12 : 24,
                      vertical: isMobile ? 12 : 16,
                    ),
                    decoration: BoxDecoration(
                      gradient: POSColors.primaryGradient,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: POSColors.softShadow,
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.add_rounded, color: Colors.white),
                        if (!isMobile) ...[
                          const SizedBox(width: 8),
                          const Text(
                            'Buat Pesanan',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Today's Bookings
            const Text(
              'Pemesanan Hari Ini',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: POSColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Obx(() {
              final today = controller.todayBookings;
              if (today.isEmpty) {
                return Container(
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Center(
                    child: Text(
                      'Belum ada pemesanan hari ini',
                      style: TextStyle(color: POSColors.textSecondary),
                    ),
                  ),
                );
              }

              return SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: today.length,
                  itemBuilder: (context, index) {
                    return _buildBookingCard(today[index]);
                  },
                ),
              );
            }),
            const SizedBox(height: 32),

            // Upcoming Bookings
            const Text(
              'Pemesanan Mendatang',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: POSColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Obx(() {
                final upcoming = controller.upcomingBookings;
                if (upcoming.isEmpty) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.event_available,
                            size: 64,
                            color: POSColors.textSubtle,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Belum ada pemesanan mendatang',
                            style: TextStyle(
                              fontSize: 16,
                              color: POSColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: upcoming.length,
                  itemBuilder: (context, index) {
                    return _buildBookingListItem(upcoming[index]);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookingCard(Reservation booking) {
    return Container(
      width: 300,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: POSColors.softShadow,
        border: Border.all(
          color: _getStatusColor(booking.status).withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: POSColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.person,
                  color: POSColors.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.customerName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: POSColors.textPrimary,
                      ),
                    ),
                    Text(
                      booking.phone,
                      style: const TextStyle(
                        fontSize: 12,
                        color: POSColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _getStatusColor(booking.status).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  booking.status.displayName,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: _getStatusColor(booking.status),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(
                Icons.access_time,
                size: 16,
                color: POSColors.textSubtle,
              ),
              const SizedBox(width: 4),
              Text(
                DateFormat('HH:mm').format(booking.reservationTime),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: POSColors.textPrimary,
                ),
              ),
              const SizedBox(width: 16),
              const Icon(
                Icons.shopping_bag_outlined,
                size: 16,
                color: POSColors.textSubtle,
              ),
              const SizedBox(width: 4),
              Text(
                '${booking.partySize} Qty',
                style: const TextStyle(
                  fontSize: 14,
                  color: POSColors.textSecondary,
                ),
              ),
            ],
          ),
          if (booking.notes != null) ...[
            const SizedBox(height: 12),
            Text(
              booking.notes!,
              style: const TextStyle(
                fontSize: 12,
                color: POSColors.textSecondary,
                fontStyle: FontStyle.italic,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBookingListItem(Reservation booking) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: POSColors.softShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: POSColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Text(
                  DateFormat('dd').format(booking.reservationTime),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: POSColors.primary,
                  ),
                ),
                Text(
                  DateFormat('MMM').format(booking.reservationTime),
                  style: const TextStyle(
                    fontSize: 12,
                    color: POSColors.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking.customerName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: POSColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 14,
                      color: POSColors.textSubtle,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      DateFormat('HH:mm').format(booking.reservationTime),
                      style: const TextStyle(
                        fontSize: 13,
                        color: POSColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Icon(
                      Icons.shopping_bag_outlined,
                      size: 14,
                      color: POSColors.textSubtle,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${booking.partySize} Qty',
                      style: const TextStyle(
                        fontSize: 13,
                        color: POSColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: _getStatusColor(booking.status).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              booking.status.displayName,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: _getStatusColor(booking.status),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(ReservationStatus status) {
    switch (status) {
      case ReservationStatus.pending:
        return const Color(0xFFFF9800);
      case ReservationStatus.confirmed:
        return const Color(0xFF4CAF50);
      case ReservationStatus.seated:
        return const Color(0xFF2196F3);
      case ReservationStatus.completed:
        return const Color(0xFF9E9E9E);
      case ReservationStatus.cancelled:
        return const Color(0xFFF44336);
      case ReservationStatus.noShow:
        return const Color(0xFF795548);
    }
  }

  void _showNewBookingDialog() {
    Get.snackbar(
      'Info',
      'Form pemesanan akan segera tersedia',
      backgroundColor: POSColors.primary,
      colorText: Colors.white,
    );
  }
}
