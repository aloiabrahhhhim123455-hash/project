import 'package:flutter/material.dart';
import 'package:p_r/model/prodect_item.dart';

class ProdectItem extends StatefulWidget {
  final ProdectItemodel prdect;
  ProdectItem({super.key, required this.prdect});

  @override
  State<ProdectItem> createState() => _ProdectItemState();
}

class _ProdectItemState extends State<ProdectItem> {
  @override
  Widget build(BuildContext context) {
    final product = widget.prdect;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey.shade50,
      ),
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 120,
                width: 200,
                decoration: BoxDecoration(
                  // borderRadius: BorderRadius.circular(20),
                  color: Colors.grey.shade200,
                ),
                clipBehavior: Clip.hardEdge,
                child: Image.asset(widget.prdect.imgurl, fit: BoxFit.fill),
              ),
              Positioned(
                top: 2,
                right: 1,
                child: IconButton(
                  onPressed: () {
                    setState(() {
                      if (favoriteList.contains(product)) {
                        favoriteList.remove(product);
                        product.isfavort = false;
                      } else {
                        favoriteList.add(product);
                        product.isfavort = true;
                      }
                    });
                  },
                  icon: Icon(
                    product.isfavort ? Icons.favorite : Icons.favorite_border,
                    color: product.isfavort ? Colors.red : Colors.grey,
                  ),
                ),
              ),
            ],
          ),
          Text(
            widget.prdect.name,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
          Text(
            widget.prdect.catgry,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w600,
              fontSize: 18,
              color: Colors.grey.shade700,
              letterSpacing: 0.8,
            ),
          ),

          Text("${widget.prdect.price}", style: TextStyle(color: Colors.red)),
        ],
      ),
    );
  }
}
