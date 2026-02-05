import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_colors.dart';
import '../data/mock_data.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
           Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Riwayat Transaksi", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
              Icon(LucideIcons.search, color: AppColors.textGrey),
            ],
          ),
          const SizedBox(height: 24),
          const Text("FEBRUARI 2024", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textGrey, letterSpacing: 1.5)),
          const SizedBox(height: 16),
          // List Riwayat
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: MockData.transactions.length,
            separatorBuilder: (context, index) => const Divider(height: 1, indent: 70),
            itemBuilder: (context, index) {
              final tx = MockData.transactions[index];
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  width: 50, height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade100),
                  ),
                  child: Center(child: Icon(
                    tx.type == 'income' ? LucideIcons.arrowDownLeft : LucideIcons.arrowUpRight, 
                    color: tx.type == 'income' ? AppColors.income : AppColors.expense,
                    size: 20
                  )),
                ),
                title: Text(tx.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text("${tx.category} • ${tx.date}", style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
                trailing: Text(
                  "${tx.type == 'expense' ? '' : '+'}${formatRupiah(tx.amount)}",
                  style: TextStyle(
                    fontWeight: FontWeight.w900, 
                    fontSize: 13,
                    color: tx.type == 'income' ? AppColors.income : AppColors.textDark
                  ),
                ),
              );
            },
          )
        ],
      ),
    );
  }
}