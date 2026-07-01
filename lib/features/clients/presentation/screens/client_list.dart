import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gst_filing/core/constants/app_constants.dart';
import 'package:gst_filing/core/theme/app_gap.dart';
import 'package:gst_filing/core/widgets/app_button.dart';
import 'package:gst_filing/core/widgets/app_text_field.dart';
import 'package:gst_filing/features/clients/presentation/widgets/client_card_item.dart';
import 'package:gst_filing/features/clients/presentation/widgets/client_list_custom_appbar.dart';

class ClientListScreen extends StatelessWidget {
  const ClientListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock Data to match the design exactly
    final clients = [
      {
        'name': 'RAM',
        'gstin': '27ABCDE1234F1Z5',
        'initials': 'RA',
        'color': const Color(0xFF2563EB),
      },
      {
        'name': 'Client 2',
        'gstin': '27PQRST5678G2Z6',
        'initials': 'C2',
        'color': const Color(0xFF16A34A),
      },
      {
        'name': 'Client 3',
        'gstin': '27UVWXY9012H3Z7',
        'initials': 'C3',
        'color': const Color(0xFF7C3AED),
      },
      {
        'name': 'Client 4',
        'gstin': '27LMNOP3456J1Z8',
        'initials': 'C4',
        'color': const Color(0xFFEA580C),
      },
      {
        'name': 'Client 5',
        'gstin': '27FGHIJ7890K2Z9',
        'initials': 'C5',
        'color': const Color(0xFF0D9488),
      },

      {
        'name': 'Client 5',
        'gstin': '27FGHIJ7890K2Z9',
        'initials': 'C5',
        'color': const Color(0xFF0D9488),
      },

      {
        'name': 'RAM',
        'gstin': '27ABCDE1234F1Z5',
        'initials': 'RA',
        'color': const Color(0xFF2563EB),
      },
      {
        'name': 'Client 2',
        'gstin': '27PQRST5678G2Z6',
        'initials': 'C2',
        'color': const Color(0xFF16A34A),
      },
      {
        'name': 'Client 3',
        'gstin': '27UVWXY9012H3Z7',
        'initials': 'C3',
        'color': const Color(0xFF7C3AED),
      },
      {
        'name': 'Client 4',
        'gstin': '27LMNOP3456J1Z8',
        'initials': 'C4',
        'color': const Color(0xFFEA580C),
      },
      {
        'name': 'Client 5',
        'gstin': '27FGHIJ7890K2Z9',
        'initials': 'C5',
        'color': const Color(0xFF0D9488),
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFC), // Off-white canvas background
      body: SafeArea(
        child: Column(
          children: [
            //---------------------------------------------------
            // Custom App Bar
            //---------------------------------------------------
            ClientListCustomAppbar(clientCount: clients.length),
            // Main body content
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                physics: const BouncingScrollPhysics(),
                children: [
                  AppTextField(
                    prefixIcon: Icons.search,
                    hint: "Search clients...",
                  ),
                  AppGap.h16,

                  //---------------------------------------------------
                  // Gradient "+ Add Client" Button
                  //---------------------------------------------------
                  AppButton(
                    text: 'Add Client',
                    onPressed: () {},

                    icon: Icon(Icons.add, color: Colors.white),
                  ),
                  AppGap.h16,

                  //---------------------------------------------------
                  // Client Scrollable Cards List
                  //---------------------------------------------------
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: clients.length,
                    separatorBuilder: (_, __) => AppGap.h8,
                    itemBuilder: (context, index) {
                      final item = clients[index];
                      return ClientCardItem(
                        name: item['name'] as String,
                        gstin: item['gstin'] as String,
                        initials: item['initials'] as String,
                        brandColor: item['color'] as Color,
                        onTap: () {
                          context.push(AppConstants.gstReturnDetail);
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
