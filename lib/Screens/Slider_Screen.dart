import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanegprd/Provider/Slider_Provider.dart';
import 'package:statemanegprd/Screens/FvtListScreen.dart';

class SliderScreen extends StatefulWidget {
  const SliderScreen({super.key});

  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {


  @override
  Widget build(BuildContext context) {
    print("build");
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text("Slider Example",style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),),
        centerTitle: true,
          backgroundColor:Theme.of(context).colorScheme.primary,
        iconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.onPrimary,
        )

      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          // now we have slider class. we use consumber to listen to class and only build this
          // slider needs a value which we provide it through the class
          //slider return it current value as val. which we give in class.set it.
          // when slider movide the value change and notifylistner works and only build this
          Consumer<SliderProvider>(builder: (context,classValue,child){
            print("slider build");
            return Slider(
                value: classValue.value,
                onChanged: (val)
                {
                  classValue.setValue(val);
                }
            );

          }),


          // Opacity need value from 0-1. we provide this value from the class. and value by slider is
          // given to them
          Consumer<SliderProvider>(builder: (context,classValue,child){
            print("container build build");
            return  Row(
              children: [
                Expanded(
                  child: Container(
                    height: 100,
                    color: Theme.of(context).colorScheme.secondary.withOpacity(classValue.value),
                    child: Center(child: Text("Container 1")),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 100,
                    color: Theme.of(context).colorScheme.tertiary.withOpacity(classValue.value),
                    child: Center(child: Text("Container 2")),
                  ),
                )
              ],
            );

          })





        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){

          Navigator.push(context, MaterialPageRoute(builder: (context)=>Fvtlistscreen()));
        },
        child: Icon(Icons.add),
      ),


    );
  }
}

//
// Widget withoutprovider()
// {
//   return Column(
//     mainAxisAlignment: MainAxisAlignment.center,
//     children: [
//
//       // Slider(
//       //     value: //value,
//       //     onChanged: (val)
//       //     {
//       //       value=val;
//       //       setState(() {
//       //
//       //       });
//       //
//       //     }
//       // ),
//
//       Row(
//         children: [
//           Expanded(
//             child: Container(
//               height: 100,
//               color: Colors.red.withOpacity(value),
//               child: Center(child: Text("Container 1")),
//             ),
//           ),
//           Expanded(
//             child: Container(
//               height: 100,
//               color: Colors.green.withOpacity(value),
//               child: Center(child: Text("Container 1")),
//             ),
//           )
//         ],
//       )
//
//
//     ],
//   )
// }
