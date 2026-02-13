import 'package:fav_contacts/contact_model.dart';
import 'package:flutter/material.dart';

class Contactprovider extends ChangeNotifier{
  final List<Contact> _contact=[
    Contact(name: "nanda", phone: "99841346"),
    Contact(name: "kumar", phone: "2006671"),
    Contact(name: "sai", phone: "9169277")
  ];
  List<Contact> get contacts=>_contact;
  List<Contact> get fav_contacts=> _contact.where((c)=>c.isFavorite).toList();
   void toggleFavarite(int index){
     _contact[index].isFavorite=!_contact[index].isFavorite;
     notifyListeners();
   }
}