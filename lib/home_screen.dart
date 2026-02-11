import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:untitled1/model/UsersModel.dart';

import 'model/PostsModel.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<PostsModel> postList=[];
  List<UsersModel> userList=[];


  Future<List<UsersModel>> getPostApi () async {
    final response= await http.get(Uri.parse('https://jsonplaceholder.typicode.com/users'));
    var data=jsonDecode(response.body.toString());
    if(response.statusCode==200){
      print('Maal agya');
      userList.clear();
    for(Map i in data){
    userList.add(UsersModel.fromJson(i));
    print(userList.length);
    }
      return userList;
    }else{
      return userList;
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter API'),
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
              builder: (context, snapshot){
              if(!snapshot.hasData){
                return CircularProgressIndicator();
              }else{
                return ListView.builder(
                  itemCount: userList.length,
                    itemBuilder: (context,index){
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          ReuableRow(title: 'name', value: snapshot.data![index].name.toString()),
                          ReuableRow(title: 'username', value: snapshot.data![index].username.toString()),
                          ReuableRow(title: 'email', value: snapshot.data![index].email.toString()),
                          ReuableRow(title: 'address', value: snapshot.data![index].address!.city.toString()),
                        ],
                      ),
                    ),
                  );
                });
              }
            },
              future: getPostApi(),
            ),
          )
        ],
      ),
    );
  }
}
class ReuableRow extends StatelessWidget {
  String title,value;
  ReuableRow({Key? key,required this.title,required this.value}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(value),
        ],
      ),
    );
  }
}
