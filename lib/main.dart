import 'package:flutter/material.dart';
import 'package:smart_budget_planner_app/summary.dart';
import 'expense_item.dart' as e;
void main(){
  runApp( MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Budget Planner App",
      home : HomePage(
        title: "Monthly Budget Planner",
        expenseItems: e.ExpenseItem.getExpenseItems(),
      ),
    );
  }
}

class HomePage extends StatefulWidget{
  final String title;
  final List<e.ExpenseItem> expenseItems;
  const HomePage({super.key, required this.title, required this.expenseItems});
  @override
  HomePageState createState() => HomePageState();
}
class HomePageState extends State<HomePage>{
  double getTotalExpense(){
    return widget.expenseItems.fold(0,(sum,item)=> sum + item.amount);
  }
  @override 
  Widget build(BuildContext context){
    double totalExpense = getTotalExpense();
    return Scaffold(appBar: AppBar(
      centerTitle : true,
      title: Text(widget.title,style : TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
    ),
    body : Column(children: [
      
      Text(totalExpense.toStringAsFixed(2), style : TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      Expanded(child: ListView.builder(
      itemBuilder :(context, index) {
        return Card(
    elevation : 4.0,
    child:  Row (
          children : [
            Text(widget.expenseItems[index].name),
            Slider(
              onChanged : (newVal){
                setState((){
                  widget.expenseItems[index].amount = newVal;
                });
              },
              value : widget.expenseItems[index].amount,
              min : 0,
              max : 10000,
              label : widget.expenseItems[index].amount.toString(),
              activeColor : Colors.green,
              inactiveColor : Colors.black

            )

          ]
        )
      
  );
      },itemCount: widget.expenseItems.length,
    )),
    ElevatedButton(onPressed:(){
      setState(() {
        totalExpense = 0;
        widget.expenseItems.forEach((item) => item.amount = 0);
      });
    },child: const Text("Reset"))
    ,
    ElevatedButton(onPressed: (){
      Navigator.push(context,MaterialPageRoute(builder:(context)=> SummaryPage(expenseItems: widget.expenseItems,)));
    }
    , child : const Text("View Summary"))
    ],
    
    ));
  }
}
