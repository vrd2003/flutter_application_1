import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/models/Product.dart';

class ProductView extends StatefulWidget {
  @override
  State<ProductView> createState() => ProductViewState();
}

class ProductViewState extends State<ProductView> {
  late Future<http.Response> _response;

  //temporary list to store products for CRUD
  List<Product> products=[];
  bool isLoading=true;

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  void fetchProducts() async{
    Uri url = Uri.https('fakestoreapi.com', '/products');
    var response = await http.get(url);

    setState((){
      products=productFromMap(response.body);
      isLoading=false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Product"),
      ),
      body: isLoading ?Center(child:CircularProgressIndicator())
                 :ListView.builder(
                    itemCount: products.length,
                    itemBuilder:(context,index){
                      final product=products[index];

                return Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Card(
                    elevation: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 200,
                          width: double.infinity,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Image.network(
                              product.image,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) =>
                                  Icon(Icons.broken_image, size: 50),
                            ),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  product.title ?? "No Title",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              Text(
                                product.rating?.rate?.toString() ?? "N/A",
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Text(
                            product.description ?? "No Description",
                            textAlign: TextAlign.justify,
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                product.category?.name ?? "Unknown",
                              ),

                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      TextEditingController titleController = TextEditingController(text: product.title);
                                      TextEditingController priceController = TextEditingController(text: product.price?.toString());
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            title: Text('Edit Product'),
                                            content: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                TextField(
                                                  controller: titleController,
                                                  decoration: InputDecoration(labelText: 'Title'),
                                                ),
                                                TextField(
                                                  controller: priceController,
                                                  decoration: InputDecoration(labelText: 'Price'),
                                                  keyboardType: TextInputType.number,
                                                ),
                                              ],
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  Navigator.of(context).pop();
                                                },
                                                child: Text('Cancel'),
                                              ),
                                              TextButton(
                                                onPressed: () {
                                                  // Update product logic here
                                                  Navigator.of(context).pop();
                                                },
                                                child: Text('Save'),
                                              ),
                                            ],
                                          );
                                        },
                                      );

                                    },
                                    icon: Icon(Icons.edit,
                                        color: Colors.blueAccent),
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.delete_forever,
                                        color: Colors.red),
                                        onPressed:(){
                                          setState((){
                                            products.removeAt(index);
                                          });
                                        },
                                  ),
                                ],
                              ),

                              Text(
                                '\$ ${product.price ?? 0}',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
             ),
             floatingActionButton: FloatingActionButton(
              onPressed: () {
                    TextEditingController titleController = TextEditingController();
                    TextEditingController priceController = TextEditingController();
                    TextEditingController descController = TextEditingController();

                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("Add Product"),
                          content: SingleChildScrollView(
                            child: Column(
                              children: [
                                TextField(
                                  controller: titleController,
                                  decoration: InputDecoration(labelText: "Title"),
                                ),
                                TextField(
                                  controller: priceController,
                                  decoration: InputDecoration(labelText: "Price"),
                                  keyboardType: TextInputType.number,
                                ),
                                TextField(
                                  controller: descController,
                                  decoration: InputDecoration(labelText: "Description"),
                                ),
                              ],
                            ),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("Cancel"),
                            ),
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  products.add(Product(
                                    id: products.length + 1,
                                    title: titleController.text,
                                    price: double.tryParse(priceController.text) ?? 0,
                                    description: descController.text,
                                    category: Category.ELECTRONICS,
                                    image: "https://via.placeholder.com/150",
                                    rating: Rating(rate: 0, count: 0),
                                  ));
                                });

                            Navigator.pop(context);
                          },
                          child: Text("Add"),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Icon(Icons.add),
            ),
        );
      }  
  }
