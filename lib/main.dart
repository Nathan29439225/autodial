import 'package:flutter/material.dart';

void main() => runApp(AutodialApp());

// ===== MODELS =====
class Plan {
  String name; int price; String validity; String category; String ussd; List<String> steps;
  Plan(this.name, this.price, this.validity, this.category, this.ussd, this.steps);
}
class Client {
  String name; String phone; int total; int debt; bool blacklisted;
  Client(this.name, this.phone, this.total, this.debt, this.blacklisted);
}
class Tx {
  String title; String phone; String time; int amount; String status;
  Tx(this.title, this.phone, this.time, this.amount, this.status);
}

class AutodialApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, theme: ThemeData(primaryColor: Color(0xFF0B4D2E)), home: MainScreen());
  }
}

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;
  double balance = 12450.0;
  double todaySales = 3200;
  double commissionToday = 340;
  double dailyGoal = 500;

  List<Plan> plans = [
    Plan("1.5GB @ 95", 95, "24HRS", "Data", "*544#", ["Reply 1 - Buy Bundle","Reply 2 - For Another Number","Reply {PHONE} - Customer Number","Reply 1 - Confirm"]),
    Plan("1GB @ 55", 55, "Till Midnight", "Data", "*544#", ["Reply 1","Reply 2","Reply {PHONE}","Reply 1"]),
    Plan("750MBS @ 49", 49, "24HRS", "Data", "*544#", ["Reply 1","Reply 2","Reply {PHONE}","Reply 1"]),
    Plan("2GB @ 38", 38, "1HR", "Data", "*544#", ["Reply 1","Reply 2","Reply {PHONE}","Reply 1"]),
    Plan("250MBS @ 20", 20, "24HRS", "Data", "*544#", ["Reply 1","Reply 2","Reply {PHONE}","Reply 1"]),
  ];

  List<Client> clients = [
    Client("Mary Wanjiru", "0701 234 567", 1250, 95, false),
    Client("John Kamau", "0722 345 678", 0, 0, false),
  ];

  List<Tx> txs = [
    Tx("1.5GB @ 95", "0701 234 567", "Today, 10:32 AM", 95, "Success"),
    Tx("1GB @ 55", "0722 111 222", "Today, 09:15 AM", 55, "Verified"),
    Tx("2GB @ 38", "0733 333 444", "Today, 08:00 AM", 38, "Failed"),
  ];

  // Send Bundle state
  TextEditingController phoneCtrl = TextEditingController(text: "+254 712 345678");
  String selectedPlan = "1.5GB @ 95";
  String selectedSim = "SIM 1";
  TextEditingController bulkCtrl = TextEditingController(text: "Special Offer: Flat 20% OFF on all bundles today! Thank you - KREDOMALL ENTERPRISES");
  bool dailyReminder = true; bool eveningReminder = true;
  bool smsFromAnother = true; bool bulkFromAnother = true; bool agentSms = true;
  bool bgOperation = true; bool autoRestartReboot = true; bool autoRestartKilled = true;

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [homePage(), offersPage(), clientsPage(), transactionsPage(), morePage()];
    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(currentIndex: _index, type: BottomNavigationBarType.fixed, selectedItemColor: Colors.green[800], onTap: (i) => setState(() => _index = i), items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: "Offers"),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: "Clients"),
        BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: "Transactions"),
        BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: "More"),
      ]),
    );
  }

  // ===== 1. HOME / DASHBOARD =====
  Widget homePage() {
    return Scaffold(backgroundColor: Color(0xFF0B4D2E),
      appBar: AppBar(backgroundColor: Color(0xFF0B4D2E), elevation: 0, title: Text("AUTODIAL", style: TextStyle(fontWeight: FontWeight.bold)), actions: [Icon(Icons.notifications), SizedBox(width: 12), CircleAvatar(child: Icon(Icons.person))]),
      body: SingleChildScrollView(child: Column(children: [
        Container(margin: EdgeInsets.all(16), padding: EdgeInsets.all(20), decoration: BoxDecoration(color: Color(0xFFC5E8C5), borderRadius: BorderRadius.circular(16)), child: Column(children: [Text("Available Balance"), Text("KES ${balance.toStringAsFixed(2)}", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)), Text("Updated just now • Today, 12 Oct 2024")])),
        Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Row(children: [Expanded(child: _stat("Today's Sales", "KES ${todaySales.toInt()}", "+12% vs yesterday")), SizedBox(width: 10), Expanded(child: _stat("Commission", "KES ${commissionToday.toInt()}", "+8% vs yesterday"))])),
        SizedBox(height: 12),
        Container(margin: EdgeInsets.symmetric(horizontal: 16), padding: EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Daily Goal\nKES 2,400 of KES 4,000", style: TextStyle(fontWeight: FontWeight.bold)), Text("60%", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20))]),
          SizedBox(height: 10), LinearProgressIndicator(value: 0.6, color: Colors.green),
          SizedBox(height: 16), Text("Quick Actions", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), SizedBox(height: 10),
          Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [_quick(Icons.wifi, "Airtime", () => _openSend()), _quick(Icons.bar_chart, "Bundles", () => _openSend()), _quick(Icons.message, "SMS", () => setState(() => _index = 4))]),
          SizedBox(height: 12),
          Row(children: [Expanded(child: ElevatedButton(onPressed: () => _openSend(), child: Text("SEND BUNDLE"))), SizedBox(width: 10), Expanded(child: OutlinedButton(onPressed: () => setState(() => _index = 1), child: Text("MANAGE OFFERS")))]),
        ])),
        SizedBox(height: 12),
        Container(margin: EdgeInsets.symmetric(horizontal: 16), padding: EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Recent Transactions", style: TextStyle(fontWeight: FontWeight.bold)), ...txs.take(2).map((t) => ListTile(title: Text(t.title), subtitle: Text("${t.phone} • ${t.time}"), trailing: Text(t.status))).toList()])),
        SizedBox(height: 20),
      ])),
    );
  }
  Widget _stat(String t, String v, String s) => Container(padding: EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)), child: Column(children: [Text(t), Text(v, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), Text(s, style: TextStyle(color: Colors.green))]));
  Widget _quick(IconData ic, String l, VoidCallback f) => GestureDetector(onTap: f, child: Column(children: [Container(padding: EdgeInsets.all(16), decoration: BoxDecoration(color: Color(0xFFC5E8C5), borderRadius: BorderRadius.circular(12)), child: Icon(ic, color: Colors.green[800], size: 28)), SizedBox(height: 6), Text(l)]));

  void _openSend() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(appBar: AppBar(backgroundColor: Color(0xFF0B4D2E), title: Text("Send Bundle")), body: sendBundleBody())));
  }

  Widget sendBundleBody() {
    return SingleChildScrollView(padding: EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text("Customer Phone Number", style: TextStyle(fontWeight: FontWeight.bold)),
      SizedBox(height: 8),
      TextField(controller: phoneCtrl, decoration: InputDecoration(prefixIcon: Icon(Icons.phone), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), hintText: "+254...")),
      SizedBox(height: 20), Text("Select Offer", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), SizedBox(height: 10),
      ...plans.map((p) => GestureDetector(onTap: () => setState(() => selectedPlan = p.name), child: Container(margin: EdgeInsets.only(bottom: 10), padding: EdgeInsets.all(14), decoration: BoxDecoration(border: Border.all(color: selectedPlan == p.name ? Colors.green : Colors.grey.shade300, width: 2), borderRadius: BorderRadius.circular(12)), child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(p.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), Text("Valid for ${p.validity} • USSD: ${p.ussd}")])), Radio(value: p.name, groupValue: selectedPlan, onChanged: (v) => setState(() => selectedPlan = v.toString()))])))).toList(),
      SizedBox(height: 10), Text("SIM Selection", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), SizedBox(height: 10),
      Row(children: [Expanded(child: _sim("SIM 1", "Primary")), SizedBox(width: 10), Expanded(child: _sim("SIM 2", "Secondary"))]),
      SizedBox(height: 20),
      SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700], padding: EdgeInsets.symmetric(vertical: 16)), onPressed: _doSend, child: Text("Send Bundle", style: TextStyle(fontSize: 18)))),
      SizedBox(height: 10), Text("ⓘ Charges will be deducted from Available Balance"),
    ]));
  }
  Widget _sim(String s, String l) {
    bool sel = selectedSim == s;
    return GestureDetector(onTap: () => setState(() => selectedSim = s), child: Container(padding: EdgeInsets.all(14), decoration: BoxDecoration(border: Border.all(color: sel ? Colors.green : Colors.grey.shade300, width: 2), borderRadius: BorderRadius.circular(12)), child: Row(children: [Icon(Icons.sim_card, color: Colors.green), SizedBox(width: 8), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(s, style: TextStyle(fontWeight: FontWeight.bold)), Text(l)])])));
  }
  void _doSend() {
    Plan p = plans.firstWhere((e) => e.name == selectedPlan);
    setState(() { balance -= p.price; todaySales += p.price; commissionToday += p.price * 0.15; txs.insert(0, Tx(p.name, phoneCtrl.text, "Just now", p.price, "Success")); });
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Bundle ${p.name} imetumwa kwa ${phoneCtrl.text} via $selectedSim - USSD ${p.ussd} - Steps: ${p.steps.length}")));
    setState(() => _index = 3);
  }

  // ===== 2. MANAGE OFFERS =====
  Widget offersPage() {
    return Scaffold(appBar: AppBar(backgroundColor: Color(0xFF0B4D2E), title: Text("Manage Offers")), body: ListView(children: [
      Padding(padding: EdgeInsets.all(16), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("Active Offers", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), Container(padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(20)), child: Text("${plans.length} Offers", style: TextStyle(color: Colors.white)))])),
      ...plans.map((p) => Card(margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6), child: ListTile(title: Text(p.name, style: TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("${p.validity} • ${p.category} • USSD ${p.ussd} • ${p.steps.length} Steps"), trailing: Row(mainAxisSize: MainAxisSize.min, children: [IconButton(icon: Icon(Icons.code, color: Colors.blue), onPressed: () => _openUssd(p)), IconButton(icon: Icon(Icons.edit, color: Colors.green), onPressed: () => _editPlan(p)), IconButton(icon: Icon(Icons.delete, color: Colors.red), onPressed: () => setState(() => plans.remove(p)))])))).toList(),
      Padding(padding: EdgeInsets.all(16), child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700], padding: EdgeInsets.symmetric(vertical: 16)), onPressed: _addPlan, child: Text("+ Add New Plan"))),
      Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Text("Add New Plan Form: Offer Name, Price KES, Validity, Category (Data / Minutes / SMS), USSD Code - tumia Edit kuweka hizi.", style: TextStyle(color: Colors.grey))),
    ]));
  }
  void _addPlan() { setState(() { plans.add(Plan("New Plan @ 50", 50, "24HRS", "Data", "*544#", ["Reply 1","Reply 2","Reply {PHONE}","Reply 1"])); }); }
  void _editPlan(Plan p) {
    TextEditingController priceC = TextEditingController(text: p.price.toString());
    TextEditingController ussdC = TextEditingController(text: p.ussd);
    TextEditingController validC = TextEditingController(text: p.validity);
    showDialog(context: context, builder: (c) => AlertDialog(title: Text("Edit ${p.name}"), content: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: priceC, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: "Price KES")), TextField(controller: ussdC, decoration: InputDecoration(labelText: "USSD Code e.g *544#")), TextField(controller: validC, decoration: InputDecoration(labelText: "Validity e.g 24HRS"))]), actions: [TextButton(onPressed: () => Navigator.pop(c), child: Text("Cancel")), ElevatedButton(onPressed: () { setState(() { p.price = int.tryParse(priceC.text) ?? p.price; p.ussd = ussdC.text; p.validity = validC.text; }); Navigator.pop(c); }, child: Text("Save"))]));
  }

  // ===== 3. CLIENTS =====
  Widget clientsPage() {
    return Scaffold(appBar: AppBar(backgroundColor: Color(0xFF0B4D2E), title: Text("Clients")), body: Column(children: [
      Padding(padding: EdgeInsets.all(12), child: TextField(decoration: InputDecoration(prefixIcon: Icon(Icons.search), hintText: "Search clients by name or phone", border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))))),
      Expanded(child: ListView.builder(itemCount: clients.length, itemBuilder: (c, i) {
        var cl = clients[i];
        return Card(margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6), child: ListTile(leading: CircleAvatar(child: Text(cl.name[0])), title: Text(cl.name, style: TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("${cl.phone} • Total Bought: KES ${cl.total}"), trailing: Column(children: [Text(cl.debt > 0 ? "Debt KES ${cl.debt} ❗" : "Debt KES 0 ✅", style: TextStyle(color: cl.debt > 0 ? Colors.red : Colors.green, fontWeight: FontWeight.bold)), SizedBox(height: 4), Row(mainAxisSize: MainAxisSize.min, children: [if (cl.debt > 0) ElevatedButton(onPressed: () => setState(() => cl.debt = 0), child: Text("Pay Debt", style: TextStyle(fontSize: 11))), if (cl.debt == 0) OutlinedButton(onPressed: () => setState(() => cl.blacklisted = !cl.blacklisted), child: Text(cl.blacklisted ? "Unblock" : "Blacklist", style: TextStyle(fontSize: 11)))])])));
      })),
    ]));
  }

  // ===== 4. TRANSACTIONS =====
  Widget transactionsPage() {
    return Scaffold(appBar: AppBar(backgroundColor: Color(0xFF0B4D2E), title: Text("Transactions")), body: Column(children: [
      Padding(padding: EdgeInsets.all(12), child: Row(children: [Chip(label: Text("All"), backgroundColor: Colors.green[800], labelStyle: TextStyle(color: Colors.white)), SizedBox(width: 8), Chip(label: Text("Today")), SizedBox(width: 8), Chip(label: Text("This Week"))])),
      Expanded(child: ListView.builder(itemCount: txs.length, itemBuilder: (c, i) {
        var t = txs[i]; Color col = t.status == "Success" ? Colors.green : t.status == "Failed" ? Colors.red : Colors.blue;
        return ListTile(leading: CircleAvatar(backgroundColor: col, child: Icon(t.status == "Success" ? Icons.check : t.status == "Failed" ? Icons.priority_high : Icons.verified, color: Colors.white)), title: Text(t.title, style: TextStyle(fontWeight: FontWeight.bold)), subtitle: Text("${t.phone} • ${t.time} ${t.status == 'Failed' ? '• Insufficient balance' : ''}"), trailing: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Container(padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: col.withOpacity(0.15), borderRadius: BorderRadius.circular(10)), child: Text(t.status, style: TextStyle(color: col))), Text("-KES ${t.amount}"), if (t.status == "Failed") TextButton(onPressed: () => setState(() => t.status = "Success"), child: Text("Retry"))]));
      })),
    ]));
  }

  // ===== 5. MORE - Bulk SMS, Connect, Reports, USSD, Service =====
  Widget morePage() {
    return Scaffold(appBar: AppBar(backgroundColor: Color(0xFF0B4D2E), title: Text("More")), body: ListView(children: [
      _moreTile(Icons.message, "Bulk SMS & Scheduled Offers", "Send to 48 clients, 160/500 chars", () => _openBulk()),
      _moreTile(Icons.link, "CONNECT - Link Multiple Phones", "3 Phones, QR Pairing KREDO-4821", () => _openConnect()),
      _moreTile(Icons.bar_chart, "Reports - Commission & Daily Goals", "Today KES 340 / Goal KES 500 - 68%", () => _openReports()),
      _moreTile(Icons.code, "USSD Steps Editor", "1.5GB @95 - *544# - 4 Steps", () => _openUssd(plans[0])),
      _moreTile(Icons.settings, "Background Service", "Service Running - Jobs 12", () => _openService()),
      _moreTile(Icons.person, "Profile", "Owner - KREDOMALL ENTERPRISES", () {}),
    ]));
  }
  Widget _moreTile(IconData ic, String t, String s, VoidCallback f) => Card(margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6), child: ListTile(leading: CircleAvatar(child: Icon(ic)), title: Text(t, style: TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(s), trailing: Icon(Icons.arrow_forward_ios, size: 16), onTap: f));

  void _openBulk() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(appBar: AppBar(backgroundColor: Color(0xFF0B4D2E), title: Text("Bulk SMS")), body: SingleChildScrollView(padding: EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text("Bulk SMS", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), Text("Send bulk messages to all your clients"),
      SizedBox(height: 12), TextField(controller: bulkCtrl, maxLines: 5, decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
      SizedBox(height: 8), Text("160/500 characters • Recipients: 48 clients • Contacts synced • All verified ✅"),
      SizedBox(height: 12), SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.green[700], padding: EdgeInsets.symmetric(vertical: 16)), onPressed: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Bulk SMS imetumwa kwa 48 clients"))), child: Text("Send to All"))),
      SizedBox(height: 16), Text("Schedule for Later", style: TextStyle(fontWeight: FontWeight.bold)), ListTile(title: Text("Date 15 Oct 2024"), trailing: Text("Time 08:00 AM")),
      SizedBox(height: 12), Text("Timer Automation", style: TextStyle(fontWeight: FontWeight.bold)),
      SwitchListTile(title: Text("Daily 8AM Offer Reminder"), value: dailyReminder, onChanged: (v) => setState(() => dailyReminder = v)),
      SwitchListTile(title: Text("Evening 6PM Till Midnight Reminder"), value: eveningReminder, onChanged: (v) => setState(() => eveningReminder = v)),
    ])))));
  }

  void _openConnect() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(appBar: AppBar(backgroundColor: Color(0xFF0B4D2E), title: Text("CONNECT")), body: ListView(padding: EdgeInsets.all(16), children: [
      Text("Scan to Pair", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), SizedBox(height: 10),
      Container(height: 180, decoration: BoxDecoration(border: Border.all(), borderRadius: BorderRadius.circular(12)), child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.qr_code, size: 80), Text("KREDO-4821", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), Text("Scan to Link")]))),
      SizedBox(height: 12), Text("Linked Phones", style: TextStyle(fontWeight: FontWeight.bold)),
      ListTile(title: Text("Phone 1 Main - 0705665685 Owner"), trailing: Text("Connected", style: TextStyle(color: Colors.green))),
      ListTile(title: Text("Phone 2 Agent - 0722 111 222"), trailing: Text("Connected", style: TextStyle(color: Colors.green))),
      ListTile(title: Text("Phone 3 Agent - 0733 333 444"), trailing: Text("Offline / Pending", style: TextStyle(color: Colors.orange))),
      SwitchListTile(title: Text("Send SMS From Another Phone"), value: smsFromAnother, onChanged: (v) => setState(() => smsFromAnother = v)),
      SwitchListTile(title: Text("Send Bulk SMS From Another Phone"), value: bulkFromAnother, onChanged: (v) => setState(() => bulkFromAnother = v)),
      SwitchListTile(title: Text("Agent Controls Through SMS"), value: agentSms, onChanged: (v) => setState(() => agentSms = v)),
      Padding(padding: EdgeInsets.all(8), child: Text("Example: SEND 1.5GB @95 TO 0701234567", style: TextStyle(fontStyle: FontStyle.italic))),
      ElevatedButton(onPressed: () {}, child: Text("SAVE CHANGES")),
    ]))));
  }

  void _openReports() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(appBar: AppBar(backgroundColor: Color(0xFF0B4D2E), title: Text("Reports")), body: Padding(padding: EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text("Today's Commission", style: TextStyle(fontSize: 18)), Text("KES ${commissionToday.toInt()}", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
      SizedBox(height: 10), Text("Daily Goal KES ${dailyGoal.toInt()} - 68% • KES ${commissionToday.toInt()} of KES ${dailyGoal.toInt()}"), LinearProgressIndicator(value: 0.68, color: Colors.green),
      SizedBox(height: 16), Text("Weekly Commission KES 2,150 - +12% from last week", style: TextStyle(fontWeight: FontWeight.bold)),
      SizedBox(height: 16), Text("Transactions", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ...txs.map((t) => ListTile(title: Text(t.title), subtitle: Text("${t.phone} • ${t.time}"), trailing: Text(t.status))).toList(),
    ])))));
  }

  void _openUssd(Plan p) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(appBar: AppBar(backgroundColor: Color(0xFF0B4D2E), title: Text("USSD Steps - ${p.name}")), body: Padding(padding: EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text("USSD Code: ${p.ussd} - Network: Safaricom", style: TextStyle(fontWeight: FontWeight.bold)),
      SizedBox(height: 12), Text("STEPS LIST - Drag to reorder", style: TextStyle(fontWeight: FontWeight.bold)),
      ...p.steps.asMap().entries.map((e) => Card(child: ListTile(leading: CircleAvatar(child: Text("${e.key+1}")), title: Text(e.value)))).toList(),
      SizedBox(height: 12), Text("SAFETY: Wrong Menu Keywords - Invalid, Wrong, Try Again"),
      SwitchListTile(title: Text("STOP ON"), value: true, onChanged: (_) {}),
      SwitchListTile(title: Text("CANCEL ON"), value: true, onChanged: (_) {}),
      SizedBox(height: 12), Row(children: [Expanded(child: OutlinedButton(onPressed: () {}, child: Text("Test Steps"))), SizedBox(width: 10), Expanded(child: ElevatedButton(onPressed: () => Navigator.pop(context), child: Text("Save Steps")))]),
    ])))));
  }

  void _openService() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => Scaffold(appBar: AppBar(backgroundColor: Color(0xFF0B4D2E), title: Text("Background Service")), body: ListView(padding: EdgeInsets.all(16), children: [
      Container(padding: EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.green[100], borderRadius: BorderRadius.circular(12)), child: Column(children: [Text("Service Running", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)), Text("Last Restart Today 06:00 AM • Jobs Processed 12")])),
      SizedBox(height: 12), Text("SETTINGS", style: TextStyle(fontWeight: FontWeight.bold)),
      SwitchListTile(title: Text("Background Operation"), value: bgOperation, onChanged: (v) => setState(() => bgOperation = v)),
      SwitchListTile(title: Text("Auto-Restart After Reboot"), value: autoRestartReboot, onChanged: (v) => setState(() => autoRestartReboot = v)),
      SwitchListTile(title: Text("Auto-Restart After App Killed"), value: autoRestartKilled, onChanged: (v) => setState(() => autoRestartKilled = v)),
      SwitchListTile(title: Text("Battery Optimization Ignore"), value: true, onChanged: (_) {}),
      SizedBox(height: 12), Text("PERMISSIONS", style: TextStyle(fontWeight: FontWeight.bold)),
      ListTile(title: Text("Ignore Battery Optimization"), trailing: Text("Allow")),
      ListTile(title: Text("Accessibility Service"), trailing: Text("Enabled ✅")),
      ListTile(title: Text("Notification Permission"), trailing: Text("Enabled ✅")),
      Padding(padding: EdgeInsets.all(8), child: Text("⚠️ Keep AUTODIAL running to deliver offers 24/7", style: TextStyle(color: Colors.orange))),
    ]))));
  }
}
