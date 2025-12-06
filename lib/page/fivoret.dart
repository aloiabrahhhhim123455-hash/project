import 'package:flutter/material.dart';
import 'package:p_r/model/prodect_item.dart';

class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Favorites"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: favoriteList.isEmpty
          ? Center(
              child: Text(
                "no favorite select item",
                style: TextStyle(fontSize: 22),
              ),
            )
          : ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: favoriteList.length,
              itemBuilder: (context, index) {
                final product = favoriteList[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 5,
                  child: ListTile(
                    contentPadding: EdgeInsets.all(10),
                    leading: Image.asset(
                      product.imgurl,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                    title: Text(
                      product.name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      "${product.catgry} | \$${product.price}",
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                    trailing: IconButton(
                      icon: Icon(
                        product.isfavort
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        setState(() {
                          favoriteList.remove(product);
                          product.isfavort = false;
                        });
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}
