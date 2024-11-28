import 'package:flutter/material.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/blocs.dart';
import '../../widgets/home/avatar.dart';


class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  static Page page() => const MaterialPage<void>(child: HomePage());

  @override
  Widget build(BuildContext context) {
    final texttheme = Theme.of(context).textTheme;
    final user = context.select((AppBloc bloc) => bloc.state.user);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: <Widget>[
          IconButton(
            key:  const Key('homePage_logout_iconButton'),
            icon: const Icon(Icons.exit_to_app),
            onPressed: () => context.read<AppBloc>().add(AppLogoutRequested()),
          )
        ],
      ),
      drawer: _getDrawer(context),
      body: Align(
        alignment: const Alignment(0, -1/3),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Avatar(photo: user.photo),
            const SizedBox(height: 4,),
            Text(user.email?? '', ),
            const SizedBox(height: 4),
            Text(user.name ?? ''),
            // FilteredGerminador(),
          ],
        ),
      ),
    );
  }

  Widget  _getDrawer(BuildContext context) {
    final user1 = context.select((AppBloc bloc) => bloc.state.user);
    return Drawer(
      child: ListView(
        children: <Widget>[
          UserAccountsDrawerHeader(
            accountName: Text(user1.name?? ''),
            accountEmail: Text(user1.email??''),
            currentAccountPicture: Image(image: NetworkImage(user1.photo??'')),
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    colors: [
                      Colors.lightBlueAccent,
                      Colors.blue
                    ]
                )
            ),
          ),
          ListTile(
            title: Text("Inicio"),
            leading: Icon(Icons.home),
            onTap: ()=>Navigator.pop(context),
            //onTap: () => HomePage1(),
          ),
          ListTile(
            title: Text("Sensores"),
            leading: Icon(Icons.sensors),
          ),
          ListTile(
            title: Text("Actuadores"),
            leading: Icon(Icons.sensors_rounded),
          ),
          ListTile(
            title: Text("Reporte Mensual"),
            leading: Icon(Icons.report),
          )
        ],
      ),
    );
  }

}
