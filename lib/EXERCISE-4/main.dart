import 'package:flutter/material.dart';
import 'jokes.dart';

Color appColor = Colors.green[300] as Color;

void main() => runApp(MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: appColor,
          centerTitle: true,
          title: const Text("Favorite Jokes"),
        ),
        body: FavoriteJoke(jokeList: jokes),
      ),
    ));

class FavoriteJoke extends StatefulWidget {
  final List<Joke> jokeList;

  const FavoriteJoke({super.key, required this.jokeList});

  @override
  State<FavoriteJoke> createState() => _FavoriteJokeState();
}

class _FavoriteJokeState extends State<FavoriteJoke> {
  int? favoriteIndex;

  void onFavoriteClick(int index) {
    setState(() {
      favoriteIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: widget.jokeList.length,
        itemBuilder: (context, index) {
          return FavoriteCard(
            joke: widget.jokeList[index],
            isFavorite: favoriteIndex == index,
            onFavoriteTap: () => onFavoriteClick(index),
          );
        },
    );
  }
}

class FavoriteCard extends StatelessWidget {
  final Joke joke;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const FavoriteCard({
    super.key,
    required this.joke,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(width: .5, color: Colors.grey)),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  joke.title,
                  style: TextStyle(
                      color: appColor, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10),
                Text(joke.description),
              ],
            ),
          ),
          IconButton(
            onPressed: onFavoriteTap,
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.grey,
            ),
          )
        ],
      ),
    );
  }
}
 
