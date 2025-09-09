#!/usr/bin/env bash
set -euo pipefail
feature="location"
LIB_ROOT="lib"
TEST_ROOT="test"

rm_if() { [[ -f "$1" ]] && rm -f "$1"; }
rmdir_if_empty() { [[ -d "$1" ]] && rmdir "$1" 2>/dev/null || true; }

echo "🧹 Removing scaffolded files..."

# Core files
rm_if "${LIB_ROOT}/core/network/api_client.dart"
rm_if "${LIB_ROOT}/core/errors/failures.dart"
rm_if "${LIB_ROOT}/core/utils/geo_helpers.dart"
rm_if "${LIB_ROOT}/core/widgets/spacer_x.dart"

# Products: data/domain/presentation base files we created
for feature in products orders; do
  rm_if "${LIB_ROOT}/features/${feature}/data/dto/${feature}_dto.dart"
  rm_if "${LIB_ROOT}/features/${feature}/data/models/${feature}_model.dart"
  rm_if "${LIB_ROOT}/features/${feature}/data/repositories/${feature}_repository_impl.dart"
  rm_if "${LIB_ROOT}/features/${feature}/data/datasource/${feature}_remote_data_source.dart"
  rm_if "${LIB_ROOT}/features/${feature}/data/datasource/${feature}_remote_data_source_impl.dart"

  rm_if "${LIB_ROOT}/features/${feature}/domain/entities/${feature}_entity.dart"
  rm_if "${LIB_ROOT}/features/${feature}/domain/entities/${feature}_failure.dart"
  rm_if "${LIB_ROOT}/features/${feature}/domain/repositories/i_${feature}_repository.dart"
  rm_if "${LIB_ROOT}/features/${feature}/domain/usecases/${feature}_usecases.dart"

  rm_if "${LIB_ROOT}/features/${feature}/presentation/bloc/${feature}_bloc.dart"
done

# Products: extra blocs
rm_if "${LIB_ROOT}/features/products/presentation/bloc/products_catalog_bloc.dart"
rm_if "${LIB_ROOT}/features/products/presentation/bloc/product_details_bloc.dart"
rm_if "${LIB_ROOT}/features/products/presentation/bloc/filter_search_bloc.dart"
rm_if "${LIB_ROOT}/features/products/presentation/bloc/dynamic_currency_bloc.dart"
rm_if "${LIB_ROOT}/features/products/presentation/bloc/vendors_listing_bloc.dart"

# Orders: extra blocs
rm_if "${LIB_ROOT}/features/orders/presentation/bloc/cart_bloc.dart"
rm_if "${LIB_ROOT}/features/orders/presentation/bloc/checkout_bloc.dart"
rm_if "${LIB_ROOT}/features/orders/presentation/bloc/group_order_bloc.dart"
rm_if "${LIB_ROOT}/features/orders/presentation/bloc/tracking_bloc.dart"
rm_if "${LIB_ROOT}/features/orders/presentation/bloc/coupon_bloc.dart"
rm_if "${LIB_ROOT}/features/orders/presentation/bloc/payment_bloc.dart"
rm_if "${LIB_ROOT}/features/orders/presentation/bloc/schedule_bloc.dart"

# Pages (folders with page & parts) — remove whole trees created by the script
rm -rf \
  lib/features/products/presentation/pages/categories \
  lib/features/products/presentation/pages/tags \
  lib/features/products/presentation/pages/filter_search \
  lib/features/products/presentation/pages/vendors/restaurants \
  lib/features/products/presentation/pages/vendors/kitchen \
  lib/features/products/presentation/pages/vendors/shopping_mall \
  lib/features/products/presentation/pages/product_details/simple \
  lib/features/products/presentation/pages/product_details/addons \
  lib/features/products/presentation/pages/product_details/optional \
  lib/features/products/presentation/pages/product_details/optional_composition \
  lib/features/products/presentation/pages/states/closed \
  lib/features/products/presentation/pages/states/discount \
  lib/features/products/presentation/pages/groups/list \
  lib/features/products/presentation/pages/discovery/near_you \
  lib/features/products/presentation/pages/pricing/dynamic_currency \
  lib/features/orders/presentation/pages/cart \
  lib/features/orders/presentation/pages/checkout \
  lib/features/orders/presentation/pages/send_as_gift \
  lib/features/orders/presentation/pages/group_order \
  lib/features/orders/presentation/pages/track_order \
  lib/features/orders/presentation/pages/invoice_request \
  lib/features/orders/presentation/pages/pickup_or_schedule \
  lib/features/orders/presentation/pages/payment_and_coupon || true

# Test files we created
rm_if "${TEST_ROOT}/core/utils/geo_helpers_test.dart"
rm -rf \
  test/features/products/unit \
  test/features/products/widget \
  test/features/products/integration \
  test/features/orders/unit \
  test/features/orders/widget \
  test/features/orders/integration || true

# Now prune any empty directories left behind
find lib -type d -empty -delete || true
find test -type d -empty -delete || true

echo "✅ Teardown complete."