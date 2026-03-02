import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smms_kukma_admin/common/widgets/custom_circular_progress_indicator.dart';

import '../../../common/constants/app_strings_constants.dart';
import '../../../common/theme/app_geometry.dart';
import '../../../common/views/app_pagination_view.dart';
import '../../../common/widgets/custom_search_bar.dart';
import '../../../common/widgets/custom_sized_boxes.dart';
import '../../../common/widgets/custom_text_widgets.dart';
import '../models/search_user_request_model.dart';
import '../models/user_response_model.dart';
import '../providers/user_search_provider.dart';
import '../widgets/user_card.dart';

class UserSearchPage extends ConsumerStatefulWidget {
  static const String path = '/user-search';
  static const String name = 'user-search';

  const UserSearchPage({super.key});

  @override
  ConsumerState<UserSearchPage> createState() => _UserSearchPageState();
}

class _UserSearchPageState extends ConsumerState<UserSearchPage> {
  late TextEditingController textEditingController;
  ValueNotifier<bool> isVerified = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    textEditingController = TextEditingController();
  }

  @override
  void dispose() {
    textEditingController.dispose();
    isVerified.dispose();
    super.dispose();
  }

  SearchUserRequestModel get queryParameters => SearchUserRequestModel(
    query: textEditingController.text,
    isVerified: isVerified.value,
  );

  void readFirstPage() {
    ref
        .read(userSearchProvider.notifier)
        .readFirstPage(queryParameters: queryParameters.toJson());
  }

  void readNextPage() {
    ref
        .read(userSearchProvider.notifier)
        .readNextPage(queryParameters: queryParameters.toJson());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SBH10(),
        Padding(
          padding: AppEdgeInsets.h10,
          child: CustomSearchBar(
            textEditingController: textEditingController,
            onFieldSubmitted: (value) {
              readFirstPage();
            },
          ),
        ),
        Expanded(
          child: AppPaginationView<UserResponseModel>.list(
            state: ref.watch(userSearchProvider),
            listViewPadding: AppEdgeInsets.a10,
            initialBuilder: const Center(
              child: Text16W500(AppStrings.searchMemberByName),
            ),
            loadingBuilder: const CPI(),
            onFirstPageRefresh: readFirstPage,
            onPageEndReached: readNextPage,
            onNextPageRefresh: readNextPage,
            itemBuilder: (data, controller, index) {
              return UserCard(model: data);
            },
          ),
        ),
      ],
    );
  }
}
