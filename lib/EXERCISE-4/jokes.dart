class Joke{
  final String title;
  final String description;
  bool isFavorite;
  Joke({required this.title, required this.description, this.isFavorite = false});
}

List<Joke> jokes = List.generate(20, (index)=> Joke(
    title: 'Im Ur gf number $index',
    description: 'you cheat me  $index times',
  ));