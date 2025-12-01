import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:receipt_vault/core/services/notification_service.dart';
import '../../../../core/database/app_database.dart';
import '../../../scanner/presentation/providers/scanner_provider.dart';
import '../../../scanner/presentation/screens/scanner_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final receiptStream = ref.watch(receiptListProvider);

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const ScannerScreen()));
        },
        label: const Text("Scan New"),
        icon: const Icon(Icons.camera_alt),
      ),
      body: receiptStream.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
        data: (receipts) {
          final total = receipts.fold(
            0.0,
            (sum, item) => sum + item.totalAmount,
          );

          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 200.0,
                floating: false,
                pinned: true,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.notifications_active),
                    onPressed: () async {
                      final service = NotificationService();
                      await service.init();
                      await service.showInstantNotification();
                    },
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding: const EdgeInsetsDirectional.only(
                    start: 16.0,
                    bottom: 16.0,
                  ),
                  title: Text(
                    "My Vault",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Theme.of(context).colorScheme.primary,
                          Theme.of(context).colorScheme.tertiary,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 20),
                          const Text(
                            "Total Spending",
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(
                            NumberFormat.currency(symbol: '\$').format(total),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              if (receipts.isEmpty)
                const SliverFillRemaining(
                  child: Center(
                    child: Text("No receipts yet. Start scanning!"),
                  ),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final receipt = receipts[index];
                    return Dismissible(
                      key: ValueKey(receipt.id),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (direction) {
                        ref
                            .read(scannerControllerProvider.notifier)
                            .deleteReceipt(receipt.id);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("${receipt.merchantName} deleted"),
                          ),
                        );
                      },
                      child: ReceiptCard(receipt: receipt),
                    );
                  }, childCount: receipts.length),
                ),
            ],
          );
        },
      ),
    );
  }
}

class ReceiptCard extends ConsumerWidget {
  final Receipt receipt;
  const ReceiptCard({super.key, required this.receipt});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
          child: const Icon(Icons.receipt_long),
        ),
        title: Text(
          receipt.merchantName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(DateFormat.yMMMd().format(receipt.purchaseDate)),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              // DOLLAR FIX
              NumberFormat.currency(symbol: '\$').format(receipt.totalAmount),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: Colors.grey),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text("Delete Receipt?"),
                    content: const Text("This cannot be undone."),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text("Cancel"),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(ctx);
                          ref
                              .read(scannerControllerProvider.notifier)
                              .deleteReceipt(receipt.id);
                        },
                        child: const Text(
                          "Delete",
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
