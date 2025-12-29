import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_test/controller/api_service.dart';

class PostController extends GetxController {
  final ApiService _apiService = ApiService();

  RxBool isLoading = false.obs;
  RxBool isLoadingMore = false.obs;
  RxList<dynamic> postList = <dynamic>[].obs;
  RxList<dynamic> postSecondList = <dynamic>[].obs;

  final ScrollController scrollController = ScrollController();

  int currentPage = 1;
  final int itemsPerPage = 4;

  int secondPage = 2;
  final int seconditemsPerPage = 1;
  bool hasMoreData = true;

  @override
  void onInit() {
    super.onInit();
    getPosts();
    getSecondPosts();
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
              scrollController.position.maxScrollExtent &&
          !isLoadingMore.value &&
          hasMoreData) {
        loadMorePosts();
      }
    });
  }

  Future<void> getPosts() async {
    try {
      isLoading.value = true;
      currentPage = 1;
      hasMoreData = true;

      final response = await _apiService.getFecthPost(
        'https://admin.stage.indiaretailing.com/api/method/go1_cms.go1_cms.api.get_page_content_with_pagination'
        '?route=home&page_no=$currentPage&page_size=$itemsPerPage',
      );

      if (response.statusCode == 200) {
        final pageContent = response.data['message']?['page_content'];

        if (pageContent != null && pageContent.isNotEmpty) {
          final sectionData = pageContent[0]['data'];

          if (sectionData != null && sectionData.isNotEmpty) {
            final dynamicKey = sectionData.keys.first;

            final List posts = sectionData[dynamicKey]['data'] ?? [];

            postList.assignAll(posts);

            if (posts.length < itemsPerPage) {
              hasMoreData = false;
            }
          }
        }

        print('postList: ${postList.length}');
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMorePosts() async {
    try {
      isLoadingMore.value = true;
      currentPage++;

      final response = await _apiService.getFecthPost(
        'https://admin.stage.indiaretailing.com/api/method/go1_cms.go1_cms.api.get_page_content_with_pagination'
        '?route=home&page_no=$currentPage&page_size=$itemsPerPage',
      );

      if (response.statusCode == 200) {
        final List data = response.data['data'] ?? [];
        postList.assignAll(
          response
              .data['message']['page_content'][0]['data']['1730978651755']['data'],
        );

        if (data.length < itemsPerPage) hasMoreData = false;
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoadingMore.value = false;
    }
  }

  Future<void> getSecondPosts() async {
    try {
      isLoading.value = true;
      secondPage = 1;
      hasMoreData = true;

      final response = await _apiService.getFecthPost(
        'https://admin.stage.indiaretailing.com/api/method/go1_cms.go1_cms.api.get_page_content_with_pagination'
        '?route=home&page_no=$secondPage&page_size=$seconditemsPerPage',
      );

      if (response.statusCode == 200) {
        final pageContent = response.data['message']?['page_content'];

        if (pageContent != null && pageContent.isNotEmpty) {
          final sectionData = pageContent[0]['data'];

          if (sectionData != null && sectionData.isNotEmpty) {
            final dynamicKey = sectionData.keys.first;

            final List posts = sectionData[dynamicKey]['data'] ?? [];

            print('SsSSSSSSSSSSSSSSSSS');

            postSecondList.assignAll(posts);

            if (posts.length < itemsPerPage) {
              hasMoreData = false;
            }
          }
        }

        print('postSecondList: ${postSecondList.length}');
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
