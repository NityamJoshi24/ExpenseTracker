import 'package:demo/widgets/transaction_item.dart';
import 'package:flutter/material.dart';
import '../models/transactions.dart';

class TransactionList extends StatelessWidget {

  final List<Transactions> transactions;
  final Function? deleteTx;

  TransactionList(this.transactions, this.deleteTx);

  @override
  Widget build(BuildContext context) {
      //final curScaleFactor = MediaQuery.of(context).textScaler;
    return Container(
      child: transactions.isEmpty ? LayoutBuilder(builder: (ctx, constraints) {
        return Column(
        children: [
          Text('No Transactions Added Yet!',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),),
          
          SizedBox(
            height: 20,
          ),

          Container(
            height: constraints.maxHeight * 0.75,
            child: Image.asset('images/waiting3.png',
            fit: BoxFit.cover,
            ),
          )
        ],
      );
      })  :ListView.builder(
        itemBuilder: (ctx, index) {
          return TransactionItem(transaction: transactions[index], deleteTx: deleteTx);
        },
        itemCount: transactions.length,
            ),
    );
  }
}

