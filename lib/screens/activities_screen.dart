import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Light grey background
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'EtudiantSN',
                        style: GoogleFonts.outfit(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF031023),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Votre guide estudiantin au Sénégal',
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          color: const Color(0xFF6C757D),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  PopupMenuButton<String>(
                    offset: const Offset(0, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    color: Colors.white,
                    elevation: 4,
                    shadowColor: Colors.black.withOpacity(0.1),
                    onSelected: (String language) {
                      // Handle language change
                    },
                    itemBuilder: (BuildContext context) =>
                        <PopupMenuEntry<String>>[
                      PopupMenuItem<String>(
                        value: 'fr',
                        height: 32,
                        padding: EdgeInsets.zero,
                        child: Container(
                          width: 110,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          padding: const EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 10,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFFEDF2FF,
                            ), // Selected highlight
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Français',
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF031023),
                            ),
                          ),
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: 'ar',
                        height: 32,
                        padding: EdgeInsets.zero,
                        child: Container(
                          width: 110,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                          ),
                          child: Text(
                            'العربية',
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF031023),
                            ),
                          ),
                        ),
                      ),
                      PopupMenuItem<String>(
                        value: 'en',
                        height: 32,
                        padding: EdgeInsets.zero,
                        child: Container(
                          width: 110,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                          ),
                          child: Text(
                            'English',
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF031023),
                            ),
                          ),
                        ),
                      ),
                    ],
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE9ECEF)),
                      ),
                      child: const Icon(
                        LucideIcons.globe,
                        size: 20,
                        color: Color(0xFF031023),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Activities Header Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE9ECEF)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          LucideIcons.calendar,
                          size: 20,
                          color: Color(0xFF031023),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Activités à venir',
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF031023),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Découvrez les événements et activités estudiantines',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: const Color(0xFF6C757D),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Event Card 1 - Gorée
              const EventCard(
                title: 'Excursion à l\'île de Gorée',
                tag: 'excursion',
                date: 'lundi 20 avril 2026',
                time: '08:00 - 18:00',
                location: 'Île de Gorée',
                phone: '+221 77 664 55 243',
                price: '5 000 FCFA',
                description:
                    'Visite guidée de l\'île historique avec transport en ferry inclus',
                primaryActionLabel: 'Acheter Ticket',
                secondaryActionLabel: 'Itinéraire',
              ),
              const SizedBox(height: 20),

              // Event Card 2 - Sport
              const EventCard(
                title: 'Tournoi Sportif Inter-universitaire',
                tag: 'sport',
                date: 'dimanche 10 mai 2026',
                time: '08:00 - 16:00',
                location: 'Stade Iba Mar Diop',
                phone: '+221 78 016 54 01',
                price: '',
                description:
                    'Compétitions de football, basketball et athlétisme',
                primaryActionLabel:
                    '', // No Buy Ticket button for this one in screenshot
                secondaryActionLabel: 'Itinéraire',
              ),
              const SizedBox(height: 20),

              // Event Card 3 - Debat
              const EventCard(
                title: 'Débats d\'Idées',
                tag: 'debat',
                date: 'lundi 25 mai 2026',
                time: '19:00 - 23:00',
                location: 'Institut Français de Dakar',
                phone: '+221 78 734 89 23',
                price: '',
                description:
                    'Soirée de débats sur les enjeux contemporains avec des experts',
                primaryActionLabel: '',
                secondaryActionLabel: 'Itinéraire',
              ),
              const SizedBox(height: 20),

              // Event Card 4 - Concours (Updated)
              const EventCard(
                title: 'Concours d\'Éloquence',
                tag: 'concours',
                date: 'lundi 8 juin 2026',
                time: '10:00 - 13:00',
                location: 'FASTEF',
                phone: '+221 78 755 84 42',
                price: '',
                description: 'Compétition d\'art oratoire avec remise de prix',
                primaryActionLabel: '',
                secondaryActionLabel: 'Itinéraire',
              ),
              const SizedBox(height: 20),

              // Event Card 5 - Orientation
              const EventCard(
                title: 'Journée d\'Intégration - ASEETS',
                tag: 'orientation',
                date: 'mardi 15 décembre 2026',
                time: '09:00 - 17:00',
                location: 'Place du Souvenir',
                phone: '+221 77 734 85 80',
                price: '',
                description:
                    'Rencontre avec les nouveaux étudiants et présentation des services universitaires',
                primaryActionLabel: '',
                secondaryActionLabel: 'Itinéraire',
              ),
              const SizedBox(height: 24),

              // Calendar Section
              const CalendarSection(),
              const SizedBox(height: 80), // Space for bottom nav
            ],
          ),
        ),
      ),
    );
  }
}

class CalendarSection extends StatefulWidget {
  const CalendarSection({super.key});

  @override
  State<CalendarSection> createState() => _CalendarSectionState();
}

class _CalendarSectionState extends State<CalendarSection> {
  DateTime _focusedMonth = DateTime(
    2026,
    2,
  ); // Initialized to February 2026 as per screenshot
  final DateTime _today = DateTime.now();

  // Simulated events list for highlighting
  final List<DateTime> _eventDates = [
    DateTime(2026, 2, 10),
    DateTime(2026, 4, 20),
    DateTime(2026, 5, 10),
    DateTime(2026, 5, 25),
    DateTime(2026, 6, 8),
    DateTime(2026, 12, 15),
  ];

  @override
  void initState() {
    super.initState();
    initializeDateFormatting('fr_FR', null);
  }

  void _nextMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1);
    });
  }

  void _prevMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final String monthName = DateFormat.MMMM('fr_FR').format(_focusedMonth);
    final String year = DateFormat.y().format(_focusedMonth);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE9ECEF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Calendrier',
            style: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF031023),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Orientation temporelle',
            style: GoogleFonts.outfit(
              fontSize: 12,
              color: const Color(0xFF6C757D),
            ),
          ),
          const SizedBox(height: 20),

          // Calendar Boundary Box
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFF1F3F5)),
            ),
            child: Column(
              children: [
                // Month Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildNavButton(LucideIcons.chevronLeft, onTap: _prevMonth),
                    Text(
                      '$monthName $year',
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF031023),
                      ),
                    ),
                    _buildNavButton(
                      LucideIcons.chevronRight,
                      onTap: _nextMonth,
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Days Labels
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: ['lu', 'ma', 'me', 'je', 've', 'sa', 'di']
                      .map(
                        (day) => Expanded(
                          child: Center(
                            child: Text(
                              day,
                              style: GoogleFonts.outfit(
                                fontSize: 12,
                                color: const Color(0xFFADB5BD),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 12),

                // Dynamic Calendar Grid
                _buildDynamicCalendarGrid(),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Info Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFEDF2FF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              'Les dates en surbrillance indiquent des activités prévues',
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: const Color(0xFF364FC7),
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavButton(IconData icon, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFF1F3F5)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 16, color: const Color(0xFFADB5BD)),
      ),
    );
  }

  Widget _buildDynamicCalendarGrid() {
    final DateTime firstDayOfMonth = DateTime(
      _focusedMonth.year,
      _focusedMonth.month,
      1,
    );

    // Determine the start of the week (Monday = 1, Sunday = 7)
    // adjustment for Monday start: (weekday - 1)
    int leadingDaysCount = firstDayOfMonth.weekday - 1;

    DateTime startDate = firstDayOfMonth.subtract(
      Duration(days: leadingDaysCount),
    );

    List<Widget> rows = [];
    DateTime currentDay = startDate;

    for (int week = 0; week < 6; week++) {
      // 6 rows cover all months
      List<Widget> dayWidgets = [];
      for (int dayOfWeek = 0; dayOfWeek < 7; dayOfWeek++) {
        final bool isSameMonth = currentDay.month == _focusedMonth.month;
        final bool isToday = currentDay.year == _today.year &&
            currentDay.month == _today.month &&
            currentDay.day == _today.day;
        final bool isEvent = _eventDates.any(
          (d) =>
              d.year == currentDay.year &&
              d.month == currentDay.month &&
              d.day == currentDay.day,
        );

        dayWidgets.add(
          Expanded(
            child: Center(
              child: Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: isEvent
                    ? BoxDecoration(
                        color: const Color(0xFF031023),
                        borderRadius: BorderRadius.circular(8),
                      )
                    : (isToday && isSameMonth
                        ? BoxDecoration(
                            border: Border.all(
                              color: const Color(0xFF228BE6),
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          )
                        : null),
                child: Text(
                  currentDay.day.toString(),
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: isEvent ? FontWeight.bold : FontWeight.normal,
                    color: isEvent
                        ? Colors.white
                        : (isSameMonth
                            ? const Color(0xFF031023)
                            : const Color(0xFFADB5BD)),
                  ),
                ),
              ),
            ),
          ),
        );
        currentDay = currentDay.add(const Duration(days: 1));
      }
      rows.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: dayWidgets,
          ),
        ),
      );
    }

    return Column(children: rows);
  }
}

class EventCard extends StatelessWidget {
  final String title;
  final String tag;
  final String date;
  final String time;
  final String location;
  final String phone;
  final String price;
  final String description;
  final String primaryActionLabel;
  final String secondaryActionLabel;

  const EventCard({
    super.key,
    required this.title,
    required this.tag,
    required this.date,
    required this.time,
    required this.location,
    required this.phone,
    required this.price,
    required this.description,
    required this.primaryActionLabel,
    required this.secondaryActionLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF031023),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F3F5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  tag,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF495057),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildInfoRow(LucideIcons.calendar, date, const Color(0xFF20C997)),
          const SizedBox(height: 8),
          _buildInfoRow(LucideIcons.clock, time, const Color(0xFF495057)),
          const SizedBox(height: 8),
          _buildInfoRow(LucideIcons.mapPin, location, const Color(0xFF339AF0)),
          const SizedBox(height: 8),
          _buildInfoRow(
            LucideIcons.phone,
            'Plus d\'infos : $phone',
            const Color(0xFF339AF0),
          ),
          if (price.isNotEmpty) ...[
            const SizedBox(height: 16),
            _buildInfoRow(
              LucideIcons.creditCard,
              price,
              const Color(0xFF031023), // Icon color: Black
              textColor: const Color(0xFF339AF0), // Text color: Blue
              fontWeight: FontWeight.bold,
            ),
          ],
          if (description.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              description,
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: const Color(0xFF6C757D),
                height: 1.5,
              ),
            ),
          ],
          const SizedBox(height: 20),
          Row(
            children: [
              if (primaryActionLabel.isNotEmpty) ...[
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _showPaymentDialog(context),
                    icon: const Icon(LucideIcons.ticket, size: 18),
                    label: Text(primaryActionLabel),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF228BE6),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: GoogleFonts.outfit(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(child: _buildSecondaryButton()),
              ] else ...[
                _buildSecondaryButton(),
                const Spacer(), // Pushes the button to the left
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSecondaryButton() {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: const Icon(LucideIcons.send, size: 18),
      label: Text(secondaryActionLabel),
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF031023),
        side: const BorderSide(color: Color(0xFFE9ECEF)),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: GoogleFonts.outfit(fontWeight: FontWeight.w600),
      ),
    );
  }

  void _showPaymentDialog(BuildContext context) {
    String? selectedMethod; // No default selection

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              insetPadding: const EdgeInsets.symmetric(horizontal: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 400),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(
                            LucideIcons.x,
                            size: 20,
                            color: Color(0xFFADB5BD),
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                    Text(
                      'Acheter un Ticket',
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF031023),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '$title - $price',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: const Color(0xFF6C757D),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Choisissez votre méthode de paiement :',
                        style: GoogleFonts.outfit(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF495057),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildPaymentMethod(
                            'Wave',
                            'W',
                            const Color(0xFF228BE6),
                            isSelected: selectedMethod == 'Wave',
                            onTap: () {
                              setDialogState(() {
                                selectedMethod = 'Wave';
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildPaymentMethod(
                            'Orange Money',
                            'OM',
                            const Color(0xFFFF6600),
                            isSelected: selectedMethod == 'OM',
                            onTap: () {
                              setDialogState(() {
                                selectedMethod = 'OM';
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F7FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: Text('🔒', style: TextStyle(fontSize: 14)),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Paiement sécurisé • Ticket numérique instantané • Remboursement possible jusqu\'à 24h avant l\'événement',
                              style: GoogleFonts.outfit(
                                fontSize: 10,
                                color: const Color(0xFF364FC7),
                                fontWeight: FontWeight.w500,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildPaymentMethod(
    String name,
    String initials,
    Color color, {
    bool isSelected = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : const Color(0xFFE9ECEF),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: Text(
                initials,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              name,
              style: GoogleFonts.outfit(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF031023),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String text,
    Color color, {
    Color? textColor,
    FontWeight? fontWeight,
    bool isLink = false,
  }) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.outfit(
              fontSize: 12,
              fontWeight:
                  fontWeight ?? (isLink ? FontWeight.normal : FontWeight.w500),
              color: textColor ?? color,
              decoration: isLink ? TextDecoration.underline : null,
            ),
          ),
        ),
      ],
    );
  }
}
