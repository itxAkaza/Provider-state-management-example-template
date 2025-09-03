import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanegprd/Provider/Count_Provider.dart';
import 'package:statemanegprd/Provider/Theme_Provider.dart';
import 'package:statemanegprd/Screens/Slider_Screen.dart';


class CountScrren extends StatefulWidget {
  const CountScrren({super.key});

  @override
  State<CountScrren> createState() => _CountScrrenState();
}

class _CountScrrenState extends State<CountScrren> {
  @override
  Widget build(BuildContext context) {
    final themeprovider=Provider.of<ThemeProvider>(context);
    print("build");
    final countProvider= Provider.of<CountProvider>(context,listen: false);// it is used to get access to the class we create
    // it mosty not listen but provide class data and methods
    //it rebuilds the whole widget it called. it listens. but if we make listen:false. it only get data and wont rebuild

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,

      appBar: AppBar(
        title: Text("Count Example",style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),),
        centerTitle: true,
        backgroundColor:Theme.of(context).colorScheme.primary,

      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
                borderRadius: BorderRadius.circular(15)
              ),
              child:  Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text("Dark Mode"),
                  CupertinoSwitch(
                    activeColor: Colors.greenAccent,
                    trackColor: Colors.grey,
                    value: themeprovider.isDarkMode,
                    onChanged: (value)=>themeprovider.ToogleTheme(),
                  ),
                ],
              ),
            ),
          ),

          //Consumer is a widget that listen to the class if anything changes in it . it rebuild it self.
          // it listen to the class.it has value property or any name by which you can access the class element
          // by consumer you get access to all the class.
          Center(
            child: Consumer<CountProvider>(builder: (context,value,child){
              print("only this build");
              return Text(value.count.toString(),
              style: TextStyle(fontSize: 25),
              );
            }),
          ),


          IconButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>SliderScreen()));
              },
              icon: Icon(Icons.navigate_next,
              color: Theme.of(context).colorScheme.tertiary,
              )
          )

        ],
      ),

      floatingActionButton: FloatingActionButton(
          onPressed: (){

           countProvider.incrementCount(); //provider.of is mostly used for method in button
           //  Provider.of<CountProvider>(context,listen: false).incrementCount();
          },
          child: Icon(Icons.add),
      ),



    );
  }
}
