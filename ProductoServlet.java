/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import dao.ProductoDAO;
import modelo.Producto;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;

import java.io.IOException;
import java.util.List;

@WebServlet("/ProductoServlet")
public class ProductoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        double precio = Double.parseDouble(request.getParameter("precio"));
        int stock = Integer.parseInt(request.getParameter("stock"));

        Producto p = new Producto(nombre, precio, stock);
        ProductoDAO dao = new ProductoDAO();

        boolean ok = dao.insertar(p);

        request.setAttribute("mensaje",
                ok ? "Producto registrado correctamente"
                   : "Error al registrar");

        request.getRequestDispatcher("mensaje.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ProductoDAO dao = new ProductoDAO();
        List<Producto> lista = dao.listar();

        request.setAttribute("lista", lista);
        request.getRequestDispatcher("listar.jsp").forward(request, response);
    }
}