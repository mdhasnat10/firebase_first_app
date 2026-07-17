import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_first_app/models/football_match.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // List<FootballMatch> footballMatchList = [];

  // bool _getFootballMatchInProgess = false;

  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   _getFootballMatches();
  // }

  // Future<void> _getFootballMatches() async {
  //   _getFootballMatchInProgess = true;
  //   setState(() {});

  //   QuerySnapshot<Map<String, dynamic>> querySnapshot = await FirebaseFirestore
  //       .instance
  //       .collection('football')
  //       .get();

  //   for (DocumentSnapshot doc in querySnapshot.docs) {
  //     footballMatchList.add(
  //       FootballMatch.fromJson(doc.id, doc.data() as Map<String, dynamic>),
  //     );
  //   }

  //   _getFootballMatchInProgess = false;
  //   setState(() {});
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.logout))],
      ),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance.collection('football').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == .waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          List<FootballMatch> footballMatchList = [];

          for (DocumentSnapshot doc in snapshot.data!.docs) {
            footballMatchList.add(
              FootballMatch.fromJson(
                doc.id,
                doc.data() as Map<String, dynamic>,
              ),
            );
          }

          return ListView.separated(
            itemCount: footballMatchList.length,
            itemBuilder: (context, index) {
              final FootballMatch match = footballMatchList[index];
              return Dismissible(
                onDismissed: (_) {
                  _onDismisses(match.id);
                },
                key: Key(match.id),
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 8,
                    backgroundColor: match.isRunning
                        ? Colors.green
                        : Colors.grey,
                  ),
                  title: Text('${match.team1Name} vs ${match.team2Name}'),
                  subtitle: Text('Winner Team: ${match.winnerTeam}'),
                  trailing: Text(
                    '${match.team1Score}-${match.team2Score}',
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              );
            },
            separatorBuilder: (context, int index) => const SizedBox(height: 8),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onTapAddNewMatch,
        child: const Icon(Icons.add),
      ),
    );
  }

  void _onTapAddNewMatch() {
    FootballMatch footballMatch = FootballMatch(
      id: 'porvsmor',
      team1Name: 'Brazil',
      team2Name: 'Morocco',
      team1Score: 1,
      team2Score: 1,
      winnerTeam: '',
      isRunning: false,
    );
    //ADD matches by SET and Add
    // FirebaseFirestore.instance.collection('football').doc(footballMatch.id).set(footballMatch.toJson());
    // FirebaseFirestore.instance.collection('football').add(footballMatch.toJson());

    // UPDATE
    FirebaseFirestore.instance
        .collection('football')
        .doc(footballMatch.id)
        .update(footballMatch.toJson());
  }

  void _onDismisses(String docId) {
    FirebaseFirestore.instance.collection('football').doc(docId).delete();
  }

  void _onTapLogoutButton() {
    FirebaseAuth.instance.signOut();
  }
}
