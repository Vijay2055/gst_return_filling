import 'package:flutter/material.dart';

class ClientListCustomAppbar extends StatelessWidget {
  final int clientCount;
  const ClientListCustomAppbar({super.key, required this.clientCount});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back, color: Color(0xFF0F172A)),
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(width: 8),
              Text(
                'Clients ($clientCount)',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(
              Icons.filter_list_outlined,
              color: Color(0xFF0F172A),
              size: 26,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
