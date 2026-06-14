import 'package:flutter/material.dart';

//les props
class CardItem extends StatefulWidget {
  final String titre;
  final String description;
  final String image;
  final VoidCallback onSupprimer; 

  const CardItem({
    super.key,
    required this.titre,
    required this.description,
    required this.image,
    required this.onSupprimer,
  });

  @override
  State<CardItem> createState() => _CardItemState();
}

class _CardItemState extends State<CardItem> {
  int vote = 0;  // les states

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.image, 
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 8),
            Text(
              widget.titre,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(widget.description),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      vote++;
                    });
                  },
                  child: Text("Vote 👍 ($vote)"),
                ),
                const SizedBox(width: 80),  // ← gap entre les boutons
                ElevatedButton.icon(
                  onPressed: widget.onSupprimer,
                  icon: const Icon(Icons.delete),
                  label: const Text(
                    "Supprimer",
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

