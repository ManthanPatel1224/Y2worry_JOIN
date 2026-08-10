import 'package:flutter/material.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/utils/app_size.dart';
import '../../../../../widgets/custom_text_field.dart';
import '../../../data/models/signup_address_model.dart';
import '../../../data/services/google_places_service.dart';
import '../custom_dropdown_field.dart';

class AddressInformationSection extends StatefulWidget {
  const AddressInformationSection({
    super.key,
    required this.addressController,
    required this.pincodeController,
    required this.country,
    required this.state,
    required this.city,
    required this.onCountryChanged,
    required this.onStateChanged,
    required this.onCityChanged,
    required this.onAddressSelected,
    required this.googleApiKey,
  });

  // ==================================================
  // Controllers
  // ==================================================

  final TextEditingController addressController;
  final TextEditingController pincodeController;

  // ==================================================
  // Selected Values
  // ==================================================

  final String? country;
  final String? state;
  final String? city;

  // ==================================================
  // Callbacks
  // ==================================================

  final ValueChanged<String?> onCountryChanged;
  final ValueChanged<String?> onStateChanged;
  final ValueChanged<String?> onCityChanged;

  final ValueChanged<SignupAddressModel> onAddressSelected;

  // ==================================================
  // Google API
  // ==================================================

  final String googleApiKey;

  @override
  State<AddressInformationSection> createState() =>
      _AddressInformationSectionState();
}

class _AddressInformationSectionState
    extends State<AddressInformationSection> {
  // ==================================================
  // Controllers
  // ==================================================

  late final TextEditingController _searchController;

  // ==================================================
  // Focus
  // ==================================================

  late final FocusNode _addressFocusNode;

  // ==================================================
  // Services
  // ==================================================

  late final GooglePlacesService _googlePlacesService;

  // ==================================================
  // State
  // ==================================================

  bool _isLoadingPlace = false;
  bool _addressSelected = false;

  // ==================================================
  // Init
  // ==================================================

  @override
  void initState() {
    super.initState();

    _searchController = TextEditingController(
      text: widget.addressController.text,
    );

    _addressFocusNode = FocusNode();

    _googlePlacesService = GooglePlacesService(
      apiKey: widget.googleApiKey,
    );

    _searchController.addListener(_onSearchChanged);
    _addressFocusNode.addListener(_onAddressFocusChanged);
  }

  // ==================================================
  // Search Changed
  // ==================================================

  void _onSearchChanged() {
    if (!mounted) {
      return;
    }

    setState(() {});
  }

  // ==================================================
  // Address Focus Changed
  // ==================================================

  void _onAddressFocusChanged() {
    if (!_addressFocusNode.hasFocus) {
      return;
    }

    // --------------------------------------------------
    // Wait until keyboard starts opening and then
    // make sure the address field is visible.
    // --------------------------------------------------

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_addressFocusNode.hasFocus) {
        return;
      }

      final renderObject = context.findRenderObject();

      if (renderObject == null) {
        return;
      }

      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        alignment: 0.25,
      );
    });
  }

  // ==================================================
  // Handle Place Selection
  // ==================================================

  Future<void> _handlePlaceSelected(
      Prediction prediction,
      ) async {
    final placeId = prediction.placeId;

    if (placeId == null || placeId.isEmpty) {
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      _isLoadingPlace = true;
    });

    final address =
    await _googlePlacesService.getPlaceDetails(
      placeId: placeId,
      fallbackAddress: prediction.description,
      latitude: prediction.lat,
      longitude: prediction.lng,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _isLoadingPlace = false;
    });

    // --------------------------------------------------
    // API Failed
    // --------------------------------------------------

    if (address == null) {
      setState(() {
        _addressSelected = false;
      });

      return;
    }

    // --------------------------------------------------
    // Address
    // --------------------------------------------------

    final fullAddress = address.fullAddress ?? '';

    _searchController.text = fullAddress;
    widget.addressController.text = fullAddress;

    // --------------------------------------------------
    // Country
    // --------------------------------------------------

    widget.onCountryChanged(
      address.country,
    );

    // --------------------------------------------------
    // State
    // --------------------------------------------------

    widget.onStateChanged(
      address.state,
    );

    // --------------------------------------------------
    // City
    // --------------------------------------------------

    widget.onCityChanged(
      address.city,
    );

    // --------------------------------------------------
    // Pincode
    // --------------------------------------------------

    widget.pincodeController.text =
        address.pincode ?? '';

    // --------------------------------------------------
    // Parent Callback
    // --------------------------------------------------

    widget.onAddressSelected(address);

    // --------------------------------------------------
    // Selection Complete
    // --------------------------------------------------

    setState(() {
      _addressSelected = true;
    });
  }

  // ==================================================
  // Clear Address
  // ==================================================

  void _clearAddress() {
    _searchController.clear();

    widget.addressController.clear();
    widget.pincodeController.clear();

    widget.onCountryChanged(null);
    widget.onStateChanged(null);
    widget.onCityChanged(null);

    setState(() {
      _addressSelected = false;
    });
  }

  // ==================================================
  // Dispose
  // ==================================================

  @override
  void dispose() {
    _searchController.removeListener(
      _onSearchChanged,
    );

    _addressFocusNode.removeListener(
      _onAddressFocusChanged,
    );

    _searchController.dispose();
    _addressFocusNode.dispose();

    super.dispose();
  }

  // ==================================================
  // Address Search Field
  // ==================================================

  Widget _buildAddressSearchField(
      BuildContext context,
      ThemeData theme,
      ) {
    final bool hasText =
        _searchController.text.trim().isNotEmpty;

    return GooglePlaceAutoCompleteTextField(
      textEditingController: _searchController,

      // --------------------------------------------------
      // Focus
      // --------------------------------------------------

      focusNode: _addressFocusNode,

      // --------------------------------------------------
      // Google Places
      // --------------------------------------------------

      googleAPIKey: widget.googleApiKey,

      debounceTime: 600,

      countries: const ['in'],

      isLatLngRequired: true,

      isCrossBtnShown: false,

      // --------------------------------------------------
      // Decoration
      // --------------------------------------------------

      inputDecoration: InputDecoration(
        hintText:
        'Search clinic or office address',

        hintStyle:
        theme.textTheme.bodyMedium?.copyWith(
          color:
          theme.colorScheme.onSurfaceVariant,
          fontWeight:
          FontWeight.w400,
        ),

        prefixIcon: const Icon(
          Icons.location_on_outlined,
          color: AppColors.primary,
          size: 22,
        ),

        suffixIcon: _isLoadingPlace
            ? const Padding(
          padding: EdgeInsets.all(12),
          child: SizedBox(
            width: 18,
            height: 18,
            child:
            CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.primary,
            ),
          ),
        )
            : hasText
            ? IconButton(
          onPressed: _clearAddress,
          splashRadius: 20,
          icon: Icon(
            Icons.clear_rounded,
            color: theme
                .colorScheme
                .onSurfaceVariant,
            size: 20,
          ),
        )
            : null,

        filled: true,

        fillColor:
        theme.colorScheme.surface,

        contentPadding:
        const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 13,
        ),

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(14),
          borderSide:
          const BorderSide(
            color: AppColors.border,
            width: 1,
          ),
        ),

        enabledBorder:
        OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(14),
          borderSide:
          const BorderSide(
            color: AppColors.border,
            width: 1,
          ),
        ),

        focusedBorder:
        OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(14),
          borderSide:
          const BorderSide(
            color: AppColors.primary,
            width: 1.5,
          ),
        ),
      ),

      // ==================================================
      // Place Click
      // ==================================================

      itemClick:
          (Prediction prediction) {
        _handlePlaceSelected(
          prediction,
        );
      },

      // ==================================================
      // Suggestion Item
      // ==================================================

      itemBuilder: (
          BuildContext context,
          int index,
          Prediction prediction,
          ) {
        return Container(
          padding:
          EdgeInsets.symmetric(
            horizontal:
            AppSize.w(14),
            vertical:
            AppSize.h(12),
          ),
          child: Row(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.location_on_outlined,
                color: AppColors.primary,
                size: 20,
              ),

              SizedBox(
                width: AppSize.w(10),
              ),

              Expanded(
                child: Text(
                  prediction.description ??
                      '',
                  maxLines: 2,
                  overflow:
                  TextOverflow.ellipsis,
                  style: theme
                      .textTheme
                      .bodyMedium
                      ?.copyWith(
                    fontWeight:
                    FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        );
      },

      // ==================================================
      // Divider
      // ==================================================

      seperatedBuilder:
      const Divider(
        height: 1,
        thickness: .6,
      ),

      containerHorizontalPadding: 0,
    );
  }

  // ==================================================
  // Build
  // ==================================================

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);

    final theme =
    Theme.of(context);

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.stretch,
      children: [
        // ==================================================
        // Address Title
        // ==================================================

        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Address',
                style: theme
                    .textTheme
                    .titleSmall
                    ?.copyWith(
                  color: theme
                      .colorScheme
                      .onSurface,
                  fontWeight:
                  FontWeight.w600,
                ),
              ),

              const TextSpan(
                text: ' *',
                style: TextStyle(
                  color:
                  AppColors.error,
                  fontWeight:
                  FontWeight.w700,
                ),
              ),
            ],
          ),
        ),

        SizedBox(
          height: AppSize.h(8),
        ),

        // ==================================================
        // Google Places Search
        // ==================================================

        _buildAddressSearchField(
          context,
          theme,
        ),

        // ==================================================
        // Address Validation
        // ==================================================

        if (!_addressSelected &&
            _searchController.text
                .trim()
                .isNotEmpty &&
            !_isLoadingPlace) ...[
          SizedBox(
            height: AppSize.h(6),
          ),

          Text(
            'Please select an address from the suggestions.',
            style: theme
                .textTheme
                .bodySmall
                ?.copyWith(
              color:
              AppColors.error,
            ),
          ),
        ],

        SizedBox(
          height: AppSize.h(18),
        ),

        // ==================================================
        // Country
        // ==================================================

        CustomDropdownField<String>(
          title: 'Country',
          hintText:
          'Automatically selected',
          value: widget.country,
          isRequired: true,
          enabled: false,
          onChanged: null,
          items: widget.country == null
              ? const []
              : [
            DropdownMenuItem(
              value:
              widget.country,
              child: Text(
                widget.country!,
              ),
            ),
          ],
        ),

        SizedBox(
          height: AppSize.h(18),
        ),

        // ==================================================
        // State
        // ==================================================

        CustomDropdownField<String>(
          title: 'State',
          hintText:
          'Automatically selected',
          value: widget.state,
          isRequired: true,
          enabled: false,
          onChanged: null,
          items: widget.state == null
              ? const []
              : [
            DropdownMenuItem(
              value:
              widget.state,
              child: Text(
                widget.state!,
              ),
            ),
          ],
        ),

        SizedBox(
          height: AppSize.h(18),
        ),

        // ==================================================
        // City
        // ==================================================

        CustomDropdownField<String>(
          title: 'City',
          hintText:
          'Automatically selected',
          value: widget.city,
          isRequired: true,
          enabled: false,
          onChanged: null,
          items: widget.city == null
              ? const []
              : [
            DropdownMenuItem(
              value:
              widget.city,
              child: Text(
                widget.city!,
              ),
            ),
          ],
        ),

        SizedBox(
          height: AppSize.h(18),
        ),

        // ==================================================
        // Pincode
        // ==================================================

        CustomTextField(
          controller:
          widget.pincodeController,
          title: 'Pincode',
          hintText:
          'Automatically selected',
          isRequired: true,
          readOnly: true,
        ),
      ],
    );
  }
}