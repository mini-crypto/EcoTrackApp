

import 'package:flutter/cupertino.dart';

extension SizeExtention on BuildContext{

  static const double FigmaHeight=812;
  static const double FigmaWidth=375;

  double h(double height){
    return height*MediaQuery.of(this).size.height/FigmaHeight;

  }
  double w(double width){
    return width*MediaQuery.of(this).size.width/FigmaWidth;

  }

}