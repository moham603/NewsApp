import 'package:flutter/material.dart';
// import 'package:flutter/physics.dart';
import 'package:news_app/data/model/news_model.dart';
import 'package:news_app/widgets/image_item_widget.dart';
import '/data/api/home_api.dart';
import '/core/network/result_api.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const routeName = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Articles> articles = [];
  bool isLoading = false;
  String errorMessage = "";
  @override
  void initState() {
    getNews();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff202020),
      appBar: AppBar(
        backgroundColor: const Color(0xff1877F2),
        title: Text(
          'News App',
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
          ? Center(
              child: Text(
                errorMessage,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            )
          : articles.isEmpty
          ? const Center(child: Text("No news available."))
          : ListView.builder(
              itemBuilder: (context, index) {
                return ImageItemWidget(
                  image: articles[index].urlToImage ?? dummyImage,
                  title: articles[index].title ?? "",
                  onTap: () {},
                );
              },
              itemCount: articles.length,
            ),
    );
  }

  Future<void> getNews() async {
    isLoading = true;
    setState(() {});
    final result = await HomeApi.getNews();
    switch (result) {
      case SuccessApi<NewsModel>():
        articles = result.data.articles ?? [];
        isLoading = false;
      case ErrorApi<NewsModel>():
        errorMessage = result.errormessage;
        isLoading = false;
    }
    setState(() {});
  }
}

String dummyImage =
    'https://images.unsplash.com/photo-1506744038136-46273834b3fb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8bmV3c3xlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60';
