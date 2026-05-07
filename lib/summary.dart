import 'package:flutter/material.dart';
import 'expense_item.dart';
class SummaryPage extends StatelessWidget{

  final List<ExpenseItem> expenseItems;
  const SummaryPage({super.key, required this.expenseItems});
  double getTotalExpense() => expenseItems.fold(0, (sum, item) => sum + item.amount);
  String showMessage(){
    if (getTotalExpense() < 15000){
      return "Budget under control";
    }else if(getTotalExpense() < 30000){
      return "Moderate spending";
    }else {return "High spending";}
  }
  double percentageItem(ExpenseItem item){
    double percentage = (item.amount/getTotalExpense())*100;
    return percentage;
  }
  MaterialColor getColor(ExpenseItem item){
    double percentage = percentageItem(item);
    if (percentage < 20){
      return Colors.green;
    }else if (percentage < 50){
      return Colors.orange;
    }else {
      return Colors.red;
    }
  }
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar : AppBar(
        title: Text("Summary"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Text(getTotalExpense().toStringAsFixed(2)),
          Expanded(child:
          ListView.builder(itemBuilder: (context,index){
              return Card(
                child:   Column(
                  children: [Text(expenseItems[index].name),
                  Text(expenseItems[index].amount.toStringAsFixed(2)),
                  Text(percentageItem(expenseItems[index]).toStringAsFixed(2)),
                  Container(
                    height: 10,
                    width: 100,
                    color: getColor(expenseItems[index]),
                  )
                  ]

                )
              );
          },itemCount: expenseItems.length,)),
        
        Text(showMessage(), style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))
        ]
      ) 
    );
  }
}