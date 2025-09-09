<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EmployeesManagement.aspx.cs" Inherits="Excell_On_Services.EmployeesManagement" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employees Management - Excell ON Services</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.4.0/css/all.min.css">
    <link rel="stylesheet" href="css/style.css">
    <style>
        <style>
.search-filters {
    display: flex;
    align-items: center;
    gap: 10px;
    flex-wrap: wrap;
}
.search-filters .form-control {
    min-width: 150px;
    max-width: 250px;
}
.search-filters .search-input {
    flex-grow: 1;
    min-width: 250px;
}
</style>

    </style>
</head>
<body>


    <form id="form1" runat="server">

        <div class="sidebar" id="sidebar">
            <%--  <button class="sidebar-toggle" id="sidebarToggle">
            <i class="fas fa-bars"></i>
        </button>--%>

            <div class="sidebar-header">
                <h2><i class="fas fa-shield-alt"></i>Admin Panel</h2>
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


        <!-- Main Content -->
        <div class="main-content" id="mainContent">
            <!-- Top Bar -->
            <div class="top-bar">
                <div class="page-title">
                    <i class="fas fa-user-tie"></i>
                    <span>Employees Management</span>
                </div>
                <div class="user-info">
                    <span id="userName">Administrator</span>
                    <div class="user-avatar" id="userAvatar">A</div>
                </div>
            </div>

            <!-- Content -->
            <div class="content-card">
                <div class="card-header-actions">
                    <h3><i class="fas fa-user-tie"></i>Employee Records</h3>

                    <%-- <button class="btn btn-primary" onclick="showAddEmployeeModal()">
                    <i class="fas fa-plus"></i> Add New Employee
                    
                </button>--%>

                    <a href="AddEmployee.aspx" class="btn btn-primary"><i class="fas fa-plus"></i>Add New Employee</a>
                </div>

                <!-- Search and Filters -->
<script type="text/javascript">
    function triggerSearch() {
        __doPostBack('<%= txtSearch.UniqueID %>', '');
    }
</script>

<div class="search-filters">
    <div class="search-input">
       <asp:TextBox ID="txtSearch"  runat="server" CssClass="form-control" AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" placeholder="Search employees..."></asp:TextBox>
</div>
<asp:DropDownList ID="ddlDepartmentFilter" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlFilters_SelectedIndexChanged"></asp:DropDownList>

<asp:DropDownList ID="ddlServiceFilter" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlFilters_SelectedIndexChanged">
    <asp:ListItem Text="All Services" Value="" />
    <asp:ListItem Text="In-bound" Value="In-bound" />
    <asp:ListItem Text="Out-bound" Value="Out-bound" />
    <asp:ListItem Text="Tele Marketing" Value="Tele Marketing" />
</asp:DropDownList>

<asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlFilters_SelectedIndexChanged">
    <asp:ListItem Text="All Status" Value="" />
    <asp:ListItem Text="Active" Value="Active" />
    <asp:ListItem Text="Inactive" Value="Inactive" />
</asp:DropDownList>
</div>




                <!-- Employees Table -->
                <div class="table-container">
                    <asp:GridView ID="GridView1" runat="server" CssClass="table" GridLines="None" AutoGenerateColumns="true"></asp:GridView>

                </div>

                <!-- Pagination -->
                <div class="pagination" id="pagination"></div>
            </div>
        </div>

        <!-- Add/Edit Employee Modal -->
        <div class="modal" id="employeeModal">
            <div class="modal-content">
                <div class="modal-header">
                    <h4 id="modalTitle">Add New Employee</h4>
                    <button class="modal-close">&times;</button>
                </div>
                <div class="modal-body">
                    <form id="employeeForm" class="ajax-form" data-table="employees" data-action="create">
                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label">Full Name</label>
                                <input type="text" name="name" class="form-control" required placeholder="Enter full name">
                            </div>
                            <div class="form-group">
                                <label class="form-label">Email</label>
                                <input type="email" name="email" class="form-control" required placeholder="Enter email address">
                            </div>
                        </div>
                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label">Phone</label>
                                <input type="tel" name="phone" class="form-control" required placeholder="Enter phone number">
                            </div>
                            <div class="form-group">
                                <label class="form-label">Hire Date</label>
                                <input type="date" name="hire_date" class="form-control" required>
                            </div>
                        </div>
                        <div class="form-row">
                            <div class="form-group">
                                <label class="form-label">Department</label>
                                <select name="department_id" class="form-control">
                                    <option value="">Select Department</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label class="form-label">Service Type</label>
                                <select name="service_type" class="form-control" required>
                                    <option value="">Select Service Type</option>
                                    <option value="Inbound">Inbound</option>
                                    <option value="Outbound">Outbound</option>
                                    <option value="Telemarketing">Telemarketing</option>
                                </select>
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="form-label">Status</label>
                            <select name="status" class="form-control" required>
                                <option value="">Select Status</option>
                                <option value="Active">Active</option>
                                <option value="Inactive">Inactive</option>
                            </select>
                        </div>
                    </form>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" onclick="window.dashboard.closeModal('employeeModal')">Cancel</button>
                    <button type="submit" form="employeeForm" class="btn btn-primary" data-original-text="Save Employee">Save Employee</button>
                </div>
            </div>
        </div>
    </form>
    <script src="js/main.js"></script>
    <%--    <script>
        class EmployeesManager {
            constructor() {
                this.currentPage = 1;
                this.pageSize = 10;
                this.searchTerm = '';
                this.filters = { department_id: '', service_type: '', status: '' };
                this.departments = [];
                this.loadDepartments();
                this.loadData();
                window.currentPageManager = this;
            }

            async loadDepartments() {
                try {
                    const response = await window.dashboard.loadTableData('departments', 1, 1000);
                    this.departments = response.data;
                    this.populateDepartmentOptions();
                } catch (error) {
                    console.error('Error loading departments:', error);
                }
            }

            populateDepartmentOptions() {
                const departmentFilter = document.getElementById('departmentFilter');
                const departmentSelect = document.querySelector('[name="department_id"]');
                
                // Clear existing options except the first one
                departmentFilter.innerHTML = '<option value="">All Departments</option>';
                departmentSelect.innerHTML = '<option value="">Select Department</option>';
                
                this.departments.forEach(dept => {
                    const option1 = document.createElement('option');
                    option1.value = dept.id;
                    option1.textContent = dept.name;
                    departmentFilter.appendChild(option1);
                    
                    const option2 = document.createElement('option');
                    option2.value = dept.id;
                    option2.textContent = dept.name;
                    departmentSelect.appendChild(option2);
                });
            }

            async loadData() {
                try {
                    const response = await window.dashboard.loadTableData('employees', this.currentPage, this.pageSize, this.searchTerm);
                    this.renderTable(response.data);
                    this.renderPagination(response.page, Math.ceil(response.total / this.pageSize));
                } catch (error) {
                    console.error('Error loading employees:', error);
                    window.dashboard.showAlert('danger', 'Failed to load employees data');
                }
            }

            renderTable(employees) {
                const columns = [
                    { key: 'name', render: (value) => `<strong>${value}</strong>` },
                    { key: 'email' },
                    { key: 'phone' },
                    { key: 'department_id', render: (value) => this.getDepartmentName(value) },
                    { key: 'service_type', render: (value) => `<span class="badge badge-info">${value}</span>` },
                    { key: 'hire_date', render: (value) => value ? new Date(value).toLocaleDateString() : '' },
                    { key: 'status', render: (value) => formatStatus(value) }
                ];

                const actions = [
                    { icon: 'edit', class: 'warning', onclick: 'editEmployee', title: 'Edit Employee' },
                    { icon: 'trash', class: 'danger', onclick: 'deleteEmployee', title: 'Delete Employee' }
                ];

                window.dashboard.renderTable(employees, columns, actions);
            }

            getDepartmentName(departmentId) {
                const department = this.departments.find(d => d.id === departmentId);
                return department ? department.name : 'Unassigned';
            }

            renderPagination(currentPage, totalPages) {
                window.dashboard.renderPagination(currentPage, totalPages, 'employeesManager.goToPage');
            }

            goToPage(page) {
                this.currentPage = page;
                this.loadData();
            }

            async searchEmployees() {
                this.searchTerm = document.getElementById('searchInput').value;
                this.currentPage = 1;
                await this.loadData();
            }

            async filterEmployees() {
                this.filters.department_id = document.getElementById('departmentFilter').value;
                this.filters.service_type = document.getElementById('serviceFilter').value;
                this.filters.status = document.getElementById('statusFilter').value;
                this.currentPage = 1;
                await this.loadData();
            }
        }

        // Global functions for employee management
        function showAddEmployeeModal() {
            document.getElementById('modalTitle').textContent = 'Add New Employee';
            document.getElementById('employeeForm').dataset.action = 'create';
            document.getElementById('employeeForm').reset();
            
            // Set default values
            document.querySelector('[name="status"]').value = 'Active';
            document.querySelector('[name="hire_date"]').value = new Date().toISOString().split('T')[0];
            
            window.dashboard.showModal('employeeModal');
        }

        async function editEmployee(employeeId) {
            try {
                const employee = await window.dashboard.getRecord('employees', employeeId);
                
                document.getElementById('modalTitle').textContent = 'Edit Employee';
                const form = document.getElementById('employeeForm');
                form.dataset.action = 'update';
                form.dataset.recordId = employeeId;
                
                // Populate form fields
                form.elements.name.value = employee.name || '';
                form.elements.email.value = employee.email || '';
                form.elements.phone.value = employee.phone || '';
                form.elements.department_id.value = employee.department_id || '';
                form.elements.service_type.value = employee.service_type || '';
                form.elements.status.value = employee.status || '';
                
                // Format date for input
                if (employee.hire_date) {
                    const date = new Date(employee.hire_date);
                    form.elements.hire_date.value = date.toISOString().split('T')[0];
                }
                
                window.dashboard.showModal('employeeModal');
            } catch (error) {
                window.dashboard.showAlert('danger', 'Failed to load employee data');
            }
        }

        async function deleteEmployee(employeeId) {
            if (confirmDelete('Are you sure you want to delete this employee? This action cannot be undone.')) {
                try {
                    await window.dashboard.deleteRecord('employees', employeeId);
                    window.dashboard.showAlert('success', 'Employee deleted successfully!');
                    employeesManager.loadData();
                } catch (error) {
                    window.dashboard.showAlert('danger', 'Failed to delete employee');
                }
            }
        }

        // Initialize employees manager when DOM is loaded
        let employeesManager;
        document.addEventListener('DOMContentLoaded', () => {
            employeesManager = new EmployeesManager();
        });

        // Make search and filter functions available globally
        function searchEmployees() {
            employeesManager.searchEmployees();
        }

        function filterEmployees() {
            employeesManager.filterEmployees();
        }
    </script>--%>
</body>
</html>
