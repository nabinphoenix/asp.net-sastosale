<%@ Page Title="User Feedback - SastoSale Admin" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeFile="FeedbackList.aspx.cs" Inherits="SastoSaleNepal.Admin.Feedback.FeedbackList" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <style>
            .feedback-message {
                max-width: 300px;
                white-space: nowrap;
                overflow: hidden;
                text-overflow: ellipsis;
            }
        </style>
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="HeaderTitle" runat="server">
        Customer Feedback
    </asp:Content>

    <asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
        <div class="admin-card">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h5 class="fw-bold mb-0 text-uppercase" style="font-size: 14px; letter-spacing: 1px;">Recent Feedback
                </h5>
            </div>

            <div class="table-responsive">
                <table class="table table-borderless table-premium align-middle mb-0">
                    <thead>
                        <tr>
                            <th class="ps-0">Date</th>
                            <th>User</th>
                            <th>Subject</th>
                            <th>Message</th>
                            <th class="text-end pe-0">Action</th>
                        </tr>
                    </thead>
                    <tbody id="skeletonBody">
                        <% for(int i=0; i<5; i++) { %>
                            <tr class="skeleton-row">
                                <td class="ps-0">
                                    <div class="skeleton-loading" style="width: 80px; height: 14px;"></div>
                                </td>
                                <td>
                                    <div class="skeleton-loading" style="width: 120px; height: 14px;"></div>
                                </td>
                                <td>
                                    <div class="skeleton-loading" style="width: 150px; height: 14px;"></div>
                                </td>
                                <td>
                                    <div class="skeleton-loading" style="width: 250px; height: 14px;"></div>
                                </td>
                                <td class="text-end pe-0">
                                    <div class="skeleton-loading ms-auto" style="width: 40px; height: 14px;"></div>
                                </td>
                            </tr>
                            <% } %>
                    </tbody>
                    <tbody id="realBody" style="display:none;">
                        <asp:Repeater ID="rptFeedback" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td class="ps-0 text-muted small">
                                        <%# Eval("SubmittedAt", "{0:MMM dd, yyyy}" ) %>
                                    </td>
                                    <td>
                                        <div class="fw-bold text-dark small text-uppercase"
                                            style="letter-spacing: 0.5px;">
                                            <%# Eval("Name") %>
                                        </div>
                                        <div class="text-muted smaller" style="font-size: 11px;">
                                            <%# Eval("Email") %>
                                        </div>
                                    </td>
                                    <td class="fw-medium small">
                                        <%# Eval("Subject") %>
                                    </td>
                                    <td class="small">
                                        <div class="feedback-message text-muted" title='<%# Eval("Message") %>'>
                                            <%# Eval("Message") %>
                                        </div>
                                    </td>
                                    <td class="text-end pe-0">
                                        <asp:LinkButton ID="btnDelete" runat="server"
                                            CssClass="btn btn-sm text-danger border-0 p-1" OnCommand="DeleteFeedback"
                                            CommandArgument='<%# Eval("FeedbackId") %>'
                                            OnClientClick="return confirm('Delete this feedback?');" title="Delete">
                                            <i class="bi bi-trash"></i>
                                        </asp:LinkButton>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                        <asp:PlaceHolder ID="phNoData" runat="server" Visible="false">
                            <tr>
                                <td colspan="5" class="text-center py-5 text-muted small italic">No feedback received
                                    yet.</td>
                            </tr>
                        </asp:PlaceHolder>
                    </tbody>
                </table>
            </div>
        </div>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                setTimeout(function () {
                    const skeleton = document.getElementById('skeletonBody');
                    const real = document.getElementById('realBody');
                    if (skeleton) skeleton.style.display = 'none';
                    if (real) real.style.display = 'table-row-group';
                }, 500);
            });
        </script>
    </asp:Content>