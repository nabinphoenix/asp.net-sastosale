<%@ Page Title="Quality Oversight - SastoSale Admin" Language="C#" MasterPageFile="~/MasterPages/AdminMasterPage.Master"
    AutoEventWireup="true" CodeBehind="Reviews.aspx.cs" Inherits="SastoSaleNepal.Admin.Feedback.Reviews" %>

    <asp:Content ID="Content1" ContentPlaceHolderID="HeaderTitle" runat="server">
        Customer Reviews
    </asp:Content>

    <asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
        <div class="admin-card">
            <h5 class="fw-bold mb-4 text-uppercase" style="font-size: 14px; letter-spacing: 1px;">Product Experience
                Oversight</h5>

            <div id="skeletonReviews">
                <% for(int i=0; i<3; i++) { %>
                    <div class="p-4 border mb-3">
                        <div class="d-flex align-items-center gap-3 mb-3">
                            <div class="skeleton-loading rounded-circle" style="width: 45px; height: 45px;"></div>
                            <div>
                                <div class="skeleton-loading mb-1" style="width: 120px; height: 14px;"></div>
                                <div class="skeleton-loading" style="width: 80px; height: 10px;"></div>
                            </div>
                        </div>
                        <div class="skeleton-loading mb-2" style="width: 100%; height: 60px;"></div>
                    </div>
                    <% } %>
            </div>

            <div id="realReviews" style="display:none;">
                <asp:Repeater ID="rptReviews" runat="server">
                    <ItemTemplate>
                        <div class="border p-4 mb-4 transition-all hover-soft-bg">
                            <div class="d-flex justify-content-between align-items-start mb-3">
                                <div class="d-flex align-items-center gap-3">
                                    <div class="rounded-circle overflow-hidden border"
                                        style="width: 45px; height: 45px;">
                                        <img src='<%# ResolveUrl(Eval("ProfileImage").ToString()) %>'
                                            class="w-100 h-100 object-fit-cover" />
                                    </div>
                                    <div>
                                        <h6 class="fw-bold mb-0 text-uppercase small" style="letter-spacing: 0.5px;">
                                            <%# Eval("FullName") %>
                                        </h6>
                                        <span class="text-muted smaller" style="font-size: 11px;">
                                            <%# Eval("CreatedAt", "{0:MMM dd, yyyy}" ) %>
                                        </span>
                                    </div>
                                </div>
                                <div class="text-dark small">
                                    <%# GetStars(Convert.ToInt32(Eval("Rating"))) %>
                                </div>
                            </div>

                            <div class="p-3 bg-soft border-start border-4 border-dark mb-3">
                                <span class="badge bg-dark text-white rounded-0 mb-2"
                                    style="font-size: 9px; letter-spacing: 1px;">PRODUCT: <%# Eval("ProductName") %>
                                        </span>
                                <p class="mb-0 small text-muted italic">"<%# Eval("Comment") %>"</p>
                            </div>

                            <div class="admin-response mt-3 <%# string.IsNullOrEmpty(Eval(" AdminResponse").ToString())
                                ? "d-none" : "" %>">
                                <label class="label-caption text-primary mb-1">Official Response:</label>
                                <div class="p-3 bg-light border small text-dark">
                                    <%# Eval("AdminResponse") %>
                                </div>
                            </div>

                            <div class="mt-4 d-flex align-items-center gap-3">
                                <button type="button" class="btn-premium px-3 py-2" style="font-size: 11px;"
                                    data-id='<%# Eval("ReviewId") %>' data-name='<%# Eval("FullName") %>'
                                    onclick="handleResponseClick(this)">
                                    <i class="bi bi-reply me-1"></i> Respond
                                </button>
                                <asp:LinkButton ID="btnDelete" runat="server"
                                    CssClass="text-danger small text-uppercase fw-bold text-decoration-none"
                                    style="font-size: 10px; letter-spacing: 1px;" OnCommand="DeleteReview"
                                    CommandArgument='<%# Eval("ReviewId") %>'
                                    OnClientClick="return confirm('Delete this review?');">
                                    Remove Review
                                </asp:LinkButton>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <!-- Response Modal -->
        <div class="modal fade" id="responseModal" tabindex="-1">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content border-0 shadow-lg rounded-0">
                    <div class="modal-header border-0 pb-0">
                        <h5 class="fw-bold text-uppercase small" style="letter-spacing: 1px;">Respond to <span
                                id="modalUserName"></span></h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <asp:HiddenField ID="hdnReviewId" runat="server" />
                        <label class="label-caption mb-2">Message</label>
                        <asp:TextBox ID="txtResponse" runat="server" TextMode="MultiLine" Rows="5"
                            CssClass="form-control-premium w-100" placeholder="Type your professional response...">
                        </asp:TextBox>
                    </div>
                    <div class="modal-footer border-0">
                        <asp:Button ID="btnSubmitResponse" runat="server" Text="Post Response"
                            CssClass="btn-premium px-4 py-2" OnClick="btnSubmitResponse_Click" />
                    </div>
                </div>
            </div>
        </div>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                setTimeout(function () {
                    const skeleton = document.getElementById('skeletonReviews');
                    const real = document.getElementById('realReviews');
                    if (skeleton) skeleton.style.display = 'none';
                    if (real) real.style.display = 'block';
                }, 600);
            });

            function handleResponseClick(btn) {
                const id = btn.getAttribute('data-id');
                const name = btn.getAttribute('data-name');
                document.getElementById('<%= hdnReviewId.ClientID %>').value = id;
                document.getElementById('modalUserName').innerText = name;
                new bootstrap.Modal(document.getElementById('responseModal')).show();
            }
        </script>
    </asp:Content>