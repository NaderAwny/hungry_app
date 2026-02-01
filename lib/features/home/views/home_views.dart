// // home_views.dart
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/home/data/model/productmodel.dart';
import 'package:hungry/features/home/data/repo/product_repo.dart';
import 'package:hungry/features/home/widgets/cart_home.dart';
import 'package:hungry/features/home/widgets/food_Catogrey.dart';
import 'package:hungry/features/home/widgets/search.dart';
import 'package:hungry/features/home/widgets/user_header.dart';
import 'package:hungry/features/product/views/productViewsDetalis.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeViews extends StatefulWidget {
  @override
  State<HomeViews> createState() => _HomeViewsState();
}

class _HomeViewsState extends State<HomeViews> {
  final ProductRepo productRepo = ProductRepo();
  int selectindex = 0;
  List<String> catogory = ['All', 'Combo', 'Slider', 'Classic'];
  List<Productmodel> products = [];
  List<Productmodel> allproducts = [];
  bool isLoading = false;
  String? loadError;
  final TextEditingController controller = TextEditingController();

  // ✅ GlobalKey للوصول لدالة refreshUser في الهيدر
  final GlobalKey<UserheaderState> userHeaderKey = GlobalKey<UserheaderState>();

  Future<void> getproduct() async {
    setState(() {
      isLoading = true;
      loadError = null;
    });

    try {
      // ✅ استدعاء refreshUser قبل جلب المنتجات
      await userHeaderKey.currentState?.refreshUser();

      final res = await productRepo.getproduct();
      if (!mounted) return;
      setState(() {
        allproducts = res;
        products = res;
        isLoading = false;
      });
    } on ApiError catch (error) {
      if (!mounted) return;
      setState(() {
        loadError = error.message;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        loadError = error.toString();
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    getproduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            Gap(30),
            // ✅ تمرير المفتاح للهيدر
            Userheader(key: userHeaderKey),
            Gap(20),
            Search(
              onTap: (v) {
                final value = v.toLowerCase();
                setState(() {
                  products = allproducts
                      .where((p) => p.name!.toLowerCase().contains(value))
                      .toList();
                });
              },
              controller: controller,
            ),
            Gap(20),
            Expanded(
              child: RefreshIndicator(
                onRefresh: getproduct, // عند السحب لتحديث الشاشة
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FoodCatogrey(
                        selectedindex: selectindex,
                        catogory: catogory,
                        onSelected: (index) {
                          setState(() {
                            selectindex = index;
                          });
                        },
                      ),
                      Gap(20),
                      _buildProductsSection(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsSection() {
    if (isLoading) {
      return GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: 4,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.74,
        ),
        itemBuilder: (context, index) => const _ProductCardSkeleton(),
      );
    }

    if (loadError != null) {
      return Center(child: Text(loadError!));
    }

    if (products.isEmpty) {
      return const Center(child: Text('No products found.'));
    }

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.74,
      ),
      itemBuilder: (context, index) {
        final item = products[index];
        return CartItem(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => productDetalis(
                  imageproduct: item.image,
                  productid: item.id,
                  price: item.price,
                ),
              ),
            );
          },
          image: item.image ?? '',
          title: item.name ?? 'Unknown item',
          descrabtion: item.description ?? '',
          rating: item.rating ?? '0',
        );
      },
    );
  }
}

class _ProductCardSkeleton extends StatelessWidget {
  const _ProductCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const Gap(12),
            Container(
              height: 16,
              width: double.infinity,
              color: Colors.grey.shade200,
            ),
            const Gap(8),
            Container(
              height: 14,
              width: double.infinity,
              color: Colors.grey.shade200,
            ),
            const Spacer(),
            Container(height: 16, width: 80, color: Colors.grey.shade200),
          ],
        ),
      ),
    );
  }
}
