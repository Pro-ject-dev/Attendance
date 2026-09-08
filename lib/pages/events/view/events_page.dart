import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:swagatham/routes.dart';



class EventItem {
  final String title;
  final String venue;
  final String date; // e.g. "Open", "Closed", "Full"

  EventItem({
    required this.title,
    required this.venue,
    required this.date,
  });
}

/// Visual config per event category — color, icon, label.
class _CategoryStyle {
  final Color color;
  final IconData icon;
  final String label;
  const _CategoryStyle(this.color, this.icon, this.label);
}

const Map<String, _CategoryStyle> _categoryStyles = {
  'Gokulashtami Celebration': _CategoryStyle(
    Color(0xFF891035), // Amrita maroon
    Icons.celebration_rounded,
    'Gokulashtami',
  ),
  'Aroaka Cultural Fest': _CategoryStyle(
    Color(0xFF1F6F50),
    Icons.groups_rounded,
    'Aroaka',
  ),
  'Alumni Meetup': _CategoryStyle(
    Color(0xFF37474F),
    Icons.event_rounded,
    'Event',
  ),
};

/// A single event row for the events list screen.
class EventListTile extends StatelessWidget {
  final EventItem event;
  final VoidCallback? onTap;

  const EventListTile({
    super.key,
    required this.event,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final style = _categoryStyles[event.title]!;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        elevation: 1.5,
        shadowColor: Colors.black26,
        child: InkWell(
          borderRadius: BorderRadius.circular(14.r),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Category icon badge
                Container(
                  height: 48.w,
                  width: 48.w,
                  decoration: BoxDecoration(
                    color: style.color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(style.icon, color: style.color, size: 24.sp),
                ),
                SizedBox(width: 12.w),

                // Title, category chip, venue/date/time
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              event.title,
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          
                         
                        ],
                      ),
                      SizedBox(height: 3.h),
                      _InfoRow(icon: Icons.location_on_outlined, text: event.venue),
                      SizedBox(height: 3.h),
                      _InfoRow(
                        icon: Icons.calendar_today_outlined,
                        text: '${event.date}',
                      ),
                     
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: Colors.grey.shade400, size: 22.sp),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 13.sp, color: Colors.grey.shade600),
        SizedBox(width: 4.w),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade700),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  Color get _color {
    switch (status.toLowerCase()) {
      case 'open':
        return Colors.green;
      case 'full':
        return Colors.orange;
      case 'closed':
        return Colors.red;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: _color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(6.r),
        border: Border.all(color: _color.withOpacity(0.4)),
      ),
      child: Text(
        status,
        style: TextStyle(fontSize: 9.5.sp, color: _color, fontWeight: FontWeight.w600),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Example screen showing the list — wrap your app with ScreenUtilInit first.
// ---------------------------------------------------------------------------
class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final events = <EventItem>[
      EventItem(
        title: 'Gokulashtami Celebration',
        venue: 'Amrita Auditorium',
        date: 'Sep 15, 2026',
     
      ),
      EventItem(
        title: 'Aroaka Cultural Fest',
        venue: 'Main Ground',
        date: 'Sep 20, 2026',
      
      ),
      EventItem(
        title: 'Alumni Meetup',
        venue: 'Seminar Hall 2',
        date: 'Oct 2, 2026',
    
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        title: Text('Events', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600)),
        backgroundColor: const Color(0xFF891035),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: EdgeInsets.only(top: 8.h, bottom: 16.h),
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];
          return EventListTile(
            event: event,
            onTap: () {
              Get.toNamed(
                AppRoutes.homePage,
                arguments: event,
              );
            },
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Wrap your root widget like this so ScreenUtil sizing works everywhere:
//
// void main() => runApp(const MyApp());
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       designSize: const Size(375, 812), // iPhone X design frame
//       minTextAdapt: true,
//       splitScreenMode: true,
//       builder: (context, child) => const MaterialApp(
//         home: EventsListScreen(),
//       ),
//     );
//   }
// }
// ---------------------------------------------------------------------------