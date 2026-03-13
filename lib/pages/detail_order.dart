import 'package:flutter/material.dart';
import 'package:kuis21/model/listmenu.dart';

class FoodDetailPage extends StatefulWidget {
  final MenuItem food;

  const FoodDetailPage({super.key, required this.food});

  @override
  State<FoodDetailPage> createState() => _FoodDetailPageState();
}

class _FoodDetailPageState extends State<FoodDetailPage> {
  final TextEditingController _qtyController = TextEditingController();
  int _totalHarga = 0;

  @override
  void initState() {
    super.initState();
    _totalHarga = 0;
  }

  void _hitungTotal(String value) {
    setState(() {
      int qty = int.tryParse(value) ?? 0;
      _totalHarga = qty * widget.food.price;
    });
  }

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF2D8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF4E342E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Detail Pesanan",
          style: TextStyle(color: Color(0xFF4E342E), fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView( 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                image: DecorationImage(
                  image: AssetImage('assets/piring.jpeg'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(widget.food.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF4E342E))),
                      Text("Rp ${widget.food.price}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF7FB2D5))),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF2D8),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFF2C5E8A)),
                    ),
                    child: TextField(
                      controller: _qtyController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      onChanged: _hitungTotal, 
                      decoration: const InputDecoration(
                        hintText: "Jumlah Pesanan",
                        hintStyle: TextStyle(color: Color(0xFF7FB2D5), fontSize: 13, fontWeight: FontWeight.bold),
                        border: InputBorder.none,
                      ),
                      style: const TextStyle(color: Color(0xFF4E342E), fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  flex: 2,
                  child: Text(
                    "Total Harga Rp. $_totalHarga",
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4E342E), fontSize: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  if (_totalHarga > 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Berhasil memesan ${_qtyController.text} ${widget.food.name}!")),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Masukkan jumlah pesanan dulu ya!")),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF7FB2D5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: const BorderSide(color: Color(0xFF2C5E8A)),
                  ),
                ),
                child: const Text(
                  "Tambahkan ke dalam pesanan",
                  style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}