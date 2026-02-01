import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/core/constants/app_colors.dart';
import 'package:hungry/features/cart/data/cartrepo.dart';
import 'package:hungry/features/cart/data/ordercartmodel.dart';
import 'package:hungry/features/cart/widget/cart_widet.dart';
import 'package:hungry/features/checkout/views/checkout_View.dart';
import 'package:hungry/shared/costom_Buttom.dart';
import 'package:hungry/shared/custom_text.dart';

class CartViews extends StatefulWidget {
  @override
  State<CartViews> createState() => _CartViewsState();
}

class _CartViewsState extends State<CartViews> {
  Cartrepo cartrepo = Cartrepo();
  GetCartResponse? cartreponce;
  bool loading = true;

  Future<void> getcart() async {
    try {
      final responce = await cartrepo.getcart();
      setState(() {
        cartreponce = responce;
        loading = false;
      });
    } catch (e) {
      print("error: ${e.toString()}");
      setState(() {
        loading = false;
      });
    }
  }

  Future<void> deletefromcart(int id) async {
    try {
      await cartrepo.deletefromcart(id);
    } catch (e) {
      print("error: ${e.toString()}");
    }
  }

  @override
  void initState() {
    super.initState();
    getcart();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        await getcart(); // اشتغل 100%
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          actions: [
            IconButton(
              onPressed: () {
                getcart();
              },
              icon: Icon(Icons.refresh),
            ),
          ],
        ),
        body: loading
            ? Center(child: CircularProgressIndicator())
            : cartreponce == null || cartreponce!.data.items.isEmpty
            ? Center(child: Text("Your cart is empty"))
            : Column(
                children: [
                  const Gap(20),

                  /// -------------------------
                  ///  ListView (Scrollable)
                  /// -------------------------
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      itemCount: cartreponce!.data.items.length,
                      itemBuilder: (context, index) {
                        final item = cartreponce!.data.items[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 15.0),
                          child: CartWidet(
                            remove: () async {
                              final confirm = await showDialog<bool>(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    title: Text("Confirm Delete"),
                                    content: Text(
                                      "Are you sure you want to remove this item?",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, false),
                                        child: Text("Cancel"),
                                      ),
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, true),
                                        child: Text(
                                          "Delete",
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ),
                                    ],
                                  );
                                },
                              );

                              if (confirm != true) return;

                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (_) =>
                                    Center(child: CircularProgressIndicator()),
                              );

                              await deletefromcart(item.itemId);

                              Navigator.pop(context);

                              setState(() {
                                cartreponce!.data.items.removeAt(index);
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text("Item removed successfully"),
                                  backgroundColor: Colors.green,
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            },

                            imageCart: item.image,
                            titleCart: item.name,
                            desc: "Spice ${item.spicy}",
                            counter: item.quantity,

                            add: () {
                              setState(() {
                                item.quantity++;
                              });
                            },

                            minus: () {
                              setState(() {
                                if (item.quantity > 1) item.quantity--;
                              });
                            },
                          ),
                        );
                      },
                    ),
                  ),

                  const Gap(120),
                ],
              ),
        bottomSheet: cartreponce == null || cartreponce!.data.items.isEmpty
            ? SizedBox.shrink()
            : Container(
                height: 80,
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
                      blurRadius: 25,
                      offset: const Offset(0, -20),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: 'Total',
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                          CustomText(
                            text:
                                '\$${cartreponce!.data.totalPrice.toString()}',
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                      CostomButtom(
                        butoomName: 'Checkout',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CheckoutView(
                                totalprice: cartreponce!.data.totalPrice,
                              ),
                            ),
                          );
                        },
                        hight: 55,
                        weight: 150,
                        color: AppColors.primaryColor,
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
