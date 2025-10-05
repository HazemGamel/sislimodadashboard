import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:sislimoda_admin_dashboard/components/custom_items_cubits/loading_cubit/loading_cubit.dart';
import 'package:sislimoda_admin_dashboard/components/custom_pops.dart';
import 'package:sislimoda_admin_dashboard/cubits/generic_cubit/generic_cubit.dart';
import 'package:sislimoda_admin_dashboard/main.dart';
import 'package:sislimoda_admin_dashboard/models/brands/brand_model.dart';
import 'package:sislimoda_admin_dashboard/models/generic/generic_response.dart';
import 'package:sislimoda_admin_dashboard/screens/brands/widgets/brand_operation.dart';
import 'package:sislimoda_admin_dashboard/screens/categories/widgets/add_category.dart';
import 'package:sislimoda_admin_dashboard/services/app_services.dart';
import 'package:sislimoda_admin_dashboard/utility/app_colors.dart';

mixin BrandsData {
  Loading loading = Loading();
  GenericCubit<List<BrandModel>> brandsCubit = GenericCubit<List<BrandModel>>();
  int totalPages = 1;
  int page = 1;
  getBrands() async {
    loading.show;

    try {
      var result = await AppService.callService(
          actionType: ActionType.get,
          apiName: 'api/Brand/GetAllBrand',
          body: null);
      result.fold((l) {
        brandsCubit.update(data: brandModelFromJson(l));
      }, (r) {
        showErrorMessage(message: r.message);
      });
    } catch (error) {}
    loading.hide;
  }

  refreshBrands() async {
    try {
      var result = await AppService.callService(
          actionType: ActionType.get,
          apiName: 'api/Brand/GetAllBrand',
          body: null);
      result.fold((l) {
        brandsCubit.update(data: brandModelFromJson(l));
      }, (r) {
        showErrorMessage(message: r.message);
      });
    } catch (error) {}
  }

  deleteBrand({required BrandModel brandModel, required int index}) async {
    List<BrandModel> brands = brandsCubit.state.data!;
    brands.remove(brandModel);
    brandsCubit.update(data: brands);

    try {
      var result = await AppService.callService(
          actionType: ActionType.post,
          apiName: 'api/Brand/Delete?Id=${brandModel.id}',
          body: {});

      result.fold((l) {}, (r) {
        brands.insert(index, brandModel);
        brandsCubit.update(data: brands);
        showErrorMessage(message: r.message);
      });
    } catch (error) {
      brands.insert(index, brandModel);
      brandsCubit.update(data: brands);
      showErrorMessage(message: error.toString());
    }
  }

  addBrand() async {
    showDialog(
        context: currentContext,
        barrierColor: AppColors.barrierColor,
        builder: (ctx) {
          return BrandOperation(
            // brands: brands,
            refresh: refreshBrands,
            operationType: OperationType.add,
            brand: BrandModel(),
          );
        });
  }

  updateBrand({required BrandModel updateBrand}) async {
    showDialog(
        context: currentContext,
        barrierColor: AppColors.barrierColor,
        builder: (ctx) {
          return BrandOperation(
            // brands: brands,
            refresh: refreshBrands,
            operationType: OperationType.update,
            brand: updateBrand,
            // category: CategoryModel(),
          );
        });
  }

  search(String text) async {
    if (text.isEmpty) {
      getBrands();
      return;
    }
    loading.show;
    totalPages = 1;
    try {
      var result = await AppService.callService(
          actionType: ActionType.get,
          apiName: '/brand/search?keyword=$text',
          body: null);
      result.fold((l) {
        // ResponseModel<BrandModel> responseModel = ResponseModel.fromJson(
        //     jsonDecode(l), BrandModel.fromJson, 'brands');

        // brandsCubit.update(data: responseModel.data!);
      }, (r) {
        showErrorMessage(message: r.message);
      });
    } catch (error) {}
    loading.hide;
  }
}
