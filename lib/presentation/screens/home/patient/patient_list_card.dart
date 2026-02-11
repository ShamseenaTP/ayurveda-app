import 'package:ayurvedha/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class BookingCard extends StatelessWidget {
  final int rank;
  final String name;
  final String address;
  final String date;
  final String user;

  const BookingCard({
    super.key,
    required this.rank,
    required this.name,
    required this.date,
    required this.user,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.iconColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.iconColor.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 17,
                  backgroundColor: Colors.teal.shade50,
                  child: Text(
                    "$rank",
                    style: TextStyle(
                      color: Colors.teal.shade800,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        address,
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 13,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            flex: 1,
                            child: Icon(
                              Icons.calendar_today,
                              size: 16,
                              color: AppColors.redIcon,
                            ),
                          ),
                          Expanded(flex: 1, child: const SizedBox(width: 6)),
                          Expanded(
                            flex: 9,
                            child: Text(
                              date,
                              style: TextStyle(color: Colors.grey.shade700),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Icon(
                              Icons.person_outline,
                              size: 16,
                              color: AppColors.redIcon,
                            ),
                          ),
                          Expanded(flex: 1, child: const SizedBox(width: 6)),
                          Expanded(
                            flex: 8,
                            child: Text(
                              user,
                              style: TextStyle(color: Colors.grey.shade700),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          const SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.only(
              left: 30,
              right: MediaQuery.of(context).size.width * 0.1,
              bottom: 16,
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 10,
                  child: Text(
                    "View Booking details",
                    style: TextStyle(fontSize: 14),
                  ),
                ),
                Expanded(flex: 3, child: SizedBox(width: 10)),
                Expanded(
                  flex: 5,
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Colors.teal.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
