import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_app/bloc/cart/cart_bloc.dart';
import 'package:grocery_app/bloc/cart/cart_event.dart';
import 'package:grocery_app/bloc/cart/cart_state.dart';
import 'package:grocery_app/presentation/checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final isSmallMobile = width < 360;
    final isMobile = width < 600;
    final isTablet = width >= 600 && width < 1024;
    final isDesktop = width >= 1024;

    // Responsive padding
    final horizontalPadding = isDesktop ? 40.0 : (isTablet ? 24.0 : 16.0);
    final verticalPadding = isDesktop ? 24.0 : (isTablet ? 20.0 : 16.0);

    // Responsive font sizes
    final titleFontSize = isDesktop ? 22.0 : (isTablet ? 20.0 : 18.0);
    final bodyFontSize = isDesktop ? 16.0 : (isTablet ? 15.0 : 14.0);
    final smallFontSize = isDesktop ? 14.0 : (isTablet ? 13.0 : 12.0);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        title: Text(
          "My Cart",
          style: TextStyle(
            fontSize: titleFontSize,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        centerTitle: !isMobile,
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state.items.isEmpty) {
            return _buildEmptyState(context, isMobile, isTablet, isDesktop);
          }

          final double grandTotal = state.items.fold(
            0,
            (sum, item) => sum + (item.product.price * item.quantity),
          );

          final maxContentWidth = isDesktop
              ? 1200.0
              : (isTablet ? 800.0 : double.infinity);

          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxContentWidth),
              child: Column(
                children: [
                  Container(
                    color: Colors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                      vertical: verticalPadding,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${state.items.length} ${state.items.length == 1 ? 'Item' : 'Items'}",
                              style: TextStyle(
                                fontSize: smallFontSize,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Total Amount",
                              style: TextStyle(
                                fontSize: bodyFontSize,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          "₹${grandTotal.toStringAsFixed(2)}",
                          style: TextStyle(
                            fontSize: titleFontSize + 2,
                            fontWeight: FontWeight.bold,
                            color: Colors.green[700],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 8),

                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                        vertical: 8,
                      ),
                      itemCount: state.items.length,
                      separatorBuilder: (context, index) =>
                          SizedBox(height: 12),
                      itemBuilder: (context, i) {
                        final item = state.items[i];
                        final itemTotal = item.product.price * item.quantity;

                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 8,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(isMobile ? 12.0 : 16.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Container(
                                    width: isSmallMobile
                                        ? 60
                                        : (isMobile ? 70 : 80),
                                    height: isSmallMobile
                                        ? 60
                                        : (isMobile ? 70 : 80),
                                    decoration: BoxDecoration(
                                      color: Colors.grey[100],
                                      border: Border.all(
                                        color: Colors.grey[200]!,
                                        width: 1,
                                      ),
                                    ),
                                    child: Image.network(
                                      item.product.imageUrl ?? "",
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                            return Center(
                                              child: Icon(
                                                Icons.shopping_bag_outlined,
                                                size: isSmallMobile ? 24 : 28,
                                                color: Colors.grey[400],
                                              ),
                                            );
                                          },
                                    ),
                                  ),
                                ),

                                SizedBox(width: isMobile ? 12 : 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.product.name,
                                        style: TextStyle(
                                          fontSize: bodyFontSize,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 6),
                                      Text(
                                        "₹${item.product.price.toStringAsFixed(2)} / unit",
                                        style: TextStyle(
                                          fontSize: smallFontSize,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "₹${itemTotal.toStringAsFixed(2)}",
                                            style: TextStyle(
                                              fontSize: bodyFontSize,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black87,
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: Colors.grey[300]!,
                                                width: 1,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                _buildQuantityButton(
                                                  context,
                                                  icon: Icons.remove,
                                                  onPressed: () {
                                                    context
                                                        .read<CartBloc>()
                                                        .add(
                                                          DecrementQuantity(
                                                            item,
                                                          ),
                                                        );
                                                  },
                                                  isMobile: isMobile,
                                                ),
                                                Container(
                                                  constraints: BoxConstraints(
                                                    minWidth: isMobile
                                                        ? 32
                                                        : 40,
                                                  ),
                                                  padding: EdgeInsets.symmetric(
                                                    horizontal: isMobile
                                                        ? 8
                                                        : 12,
                                                  ),
                                                  child: Text(
                                                    item.quantity.toString(),
                                                    textAlign: TextAlign.center,
                                                    style: TextStyle(
                                                      fontSize: bodyFontSize,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Colors.black87,
                                                    ),
                                                  ),
                                                ),
                                                _buildQuantityButton(
                                                  context,
                                                  icon: Icons.add,
                                                  onPressed: () {
                                                    context
                                                        .read<CartBloc>()
                                                        .add(
                                                          IncrementQuantity(
                                                            item,
                                                          ),
                                                        );
                                                  },
                                                  isMobile: isMobile,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                SizedBox(width: 8),
                                IconButton(
                                  icon: Icon(
                                    Icons.delete_outline,
                                    size: isMobile ? 20 : 22,
                                  ),
                                  color: Colors.red[400],
                                  onPressed: () {
                                    context.read<CartBloc>().add(
                                      RemoveFromCart(item.product),
                                    );
                                  },
                                  tooltip: "Remove item",
                                  constraints: BoxConstraints(
                                    minWidth: isMobile ? 36 : 40,
                                    minHeight: isMobile ? 36 : 40,
                                  ),
                                  padding: EdgeInsets.all(8),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 12,
                          offset: Offset(0, -2),
                        ),
                      ],
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: horizontalPadding,
                          vertical: isMobile ? 12 : 16,
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          height: isMobile ? 52 : 56,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green[600],
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => CheckoutScreen(),
                                ),
                              );
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Proceed to Checkout",
                                  style: TextStyle(
                                    fontSize: isMobile ? 16 : 17,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  "₹${grandTotal.toStringAsFixed(2)}",
                                  style: TextStyle(
                                    fontSize: isMobile ? 16 : 17,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuantityButton(
    BuildContext context, {
    required IconData icon,
    required VoidCallback onPressed,
    required bool isMobile,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: isMobile ? 32 : 36,
        height: isMobile ? 32 : 36,
        alignment: Alignment.center,
        child: Icon(icon, size: isMobile ? 18 : 20, color: Colors.green[700]),
      ),
    );
  }

  Widget _buildEmptyState(
    BuildContext context,
    bool isMobile,
    bool isTablet,
    bool isDesktop,
  ) {
    final iconSize = isMobile ? 80.0 : (isTablet ? 100.0 : 120.0);
    final titleSize = isMobile ? 20.0 : (isTablet ? 22.0 : 24.0);
    final subtitleSize = isMobile ? 14.0 : (isTablet ? 15.0 : 16.0);
    final buttonSize = isMobile ? 48.0 : 52.0;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(isMobile ? 24.0 : 32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: iconSize + 40,
              height: iconSize + 40,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shopping_cart_outlined,
                size: iconSize,
                color: Colors.grey[400],
              ),
            ),
            SizedBox(height: 24),
            Text(
              "Your cart is empty",
              style: TextStyle(
                fontSize: titleSize,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12),
            Text(
              "Add items to get started",
              style: TextStyle(fontSize: subtitleSize, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32),
            SizedBox(
              height: buttonSize,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[600],
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.shopping_bag_outlined, size: 20),
                label: Text(
                  "Start Shopping",
                  style: TextStyle(
                    fontSize: subtitleSize,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
