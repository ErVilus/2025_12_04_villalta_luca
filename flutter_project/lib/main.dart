import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:talker_riverpod_logger/talker_riverpod_logger.dart";

void main() {
  runApp(
    ProviderScope(
      observers: [
        TalkerRiverpodObserver(
          settings: const TalkerRiverpodLoggerSettings(
            printProviderDisposed: true,
          ),
        ),
      ],
      retry: (retryCount, error) {
        return null;
      },
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.yellow,
        ),
      ),
      
      home: HomeScreen(),
    );
  }
}

class Review {
  String title;
  String comment;
  int rating;

  Review({
    required this.title,
    required this.comment,
    required this.rating,
  });
}

class ReviewsNotifier extends Notifier<List<Review>> {
  @override
  List<Review> build(){
    return [];
  }

  void addReview(Review review) {
    state = [...state, newReview];
  }

  void editReview(int index, Review updatedReview) {
    List<Review> updatedList = [...state];
    updatedList[index] = updatedReview;
    state = updatedList;
  }
}

final reviewsProvider = NotifierProvider<ReviewsNotifier, List<Review>>(() {
   return ReviewsNotifier.new
  });

  class HomeScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<Review> reviewsList = ref.watch(reviewsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text('MyFork Reviews'),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: reviewsList.length == 0
          ? Center(
              child: Text(
                'No reviews yet.\nPress + to add one!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              itemCount: reviewsList.length,
              itemBuilder: (context, index) {
                Review r = reviewsList[index];
                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(
                      r.title,
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 5),
                        Row(
                          children: [
                            for (int i = 0; i < 5; i++)
                              Icon(
                                i < r.rating ? Icons.star : Icons.star_border,
                                color: Colors.amber,
                                size: 20,
                              ),
                          ],
                        ),
                        if (r.comment != null && r.comment != '')
                          Padding(
                            padding: EdgeInsets.only(top: 8),
                            child: Text(r.comment!),
                          ),
                      ],
                    ),
                    trailing: IconButton(
                      onPressed: () async {
                        var result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FormScreen(reviewtoedit: r),
                          ),
                        );  

                        if (result != null) {
                          ref.read(reviewsProvider.notifier).editReview(index, Review(
                            title: result['title'],
                            comment: result['comment'],
                            rating: result['rating'],
                            ),
                          );
                        }
                      },
                  )),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.primary,
        child: Icon(Icons.add),
        onPressed: () async {
          var result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => FormScreen()),
          );

          if (result != null) {
            ref.read(reviewsProvider.notifier).addNewReview(
                  Review(
                    title: result['title'],
                    comment: result['comment'],
                    rating: result['rating'],
                  ),
                );
          }
        },
      ),
    );
  }
}
          
