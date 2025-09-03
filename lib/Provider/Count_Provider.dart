import 'package:flutter/foundation.dart';

import 'package:flutter/cupertino.dart';

class CountProvider with ChangeNotifier // notifing the listeners
{ // it is class that conatain data and notify widget wo listen to this data
  int _count =0;

  int get count =>_count;

  void incrementCount()
  {
    _count++;
    notifyListeners(); // it tells the counsumer who listen that something change in data
  }



}