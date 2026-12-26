// Day 7 - Set 2: MongoDB 8.0 $lookup Pipelines for Loans
use("bank_loan_db");

// 1. Loans with customer details
db.loans.aggregate([
  { $lookup: { from: "customers", localField: "customerId", foreignField: "_id", as: "customer" } },
  { $unwind: "$customer" }
]);

// 2. Loans with all repayments
db.loans.aggregate([
  { $lookup: { from: "repayments", localField: "_id", foreignField: "loanId", as: "repayments" } }
]);

// 3. Loans with only the last repayment
db.loans.aggregate([
  {
    $lookup: {
      from: "repayments",
      let: { lid: "$_id" },
      pipeline: [
        { $match: { $expr: { $eq: ["$loanId", "$$lid"] } } },
        { $sort: { repaymentDate: -1 } },
        { $limit: 1 }
      ],
      as: "lastRepayment"
    }
  }
]);

