import 'package:ai39b/view/model/product_model.dart';
import 'package:ai39b/viewmodel/product_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  String _query = '';

  @override
  void initState() {
    super.initState();
    // load products once the screen is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductViewModel>().getAllProducts();
    });
  }

  Future<void> _refresh() async {
    final vm = context.read<ProductViewModel>();
    if (_query.trim().isEmpty) {
      await vm.getAllProducts();
    } else {
      await vm.searchProduct(_query);
    }
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  /// Opens the add / edit dialog. Pass [existing] to edit.
  Future<void> _openForm({ProductModel? existing}) async {
    final name = TextEditingController(text: existing?.productName);
    final price = TextEditingController(text: existing?.price);
    final qty = TextEditingController(text: existing?.quantity);
    final expiry = TextEditingController(text: existing?.expiry);
    final maker = TextEditingController(text: existing?.manufacture);
    final category = TextEditingController(text: existing?.category);

    final save = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(existing == null ? 'Add product' : 'Edit product'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: name, decoration: const InputDecoration(labelText: 'Name')),
              TextField(controller: price, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Price')),
              TextField(controller: qty, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Quantity (optional)')),
              TextField(controller: expiry, decoration: const InputDecoration(labelText: 'Expiry (e.g. 2027-01-10)')),
              TextField(controller: maker, decoration: const InputDecoration(labelText: 'Manufacturer')),
              TextField(controller: category, decoration: const InputDecoration(labelText: 'Category')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Save')),
        ],
      ),
    );

    if (save == true && mounted) {
      if (name.text.trim().isEmpty || price.text.trim().isEmpty) {
        _toast('Name and price are required');
      } else {
        final model = ProductModel(
          productName: name.text.trim(),
          price: price.text.trim(),
          quantity: qty.text.trim().isEmpty ? null : qty.text.trim(),
          expiry: expiry.text.trim(),
          manufacture: maker.text.trim(),
          category: category.text.trim().isEmpty ? null : category.text.trim(),
        );
        final vm = context.read<ProductViewModel>();
        final ok = existing == null
            ? await vm.addProduct(
            DateTime.now().millisecondsSinceEpoch.toString(), model)
            : await vm.editProduct(existing.id!, model);
        if (!mounted) return;
        if (ok) {
          _toast(existing == null ? 'Product added' : 'Product updated');
          await _refresh();
        } else {
          _toast(vm.error ?? 'Something went wrong');
        }
      }
    }

    name.dispose();
    price.dispose();
    qty.dispose();
    expiry.dispose();
    maker.dispose();
    category.dispose();
  }

  Future<void> _delete(ProductModel p) async {
    final vm = context.read<ProductViewModel>();
    final ok = await vm.deleteProduct(p.id!);
    if (!mounted) return;
    if (ok) {
      _toast('Product deleted');
      await _refresh();
    } else {
      _toast(vm.error ?? 'Delete failed');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        child: const Icon(Icons.add),
      ),
      body: Consumer<ProductViewModel>(
        builder: (context, vm, _) {
          final items =
          _query.trim().isEmpty ? vm.allProducts : vm.searchResults;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search products',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (v) {
                    _query = v;
                    if (v.trim().isEmpty) {
                      setState(() {});
                    } else {
                      vm.searchProduct(v);
                    }
                  },
                ),
              ),
              if (vm.loading) const LinearProgressIndicator(),
              Expanded(
                child: items.isEmpty && !vm.loading
                    ? Center(child: Text(vm.error ?? 'No products yet'))
                    : RefreshIndicator(
                  onRefresh: _refresh,
                  child: ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, i) {
                      final p = items[i];
                      return ListTile(
                        title: Text(p.productName),
                        subtitle: Text(
                          'Rs ${p.price}'
                              '${p.quantity != null ? '  •  Qty ${p.quantity}' : ''}'
                              '${p.category != null ? '  •  ${p.category}' : ''}\n'
                              'Exp ${p.expiry}  •  ${p.manufacture}',
                        ),
                        isThreeLine: true,
                        onTap: () => _openForm(existing: p),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => _delete(p),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}