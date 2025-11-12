// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class NewTransaction extends StatefulWidget {

  final Function addTx;

  NewTransaction(this.addTx);

  @override
  State<NewTransaction> createState() => _NewTransactionState();
}

class _NewTransactionState extends State<NewTransaction> {
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  

   void _submitData(){

    if(_amountController.text.isEmpty){
      return;
    }

    final enteredTitle = _titleController.text;
    final enteredAmount = double.parse(_amountController.text);

    if(enteredTitle.isEmpty || enteredAmount < 0 || _selectedDate == null){
      return;
    }

  widget.addTx(enteredTitle, enteredAmount,_selectedDate);

  Navigator.of(context).pop();

  }

  void _presentDatePicker() {
    showDatePicker(
      context: context, 
      initialDate: DateTime.now() ,
      firstDate: DateTime(2024), 
      lastDate: DateTime.now()).then((pickedDate) {
        if(pickedDate == null) {
          return;
        }

       setState(() {
          _selectedDate = pickedDate;
       });

      });
  }


  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Card(
              elevation: 5,
              child: Container(
                margin: EdgeInsets.all(10),
                padding: EdgeInsets.only(
                  top: 10,
                  left: 10,
                  right: 10,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 10,
                  ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Title',
                      ),
                      controller: _titleController,
                      onSubmitted: (_) => _submitData(),
                    ),
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Amount'
                      ),
                      keyboardType: TextInputType.number,
                      controller: _amountController,
                      onSubmitted: (_) => _submitData(),
                    ),
                    Container(
                      height: 70,
                      child: Row(
                        children: [
                          Text(
                          _selectedDate == null 
                            ? 'No Date Chosen' 
                            : 'Picked Date: ${DateFormat.yMd().format(_selectedDate)}',
                          ),
                          Container(
                            padding: EdgeInsets.only(left: 15),
                            child: TextButton(onPressed: _presentDatePicker, child: Text('Choose Date',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                            ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(top: 10),
                      child: OutlinedButton(onPressed: _submitData, 
                      child: Text('Add Transaction',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                      ),
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(Colors.deepPurple),
                        foregroundColor: WidgetStateProperty.all(Colors.white),
                      ),                
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}