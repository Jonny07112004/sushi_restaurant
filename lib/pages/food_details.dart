import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sushi_restaurant/button/my_button.dart';
import 'package:sushi_restaurant/color/colors.dart';

import '../menu_info/food_info.dart';

class FoodDetailsPage extends StatefulWidget {
  final int index;
  const FoodDetailsPage({super.key, required this.index});

  @override
  State<FoodDetailsPage> createState() => _FoodDetailsPageState();
}

class _FoodDetailsPageState extends State<FoodDetailsPage> {
  int quantity = 0;

  void incrementquantity() {
    setState(() {
      quantity++;
    });
  }

  void decrementquantity() {
    setState(() {
      if (quantity != 0) {
        quantity--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FoodAndCart>(
      builder: (contex, value, child) => Scaffold(
        appBar: AppBar(),
        body: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ListView(
                  children: [
                    //Image
                    Image.asset(
                      value.foodinfo[widget.index].imagepath,
                      height: 200,
                    ),
                    const SizedBox(
                      height: 20,
                    ),

                    //Rating
                    Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.amber.shade600,
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Text(
                          '4.9',
                          style: GoogleFonts.dmSerifDisplay(fontSize: 20),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),

                    //Food Name
                    Text(
                      value.foodinfo[widget.index].name,
                      style: GoogleFonts.dmSerifDisplay(fontSize: 30),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    //Description
                    Text(
                      'Description',
                      style: GoogleFonts.dmSerifDisplay(
                        fontSize: 18,
                        color: Colors.grey[900],
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      value.foodinfo[widget.index].description,
                      style: const TextStyle(height: 2),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              height: 180,
              width: 500,
              color: color4,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          value.foodinfo[widget.index].price,
                          style: const TextStyle(
                              fontSize: 22,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                        Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle, color: color2),
                              child: IconButton(
                                onPressed: decrementquantity,
                                icon: const Icon(Icons.remove),
                              ),
                            ),
                            SizedBox(
                              width: 40,
                              child: Center(
                                child: Text(
                                  quantity.toString(),
                                  style: const TextStyle(
                                      fontSize: 22,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle, color: color2),
                              child: IconButton(
                                onPressed: incrementquantity,
                                icon: const Icon(Icons.add),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: MyButton(
                        text: 'Add To Cart',
                        color: color3,
                        onTap: () {
                          if (quantity > 0) {
                            for (int i = 0; i < quantity; i++) {
                              value.cart.add(value.foodinfo[widget.index]);
                              print(value.cart[i].name);
                            }
                            showDialog(
                                barrierDismissible: false,
                                context: context,
                                builder: (contex) => AlertDialog(
                                      backgroundColor: color3,
                                      content: const Text(
                                        'Successfully added to cart',
                                        style: TextStyle(
                                            fontSize: 20, color: Colors.white),
                                      ),
                                      actions: [
                                        IconButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                            Navigator.pop(context);
                                          },
                                          icon: const Icon(
                                            Icons.done,
                                            color: Colors.white,
                                          ),
                                        )
                                      ],
                                    ));
                          }
                        }),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
