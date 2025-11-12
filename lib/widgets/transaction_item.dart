import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transactions.dart';


class TransactionItem extends StatelessWidget {
  const TransactionItem({
    super.key,
    required this.transaction,
    required this.deleteTx,
  });

  final Transactions transaction;
  final Function? deleteTx;

  @override
  Widget build(BuildContext context) {
    return Column(
            children: [
              Card(
                elevation: 5,
                margin: EdgeInsets.all(10),
                child: ListTile(
                  leading: CircleAvatar(
                  radius: 30, 
                  child: Container(
                    padding: EdgeInsets.all(4),
                    margin: EdgeInsets.all(4),
                    child: FittedBox(
                      child: Row(
                        children: [
                          Icon(
                            Icons.currency_rupee,
                            color: Theme.of(context).primaryColor,
                            size: 20,
                          ),
                          Text('${transaction.amount}'),
                        ],
                      ),
                    ),
                  ),),
                  title: Text(transaction.title,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  ),
                  subtitle: Text(DateFormat.yMMMMd().format(transaction.date)),
                  trailing: 
                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => deleteTx!(transaction.id),
                    ),
                  
                ),
              )
            ],
          );
  }
}