import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header with Flipkart logo and Grocery
              _buildHeader(),
              _buildToggleAndSearchRow(),

              // Image Carousel Banner
              _buildImageCarousel(),

              // Circular Service Icons Section
              _buildServiceIcons(),

              // Promotional Cards Section
              _buildPromotionalCards(),

              // Recently Viewed Stores
              _buildRecentlyViewedStores(),

              // // Category grid
              // _buildCategoryGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.blue[600],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shopping_bag, color: Colors.white, size: 16),
                  SizedBox(width: 4),
                  Text(
                    'Flipkart',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 236, 230, 230),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.local_grocery_store, size: 16),
                  SizedBox(width: 4),
                  Text(
                    'Grocery',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleAndSearchRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _BrandMallToggle(),

          const SizedBox(width: 16),
          Expanded(
            child: Container(
              child: TextFormField(
                decoration: InputDecoration(
                  hintText: 'Search for products',
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  fillColor: Colors.grey[100],
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _BrandMallToggle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Brand Mall Label
        Text(
          'Brand Mall',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
        const SizedBox(height: 5),

        // Toggle Switch
        Container(
          width: 60,
          height: 30,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: isEnabled ? Colors.blue : Colors.grey[300],
          ),
          child: Stack(
            children: [
              // Toggle Circle
              AnimatedPositioned(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                left: isEnabled ? 30 : 2,
                top: 2,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isEnabled = !isEnabled;
                    });
                  },
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        isEnabled ? 'ON' : 'OFF',
                        style: TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImageCarousel() {
    final List<String> bannerImages = [
      'assets/images/banner1.jpg',
      'assets/images/banner2.jpg',
      'assets/images/banner3.jpg',
      'assets/images/banner4.jpg',
    ];

    return ImageCarousel(images: bannerImages, height: 180);
  }

  Widget _buildServiceIcons() {
    final List<ServiceIcon> services = [
      ServiceIcon(
        icon: Icons.bolt,
        label: 'SuperCoin',
        backgroundColor: Colors.orange[100]!,
        iconColor: Colors.orange,
        badgeText: '711',
      ),
      ServiceIcon(
        icon: Icons.local_offer,
        label: 'Coupons',
        backgroundColor: Colors.red[100]!,
        iconColor: Colors.red,
      ),
      ServiceIcon(
        icon: Icons.add,
        label: 'Plus',
        backgroundColor: Colors.yellow[100]!,
        iconColor: Colors.orange,
      ),
      ServiceIcon(
        icon: Icons.credit_card,
        label: 'Credit',
        backgroundColor: Colors.blue[100]!,
        iconColor: Colors.blue,
      ),
      ServiceIcon(
        icon: Icons.group,
        label: 'Group Buy',
        backgroundColor: Colors.amber[100]!,
        iconColor: Colors.orange,
      ),
      ServiceIcon(
        icon: Icons.trending_up,
        label: 'Live',
        backgroundColor: Colors.green[100]!,
        iconColor: Colors.green,
      ),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children:
            services
                .map((service) => _buildServiceIconWidget(service))
                .toList(),
      ),
    );
  }

  Widget _buildServiceIconWidget(ServiceIcon service) {
    return GestureDetector(
      onTap: () {
        // Navigate to respective pages based on service
        switch (service.label) {
          case 'SuperCoin':
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SuperCoinPage()),
            );
            break;
          case 'Coupons':
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CouponsPage()),
            );
            break;
          case 'Plus':
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => PlusPage()),
            );
            break;
          case 'Credit':
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CreditPage()),
            );
            break;
          case 'Group Buy':
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => GroupBuyPage()),
            );
            break;
          case 'Live':
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => LivePage()),
            );
            break;
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: service.backgroundColor,
                ),
                child: Icon(service.icon, color: service.iconColor, size: 24),
              ),
              if (service.badgeText != null)
                Positioned(
                  top: -4,
                  right: -4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      service.badgeText!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            service.label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromotionalCards() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: _buildPromotionalCard(
              title: 'Laptop Deals',
              subtitle: 'From ₹14,990',
              imagePath: 'assets/images/laptop.jpg',
              gradientColors: [Colors.pink[200]!, Colors.blue[200]!],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildPromotionalCard(
              title: 'Extra ₹75 Off',
              subtitle: 'Sale is Live',
              imagePath: 'assets/images/products.jpg',
              gradientColors: [Colors.pink[200]!, Colors.blue[200]!],
              badgeText: '₹9',
              badgeColor: Colors.yellow,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: _buildPromotionalCard(
              title: 'BT Calling | 1.83"',
              subtitle: 'Sale Price ₹1,499',
              imagePath: 'assets/images/smartwatch.jpg',
              gradientColors: [Colors.pink[200]!, Colors.blue[200]!],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromotionalCard({
    required String title,
    required String subtitle,
    required String imagePath,
    required List<Color> gradientColors,
    String? badgeText,
    Color? badgeColor,
  }) {
    return GestureDetector(
      onTap: () {
        // Handle promotional card tap
        print('Tapped on $title');
      },
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product image placeholder
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.image,
                          color: Colors.grey[600],
                          size: 24,
                        );
                      },
                    ),
                  ),
                  const Spacer(),
                  // Title and subtitle
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 10, color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
            // Badge
            if (badgeText != null)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor ?? Colors.yellow,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    badgeText,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentlyViewedStores() {
    final List<StoreItem> stores = [
      StoreItem(
        name: 'Electronics Store',
        imagePath: 'assets/images/electronics.jpg',
        icon: Icons.phone_android,
      ),
      StoreItem(
        name: 'Fashion Hub',
        imagePath: 'assets/images/fashion.jpg',
        icon: Icons.checkroom,
      ),
      StoreItem(
        name: 'Home & Kitchen',
        imagePath: 'assets/images/home.jpg',
        icon: Icons.home,
      ),
      StoreItem(
        name: 'Sports Zone',
        imagePath: 'assets/images/sports.jpg',
        icon: Icons.sports_basketball,
      ),
      StoreItem(
        name: 'Books & More',
        imagePath: 'assets/images/books.jpg',
        icon: Icons.book,
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recently Viewed Stores',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            height: 100,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: stores.length,
              itemBuilder: (context, index) {
                return _buildStoreItem(stores[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoreItem(StoreItem store) {
    return GestureDetector(
      onTap: () {
        // Handle store tap
        print('Tapped on ${store.name}');
      },
      child: Container(
        width: 80,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  store.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(store.icon, color: Colors.grey[600], size: 30);
                  },
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              store.name,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 10, color: Colors.grey[700]),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

// Service Icon Data Model
class ServiceIcon {
  final IconData icon;
  final String label;
  final Color backgroundColor;
  final Color iconColor;
  final String? badgeText;

  ServiceIcon({
    required this.icon,
    required this.label,
    required this.backgroundColor,
    required this.iconColor,
    this.badgeText,
  });
}

// Store Item Data Model
class StoreItem {
  final String name;
  final String imagePath;
  final IconData icon;

  StoreItem({required this.name, required this.imagePath, required this.icon});
}

// Image Carousel Widget
class ImageCarousel extends StatefulWidget {
  final List<String> images;
  final double height;

  const ImageCarousel({Key? key, required this.images, this.height = 200})
    : super(key: key);

  @override
  State<ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<ImageCarousel> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted && _pageController.hasClients) {
        int nextPage = (_currentIndex + 1) % widget.images.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
        _startAutoScroll();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Stack(
        children: [
          // Image PageView
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              itemCount: widget.images.length,
              itemBuilder: (context, index) {
                return Image.asset(
                  widget.images[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (context, error, stackTrace) {
                    // Placeholder when image fails to load
                    return Container(
                      color: Colors.grey[300],
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.image,
                              size: 50,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Banner ${index + 1}',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // Page indicators
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.images.length,
                (index) => Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        _currentIndex == index
                            ? Colors.white
                            : Colors.white.withOpacity(0.5),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

// Placeholder pages - replace with your actual pages later
class SuperCoinPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('SuperCoin')),
      body: Center(child: Text('SuperCoin Page - Add your content here')),
    );
  }
}

class CouponsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Coupons')),
      body: Center(child: Text('Coupons Page - Add your content here')),
    );
  }
}

class PlusPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flipkart Plus')),
      body: Center(child: Text('Plus Page - Add your content here')),
    );
  }
}

class CreditPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Credit')),
      body: Center(child: Text('Credit Page - Add your content here')),
    );
  }
}

class GroupBuyPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Group Buy')),
      body: Center(child: Text('Group Buy Page - Add your content here')),
    );
  }
}

class LivePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Live')),
      body: Center(child: Text('Live Page - Add your content here')),
    );
  }
}
