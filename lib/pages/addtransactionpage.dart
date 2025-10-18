import 'package:flutter/material.dart';

class Addtransactionpage extends StatelessWidget {
  const Addtransactionpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: ListView(
        children: [
          const SizedBox(
            height: 100,
          ),
          Center(
            child: Text(
              "Add Transactions",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(
            height: 40,
          ),
          Container(
            padding: EdgeInsets.all(25),
            margin: EdgeInsets.all(8),
            height: 450,
            decoration: BoxDecoration(
                color: Colors.grey, borderRadius: BorderRadius.circular(25)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title Textfields;
                TextField(
                  textAlignVertical: TextAlignVertical.bottom,
                  decoration: InputDecoration(
                    labelText: "Title",
                  ),
                ),
                const SizedBox(
                  height: 40,
                ),

                // Amount Textfields;
                TextField(
                  textAlignVertical: TextAlignVertical.bottom,
                  decoration: InputDecoration(labelText: "Amount"),
                ),
                const SizedBox(
                  height: 40,
                ),

                //Date Textfields;
                TextField(
                  textAlignVertical: TextAlignVertical.bottom,
                  decoration: InputDecoration(
                      labelText: "Date",
                      prefixIcon: Icon(Icons.calendar_month)),
                ),
                const SizedBox(
                  height: 40,
                ),
                // Notes ;

                Text("Notes")
              ],
            ),
          ),
          const SizedBox(
            height: 25,
          ),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 8),
            padding: EdgeInsets.all(25),
            decoration: BoxDecoration(
                color: Colors.red, borderRadius: BorderRadius.circular(25)),
            child: Center(child: Text("S A V E")),
          )
        ],
      ),
    );
  }
}
