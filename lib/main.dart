
import 'package:flutter/material.dart';

void main() {
  runApp(const MatjarakApp());
}

const navy = Color(0xFF101D36);
const gold = Color(0xFFD9AE50);

class MatjarakApp extends StatelessWidget {
  const MatjarakApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'متجرك',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFFF8F8FA),
        colorScheme: ColorScheme.fromSeed(seedColor: navy),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedTab = 0;
  final search = TextEditingController();

  final categories = [
    ['فساتين', Icons.checkroom],
    ['عبايات', Icons.woman],
    ['براقع', Icons.face_3],
    ['أحذية', Icons.shopping_bag],
  ];

  final products = [
    ['فستان أنيق', '35000', Icons.dry_cleaning],
    ['عباية فاخرة', '25000', Icons.checkroom],
    ['برقع مميز', '12000', Icons.face],
    ['حذاء نسائي', '18000', Icons.shopping_bag],
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: header()),
              SliverToBoxAdapter(child: searchBox()),
              SliverToBoxAdapter(child: banner()),
              SliverToBoxAdapter(child: sectionTitle('الأقسام')),
              SliverToBoxAdapter(child: categoryList()),
              SliverToBoxAdapter(
                child: sectionTitle('منتجات مميزة ⭐'),
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) => productCard(index),
                    childCount: products.length,
                  ),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: .78,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: 20),
              ),
            ],
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedTab,
          onDestinationSelected: (index) {
            setState(() => selectedTab = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: gold),
              label: 'الرئيسية',
            ),
            NavigationDestination(
              icon: Icon(Icons.grid_view),
              label: 'الأقسام',
            ),
            NavigationDestination(
              icon: Icon(Icons.shopping_cart_outlined),
              label: 'السلة',
            ),
            NavigationDestination(
              icon: Icon(Icons.receipt_long),
              label: 'طلباتي',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              label: 'حسابي',
            ),
          ],
        ),
      ),
    );
  }

  Widget header() {
    return Container(
      color: navy,
      padding: const EdgeInsets.all(18),
      child: Row(
        children: [
          const Icon(Icons.shopping_bag, color: gold, size: 32),
          const SizedBox(width: 10),
          const Text(
            'متجرك',
            style: TextStyle(
              color: gold,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none,
                color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.shopping_cart_outlined,
                color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget searchBox() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        controller: search,
        decoration: InputDecoration(
          hintText: 'ابحث عن منتجك...',
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  Widget banner() {
    return Container(
      height: 155,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: navy,
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [navy, Color(0xFF293D5C)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 15,
            bottom: 8,
            child: Icon(Icons.shopping_bag,
                size: 100, color: gold.withOpacity(.25)),
          ),
          const Padding(
            padding: EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('أحدث الموديلات',
                    style: TextStyle(color: gold, fontSize: 25,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text('تسوق الآن من متجرك',
                    style: TextStyle(color: Colors.white, fontSize: 17)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 12),
      child: Text(title,
          style: const TextStyle(
              fontSize: 20, fontWeight: FontWeight.bold,
              color: navy)),
    );
  }

  Widget categoryList() {
    return SizedBox(
      height: 112,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Container(
            width: 85,
            margin: const EdgeInsets.symmetric(horizontal: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(categories[index][1] as IconData,
                    size: 35, color: navy),
                const SizedBox(height: 8),
                Text(categories[index][0] as String,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget productCard(int index) {
    final product = products[index];
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFF0EDF2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                product[2] as IconData,
                size: 65,
                color: navy,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(9),
            child: Column(
              children: [
                Text(product[0] as String,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text('${product[1]} ريال يمني',
                    style: const TextStyle(
                        color: Color(0xFFB1842F),
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add_shopping_cart,
                        size: 17),
                    label: const Text('أضف للسلة'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: navy,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
