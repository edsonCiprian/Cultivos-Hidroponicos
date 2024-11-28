import 'package:flutter/cupertino.dart';
import '../bloc/blocs.dart';
import '../screens/home/home_view_test.dart';
import '../screens/login/login_page.dart';

List<Page<dynamic>> onGenerateAppViewPages(AppStatus state, List<Page<dynamic>> pages){
  switch(state){
    case AppStatus.authenticated:
      //return [HomePage.page()];
      return [HomeScreen12.page()];
    case AppStatus.unAuthenticated:
    defaul:
      return[LoginPage.page()];
  }
}