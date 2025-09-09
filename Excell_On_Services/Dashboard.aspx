<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Excell_On_Services.Dashboard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml" lang="en">
<head runat="server">
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Dashboard - Admin Panel</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.4.0/css/all.min.css" />
    <link rel="stylesheet" href="css/style.css" />
</head>
<body>
    <form id="form1" runat="server">
        <!-- Sidebar (Do not touch) -->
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
                <a href="dashboard.html" class="nav-link active">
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
                <a href="EmployeesManagement.aspx" class="nav-link">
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


        <!-- Main Content -->
        <div class="main-content" id="mainContent">
            <!-- Top Bar -->
            <div class="top-bar">
                <div class="page-title">
                    <i class="fas fa-tachometer-alt"></i>
                    <span>Dashboard</span>
                </div>
                <div class="user-info">
                    <span id="userName">Administrator</span>
                    <div class="user-avatar" id="userAvatar">A</div>
                </div>
            </div>

            <!-- Dashboard Cards (ASP.NET Labels) -->
            <div class="dashboard-cards">
                <div class="dashboard-card">
                    <div class="card-header">
                        <div class="card-title">Total Employees</div>
                        <div class="card-icon"><i class="fas fa-user-tie"></i></div>
                    </div>
                    <div class="card-number"><asp:Label ID="Label3" runat="server" Text="0" /></div>
                    <div class="card-subtitle">Active employees in system</div>
                </div>

                <div class="dashboard-card">
                    <div class="card-header">
                        <div class="card-title">Total Clients</div>
                        <div class="card-icon"><i class="fas fa-handshake"></i></div>
                    </div>
                    <div class="card-number"><asp:Label ID="Label2" runat="server" Text="0" /></div>
                    <div class="card-subtitle">Active clients</div>
                </div>

                <div class="dashboard-card">
                    <div class="card-header">
                        <div class="card-title">Total Services</div>
                        <div class="card-icon"><i class="fas fa-cogs"></i></div>
                    </div>
                    <div class="card-number"><asp:Label ID="Label4" runat="server" Text="0" /></div>
                    <div class="card-subtitle">Available services</div>
                </div>

                <div class="dashboard-card">
                    <div class="card-header">
                        <div class="card-title">Total Departments</div>
                        <div class="card-icon"><i class="fas fa-building"></i></div>
                    </div>
                    <div class="card-number"><asp:Label ID="Label5" runat="server" Text="0" /></div>
                    <div class="card-subtitle">Active departments</div>
                </div>
            </div>

            <!-- Clients GridView -->
            <div class="content-card">
                <div class="card-header-actions">
                    <h3><i class="fas fa-users"></i> Clients</h3>
                                    <a href="reports.html" class="btn btn-primary">
                    <i class="fas fa-chart-bar"></i> View Clients
                </a>

                </div>
                <div class="table-container">
                    <asp:GridView ID="GridView1" runat="server" CssClass="table" GridLines="None" AutoGenerateColumns="true"></asp:GridView>
                </div>
            </div>

            <div class="content-card">
    <div class="card-header-actions">
        <h3><i class="fas fa-users"></i> Clients</h3>
                        <a href="reports.html" class="btn btn-primary">
        <i class="fas fa-chart-bar"></i> View Clients
    </a>

    </div>
    <div class="table-container">

<asp:GridView ID="GridView2" runat="server" CssClass="table" GridLines="None" AutoGenerateColumns="False">
    <Columns>
        <asp:BoundField DataField="ClientName" HeaderText="Client Name" />
        <asp:BoundField DataField="Amount" HeaderText="Amount" />

        <asp:TemplateField HeaderText="Payment Date">
            <ItemTemplate>
                <%# Eval("PaymentDate", "{0:dd-MM-yyyy}") %>
            </ItemTemplate>
        </asp:TemplateField>
        <asp:BoundField DataField="Status" HeaderText="Status" />


    </Columns>
</asp:GridView>

                </div>
</div>



            <!-- Error Label -->
                <asp:Label ID="Label1" runat="server" Text="" CssClass="error-label" />

                    <!-- Quick Stats -->
        <div class="content-card">
            <div class="card-header-actions">
                <h3><i class="fas fa-chart-pie"></i> Quick Statistics</h3>
            </div>
            
            <div class="form-row">
                <div class="dashboard-card">
                    <div class="card-header">
                        <div class="card-title">Active Services</div>
                        <div class="card-icon">
                            <i class="fas fa-play"></i>
                        </div>
                    </div>
                    <div class="card-number" id="activeServicesCount">0</div>
                    <div class="card-subtitle">Currently running</div>
                </div>

                <div class="dashboard-card">
                    <div class="card-header">
                        <div class="card-title">Pending Payments</div>
                        <div class="card-icon">
                            <i class="fas fa-hourglass-half"></i>
                        </div>
                    </div>
                    <%--<div class="card-number" id="pendingPaymentsCount">0</div>--%>

                    <div class="card-number"><asp:Label ID="Label6" runat="server" Text="0" /></div>


                    <div class="card-subtitle">Awaiting payment</div>
                </div>

                <div class="dashboard-card">
                    <div class="card-header">
                        <div class="card-title">Monthly Revenue</div>
                        <div class="card-icon">
                            <i class="fas fa-dollar-sign"></i>
                        </div>
                    </div>
                    <%--<div class="card-number" id="monthlyRevenue">$0</div>--%>
                                        <div class="card-number"><asp:Label ID="Label7" runat="server" Text="" /></div>
                    <div class="card-subtitle">Current month</div>
                </div>
            </div>
        </div>




        </div>
    
    
    
    </form>

    <!-- Your JS File -->
    <script src="js/main.js"></script>
</body>
</html>
