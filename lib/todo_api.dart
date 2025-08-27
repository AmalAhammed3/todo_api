import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:todo_api/todo_model.dart';

class todoApi extends StatefulWidget {
  const todoApi({super.key});

  @override
  State<todoApi> createState() => _todoApiState();
}

class _todoApiState extends State<todoApi> {
  bool _isLoading=true;
  TodoModelApi? dataFromApi;

  _getData()async{
    try{
      String url="https://dummyjson.com/todos";
      http.Response res=await http.get(Uri.parse(url));
      if(res.statusCode==200){
        dataFromApi=TodoModelApi.fromJson(json.decode(res.body));
        _isLoading=false;
        setState(() {
          
        });
      }
    }catch(e){
      print(e.toString());
    }
  }
  @override
  void initState(){
    super.initState();
    _getData();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo Api"),centerTitle: true,backgroundColor: Colors.cyanAccent,),
      body:_isLoading?const Center(child: CircularProgressIndicator(),)
      :dataFromApi==null?const Center(child: Text("Failed to load data"),)
      
       :ListView.builder(itemBuilder: (context,index){
       final todo=dataFromApi!.todos[index];
       return Container(
        height: 250,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10),color: Colors.amber[200]),
        padding: EdgeInsets.all(8),
        margin: EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text("Id:${todo.id}",style: TextStyle(fontSize: 20),),
            SizedBox(height: 20,),
            Text("Completed:${todo.completed}",style: TextStyle(fontSize: 20)),
            SizedBox(height: 10,),
            Text(todo.todo,style: TextStyle(fontSize: 20)),
            SizedBox(height: 20,),
            Text("UserId:${todo.userId}",style: TextStyle(fontSize: 20)),
          ],
        ),
       );
      }),
    );
  }
}