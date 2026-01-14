import 'package:flutter/material.dart';
import 'package:notification/Class/product.dart';
import 'package:notification/Service/http_service.dart';
import 'package:notification/main.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  bool isGrid = true;
  late Future<List<Product>> productsService;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    productsService = HttpService().getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Shop",
          style: TextStyle(
            fontWeight: FontWeight.bold
          ),
        ),
        centerTitle: true,

        actions: [
          IconButton(
            onPressed: (){
              setState(() {
                isGrid = !isGrid;
              });
            },
            icon: Icon(
              isGrid ? Icons.list : Icons.grid_view,
              size: 30,
            )
          )
        ],
      ),

      body: FutureBuilder<List<Product>>(
        future: productsService,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No products found.'));
          } else {
            final products = snapshot.data!;
            return isGrid
                ? GridViewDesign(products, context)
                : ListViewDesign(products, context);
          }
        },
      ),
    );
  }
}


Widget GridViewDesign(List<Product> products, BuildContext context){
  return GridView.builder(
    padding: EdgeInsets.all(12),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      childAspectRatio: 0.72,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15
    ),
    itemCount: products.length,
    itemBuilder: (context, index){
      return ProductCard(products[index], false);
    }
  );
}

Widget ListViewDesign(List<Product> products, BuildContext context){
  return ListView.builder(
    padding: EdgeInsets.all(12),
    itemCount: products.length,
    itemBuilder: (context, index){
      return ProductCard(products[index], true);
    }
  );
}