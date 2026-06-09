import 'package:flutter/material.dart';
import 'item_asicoffee.dart';
import 'package:google_fonts/google_fonts.dart';

ItemAsiCoffee bebida1 = ItemAsiCoffee(
  "Cappuccino",
  8.00,
  "https://t4.ftcdn.net/jpg/01/55/79/11/360_F_155791133_z8cGolAA1R2YrOYt8Uo5r9KxGifREs74.jpg",
  "Bebida",
);

ItemAsiCoffee bebida2 = ItemAsiCoffee(
  "Café expresso",
  5.00,
  "https://upload.wikimedia.org/wikipedia/commons/thumb/b/b8/Espresso_in_Asmara.jpg/960px-Espresso_in_Asmara.jpg",
  "Bebida",
);

ItemAsiCoffee doce1 = ItemAsiCoffee(
  "Bolo de chocolate",
  10.00,
  "https://irp.cdn-website.com/33406c6e/dms3rep/multi/Bolo-de-chocolate.jpeg",
  "Doce",
);

ItemAsiCoffee doce2 = ItemAsiCoffee(
  "Cheesecake",
  8.00,
  "https://upload.wikimedia.org/wikipedia/commons/thumb/e/ea/Baked_cheesecake_with_raspberries_and_blueberries.jpg/960px-Baked_cheesecake_with_raspberries_and_blueberries.jpg",
  "Doce",
);

ItemAsiCoffee salgado1 = ItemAsiCoffee(
  "Croissant",
  10.00,
  "https://t4.ftcdn.net/jpg/02/48/61/61/360_F_248616108_x3HtgIs4pUT5Kf3DcyLHWrute6TL28Mq.jpg",
  "Salgado",
);

ItemAsiCoffee salgado2 = ItemAsiCoffee(
  "Kit pão de queijo",
  12.00,
  "https://upload.wikimedia.org/wikipedia/commons/thumb/e/e9/P%C3%A3o_de_queijo.jpg/960px-P%C3%A3o_de_queijo.jpg",
  "Salgado",
);

List<ItemAsiCoffee> cardapio = [
  bebida1,
  bebida2,
  doce1,
  doce2,
  salgado1,
  salgado2,
];
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "AsiCoffee",
            style: GoogleFonts.pacifico(),
          ),
        ),

        body: ListView.builder(
          itemCount: cardapio.length,
          itemBuilder: (context, index) {
            return ItemCard(item:cardapio[index]);
          },
        ),
      ),
    );
  }
}

class ItemCard extends StatefulWidget {
  final ItemAsiCoffee item;

  const ItemCard({super.key, required this.item});

  @override
  State<ItemCard> createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Image.network(
            item.urlImagem,
            width: 80,
            height: 80,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.nome),
                Text(item.categoria),
                Text("R\$ ${item.preco.toStringAsFixed(2)}"),
              ],
            ),
          ),

          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.grey,
            ),
            onPressed: () {
              setState(() {
                isFavorite = !isFavorite;
              });
            },
          ),
        ],
      ),
    );
  }
}
