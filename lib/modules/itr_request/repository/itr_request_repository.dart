class ItrRequestRepository {
  Future<Map<String, List<String>>> getChecklist(String userType) async {
    // key = section title, value = list of document labels
    final common = {
      'Common': [
        'PAN Card',
        'Aadhaar Card',
        'Form 16 / 16A',
        'Bank Account Details',
        "Previous Year's ITR (optional)",
        'Tax Saving Investment Proofs',
      ]
    };

    final salaried = {
      'Salaried': [
        'Form 16 (Part A & B)',
        'Salary Slips (last 3 months)',
        'Form 26AS / AIS / TIS (optional)',
        'Rent Receipts / HRA Proof',
        'Investment Proofs (80C)',
        'Health Insurance (80D)',
        'Home Loan Interest Certificate',
        'Donation Receipts (80G)',
        'Capital Gains Statements (if any)',
      ]
    };

    final freelancer = {
      'Freelancer / Professional': [
        'Bank Statements (business accounts)',
        'Invoices / Receipts',
        'Expense Bills (rent, internet, etc.)',
        'Form 26AS / AIS',
        'GST Returns (if registered)',
        'Investment & Insurance Proofs',
        'Depreciation Proofs (if assets used)',
      ]
    };

    final business = {
      'Business / Partnership': [
        'Balance Sheet + P&L Account',
        'Bank Statements (business)',
        'Purchase & Sales Register',
        'GST Returns (GSTR-1, 3B)',
        'TDS Certificates (16A, 26Q)',
        'Fixed Asset Register',
        'Loan / EMI Details',
        'Director / Partner Details',
        "Previous Year ITR + Audit Report (if applicable)",
      ]
    };

    // Merge maps depending on type
    if (userType == 'salaried') {
      return {...common, ...salaried};
    } else if (userType == 'freelancer') {
      return {...common, ...freelancer};
    } else {
      return {...common, ...business};
    }
  }
}
