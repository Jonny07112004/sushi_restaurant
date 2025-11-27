import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sushi_restaurant/button/my_button.dart';
import 'package:sushi_restaurant/color/colors.dart';
import 'package:sushi_restaurant/menu_info/food_info.dart';
import 'package:sushi_restaurant/pages/cart_page.dart';
import 'package:sushi_restaurant/pages/food_details.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  //Navigate to food page
  void navigateToFoodPage(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FoodDetailsPage(
          index: index,
        ),
      ),
    );
  }

  void navigateToCartPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddCart(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FoodAndCart>(
      builder: (context, value, child) => Scaffold(
        backgroundColor: color1,
        appBar: AppBar(
          backgroundColor: color1,
          title: const Padding(
            padding: EdgeInsets.only(left: 90),
            child: Text('Mumbai'),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: IconButton(
                onPressed: navigateToCartPage,
                icon: const Icon(Icons.shopping_cart_rounded),
              ),
            )
          ],
        ),
        drawer: Drawer(
          backgroundColor: color4,
          child: ListView(
            children: [
              DrawerHeader(
                child: Column(
                  children: [
                    Icon(
                      Icons.account_circle_outlined,
                      size: 42,
                      color: color3,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Text(
                      "Sign In",
                      style: GoogleFonts.dmSerifDisplay(
                          fontSize: 22, color: color3),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
        body: ListView(
          //crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //Promobox
            promobox(),
            const SizedBox(
              height: 20,
            ),

            //Search Bar
            _searchfeld(),
            const SizedBox(
              height: 10,
            ),

            //FoodMenu
            Padding(
              padding: const EdgeInsets.only(left: 25, bottom: 15),
              child: Text(
                'Food Menu',
                style: GoogleFonts.dmSerifDisplay(fontSize: 25),
              ),
            ),

            //Food Menu List
            Container(
              height: 250,
              // width: 300,
              decoration: const BoxDecoration(
                  //color: Colors.grey
                  ),
              child: ListView.separated(
                itemCount: value.foodinfo.length,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 20, right: 20),
                separatorBuilder: (context, index) => const SizedBox(
                  width: 20,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => navigateToFoodPage(index),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 10),
                      child: Container(
                        height: 200,
                        width: 180,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: color4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            //Image
                            Padding(
                              padding:
                                  const EdgeInsets.only(left: 35.0, top: 30),
                              child: Image.asset(
                                value.foodinfo[index].imagepath,
                                height: 100,
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),

                            //Name
                            Padding(
                              padding: const EdgeInsets.only(left: 10.0),
                              child: Text(
                                value.foodinfo[index].name,
                                style: GoogleFonts.dmSerifDisplay(fontSize: 20),
                              ),
                            ),

                            //Price and Rating
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 10.0),
                                  child: Text(
                                    value.foodinfo[index].price,
                                    style: GoogleFonts.dmSerifDisplay(
                                        fontSize: 20),
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star,
                                      color: Colors.amber.shade600,
                                    ),
                                    Padding(
                                      padding:
                                          const EdgeInsets.only(right: 10.0),
                                      child: Text(
                                        value.foodinfo[index].rating,
                                        style: GoogleFonts.dmSerifDisplay(
                                            fontSize: 20),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            //Popular Food

            Padding(
              padding: const EdgeInsets.only(left: 25, bottom: 5),
              child: Text(
                'Popular Food',
                style: GoogleFonts.dmSerifDisplay(fontSize: 25),
              ),
            ),

            //Popular Food Item
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: Container(
                height: 90,
                decoration: BoxDecoration(
                  color: color4,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 20, left: 10),
                      child: Image.asset(
                        'images/fish.png',
                        height: 60,
                      ),
                    ),
                    const SizedBox(
                      width: 30,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(
                            'Fish Curry',
                            style: GoogleFonts.dmSerifDisplay(fontSize: 20),
                          ),

                          //Price and Rating
                          Row(
                            //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(
                                '₹200',
                                style: GoogleFonts.dmSerifDisplay(fontSize: 20),
                              ),
                              const SizedBox(
                                width: 20,
                              ),
                              Row(
                                children: [
                                  Icon(
                                    Icons.star,
                                    color: Colors.amber.shade600,
                                  ),
                                  Text(
                                    '4.9',
                                    style: GoogleFonts.dmSerifDisplay(
                                        fontSize: 20),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 100,
                    ),
                    const Icon(Icons.favorite_border_rounded)
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Padding _searchfeld() {
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: TextField(
        decoration: InputDecoration(
            focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.white),
                borderRadius: BorderRadius.circular(20)),
            enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.white),
                borderRadius: BorderRadius.circular(20)),
            hintText: 'Search here..'),
      ),
    );
  }

  Container promobox() {
    return Container(
      height: 180,
      width: 350,
      margin: const EdgeInsets.only(left: 20, top: 20, right: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color4,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Get 40% Promo',
                  style: GoogleFonts.dmSerifDisplay(
                    fontSize: 25,
                    color: Colors.white,
                  )),
              const SizedBox(
                height: 20,
              ),
              MyButton(
                text: 'Redeem',
                onTap: () {},
                color: color3,
              )
            ],
          ),
          const SizedBox(
            width: 10,
          ),
          Image.asset(
            'images/dosa.png',
            height: 120,
          )
        ],
      ),
    );
  }
}
