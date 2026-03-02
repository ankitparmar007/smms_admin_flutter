// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:smms_kukma_admin/common/widgets/custom_circular_progress_indicator.dart';
//
// import '../../../common/constants/app_strings_constants.dart';
// import '../../../common/theme/app_geometry.dart';
// import '../../../common/views/app_pagination_view.dart';
// import '../../../common/widgets/custom_search_bar.dart';
// import '../../../common/widgets/custom_sized_boxes.dart';
// import '../../../common/widgets/custom_text_widgets.dart';
// import '../models/census_family_member_response_model.dart';
// import '../providers/census_search_provider.dart';
// import '../widgets/census_member_card.dart';
//
// class CensusSearchPage extends ConsumerStatefulWidget {
//   static const String path = '/census-search';
//   static const String name = 'census-search';
//
//   const CensusSearchPage({super.key});
//
//   @override
//   ConsumerState<CensusSearchPage> createState() => _CensusSearchPageState();
// }
//
// class _CensusSearchPageState extends ConsumerState<CensusSearchPage> {
//   late TextEditingController textEditingController;
//
//   @override
//   void initState() {
//     super.initState();
//     textEditingController = TextEditingController();
//   }
//
//   @override
//   void dispose() {
//     textEditingController.dispose();
//     super.dispose();
//   }
//
//   void onSearch(String value) {
//     if (value.length > 1) {
//       ref.read(censusSearchProvider.notifier).search(value);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         const SBH10(),
//         Padding(
//           padding: AppEdgeInsets.h10,
//           child: CustomSearchBar(
//             textEditingController: textEditingController,
//             onFieldSubmitted: onSearch,
//           ),
//         ),
//         Expanded(
//           child: AppPaginationView<CensusFamilyMemberModel>.list(
//             state: ref.watch(censusSearchProvider),
//             listViewPadding: AppEdgeInsets.a10,
//             initialBuilder: const Center(
//               child: Text16W500(AppStrings.searchMemberByName),
//             ),
//             loadingBuilder: const CPI(),
//             onFirstPageRefresh: () {
//               ref
//                   .read(censusSearchProvider.notifier)
//                   .search(textEditingController.text);
//             },
//             itemBuilder: (data, controller, index) {
//               return CensusMemberCard(member: data);
//             },
//           ),
//         ),
//       ],
//     );
//   }
// }
