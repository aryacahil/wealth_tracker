import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:intl/intl.dart';
import '../models/models.dart';
import '../theme/app_colors.dart';

class MockData {
  static final List<Asset> assets = [
    Asset('Uang Tunai', 1200000, 'Cash', LucideIcons.banknote, AppColors.income, AppColors.primarySoft, '+0.5%', 2),
    Asset('Bank BCA', 15400000, 'Bank', LucideIcons.building, Colors.blue, Colors.blue.shade50, '+1.2%', 18),
    Asset('GoPay / OVO', 2150000, 'E-Wallet', LucideIcons.smartphone, Colors.purple, Colors.purple.shade50, '-0.2%', 3),
    Asset('Saham', 45000000, 'Investasi', LucideIcons.trendingUp, AppColors.primary, AppColors.primarySoft, '+5.4%', 54),
    Asset('Emas Antam', 12500000, 'Investasi', LucideIcons.coins, Colors.orange, Colors.orange.shade50, '+0.8%', 15),
    Asset('Koleksi', 7000000, 'Aset Lain', LucideIcons.package, Colors.deepOrange, Colors.deepOrange.shade50, '0%', 8),
  ];

  static final List<Transaction> transactions = [
    Transaction('Gaji Februari', 8500000, '05 Feb', 'Gaji', 'income'),
    Transaction('Makan Siang', -35000, '04 Feb', 'Makanan', 'expense'),
    Transaction('Tagihan WiFi', -350000, '03 Feb', 'Tagihan', 'expense'),
    Transaction('Top Up Bibit', -500000, '02 Feb', 'Investasi', 'transfer'),
    Transaction('Bonus Project', 2000000, '01 Feb', 'Bonus', 'income'),
  ];
}

// Helper: Format Rupiah
String formatRupiah(double value) {
  final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
  if (value.abs() >= 1000000) {
    double shortValue = value / 1000000;
    return 'Rp ${shortValue.toStringAsFixed(1).replaceAll('.', ',')} Jt';
  }
  return formatter.format(value);
}