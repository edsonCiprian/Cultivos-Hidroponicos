import 'package:flutter/material.dart';

class SelectorDeFechas extends StatefulWidget {
  @override
  _SelectorDeFechasState createState() => _SelectorDeFechasState();
}

class _SelectorDeFechasState extends State<SelectorDeFechas> {
  late PageController _controller;
  int currentPage = 2;

  @override
  void initState() {
    // TODO: implement initState
    _controller = PageController(
     initialPage: 2,
      viewportFraction: 0.3,

    );
    super.initState();
  }
  Widget _pageItem(String nombre, int position){
    final selected = TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.bold,
      color:  Colors.black,
    );
    final unSelected = TextStyle(
      fontSize: 16.0,
      fontWeight: FontWeight.normal,
      color:  Colors.blueGrey.withOpacity(0.4),
    );
    return Align(
        alignment: Alignment.center,
        child: Text(
            nombre,
          style: currentPage == position?selected:unSelected,
          ),
        );
  }
  @override
  Widget build(BuildContext context) {

    return SizedBox.fromSize(
      size: Size.fromHeight(40.0),
      child: PageView(
        onPageChanged: (newPage){
          setState(() {
            currentPage = newPage;
          });
        },
        controller: _controller,
        children: <Widget>[

          _pageItem('7 días',0),
          _pageItem('15 días',1),
          _pageItem('1 día',2),
          _pageItem('30 días',3),
          _pageItem('45 días',4)
        ],
      ),
    );
  }
}
