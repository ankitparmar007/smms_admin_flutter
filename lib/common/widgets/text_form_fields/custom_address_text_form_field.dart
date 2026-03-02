import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_font_size.dart';
import '../../theme/app_geometry.dart';
import '../address_text_widget.dart';
import '../custom_card.dart';
import '../custom_text_widgets.dart';
import 'custom_text_form_field.dart';

class CustomAddressTFF extends StatelessWidget {
  const CustomAddressTFF({
    super.key,
    required this.onBuildingOnChanged,
    required this.onStreetOnChanged,
    required this.onLandmarkOnChanged,

    this.onPincodeChanged,
    required this.enabled,
    this.buildingInitialValue,
    this.streetInitialValue,
    this.landmarkInitialValue,
    this.cityInitialValue,
    this.talukaInitialValue,
    this.districtInitialValue,
    this.stateInitialValue,
    this.pincodeInitialValue,
    required this.onPinFieldTapped,
  });

  final FormFieldSetter<String>? onBuildingOnChanged;
  final FormFieldSetter<String>? onStreetOnChanged;
  final FormFieldSetter<String>? onLandmarkOnChanged;

  final ValueChanged<String>? onPincodeChanged;
  final String? buildingInitialValue;
  final String? streetInitialValue;
  final String? landmarkInitialValue;
  final String? cityInitialValue;
  final String? talukaInitialValue;
  final String? districtInitialValue;
  final String? stateInitialValue;
  final String? pincodeInitialValue;
  final bool enabled;
  final VoidCallback onPinFieldTapped;

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      padding: AppEdgeInsets.a10,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSize.s10,
        children: [
          const Text16W500('Address'),
          CustomTextFormField(
            key: ValueKey('building_$buildingInitialValue'),
            initialValue: buildingInitialValue,
            hintText: 'Building, Flat, House No, Apartment',
            onChanged: onBuildingOnChanged,
            maxLength: 50,
            title: 'Building, Flat, House No, Apartment',
            enabled: enabled,
          ),
          CustomTextFormField(
            key: ValueKey('street_$streetInitialValue'),
            initialValue: streetInitialValue,
            hintText: 'Street, Area, Sector',
            onChanged: onStreetOnChanged,
            maxLength: 50,
            title: 'Street, Area, Sector',
            enabled: enabled,
          ),
          CustomTextFormField(
            key: ValueKey('landmark_$landmarkInitialValue'),
            initialValue: landmarkInitialValue,
            hintText: 'Near Primary School',
            onChanged: onLandmarkOnChanged,
            maxLength: 50,
            title: 'Landmark',
            enabled: enabled,
          ),
          CustomTextFormField(
            key: ValueKey(pincodeInitialValue),
            enabled: enabled,
            initialValue: pincodeInitialValue,
            hintText: 'Tap here',
            maxLength: 6,
            readOnly: true,
            onTap: onPinFieldTapped,
            title: 'Pincode',
            keyboardType: TextInputType.number,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.allow(RegExp('[0-9]')),
            ],
          ),
          AddressTextWidget(
            title: 'Village/City',
            value: cityInitialValue ?? '',
          ),
          AddressTextWidget(title: 'Taluka', value: talukaInitialValue ?? ''),
          AddressTextWidget(
            title: 'District',
            value: districtInitialValue ?? '',
          ),

          AddressTextWidget(title: 'State', value: stateInitialValue ?? ''),
        ],
      ),
    );
  }
}
