import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/supplies.dart';
import '../models/cart_item.dart';
import '../theme/app_theme.dart';
import 'cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final List<CartItem> _cartItems = [];
  
  final List<Supply> supplies = [
    Supply(id: 1, name: 'Bond Paper', quantity: 100, price: 1),
    Supply(id: 2, name: 'Eraser', quantity: 50, price: 5),
    Supply(id: 3, name: 'Pen', quantity: 75, price: 10),
    Supply(id: 4, name: 'Pencil', quantity: 60, price: 7),
    Supply(id: 5, name: 'Scantron', quantity: 30, price: 20)
  ];

  int get _totalCartItems => _cartItems.fold(0, (sum, item) => sum + item.quantity);
  
  double get _totalCartPrice => _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header Section
            Container(
              height: 120,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.surface, AppColors.surfaceVariant],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.store,
                    color: AppColors.primary,
                    size: 50,
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'School Supply Station',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Tap to select your supplies',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      _navigateToCart();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: .1),
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: AppColors.primary, width: 2),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.shopping_cart, color: AppColors.primary, size: 24),
                          SizedBox(width: 8),
                          Text(
                            'Cart ($_totalCartItems)',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Products Grid
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Scrollbar(
                  controller: _scrollController,
                  thumbVisibility: true,
                  interactive: true,
                  thickness: 12,
                  radius: const Radius.circular(6),
                  child: GridView.builder(
                    controller: _scrollController,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 0.9,
                    ),
                    itemCount: supplies.length,
                    itemBuilder: (context, index) {
                      final supply = supplies[index];
                      return _buildSupplyCard(supply);
                    },
                  ),
                ),
              ),
            ),
            
            // Bottom Action Bar
            Container(
              height: 100,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _cartItems.isNotEmpty ? _navigateToCart : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.background,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        'CHECKOUT',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: IconButton(
                      onPressed: _cartItems.isNotEmpty ? _showClearCartDialog : null,
                      icon: Icon(
                        Icons.clear_all,
                        color: AppColors.textPrimary,
                        size: 30,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSupplyCard(Supply supply) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        _showQuantitySelector(supply);
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.surface, AppColors.surfaceVariant],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Product Icon
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: .2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(
                  _getSupplyIcon(supply.name),
                  size: 30,
                  color: AppColors.primary,
                ),
              ),
              
              const SizedBox(height: 12),
              
              // Product Name
              Text(
                supply.name,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              
              const SizedBox(height: 8),
              
              // Price
              Text(
                '₱${supply.price.toStringAsFixed(2)}',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: 6),
              
              // Stock
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: supply.quantity > 10 
                      ? AppColors.success.withValues(alpha: 0.2)
                      : AppColors.warning.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '${supply.quantity} left',
                  style: TextStyle(
                    color: supply.quantity > 10 ? AppColors.success : AppColors.warning,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getSupplyIcon(String name) {
    switch (name.toLowerCase()) {
      case 'bond paper':
        return Icons.description;
      case 'eraser':
        return Icons.cleaning_services;
      case 'pen':
        return Icons.edit;
      case 'pencil':
        return Icons.create;
      case 'scantron':
        return Icons.ballot;
      case 'notebook':
        return Icons.book;
      case 'ruler':
        return Icons.straighten;
      case 'highlighter':
        return Icons.highlight;
      case 'calculator':
        return Icons.calculate;
      case 'stapler':
        return Icons.construction;
      case 'paper clips':
        return Icons.attach_file;
      case 'glue stick':
        return Icons.format_color_fill;
      case 'scissors':
        return Icons.content_cut;
      case 'folder':
        return Icons.folder;
      case 'binder':
        return Icons.folder_open;
      default:
        return Icons.inventory;
    }
  }

  void _showQuantitySelector(Supply supply) {
    int selectedQuantity = 1;
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                padding: const EdgeInsets.all(24),
                width: 400,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Product Info
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: .2),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Icon(
                        _getSupplyIcon(supply.name),
                        size: 40,
                        color: AppColors.primary,
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    Text(
                      supply.name,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    
                    const SizedBox(height: 8),
                    
                    Text(
                      '₱${supply.price.toStringAsFixed(2)} each',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 16,
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Quantity Selector
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Decrease Button
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceVariant,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.textDisabled,
                            ),
                          ),
                          child: IconButton(
                            onPressed: selectedQuantity > 1
                                ? () {
                                    setDialogState(() {
                                      selectedQuantity--;
                                    });
                                    HapticFeedback.lightImpact();
                                  }
                                : null,
                            icon: Icon(
                              Icons.remove,
                              color: selectedQuantity > 1 ? AppColors.textPrimary : AppColors.textDisabled,
                              size: 24,
                            ),
                          ),
                        ),
                        
                        const SizedBox(width: 24),
                        
                        // Quantity Display
                        Container(
                          width: 80,
                          height: 50,
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.surfaceVariant,
                              width: 1,
                            ),
                          ),
                          child: Center(
                            child: Text(
                              '$selectedQuantity',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        
                        const SizedBox(width: 24),
                        
                        // Increase Button
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.primary,
                            ),
                          ),
                          child: IconButton(
                            onPressed: selectedQuantity < supply.quantity
                                ? () {
                                    setDialogState(() {
                                      selectedQuantity++;
                                    });
                                    HapticFeedback.lightImpact();
                                  }
                                : null,
                            icon: Icon(
                              Icons.add,
                              color: AppColors.textOnPrimary,
                              size: 24,
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 16),
                    
                    Text(
                      'Available: ${supply.quantity}',
                      style: TextStyle(
                        color: supply.quantity > 10 ? Colors.green : Colors.orange,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Total Price
                    Text(
                      'Total: ₱${(supply.price * selectedQuantity).toStringAsFixed(2)}',
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Action Buttons
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.secondary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: const BorderSide(
                                  color: AppColors.textOnPrimary,
                                  width: 1,
                                ),
                              ),
                            ),
                            child: const Text(
                              'Cancel',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        
                        const SizedBox(width: 16),
                        
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              _addToCart(supply, selectedQuantity);
                              Navigator.of(context).pop();
                              HapticFeedback.mediumImpact();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.surfaceVariant,
                              foregroundColor: AppColors.primary,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Add to Cart',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _addToCart(Supply supply, int quantity) {
    setState(() {
      // Check if item already exists in cart
      final existingIndex = _cartItems.indexWhere((item) => item.supplyId == supply.id);
      
      if (existingIndex != -1) {
        // Update existing item quantity
        _cartItems[existingIndex].quantity += quantity;
      } else {
        // Add new item to cart
        _cartItems.add(CartItem(
          supplyId: supply.id,
          name: supply.name,
          price: supply.price.toDouble(),
          quantity: quantity,
        ));
      }
    });
  }

  void _showClearCartDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            padding: const EdgeInsets.all(24),
            width: 350,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.warning,
                  color: AppColors.error,
                  size: 60,
                ),
                
                const SizedBox(height: 16),
                
                Text(
                  'Clear Cart?',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                const SizedBox(height: 8),
                
                Text(
                  'This will remove all $_totalCartItems item${_totalCartItems > 1 ? 's' : ''} from your cart.',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 24),
                
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF16213E),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: const BorderSide(
                              color: Color(0xFF00D4FF),
                              width: 1,
                            ),
                          ),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(width: 16),
                    
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          _clearCart();
                          Navigator.of(context).pop();
                          HapticFeedback.mediumImpact();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE94560),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Clear',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _clearCart() {
    setState(() {
      _cartItems.clear();
    });
  }

  void _navigateToCart() async {
    HapticFeedback.lightImpact();
    final updatedCartItems = await Navigator.push<List<CartItem>>(
      context,
      MaterialPageRoute(
        builder: (context) => CartScreen(
          cartItems: _cartItems,
          onCartUpdated: (updatedItems) {
            setState(() {
              _cartItems.clear();
              _cartItems.addAll(updatedItems);
            });
          },
        ),
      ),
    );
    
    if (updatedCartItems != null) {
      setState(() {
        _cartItems.clear();
        _cartItems.addAll(updatedCartItems);
      });
    }
  }
}
