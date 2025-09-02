import 'package:flutter/material.dart';
import 'package:newapp/core/constants/Asset.dart/images.dart';
import 'package:newapp/feature/details.dart';
import 'package:newapp/model/data_product.dart';

class card_product extends StatefulWidget {
  const card_product({super.key, required this.model});
  final dataProduct model;

  @override
  State<card_product> createState() => _card_productState();
}

class _card_productState extends State<card_product> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) =>  Details(model: dataProduct(name:widget.model.name, price: widget.model.price, quantity: widget.model.quantity, image: widget.model.image),)),
        );
      },
      child: Container(
        margin: EdgeInsets.all(5),
        width: 155,
        height: 220,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 255, 255, 255),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Image.asset(widget.model.image, height: 60, width: 60),
              SizedBox(height: 20),
              Text(
                widget.model.name.toString(),
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(children: [Text(widget.model.quantity)]),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.model.price.toString(),
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.green,
                      ),
                    ),
                    Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.add, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
