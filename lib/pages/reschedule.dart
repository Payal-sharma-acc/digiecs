import 'package:digicode/models/reschedulemodel.dart';
import 'package:digicode/workFlow/rescheduleworkflow.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Reschedule extends StatefulWidget {
  final String userId;
  final String taskId;

  const Reschedule({
    super.key,
    required this.userId,
    required this.taskId,
  });

  @override
  State<Reschedule> createState() => _RescheduleState();
}

class _RescheduleState extends State<Reschedule> {
  final TextEditingController _remarkController = TextEditingController();
  final TextEditingController _requestDate = TextEditingController();
  final TextEditingController _status = TextEditingController();
  final TextEditingController _approvalId = TextEditingController();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  Future<void> _submitRequest() async {
    if (_remarkController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a remark")),
      );
      return;
    }

    setState(() => isLoading = true);

    final model = Reschedulemodel(
      approvalId: int.tryParse(_approvalId.text) ?? 0,
       userId: widget.userId,      // Convert String → int
  taskId: int.tryParse(widget.taskId) ?? 0,    // Convert String → int
      remark: _remarkController.text,
      status: _status.text,
      requestDate: DateTime.tryParse(_requestDate.text) ?? DateTime.now(),
    );

    final workflow = Rescheduleworkflow();
    bool success = await workflow.requestTaskLimit(model);

    setState(() => isLoading = false);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Request submitted successfully")),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to submit request")),
      );
    }
  }

  Future<void> _pickDate() async {
    DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (selectedDate != null) {
      setState(() {
        _requestDate.text = DateFormat('yyyy-MM-dd').format(selectedDate);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reschedule Task"),
        backgroundColor: Colors.blue.shade100,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel("Remark:"),
            TextField(
              controller: _remarkController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Reason for reschedule",
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 15),

            // _buildLabel("Status:"),
            // TextField(
            //   controller: _status,
            //   decoration: const InputDecoration(
            //     border: OutlineInputBorder(),
            //     hintText: "Enter status",
            //   ),
            // ),
            const SizedBox(height: 15),

            _buildLabel("Request Date:"),
            TextField(
              controller: _requestDate,
              readOnly: true,
              onTap: _pickDate,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Select Request Date",
                suffixIcon: Icon(Icons.calendar_today),
              ),
            ),
            const SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade300,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                ),
                onPressed: isLoading ? null : _submitRequest,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Submit Request",
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    );
  }
}
