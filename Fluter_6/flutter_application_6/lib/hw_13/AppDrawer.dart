import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_6/hw_13/black.dart/CallPage.dart';
import 'package:flutter_application_6/hw_13/black.dart/contactPage.dart';
import 'package:flutter_application_6/hw_13/black.dart/nostroy.dart';



class Appdrawer extends StatelessWidget{
  const Appdrawer({super.key});
  
  @override
  Widget build(BuildContext context) {
    final TelegramBlue = const Color.fromARGB(255, 126, 155, 178);
   return Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          height: 170,
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: TelegramBlue,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CircleAvatar(
                radius: 35 ,
                backgroundColor: Colors.red,
                child: Icon(Icons.person,size: 34,color: Color.fromARGB(255, 255, 255, 255),),
              ),
              SizedBox(height: 15),

              Text("Saadat Ishenbekova",style: TextStyle(color: Colors.black,
              fontSize: 18,fontWeight: FontWeight.w500, ),),

              Text("+996 704 499 851",style: TextStyle(color: Colors.black),),
             
            ],
          ),
        ),
        drawerItem(context,
          icon: Icons.chat, 
          title: "Чаты", 
          onTab: () => Navigator.pop(context),
          ),

          drawerItem(context,
          icon: Icons.call, 
          title: "Звонки", 
          onTab: (){
            Navigator.push(context,
            MaterialPageRoute(builder: (_)=>Callpage()),);
          },
          ),
           drawerItem(context,
          icon: Icons.person_2, 
          title: "Контакты", 
          onTab: (){
            Navigator.push(context,
            MaterialPageRoute(builder: (_)=>Contactpage()),);
          },
          ),
          Divider(),
          drawerItem(context,
           icon: Icons.settings, 
           title: "Настройки",
            onTab: (){
              Navigator.push(context, 
              MaterialPageRoute(builder: (_)=>Nostroy())
              );
            },
            ),
            Divider(),
          drawerItem(context,
           icon: Icons.help_outline, 
           title: "Помощь",
            onTab: (){},
            ),
      ],
    ),
   );
  }
  Widget drawerItem(
    BuildContext context,{
      required IconData icon,
      required String title,
      required VoidCallback onTab,
    }
  ){
    return ListTile(
      leading: Icon(icon, color: const Color.fromARGB(255, 161, 123, 123),),
      title : Text(title),
      onTap : onTab,
      horizontalTitleGap: 8,
      
    )
    ;
  }
}