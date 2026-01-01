abstract class ProductEvent {}

class FetchProducts extends ProductEvent {
  final bool loadMore;

  FetchProducts({this.loadMore = false});
}

class SearchProducts extends ProductEvent {
  final String query;

  SearchProducts(this.query);
}
