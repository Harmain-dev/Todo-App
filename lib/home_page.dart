import 'package:flutter/material.dart';
import 'package:flutter_application_1/my_first_search.dart';
import 'package:flutter_application_1/my_second_search.dart';
import 'package:flutter_application_1/todo_items_list.dart';

class HomePage extends StatefulWidget {
 const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}


class _HomePageState extends State<HomePage> {

  List<List<dynamic>> todoitem = [
    ['Swimming', false],
    ['Walk', false],
    ['pool', false],
    ['hello', false],
  ];

  List<List<dynamic>> filterList = [];

  final userinput  = TextEditingController();

  final searchcontroller = TextEditingController();

  @override
  void initState() {
    super.initState();
    filterList = todoitem;
  }

  // For Searching Todo Items.
  void searchTask(String value){
    String searchTask = value.toLowerCase().trim();

    setState(() {
      if(searchTask.isEmpty){
        filterList = todoitem;
      }else{
        filterList = todoitem.where((todo){
          String taskname = todo[0].toString().toLowerCase();

          return taskname.contains(searchTask);
        }).toList();
      }
    });
  }
  
  // For Check Box True and False
  void checkboxchange(int index){
    setState(() {
      todoitem[index][1] = !todoitem[index][1];
    });
  }
  
  // For Delete the Todo.
  void deletetodoitem(int index){
    setState(() {
      todoitem.removeAt(index);
    });
  }
  
  //  For Add new user Typed Todo item to the List
  void addtodoitem(){
    if(userinput.text.trim().isEmpty){
      return;
    }
    setState(() {
      todoitem.add([userinput.text.trim(), false]);
      userinput.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        backgroundColor: Colors.grey,
        elevation: 0,
        
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.menu, size: 30, color: Colors.black),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/image/elon.jpg'),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          MyFirstSearch(
            controller: searchcontroller,
            onchangevalue: searchTask,
          ),

          Padding(
            padding: const EdgeInsets.only(left: 21, top: 40),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'ALL TODOS',
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.black,
                  fontWeight: FontWeight.w500
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: filterList.length,
              itemBuilder: (context, index) {
                return TodoItemsList(
                  onchangevalue:  (value) => checkboxchange(index),
                  deletefunction: () => deletetodoitem(index),
                  valuedon: filterList[index][1],
                  tsakname: filterList[index][0],
                );
              },
            ),
          ), 

          Row(
            children: [
              Expanded(
                child: MySecondSearch(
                  Controller: userinput,
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(right: 20, bottom: 20),
                child: FloatingActionButton(
                  backgroundColor: Colors.grey.shade300,
                  onPressed: addtodoitem,
                  child: Icon(
                    Icons.add,
                    size: 35,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
