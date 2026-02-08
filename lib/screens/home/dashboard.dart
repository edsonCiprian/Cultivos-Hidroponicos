import 'package:flutter/material.dart';

class dashboardPage extends StatelessWidget {
  const dashboardPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sistema de hidroponía',
      theme: ThemeData(
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home:DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      //Provider.of<DashboardBloc>(context, listen: false).add(LoadDashboardEvent());
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard hidroponia'),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: () {
              //Provider.of<DashboardBloc>(context, listen: false).add(LoadDashboardEvent());
            }
          ),
        ],
      ),
      /*body: Consumer<HydroponicDataProvideer>(
        builder: (context, dataProvider, child) {
          if (dataProvider.isLoading){
            return Center(child: CircularProgressIndicator());
          }
          if (dataProvider.errorMessage.isNotEmpty){
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Error: ${dataProvider.errorMessage}'),
                  SizedBox(height: 20),
                  ElevatedButton(
                      onPressed:() => dataProvider.fetchData(),
                      child: Text('Reintentar'),
                  ),
                ],
              ),
            );
          }
           return RefreshIndicator(
              child: child, onRefresh: onRefresh
          )
        }
      ),*/
    );
  }
}