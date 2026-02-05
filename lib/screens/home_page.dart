import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../theme/app_colors.dart';
import '../data/mock_data.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 45, height: 45,
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
                    child: const Center(child: Text("BD", style: TextStyle(fontWeight: FontWeight.w900, color: AppColors.primary))),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text("Kekayaan Bersih", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textGrey, letterSpacing: 1)),
                      Text("Rp 83.250.000", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppColors.textDark)),
                    ],
                  )
                ],
              ),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: const Icon(LucideIcons.bell, size: 20, color: AppColors.textGrey),
              )
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Kartu Pemasukan & Pengeluaran
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        const CircleAvatar(backgroundColor: AppColors.income, radius: 4),
                        const SizedBox(width: 6),
                        Text("Pemasukan", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textGrey.withOpacity(0.8))),
                      ]),
                      const SizedBox(height: 8),
                      const Text("Rp 12,4 Jt", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.textDark)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        const CircleAvatar(backgroundColor: AppColors.expense, radius: 4),
                        const SizedBox(width: 6),
                        Text("Pengeluaran", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textGrey.withOpacity(0.8))),
                      ]),
                      const SizedBox(height: 8),
                      const Text("Rp 5,1 Jt", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.textDark)),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),
          
          // Quick Status (Horizontal List)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Status Dompet", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
              Text("Lihat Semua", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              itemBuilder: (context, index) {
                final asset = MockData.assets[index];
                return Container(
                  width: 130,
                  margin: const EdgeInsets.only(right: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: asset.bgColor, borderRadius: BorderRadius.circular(12)),
                        child: Icon(asset.icon, size: 20, color: asset.color),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(asset.name, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textGrey)),
                          const SizedBox(height: 4),
                          Text(formatRupiah(asset.value), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900)),
                        ],
                      )
                    ],
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 32),

          // Aktivitas Terbaru
          const Text("Aktivitas Terbaru", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
          const SizedBox(height: 16),
          ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: MockData.transactions.length > 3 ? 3 : MockData.transactions.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final tx = MockData.transactions[index];
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: tx.type == 'income' ? AppColors.income.withOpacity(0.1) : 
                               tx.type == 'expense' ? AppColors.expense.withOpacity(0.1) : Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12)
                      ),
                      child: Icon(
                        tx.type == 'income' ? LucideIcons.arrowDownLeft : 
                        tx.type == 'expense' ? LucideIcons.arrowUpRight : LucideIcons.arrowRightLeft,
                        size: 18,
                        color: tx.type == 'income' ? AppColors.income : 
                               tx.type == 'expense' ? AppColors.expense : AppColors.transfer,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(tx.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                          Text("${tx.category} • ${tx.date}", style: const TextStyle(color: AppColors.textGrey, fontSize: 10, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    Text(
                      "${tx.type == 'expense' ? '' : '+'}${formatRupiah(tx.amount)}",
                      style: TextStyle(
                        fontWeight: FontWeight.w900, 
                        fontSize: 12,
                        color: tx.type == 'income' ? AppColors.income : AppColors.textDark
                      ),
                    ),
                  ],
                ),
              );
            },
          )
        ],
      ),
    );
  }
}