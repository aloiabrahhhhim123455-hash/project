import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ProdectDetailes extends StatefulWidget {
  final String image;
  final String title;
  final String desc;
  final double prices;
  const ProdectDetailes({
    super.key,
    required this.image,
    required this.title,
    required this.desc,
    required this.prices,
  });

  @override
  State<ProdectDetailes> createState() => _ProdectDetailesState();
}

class _ProdectDetailesState extends State<ProdectDetailes> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(widget.title)),
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Image.asset(widget.image, fit: BoxFit.fill),
          ),

          Positioned(
            top: 250,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blueGrey,
                // borderRadius: BorderRadius.circular(30),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              height: 470,
              width: 420,
              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.title,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  counter--;
                                });
                              },
                              icon: const Icon(Icons.remove),
                            ),
                            Text("$counter"),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  counter++;
                                });
                              },
                              icon: const Icon(Icons.add),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber),
                      const SizedBox(width: 5),
                      Text(
                        "4,2",
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium!.copyWith(color: Colors.white),
                      ),
                      SizedBox(width: 250),
                      Text(
                        "Number",
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium!.copyWith(color: Colors.white),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Text(
                    "Descrbtive :",
                    style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w200,
                      fontSize: 30,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.desc,
                    maxLines: 8,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  //SizedBox(height: 140),
                  Spacer(),
                  Row(
                    children: [
                      Text(
                        "\$ ${widget.prices}",
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          color: Colors.white,
                          fontSize: 30,
                        ),
                      ),
                      SizedBox(width: 170),
                      ElevatedButton.icon(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Lottie.asset(
                                      'imges/Animation - 1698480476351.json',
                                      width: 200,
                                      height: 200,
                                      repeat: true,
                                    ),
                                    const SizedBox(height: 10),
                                    const Text("هذا نص الديلوغ."),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        icon: Icon(Icons.favorite),
                        label: Text("Buy item"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
