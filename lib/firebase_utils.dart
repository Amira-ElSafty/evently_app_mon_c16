import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_mon_c16/model/event.dart';

class FirebaseUtils {
  static CollectionReference<Event> getEventsCollection() {
    return FirebaseFirestore.instance
        .collection(Event.collectionName)
        .withConverter<Event>(
          fromFirestore: (snapshot, options) =>
              Event.fromFireStore(snapshot.data()!),
          toFirestore: (event, options) => event.toFireStore(),
        );
  }

  static Future<void> addEventToFireStore(Event event) {
    //todo: 1- Create collection
    CollectionReference<Event> collectionRef = getEventsCollection();
    //todo: 2- create document
    DocumentReference<Event> docRef = collectionRef.doc();
    //todo: 3- assign auto doc id to event id
    event.id = docRef.id; //todo: auto id
    //todo: 4- save data
    return docRef.set(event);
  }
}
//todo: firebase => json => java script object notation
//todo: [] => json array     , {} => json object
//todo: firebase => json
//todo: developers => object
//todo: json => object
//todo: object => json
