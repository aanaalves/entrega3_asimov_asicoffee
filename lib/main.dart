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
  "https://www.dondeir.com/wp-content/uploads/2024/02/5-formas-de-tomar-cafe-espresso-aprende.jpg",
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
  "https://images.aws.nestle.recipes/original/8401f54942f9e238ccc0afcb6ed21270_cheesecake-morangos-receitas-consumidor.jpg",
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
  "https://essareceitafunciona.com.br/wp-content/uploads/2022/07/Pao-de-queijo-Essa-Receita-Funciona-9.jpg",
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

            final item = cardapio[index];

            return Padding(
              padding: const EdgeInsets.all(10),

              child: Row(
                children: [

                  Image.network(
                    item.urlImagem,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          item.nome,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(item.categoria),

                        Text(
                          "R\$ ${item.preco.toStringAsFixed(2)}",
                          style: const TextStyle(
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
