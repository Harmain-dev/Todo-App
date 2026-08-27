import 'package:flutter/material.dart';

class TodoItemsList extends StatelessWidget {
 final  bool valuedon;
  final String tsakname;
  final void Function(bool?)? onchangevalue;
  final void Function()? deletefunction;
  const TodoItemsList({
    super.key,
    required this.tsakname,
    required this.valuedon,
    required this.onchangevalue,
    required this.deletefunction,
  });


  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.grey.shade400,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [

          Checkbox(
            value: valuedon,
            onChanged: onchangevalue,
            activeColor: Colors.grey.shade300,
            checkColor: Colors.black,
            
          ),

          Text(
            tsakname,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w500,
              fontSize: 19,
              decoration: valuedon ? TextDecoration.lineThrough : null,
              decorationColor: Colors.black,
              decorationThickness: 2,
            ),
          ),

          Spacer(),

          IconButton(
            onPressed: deletefunction,
            style: IconButton.styleFrom(
              backgroundColor:  Colors.grey.shade300,
            ),
            icon:const Icon(
              Icons.delete,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}


 