import 'package:flutter/material.dart';
import 'package:newberapp/widgets/news_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Newber'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'GÜNDEM'),
            Tab(text: 'SPOR'),
            Tab(text: 'EKONOMİ'),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.cyan),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- DEĞİŞTİRİLEN BÖLÜM BURASI ---
                  InkWell(
                    onTap: () {
                      _tabController.animateTo(0);
                      Navigator.pop(context);
                    },
                    child: Image.asset('assets/images/logo.png', height: 60),
                  ),
                  // --- DEĞİŞİKLİK BİTTİ ---
                  const SizedBox(height: 10),
                  const Text(
                    'Newber Menü',
                    style: TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.article),
              title: const Text('Gündem'),
              onTap: () {
                _tabController.animateTo(0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.sports_soccer),
              title: const Text('Spor'),
              onTap: () {
                _tabController.animateTo(1);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.business),
              title: const Text('Ekonomi'),
              onTap: () {
                _tabController.animateTo(2);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          NewsList(category: 'general'),
          NewsList(category: 'sports'),
          NewsList(category: 'business'),
        ],
      ),
    );
  }
}
