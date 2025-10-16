using System;
using System.Collections.Generic;

namespace Asp.net_api.Models;

public partial class Employee
{
    public int EmpId { get; set; }

    public string FullName { get; set; } = null!;

    public string? Designation { get; set; }

    public string? Department { get; set; }

    public string? Email { get; set; }

    public decimal? Salary { get; set; }
}
