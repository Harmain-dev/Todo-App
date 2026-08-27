import 'package:flutter/material.dart';

class MySecondSearch extends StatelessWidget {
  final TextEditingController Controller;
  const MySecondSearch({
    super.key,
    required this.Controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 30, bottom: 20),

      child: TextField(
        controller: Controller,
        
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