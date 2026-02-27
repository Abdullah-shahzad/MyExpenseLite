import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/transaction_model.dart';
import '../providers/transaction_provider.dart';
import 'add_edit_transaction_screen.dart';

class TransactionListScreen extends StatelessWidget {
  const TransactionListScreen({super.key});

  String _categoryLabel(Category cat) {
    switch (cat) {
      case Category.food:
        return 'Food';
      case Category.travel:
        return 'Travel';
      case Category.bills:
        return 'Bills';
      case Category.shopping:
        return 'Shopping';
      case Category.other:
        return 'Other';
    }
  }

  IconData _categoryIcon(Category cat) {
    switch (cat) {
      case Category.food:
        return Icons.restaurant;
      case Category.travel:
        return Icons.flight;
      case Category.bills:
        return Icons.receipt_long;
      case Category.shopping:
        return Icons.shopping_bag;
      case Category.other:
        return Icons.more_horiz;
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('MyExpenseLite'),
        centerTitle: true,
        actions: [
          Consumer<TransactionProvider>(
            builder: (context, provider, _) {
              final hasFilters = provider.filterType != null ||
                  provider.filterCategory != null ||
                  provider.searchQuery.isNotEmpty;
              return hasFilters
                  ? IconButton(
                      icon: const Icon(Icons.filter_alt_off),
                      tooltip: 'Clear Filters',
                      onPressed: () => provider.clearFilters(),
                    )
                  : const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: TextField(
              onChanged: (value) {
                Provider.of<TransactionProvider>(context, listen: false)
                    .setSearchQuery(value);
              },
              decoration: InputDecoration(
                hintText: 'Search by title...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),

          // Filters Row
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Consumer<TransactionProvider>(
              builder: (context, provider, _) {
                return Row(
                  children: [
                    // Type filter chips
                    FilterChip(
                      label: const Text('All'),
                      selected: provider.filterType == null,
                      onSelected: (_) => provider.setFilterType(null),
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      avatar: const Icon(Icons.arrow_downward,
                          size: 16, color: Colors.green),
                      label: const Text('Income'),
                      selected:
                          provider.filterType == TransactionType.income,
                      onSelected: (_) =>
                          provider.setFilterType(TransactionType.income),
                    ),
                    const SizedBox(width: 8),
                    FilterChip(
                      avatar: const Icon(Icons.arrow_upward,
                          size: 16, color: Colors.red),
                      label: const Text('Expense'),
                      selected:
                          provider.filterType == TransactionType.expense,
                      onSelected: (_) =>
                          provider.setFilterType(TransactionType.expense),
                    ),
                    const SizedBox(width: 16),
                    // Category filter dropdown
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<Category?>(
                          value: provider.filterCategory,
                          hint: const Text('Category'),
                          isDense: true,
                          items: [
                            const DropdownMenuItem<Category?>(
                              value: null,
                              child: Text('All Categories'),
                            ),
                            ...Category.values.map(
                              (cat) => DropdownMenuItem<Category?>(
                                value: cat,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(_categoryIcon(cat), size: 16),
                                    const SizedBox(width: 6),
                                    Text(_categoryLabel(cat)),
                                  ],
                                ),
                              ),
                            ),
                          ],
                          onChanged: (value) =>
                              provider.setFilterCategory(value),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),

          // Transaction List
          Expanded(
            child: Consumer<TransactionProvider>(
              builder: (context, provider, _) {
                final transactions = provider.filteredTransactions;

                if (transactions.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.receipt_long_outlined,
                          size: 80,
                          color: Colors.grey.shade400,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No transactions yet',
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(color: Colors.grey.shade500),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tap + to add your first transaction',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: Colors.grey.shade400),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 80),
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    final t = transactions[index];
                    final isIncome = t.type == TransactionType.income;

                    return Dismissible(
                      key: Key(t.id),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.red.shade400,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      confirmDismiss: (_) async {
                        return await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Delete Transaction'),
                            content: Text(
                                'Are you sure you want to delete "${t.title}"?'),
                            actions: [
                              TextButton(
                                onPressed: () =>
                                    Navigator.pop(ctx, false),
                                child: const Text('Cancel'),
                              ),
                              FilledButton(
                                onPressed: () =>
                                    Navigator.pop(ctx, true),
                                style: FilledButton.styleFrom(
                                    backgroundColor: Colors.red),
                                child: const Text('Delete'),
                              ),
                            ],
                          ),
                        );
                      },
                      onDismissed: (_) {
                        provider.deleteTransaction(t.id);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('"${t.title}" deleted'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      child: Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          leading: CircleAvatar(
                            backgroundColor: isIncome
                                ? Colors.green.shade50
                                : Colors.red.shade50,
                            child: Icon(
                              _categoryIcon(t.category),
                              color: isIncome
                                  ? Colors.green.shade700
                                  : Colors.red.shade700,
                            ),
                          ),
                          title: Text(
                            t.title,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            '${_categoryLabel(t.category)} • ${DateFormat('MMM dd, yyyy').format(t.date)}',
                            style: TextStyle(
                                color: Colors.grey.shade600, fontSize: 12),
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${isIncome ? '+' : '-'} Rs ${t.amount.toStringAsFixed(2)}',
                                style: TextStyle(
                                  color: isIncome
                                      ? Colors.green.shade700
                                      : Colors.red.shade700,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                isIncome ? 'Income' : 'Expense',
                                style: TextStyle(
                                    color: Colors.grey.shade500, fontSize: 11),
                              ),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddEditTransactionScreen(
                                    transaction: t),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
                builder: (_) => const AddEditTransactionScreen()),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
    );
  }
}
