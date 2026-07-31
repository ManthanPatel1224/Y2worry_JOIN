class PaginationModel {
  const PaginationModel({
    required this.currentPage,
    required this.lastPage,
    required this.total,
  });

  final int currentPage;
  final int lastPage;
  final int total;

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      currentPage: json['current_page'] ?? 1,
      lastPage: json['last_page'] ?? 1,
      total: json['total'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'current_page': currentPage, 'last_page': lastPage, 'total': total};
  }

  /// True if another page can be loaded.
  bool get hasNextPage => currentPage < lastPage;

  /// True if this is the first page.
  bool get isFirstPage => currentPage == 1;

  /// True if this is the last page.
  bool get isLastPage => currentPage >= lastPage;
}
