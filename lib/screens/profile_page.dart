import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Avatar Card
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10)),
                ],
              ),
              child: Column(
                children: [
                  Transform.rotate(
                    angle: 0.05,
                    child: Container(
                      width: 90, height: 90,
                      decoration: BoxDecoration(color: AppColors.dark, borderRadius: BorderRadius.circular(30)),
                      child: const Center(child: Text("BD", style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white))),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text("Budi Darmawan", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: BorderRadius.circular(20)),
                    child: const Text("PRO INVESTOR", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary, letterSpacing: 1)),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: _buildStatItem("Total Aktivitas", "128x"),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildStatItem("Saving Rate", "32%", isGreen: true),
                      ),
                    ],
                  )
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Menu List
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)),
              child: Column(
                children: [
                  _buildMenuItem(LucideIcons.shieldCheck, "Privasi & Keamanan", Colors.blue),
                  const Divider(height: 1, indent: 60, endIndent: 20),
                  _buildMenuItem(LucideIcons.settings, "Pengaturan Akun", Colors.grey),
                  const Divider(height: 1, indent: 60, endIndent: 20),
                  _buildMenuItem(LucideIcons.logOut, "Keluar Aplikasi", Colors.red),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, {bool isGreen = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(), style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: AppColors.textGrey)),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: isGreen ? AppColors.income : AppColors.textDark)),
        ],
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String label, Color iconColor) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, size: 20, color: iconColor),
      ),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textDark)),
      trailing: const Icon(LucideIcons.chevronRight, size: 18, color: AppColors.textGrey),
      onTap: () {},
    );
  }
}