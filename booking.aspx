<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="booking.aspx.cs" Inherits="carwash.WebForm10" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
    body {
      font-family: Arial, sans-serif;
      background: #f0f4f8;
      margin: 0;
      padding: 0;
    }

    main {
      max-width: 500px;
      margin: 50px auto;
      background: white;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
    }

    h1 {
      text-align: center;
      color: #2c3e50;
    }

    form {
      display: flex;
      flex-direction: column;
    }

    label {
      margin-top: 15px;
      font-weight: bold;
      color: #34495e;
    }

    input, select, textarea {
      margin-top: 5px;
      padding: 10px;
      font-size: 16px;
      border: 1px solid #ccc;
      border-radius: 5px;
      width: 100%;
    }

    textarea {
      resize: vertical;
      min-height: 80px;
    }

    button {
      margin-top: 20px;
      padding: 12px;
      background-color: #3498db;
      color: white;
      border: none;
      font-size: 16px;
      border-radius: 5px;
      cursor: pointer;
      transition: background 0.3s;
    }

    button:hover {
      background-color: #2980b9;
    }

    .success-message {
      display: none;
      margin-top: 20px;
      color: green;
      text-align: center;
    }
  </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
           <main>
    <h1>Car Wash Booking</h1>
    <form id="bookingForm">
      <label for="name">Full Name</label>
      <input type="text" id="name" name="name" required>

      <label for="phone">Phone Number</label>
      <input type="tel" id="phone" name="phone" required>

      <label for="car">Car Model</label>
      <input type="text" id="car" name="car" required>

      <label for="service">Select Service</label>
      <select id="service" name="service" required>
        <option value="">-- Choose Service --</option>
        <option value="basic">Basic Wash</option>
        <option value="premium">Premium Wash</option>
        <option value="interior">Interior Cleaning</option>
        <option value="full">Full Detailing</option>
      </select>

      <label for="date">Preferred Date</label>
      <input type="date" id="date" name="date" required>

      <label for="notes">Additional Notes</label>
      <textarea id="notes" name="notes" placeholder="Any special instructions..."></textarea>

                  <asp:Button ID="btnbooking" runat="server" Text="Booking" CssClass="btn-booking" OnClick="btnbooking_Click" />

      <div class="success-message" id="successMessage">Booking submitted successfully!</div>
    </form>
  </main>

  <script>
      // Simple form submission handler
      document.getElementById("bookingForm").addEventListener("submit", function (e) {
          e.preventDefault();
          document.getElementById("successMessage").style.display = "block";
          this.reset();
      });
  </script>

    
</asp:Content>
