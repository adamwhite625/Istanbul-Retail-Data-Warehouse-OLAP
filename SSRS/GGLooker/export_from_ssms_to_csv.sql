SELECT
    -- --- Khóa ---
    f.InvoiceNo, -- Dùng InvoiceNo (S? hóa ??n)

    -- --- S? li?u (Measures) ---
    f.Quantity AS SoLuongBan, -- Dùng Quantity (S? L??ng) làm SoLuongBan
    f.Price AS DonGia,      -- Dùng Price làm DonGia
    (f.Quantity * f.Price) AS DoanhThu, -- T? tính DoanhThu ? ?ây

    -- --- Thu?c tính (Dimensions) ---
    d_date.FullDate,
    d_date.Year,
    d_date.Quarter,
    d_date.Month,
    d_cat.Category,
    d_cust.Gender,
    d_cust.Age,
    d_mall.[ShoppingMall],
    d_pay.PaymentMethod
FROM
    dbo.FactSales AS f
JOIN
    dbo.DimDate AS d_date ON f.DateID = d_date.DateID
JOIN
    dbo.DimCategory AS d_cat ON f.CategoryID = d_cat.CategoryID
JOIN
    dbo.DimCustomer AS d_cust ON f.CustomerID = d_cust.CustomerID
JOIN
    dbo.DimMall AS d_mall ON f.MallID = d_mall.MallID
JOIN
    dbo.DimPayment AS d_pay ON f.PaymentID = d_pay.PaymentID;