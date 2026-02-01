import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/core/network/api_error.dart';
import 'package:hungry/features/cart/data/cartmodel.dart';
import 'package:hungry/features/cart/data/cartrepo.dart';
import 'package:hungry/features/home/data/model/sideoptions.dart';
import 'package:hungry/features/home/data/model/toppingmodel.dart';
import 'package:hungry/features/home/data/repo/product_repo.dart';
import 'package:hungry/features/product/widget/spice_Slider.dart';
import 'package:hungry/features/product/widget/topping_Product.dart';
import 'package:hungry/shared/costom_Buttom.dart';
import 'package:hungry/shared/custom_text.dart';

class productDetalis extends StatefulWidget {
  String? imageproduct;
  int productid;
  String price;
  List<int> selecttopicindex = [];
  List<int> selectsideoptionindex = [];

  productDetalis({
    required this.imageproduct,
    required this.productid,
    required this.price,
  });
  @override
  State<productDetalis> createState() => _productDetalisState();
}

class _productDetalisState extends State<productDetalis> {
  double value = 0.5;
  final ProductRepo productRepo = ProductRepo();
  List<Toppingmodel> products = [];
  bool isLoading = false;
  String? loadError;

  List<Sideoptionsmodel> sideoptions = [];
  bool isloadingside = false;
  String? loadErroroption;

  final Cartrepo cartrepo = Cartrepo();

  @override
  void initState() {
    super.initState();
    gettoppings();
    getsideoptions();
  }

  Future<void> gettoppings() async {
    setState(() {
      isLoading = true;
      loadError = null;
    });

    try {
      final res = await productRepo.gettopping();
      if (!mounted) return;

      setState(() {
        products = res;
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

  Future<void> getsideoptions() async {
    setState(() {
      isloadingside = true;
      loadErroroption = null;
    });

    try {
      final res = await productRepo.getsideoptions();
      if (!mounted) return;

      setState(() {
        sideoptions = res;
        isloadingside = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        loadErroroption = error.toString();
        isloadingside = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white, scrolledUnderElevation: 0),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// SPICY SLIDER
            SpiceSlider(
              imagedeatils: widget.imageproduct,
              value: value,
              onChanged: (v) {
                setState(() {
                  value = v;
                });
              },
            ),

            Gap(30),

            /// TOPPINGS TITLE
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: CustomText(
                text: 'Toppings',
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),

            /// TOPPINGS LIST OR LOADING
            isLoading
                ? Center(child: CupertinoActivityIndicator())
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(products.length, (Index) {
                        final id = products[Index].id ?? 1;
                        final isselectedtopic = widget.selecttopicindex
                            .contains(id);

                        return ToppingProduct(
                          color: isselectedtopic
                              ? Colors.green.withOpacity(0.4)
                              : Colors.grey.withOpacity(0.1),
                          onTap: () {
                            setState(() {
                              if (widget.selecttopicindex.contains(id)) {
                                widget.selecttopicindex.remove(id);
                              } else {
                                widget.selecttopicindex.add(id);
                              }
                            });
                          },
                          image: '${products[Index].image}',
                          topping: '${products[Index].name}',
                        );
                      }),
                    ),
                  ),

            Gap(20),

            /// SIDE OPTIONS TITLE
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: CustomText(
                text: 'Side options',
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),

            Gap(10),

            /// SIDE OPTIONS LIST OR LOADING
            isloadingside
                ? Center(child: CupertinoActivityIndicator())
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(sideoptions.length, (Index) {
                        final id = sideoptions[Index].id ?? 1;
                        final selectsideoption = widget.selectsideoptionindex
                            .contains(id);

                        return ToppingProduct(
                          color: selectsideoption
                              ? Colors.green.withOpacity(0.4)
                              : Colors.grey.withOpacity(0.1),
                          onTap: () {
                            setState(() {
                              if (widget.selectsideoptionindex.contains(id)) {
                                widget.selectsideoptionindex.remove(id);
                              } else {
                                widget.selectsideoptionindex.add(id);
                              }
                            });
                          },
                          image: '${sideoptions[Index].image}',
                          topping: '${sideoptions[Index].name}',
                        );
                      }),
                    ),
                  ),

            Gap(150),
          ],
        ),
      ),

      /// BOTTOM ADD TO CART
      bottomSheet: Container(
        height: 120,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 15,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// TOTAL
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CustomText(
                    text: 'Total',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                  CustomText(
                    text: '${widget.price}',
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),

              /// ADD TO CART BUTTON
              CostomButtom(
                butoomName: 'Add To Cart',
                hight: 55,
                weight: 150,
                color: AppColors.primaryColor,
                onTap: () async {
                  /// SHOW LOADING
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => Center(child: CupertinoActivityIndicator()),
                  );

                  try {
                    final cartitem = cartmodel(
                      productid: widget.productid,
                      quantity: 1,
                      levelspicy: value,
                      topping: widget.selecttopicindex,
                      Sideoption: widget.selectsideoptionindex,
                    );

                    await cartrepo.addcart(cartreqestmodel(items: [cartitem]));

                    Navigator.pop(context); // close loading

                    /// SUCCESS SNACKBAR
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.green,
                        content: Text('Added to cart successfully'),
                      ),
                    );
                  } catch (e) {
                    Navigator.pop(context);

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('Error: $e')));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
