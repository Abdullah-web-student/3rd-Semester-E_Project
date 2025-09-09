<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddEmployee.aspx.cs" Inherits="Excell_On_Services.AddEmployee" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8" />
    <title>Add New Employee</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.4.0/css/all.min.css" />
    <link rel="stylesheet" href="css/style.css" />
</head>
<body>
    <form id="form1" runat="server">

         <!-- Sidebar -->
    <div class="sidebar" id="sidebar">
       <%-- <button class="sidebar-toggle" id="sidebarToggle">
            <i class="fas fa-bars"></i>
        </button>--%>
        
        <div class="sidebar-header">
            <h2><i class="fas fa-shield-alt"></i> Admin Panel</h2>
            <p>Management System</p>
        </div>
        
        <nav class="nav-menu">
            <div class="nav-item">
                <a href="Dashboard.aspx" class="nav-link">
                    <i class="fas fa-tachometer-alt"></i>
                    <span>Dashboard</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="users.html" class="nav-link">
                    <i class="fas fa-users"></i>
                    <span>Users</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="departments.html" class="nav-link">
                    <i class="fas fa-building"></i>
                    <span>Departments</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="EmployeesManagement.aspx" class="nav-link active">
                    <i class="fas fa-user-tie"></i>
                    <span>Employees</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="services.html" class="nav-link">
                    <i class="fas fa-cogs"></i>
                    <span>Services</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="clients.html" class="nav-link">
                    <i class="fas fa-handshake"></i>
                    <span>Clients</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="client-services.html" class="nav-link">
                    <i class="fas fa-tasks"></i>
                    <span>Client Services</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="payments.html" class="nav-link">
                    <i class="fas fa-credit-card"></i>
                    <span>Payments</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="reports.html" class="nav-link">
                    <i class="fas fa-chart-bar"></i>
                    <span>Reports</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="settings.html" class="nav-link">
                    <i class="fas fa-cog"></i>
                    <span>Settings</span>
                </a>
            </div>
            <div class="nav-item">
                <a href="#" class="nav-link" id="logoutBtn">
                    <i class="fas fa-sign-out-alt"></i>
                    <span>Logout</span>
                </a>
            </div>
        </nav>
    </div>

    <div class="main-content" id="mainContent">
                    <!-- Top Bar -->
        <div class="top-bar">
            <div class="page-title">
                <i class="fas fa-user-tie"></i>
                <span> Employees Management</span>
            </div>
            <div class="user-info">
                <span id="userName">Administrator</span>
                <div class="user-avatar" id="userAvatar">A</div>
            </div>
        </div>

            <div class="content-card">
                <div class="card-header-actions">
                    <h3><i class="fas fa-user-plus"></i> Add New Employee</h3>
                    <a href="EmployeesManagement.aspx" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i>Back to Employees
                    </a>
                </div>

                <div class="form">

                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">Full Name</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter full name" required></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Designation</label>
                            <asp:TextBox ID="txtDesignation" runat="server" CssClass="form-control" placeholder="Enter designation" required></asp:TextBox>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">Email</label>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Enter email address" required></asp:TextBox>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Phone</label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="Enter phone number" required></asp:TextBox>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">Department</label>
                            <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-control"></asp:DropDownList>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">Service Type</label>
                            <asp:DropDownList ID="ddlServiceType" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Select Service Type" Value="" />
                                <asp:ListItem Text="In-bound" Value="In-bound" />
                                <asp:ListItem Text="Out-bound" Value="Out-bound" />
                                <asp:ListItem Text="Tele Marketing" Value="Tele Marketing" />
                            </asp:DropDownList>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Status</label>
                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Active" Value="Active" />
                                <asp:ListItem Text="Inactive" Value="Inactive" />
                            </asp:DropDownList>
                        </div>
                    </div>


                    <div class="form-footer">
                        <asp:Button ID="btnSave" runat="server" Text="Save Employee" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                                        <asp:Label ID="lblMessage" runat="server" CssClass="form-label" ForeColor="Green" />
                    </div>

                </div>
            </div>
        </div>
    </form>
</body>
</html>
