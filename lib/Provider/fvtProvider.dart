import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';


class FvtProvider with ChangeNotifier
{
  List<int> _fvtItems=[];

  List<int> get fvtItems => _fvtItems;

  void ToggleLike(int valueIndex)
  {
    if(_fvtItems.contains(valueIndex))
      {
        _fvtItems.remove(valueIndex);
      }
    else
      {
        _fvtItems.add(valueIndex);
      }

    notifyListeners();
  }




}