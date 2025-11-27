import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:sushi_restaurant/button/my_button.dart';
import 'package:sushi_restaurant/color/colors.dart';
import 'package:sushi_restaurant/menu_info/food_info.dart';

class AddCart extends StatefulWidget {
  const AddCart({super.key});

  @override
  State<AddCart> createState() => _AddCartState();
}

class _AddCartState extends State<AddCart> {
  @override
  Widget build(BuildContext context) {
    return Consumer<FoodAndCart>(
      builder: (context, value, child) => Scaffold(
        backgroundColor: color4,
        appBar: AppBar(
          title: Text(
            'C A R T',
            style: GoogleFonts.dmSerifDisplay(fontSize: 20),
          ),
          titleSpacing: 115,
          backgroundColor: color4,
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                  itemCount: value.cart.length,
                  itemBuilder: (context, index) {
                    return Container(
                      height: 75,
                      margin:
                          const EdgeInsets.only(top: 30, left: 10, right: 10),
                      decoration: BoxDecoration(
                          color: color2,
                          borderRadius: BorderRadius.circular(20)),
                      child: ListTile(
                        leading: Image.asset(value.cart[index].imagepath),
                        title: Text(
                          value.cart[index].name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(value.cart[index].price),
                        trailing: IconButton(
                            onPressed: () {
                              setState(() {
                                value.cart.remove(value.cart[index]);
                              });
                            },
                            icon: const Icon(Icons.delete)),
                      ),
                    );
                  }),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: MyButton(
                text: 'Pay Now',
                onTap: () {},
                color: color3,
              ),
            )
          ],
        ),
      ),
    );
  }
}
