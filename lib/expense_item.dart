class ExpenseItem{
  final String name;
  final String category;
  double amount;
  ExpenseItem({required this.name, required this.category,required this.amount});
  static List<ExpenseItem> getExpenseItems(){
    return [
      ExpenseItem(name: 'Groceries', category: 'Food', amount: 150.0),
      ExpenseItem(name: 'Electricity Bill', category: 'Utilities', amount: 75.0),
      ExpenseItem(name: 'Movie Tickets', category: 'Entertainment', amount: 30.0),
      ExpenseItem(name: 'Gym Membership', category: 'Health', amount: 50.0),
      ExpenseItem(name: 'Dining Out', category: 'Food', amount: 60.0),
    ];
  }
}