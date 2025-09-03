import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanegprd/Provider/fvtProvider.dart';
import 'package:statemanegprd/Screens/Show_Fvt_ListScreen.dart';


class Fvtlistscreen extends StatefulWidget {
  const Fvtlistscreen({super.key});

  @override
  State<Fvtlistscreen> createState() => _FvtlistscreenState();
}

class _FvtlistscreenState extends State<Fvtlistscreen> {
  @override
  Widget build(BuildContext context) {
    print("rebuild");
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,

      appBar: AppBar(
          title: Text("Favourite list Example",style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),),
          centerTitle: true,
        backgroundColor:Theme.of(context).colorScheme.primary,
          iconTheme: IconThemeData(
            color: Theme.of(context).colorScheme.onPrimary,
          ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: InkWell(
              onTap:()=>Navigator.push(context, MaterialPageRoute(builder: (context)=>ShowFvtListscreen())) ,
                child: Icon(Icons.favorite)
            ),
          )
        ],

      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: 1000,
                itemBuilder: (context,index){

                return Consumer<FvtProvider>(builder: (context,value,child){
                   return ListTile(
                     title: Text("Item $index"),

                     onTap: (){
                       value.ToggleLike(index);
                     },

                     trailing: Icon(
                       value.fvtItems.contains(index) ? Icons.favorite :Icons.favorite_border_outlined,
                       color: Theme.of(context).colorScheme.tertiary,
                     ),

                  );

                } );




              }

            ),
          )

        ],
      ),














    );
  }
}
