import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/gold_gradient_button.dart';

class BackupRestoreScreen extends StatefulWidget {
  const BackupRestoreScreen({super.key});

  @override
  State<BackupRestoreScreen> createState() => _BackupRestoreScreenState();
}

class _BackupRestoreScreenState extends State<BackupRestoreScreen> {
  bool _isBackingUp = false;

  final List<Map<String, String>> _backups = [
    {'filename': 'backup_rajesh_jewellery_1795598000.sql', 'date': '2026-11-25 14:00', 'size': '14.2 MB', 'type': 'Automated Daily'},
    {'filename': 'backup_rajesh_jewellery_1795511600.sql', 'date': '2026-11-24 18:00', 'size': '13.8 MB', 'type': 'Manual Export'},
    {'filename': 'backup_rajesh_jewellery_1795425200.sql', 'date': '2026-11-23 18:00', 'size': '12.5 MB', 'type': 'Automated Daily'},
  ];

  Future<void> _triggerBackup() async {
    setState(() => _isBackingUp = true);
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isBackingUp = false;
        _backups.insert(0, {
          'filename': 'backup_rajesh_jewellery_${DateTime.now().millisecondsSinceEpoch.toString().substring(0, 10)}.sql',
          'date': DateTime.now().toString().substring(0, 16),
          'size': '14.5 MB',
          'type': 'Manual Export',
        });
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Database backup created and saved to server storage successfully.'),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Database Backup & Disaster Recovery', style: GoogleFonts.playfairDisplay(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Text('Create SQL snapshots, schedule automated backups, or restore database from backup archives.', style: GoogleFonts.poppins(fontSize: 13, color: AppColors.textSecondary)),
                ],
              ),
              GoldGradientButton(
                text: _isBackingUp ? 'Creating Backup...' : 'Create Backup Now',
                width: 210,
                height: 42,
                onPressed: _isBackingUp ? () {} : _triggerBackup,
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Backup Archives Table
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.borderColor),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Database Backup Archives', style: GoogleFonts.playfairDisplay(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                const SizedBox(height: 12),
                DataTable(
                  columns: [
                    DataColumn(label: Text('Archive Filename', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Timestamp', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Backup Type', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('File Size', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                    DataColumn(label: Text('Actions', style: GoogleFonts.poppins(fontWeight: FontWeight.bold))),
                  ],
                  rows: _backups.map((b) {
                    return DataRow(
                      cells: [
                        DataCell(Text(b['filename']!, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.primaryMaroon))),
                        DataCell(Text(b['date']!, style: GoogleFonts.poppins(fontSize: 12))),
                        DataCell(Text(b['type']!, style: GoogleFonts.poppins(fontSize: 12))),
                        DataCell(Text(b['size']!, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600))),
                        DataCell(
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.download_outlined, color: AppColors.primaryMaroon, size: 18),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Downloading ${b['filename']}...')),
                                  );
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.restore_outlined, color: AppColors.danger, size: 18),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Database restoration from ${b['filename']} initiated.')),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
