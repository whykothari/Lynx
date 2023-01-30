import 'package:flutter/material.dart'; 
import 'package:cloud_firestore/cloud_firestore.dart'; 

class ChatScreen extends StatelessWidget {

    @override
    Widget build(BuildContext context) {
        return ListView.builder(
            itemCount: 10, 
            itemBuilder: (ctxt, idx) => Container(
                padding: EdgeInsets.all(8), 
                child: Text('Working!'), 
            )
        ); 
        // floatingActionButton: FloatingActionButton(
        //     child: Icon(Icons.add), 
        //     onPressed: () {
        //         Firestore.instance
        //           .collection('chats/SePs9juv6xYG00jEVYgb/messages')
        //           .snapshots().listen((data) { 
        //             print(data); 
        //           }); 
        //     },
        // ); 
    }

}