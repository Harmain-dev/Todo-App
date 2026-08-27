import 'package:flutter/material.dart';

class MyFirstSearch extends StatelessWidget {
  final TextEditingController controller;
  final void Function(String)? onchangevalue;
  const MyFirstSearch({
    super.key,
    required this.controller,
    required this.onchangevalue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, top: 20),

      child: TextField(
        controller: controller,
        onChanged: onchangevalue,
        decoration: InputDecoration(
          hintText: 'Search',
          hintStyle: TextStyle(color: Colors.black, fontSize: 18),
          prefixIcon: Icon(Icons.search, size: 25, color: Colors.black),
          fillColor: Colors.grey.shade400,
          filled: true,
      
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(15),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black),
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}
