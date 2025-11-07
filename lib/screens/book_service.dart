import 'package:flutter/material.dart';
import '../services/book_service.dart';
import '../widgets/shared.dart';
import '../components/molecules/book_card.dart';
import '../models/book_model.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final BookService _service = BookService();
  List<BookModel> _books = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final res = await _service.search('fantasy', page: 1); // exemplo
    setState(() {
      _books = res;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(child: _drawerContent()),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(child: Icon(Icons.person)),
                  SizedBox(width: 12),
                  Expanded(child: Text('Hi, Sarah!', style: TextStyle(fontWeight: FontWeight.bold))),
                  IconButton(onPressed: () {}, icon: Icon(Icons.shopping_cart)),
                ],
              ),
              SizedBox(height: 12),
              TextField(decoration: InputDecoration(hintText: 'Search for books', suffixIcon: Icon(Icons.search))),
              SizedBox(height: 12),
              SizedBox(
                height: 100,
                child: ListView(scrollDirection: Axis.horizontal, children: [
                  _categoryChip('All', Icons.book),
                  _categoryChip('eBooks', Icons.tablet),
                  _categoryChip('New', Icons.fiber_new),
                ]),
              ),
              SizedBox(height: 12),
              Expanded(
                child: loading
                    ? Center(child: CircularProgressIndicator())
                    : SingleChildScrollView(
                        child: Column(
                          children: [
                            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Popular', style: TextStyle(fontWeight: FontWeight.bold)), TextButton(onPressed: () {}, child: Text('View All'))]),
                            SizedBox(
                              height: 240,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (_, i) => BookCardMolecule(book: _books[i], onTap: () => Navigator.pushNamed(context, '/details', arguments: _books[i])),
                                separatorBuilder: (_, __) => SizedBox(width: 10),
                                itemCount: _books.length,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(padding: EdgeInsets.all(12), child: Container(
        decoration: BoxDecoration(color: pastelCard, borderRadius: BorderRadius.circular(28)),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          Icon(Icons.grid_view), Icon(Icons.star_border), Icon(Icons.play_arrow), Icon(Icons.favorite_border), Builder(builder: (ctx) => GestureDetector(onTap: () => Scaffold.of(ctx).openDrawer(), child: Icon(Icons.menu))),
        ]),
      )),
    );
  }

  Widget _categoryChip(String label, IconData icon) => Padding(padding: EdgeInsets.symmetric(horizontal: 6), child: Column(children: [roundedCard(child: Icon(icon)), SizedBox(height: 6), Text(label, style: TextStyle(fontSize: 12))]));

  Widget _drawerContent() => ListView(padding: EdgeInsets.zero, children: [
    DrawerHeader(child: Row(children: [CircleAvatar(radius: 30, child: Icon(Icons.person)), SizedBox(width: 12), Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Sarah', style: TextStyle(fontWeight: FontWeight.bold)), Text('sarah@email.com')])])), ListTile(leading: Icon(Icons.history), title: Text('Shopping History')), ListTile(leading: Icon(Icons.settings), title: Text('Profile Settings')), ListTile(leading: Icon(Icons.logout), title: Text('Sign out'), onTap: () => Navigator.pushReplacementNamed(context, '/login')),
  ]);
}