import 'package:cloud_firestore/cloud_firestore.dart';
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
              return ListTile(
                leading: CircleAvatar(
                  radius: 8,
                  backgroundColor: match.isRunning ? Colors.green : Colors.grey,
                ),
                title: Text('${match.team1Nmae} vs ${match.team2Nmae}'),
                subtitle: Text('Winner Team: ${match.winnerTeam}'),
                trailing: Text(
                  '${match.team1Score}-${match.team2Score}',
                  style: const TextStyle(fontSize: 18),
                ),
              );
            },
            separatorBuilder: (context, int index) => const SizedBox(height: 8),
          );
        },
      ),
    );
  }
}
