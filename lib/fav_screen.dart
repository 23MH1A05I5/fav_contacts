import 'package:fav_contacts/provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider=Provider.of<Contactprovider>(context);
    final favarote=provider.fav_contacts;
    return Scaffold(
        body: favarote.isEmpty?Center(child: Text("favaroites are empty"))
        :ListView.builder(
            itemCount: favarote.length
            ,itemBuilder: (context,index){
            final fav=favarote[index];
            return ListTile(
                title: Text(fav.name),
                subtitle: Text(fav.phone),
                trailing: const Icon(Icons.favorite),
            );
        })
    );
  }
}