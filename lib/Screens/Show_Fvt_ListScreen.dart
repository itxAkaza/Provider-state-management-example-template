import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanegprd/Provider/fvtProvider.dart';


class ShowFvtListscreen extends StatefulWidget {
  const ShowFvtListscreen({super.key});

  @override
  State<ShowFvtListscreen> createState() => _ShowFvtListscreenState();
}

class _ShowFvtListscreenState extends State<ShowFvtListscreen> {



  @override
  Widget build(BuildContext context) {
    print("rebuild");
    final likeProvider =Provider.of<FvtProvider>(context);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text("Fvt Items",style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),),
        centerTitle: true,
        backgroundColor:Theme.of(context).colorScheme.primary,
        iconTheme: IconThemeData(
          color: Theme.of(context).colorScheme.onPrimary,
        ),


      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
                itemCount:likeProvider.fvtItems.length ,
                itemBuilder: (context,index){

                  return Consumer<FvtProvider>(builder: (context,value,child){
                    return ListTile(
                      title: Text("Item ${value.fvtItems[index]}"),

                      onTap: (){
                        value.ToggleLike(value.fvtItems[index]);
                      },

                      trailing: Icon(
                          value.fvtItems.contains(value.fvtItems[index]) ? Icons.favorite :Icons.favorite_border_outlined,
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

