import 'package:flutter/material.dart';
import 'package:flutter_crud/Components/user_tile.dart';
import 'package:flutter_crud/Models/User.dart';
import 'package:flutter_crud/Provider/Users.dart';
import 'package:flutter_crud/Routes/app_routes.dart';
import 'package:provider/provider.dart';

class UserList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Users users = Provider.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Lista de Usuários'),
        backgroundColor: Colors.blue,
        actions: <Widget>[
          IconButton(
            onPressed: () {
              Navigator.of(context).pushNamed(
                AppRoutes.USER_FORM
              );
            },
            icon: Icon(Icons.add),
            color: Colors.white,
            iconSize: 30,
          )
        ],
      ),
      body: ListView.builder(
          itemCount: users.count,
          itemBuilder: (ctx, i) => UserTile(users.byIndex(i)),
      ),
    );
  }
}
