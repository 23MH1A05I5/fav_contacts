import 'package:fav_contacts/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override

  Widget build(BuildContext context) {
    final provider=Provider.of<Contactprovider>(context);
    return Scaffold(
        body: ListView.builder(itemCount: provider.contacts.length
        ,itemBuilder:(context,index){
            final contact=provider.contacts[index];
            return ListTile(
                title: Text(contact.name),
                subtitle: Text(contact.phone),
                trailing: IconButton( icon: Icon(contact.isFavorite?Icons.favorite
                :Icons.favorite_border),
                onPressed: (){
                    provider.toggleFavarite(index);
                },),

            );
        }),
    );
  }
}